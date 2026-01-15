#include	"N76E003.h"
#include	"SFR_Macro.h"
#include	"lvd.h"
#include	"adc.h"
#include	"dsp.h"
#include	"kbd.h"
#include	"flmem.h"

#define		TH0_INIT	16000 
#define		TL0_INIT	16000

#define		MAXPAR		3
unsigned char	PARidx;
unsigned char	PARtmr;
unsigned int	PARval[MAXPAR] = { 120, 20 };

__bit		BIT_TMP;


volatile unsigned int 	OSstate, mscnt;
volatile Sysflags	flag;
unsigned int		u8TH0_Tmp, u8TL0_Tmp;



// Interrupt Vector 1 = address is 0x000B
//
//
void Timer0_ISR( void ) __interrupt ( 1 ) __using ( 1 ) 
{
	// 16MHz clock used to count 16000
	// resulting Timer 0 overflow after 
	// 1/16MS * 16K = 1mS
	//
	TH0 = u8TH0_Tmp;
	TL0 = u8TL0_Tmp;	

	mscnt++;

	// 1ms*1000=1s
	if( mscnt == 500 )
	{
		// Disable on top half
		flag.DSena = 0;
		flag.DSdot = 0;
	}
	else if( mscnt > 1000 )
	{
		mscnt = 0;
		flag.DSupd = 1;

		// Enable on bottom half
		flag.DSena = 1;
		flag.DSdot = 1;

		// Decrement user timer
		if( PARtmr )
		{
			 PARtmr--;
		}
	}

	// Run application semaphore
	flag.OSrun = 1;
}




void	TMR0init( void )
{
	// Configure clocking
	//

	u8TH0_Tmp = (65536-TH0_INIT) / 256;
	u8TL0_Tmp = (65536-TL0_INIT) % 256;     

	mscnt		= 0;
	flag.OSrun	= 0;

        CKCON   = CKCON | 0x08;                         // Timer 0 clock is 16MHz, not divided by 12
        TMOD    = 0x01;                                 // Timer 0 mode 1
        IE      = 0x82;                                 // enable Timer0 interrupt
                                                        // enable interrupts

        TCON    = 0x10;                                 // Timer0 run
}




void	GPIOinit( void )
{
	/*
	a	: P3.0
	b	: P0.2
	c	: P0.0 
	d	: P1.1
	e	: P1.2
	f	: P1.7
	g	: P0.1
	dp	: P1.0

	VS0	: P0.5
	VS1	: P0.6
	VS2	: P0.7

	UP	: P1.3
	DN	: P1.4
	*/

	// P0	: 7 6 5 4 3 2 1 0
	//	: P P P P I P P P
	//
	P0M1	 = 0x08;
	P0M2	 = 0xF7;

	// P1	: 7 6 5 4 3 2 1 0
	//	: P P P Q Q P P P
	//
	P1M1	 = 0x00;
	P1M2	 = 0xE7;

	// P3	: 7 6 5 4 3 2 1 0
	//	: - - - - - - - P
	//
	P3M1	 = 0x00;
	P3M2	 = 0x01;

	// Cathode high = P0.5-7
	P0	|= 0xE0;

	// Anode low = P0.0-2, P1.0-2, P1.7, P3.0
	// Relay driver low = P1.5
	P0	&= 0xF8;
	P1	&= 0x58;
	P3	&= 0xFE;
	
	// Button input = P1.3-4
	P1	|= 0x18;

	// Disable Digital input on P03
	AINDIDS          = 0x40;
}





int main( void ) 
{
	unsigned char sel = 0, *ptr;

	flag.DSupd	= 0;
	flag.DSena	= 0;
	flag.DSdot	= 0;

	// System initialization
	GPIOinit();
	ADCinit();
	BGread();
	KBDinit();
	DSPinit();
	TMR0init();
	FLinit();

	// Enable interrupt
	EA 	= 1;


	// Loop
	while( 1 )
	{
		if( flag.OSrun )
		{
			flag.OSrun = 0;

			// ADC
			ADCproc();

			// Keyboard
			KBDproc();

	
			if( flag.DSupd )
			{
				flag.DSupd = 0;
	
				// If timer expired, back to RUN state
				if( OSstate != OSRUN && PARtmr == 0 )
				{
					if( OSstate == OSPCHG )
					{
						// Parameter changed, save it to flash
						// Saving 4 bytes of data
						// Do not disturb
						EA	= 0;
						ptr	= PARval;

						for( sel = 0; sel < 4; sel++ )
						{
							FLwrite( sel, *ptr );
							ptr++;
						}

						// Interrupts back on
						EA	= 1;
					}
					OSstate = OSRUN;
				}


				switch( OSstate )
				{
					case OSRUN :	// Convert digit to buffer

							dgt[0] 	= ADCv6         % 10;
							dgt[1] 	= (ADCv6 / 10)  % 10;
							dgt[2] 	= (ADCv6 / 100) % 10;
							break;

					case OSPCHG :
					case OSPDSP :
							// Convert digit to buffer
							dgt[0] 	=  PARval[PARidx]        % 10;
							dgt[1] 	= (PARval[PARidx] / 10)  % 10;
							dgt[2] 	= (PARval[PARidx] / 100) % 10;
							break;
				}
			}

			// Scan display
			DSPscan();
		}
		// running ..
	};
}


