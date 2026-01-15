#include	"N76E003.h"
#include	"SFR_Macro.h"
#include	"flmem.h"
#include	"lvd.h"


#define		PAGE_ERASE_AP		0x22
#define		BYTE_PROGRAM_AP		0x21


/*
 *
  Data Flash, as part of APROM, is read by MOVC. 
  Data Flash can be defined as 128-element array in “code” area from absolute address 0x0200
 *
 */

volatile unsigned char __code __at (FLASHAREA) FLdata[128];



void FLwrite( unsigned char idx, unsigned char val )
{
	char try = 0;

	while( try < 3 )
	{
		// CHPCON is TA protected
		TA	 = 0xAA;
		TA	 = 0x55;
		CHPCON	|= 0x01;		// IAPEN = 1, enable IAP mode
	
	 	// IAPUEN is TA protected
		TA	 = 0xAA;
		TA	 = 0x55;
		IAPUEN	|= 0x01;		// APUEN = 1, enable APROM update
	
		// Erase page 200h~27Fh
		IAPCN   = PAGE_ERASE_AP;
		IAPAH	= (FLASHAREA) >> 8;
		IAPAL   = 0x00;
		IAPFD   = 0xFF;

		// Program address with data
		IAPCN	= BYTE_PROGRAM_AP;
		IAPAH	= (FLASHAREA) >> 8;
		IAPAL	= (idx) & 0xFF; 
		IAPFD	= val;
	
		// IAPTRG is TA protected
		TA	= 0xAA;
		TA	= 0xAA;
		TA	= 0x55;
		IAPTRG |= 0x01;			// Write ‘1’ to IAPGO to trigger IAP process
	
		// IAPUEN is TA protected
		TA	= 0xAA;
		TA	= 0x55;
		IAPUEN &= ~0x01;		// APUEN = 0, disable APROM update
	
	 	// CHPCON is TA protected
		TA	= 0xAA;
		TA	= 0x55;
		CHPCON	&= ~0x01;		// IAPEN = 0, disable IAP mode
	
	
		if( FLdata[idx] == val )
		{
			// Done programming the Flash
			break;
		}
		else
		{
			// Data mismatch, try again
			try++;
		}
	}
}


unsigned char FLread( unsigned char idx )
{
	return FLdata[idx];
}


void FLinit( void )
{
	unsigned char sel, *ptr;

	// Read Flash parameter
	// if value in index 4 is not 0xFF
	// then flash has been initialized
	//
	sel = FLread( 4 );
	if( sel == 0xAA )
	{
		ptr    = PARval;
		for( sel = 0; sel < 4; sel++ )
		{
			*ptr = FLread( sel );
			ptr++;
		}
	}
	else
	{
		// Initialize the parameter

		PARval[0] = 120;
		PARval[1] =  20;

		ptr    = PARval;

		for( sel = 0; sel < 4; sel++ )
		{
			FLwrite( sel, *ptr );
			ptr++;
		}

		// Mark the initialization
		FLwrite( 4, 0xAA );
	}
}
