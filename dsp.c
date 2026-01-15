#include	"N76E003.h"
#include	"SFR_Macro.h"
#include	"lvd.h"
#include	"dsp.h"



/*	00 01 02 10 11 12 17 30 =  P0  :  P1  :  P3
	 c  g  b dp  d  e  f  a
0	 1  0  1  0  1  1  1  1	= 0x05 : 0x86 : 0x01
1	 1  0  1  0  0  0  0  0	= 0x05 : 0x00 : 0x00
2	 0  1  1  0  1  1  0  1	= 0x06 : 0x06 : 0x01
3	 1  1  1  0  1  0  0  1	= 0x07 : 0x02 : 0x01
4	 1  1  1  0  0  0  1  0	= 0x07 : 0x80 : 0x00
5	 1  1  0  0  1  0  1  1	= 0x03 : 0x82 : 0x01
6	 1  1  0  0  1  1  1  1	= 0x03 : 0x86 : 0x01
7	 1  0  1  0  0  0  0  1	= 0x05 : 0x00 : 0x01
8	 1  1  1  0  1  1  1  1	= 0x07 : 0x86 : 0x01
9	 1  1  1  0  1  0  1  1	= 0x07 : 0x82 : 0x01
A	 1  1  1  0  0  0  1  1	= 0x07 : 0x80 : 0x01
B	 1  1  0  0  1  1  1  0	= 0x03 : 0x86 : 0x00
C	 0  0  0  0  1  1  1  1	= 0x00 : 0x86 : 0x01
D	 1  1  1  0  1  1  0  0	= 0x07 : 0x06 : 0x00
E	 0  1  0  0  1  1  1  1	= 0x02 : 0x86 : 0x01
F	 0  1  0  0  0  1  1  1	= 0x02 : 0x84 : 0x01
P	 0  1  1  0  0  1  1  1	= 0x06 : 0x84 : 0x01
BL	 0  0  0  0  0  0  0  0 = 0x00 : 0x00 : 0x00
*/

const unsigned char 	P0dgt[18] = { 0x05, 0x05, 0x06, 0x07, 0x07, 0x03, 0x03, 0x05, 0x07, 0x07, 0x07, 0x03, 0x00, 0x07, 0x02, 0x02, 0x06, 0x00 };
const unsigned char 	P1dgt[18] = { 0x86, 0x00, 0x06, 0x02, 0x80, 0x82, 0x86, 0x00, 0x86, 0x82, 0x80, 0x86, 0x86, 0x06, 0x86, 0x84, 0x84, 0x00 };
const unsigned char 	P3dgt[18] = { 0x01, 0x00, 0x01, 0x01, 0x00, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x00, 0x01, 0x00, 0x01, 0x01, 0x01, 0x00 };
unsigned char 		DSPstate, dgt[3];



// Display scanner
// Called every 1mS
//
void DSPscan( void )
{
	unsigned char ch;
	
	// Disable display
	P0	 = 0xF0;
	P1	&= 0x78;
	P3	&= 0xFE;
	
	// Next display
	if( ++DSPstate > 2 ) DSPstate = 0;
		
	if( OSstate == OSPCHG && flag.DSena == 0 )
	{
		// Just leave the screen blank
		return;
	}

	switch( DSPstate )
	{
		case 0 :	// Show Voltage digit
				ch	 = dgt[0];
				P0	|= P0dgt[ ch ];
				P1	|= P1dgt[ ch ];
				P3	|= P3dgt[ ch ];

				// Enable display
				VS0 = 0;
				break;
				
		case 1 :	// Show Voltage digit
				ch	 = dgt[1];
				P0	|= P0dgt[ ch ];
				P1	|= P1dgt[ ch ];
				P3	|= P3dgt[ ch ];

				if( flag.DSdot & 0x01 )
				{
					P1 |= 0x01;
				}
				else
				{
					P1 &= 0xFE;
				}

				// Enable display
				VS1 = 0;
				break;
				
				
		case 2 :	// Show Voltage digit
				ch	 = dgt[2];

				// Leading zero
				if( ch == 0 ) ch = 17;

				P0	|= P0dgt[ ch ];
				P1	|= P1dgt[ ch ];
				P3	|= P3dgt[ ch ];

				// Enable display
				VS2 = 0;
				break;
	}
}



void DSPinit( void )
{
	// Initial state
	DSPstate	= 0;
	flag.DSena	= 1;
}
