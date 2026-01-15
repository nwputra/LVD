#include        "N76E003.h"
#include        "SFR_Macro.h"
#include	"lvd.h"
#include	"adc.h"




// Get median value from 3 consecutive ADC1 read
// to eliminate noise
//
unsigned int	v1, v2, v3;

unsigned int median( void )
{
	if( (v1 <= v2) && (v1 <= v3) )
	{
		return (v2 <= v3) ? v2 : v3;
	}
	else
	{
		if( (v2 <= v1) && (v2 <= v3) )
		{
			return (v1 <= v3) ? v1 : v3;
		}
		else
		{
			return (v1 <= v2) ? v1 : v2;
		}
	}
}



// ADC variables
//
unsigned char		ADCstate, ADCcc;
unsigned int		ADCsmp;
unsigned int		ADCbg, vBG;
unsigned int		ADCch6, ADCv6;
unsigned int		ADCvdd;
unsigned int		BG_Voltage;
unsigned char		BGMark;
unsigned int		BGflash;



void BGread( void )
{
	unsigned int BGHigh, BGLow;
	unsigned int BG_Voltage_Temp;
	
	set_IAPEN;
	IAPCN 		= READ_UID;
	IAPAL 		= 0x0d;
	IAPAH 		= 0x00;
	set_IAPGO;

	BGLow 	= IAPFD;
	BGMark 	= BGLow & 0xF0;
			
	if( BGMark == 0x80 )
	{
		BGLow 		= BGLow & 0x0F;

		IAPAL 		= 0x0C;
		IAPAH 		= 0x00;
		set_IAPGO;
		BGHigh 		= IAPFD;

		BGflash 	= (BGHigh << 4) + BGLow;
		BG_Voltage_Temp = BGflash * 3/4;

		BG_Voltage 	= BG_Voltage_Temp - 33;			// the actually band gap voltage value is similar this value.
	}

	if( BGMark == 0x00 )
	{
		BGLow 		= BGLow & 0x0F;
		IAPAL 		= 0x0C;
		IAPAH 		= 0x00;
		set_IAPGO;
		BGHigh 		= IAPFD;

		BGflash 	= (BGHigh << 4) + BGLow;
		BG_Voltage	= BGflash * 3/4;
	}

	if( BGMark == 0x90 )
	{
		IAPAL 		= 0x0E;
		IAPAH 		= 0x00;
		set_IAPGO;
		BGHigh 		= IAPFD;

		IAPAL 		= 0x0F;
		IAPAH 		= 0x00;
		set_IAPGO;
		BGLow 		= IAPFD;

		BGLow 		= BGLow & 0x0F;
		BGflash 	= (BGHigh << 4) + BGLow;
		BG_Voltage	= BGflash * 3/4;
	}

	clr_IAPEN;
}



unsigned int ADCread( unsigned char chan )
{
	unsigned int res;

	// Set the channel
	ADCCON0		= (ADCCON0 & 0xF0) | chan;

	// Clear conversion complete flag and start the conversion
	clr_ADCF;
	set_ADCS;

	// Wait until conversion completed
	while( ADCF == 0 );

	res = (ADCRH << 4) + (ADCRL & 0x0F);
	return res;
}



void ADCproc( void )
{
	// Sanity check
	if( ADCstate > 5 ) ADCstate = 0;
	
	switch ( ADCstate )
	{
		case 0 : // Start
				ADCsmp	 	= 0;
				ADCcc	 	= 0;
				ADCstate 	= 1;
				break;

		case 1 : // Read 3 samples
				// IMPORTANT!! Modify system clock to 4MHz ,then add the ADC sampling clock base to add the sampling timing.
				// All following ADC detect timing is 200uS run under 4MHz.
				CKDIV  	= 0x02;

				v1 	= ADCread( 0x08 );
				v2 	= ADCread( 0x08 );
				v3	= ADCread( 0x08 );
	
				// After ADC sampling, modify system clock back to 16MHz to run next code.
				CKDIV 	= 0x00;

				ADCsmp	= ADCsmp + median();

				ADCcc++;
				if ( ADCcc >= 16 )
				{
					// Done reading BG
					ADCstate  = 2;
				}
				break;
				
		case 2 : // Filtering
				// Convert to voltage				
				ADCbg 		= ADCsmp / 16;
				ADCvdd	 	= 0x1000L * BG_Voltage / ADCbg;

				// Read the ADC input
				ADCstate = 3;
				break;

		case 3 : // Start
				// vADC6	= 0;
				ADCsmp	 	= 0;
				ADCcc	 	= 0;
				ADCstate 	= 4;
				break;

		case 4 : // Read 3 samples
				// Slow down for ADC read
				CKDIV  	= 0x02;

				v1 = ADCread( 0x06 );
				v2 = ADCread( 0x06 );
				v3 = ADCread( 0x06 );
	
				// After ADC sampling, modify system clock back to 16MHz to run next code.
				CKDIV 	= 0x00;

				ADCsmp   = ADCsmp + median();

				ADCcc++;
				if ( ADCcc >= 16 )
				{
					// Done reading
					ADCstate  = 5;
				}
				break;
				
		case 5 : // Filtering
				// Convert to voltage				
				ADCch6 = ADCsmp / 16;

				// With rounding to 10th of mV
				ADCv6  = 324L * (ADCch6 + 6) / 1000 * ADCvdd / 0x1000; 

				// Without rounding
				// ADCv6  = 1L * ADCch6 * ADCvdd / 0x1000;

				// Start another read
				ADCstate = 0;
				break;
	}
}



void	ADCinit( void )
{
	// Enable ADC, disable digital input of P03
	ADCCON1		|= SET_BIT0;
	ADCstate 	 = 0;
}

