#include        "N76E003.h"
#include        "SFR_Macro.h"
#include	"lvd.h"
#include	"kbd.h"


// Button debounce counter
//
unsigned int Lbtncnt, Rbtncnt;


void LShortMake( void )
{
	flag.DSupd	= 1;

	switch( OSstate )
	{
		case OSRUN  : // Down
			PARidx	= 0;
			PARtmr  = 5;
			OSstate = OSPDSP;
			break;

		case OSPDSP : // Exit display
			OSstate = OSRUN;
			break;

		case OSPCHG  : // Decrease Parameter
			if( PARval[PARidx] ) PARval[PARidx]--;

			// Extend the timer
			PARtmr  = 5;
			break;
	}
}



void LLongMake( void )
{
	flag.DSupd	= 1;

	switch( OSstate )
	{
		case OSRUN  : // Change parameter 0
		case OSPDSP :
			PARidx	= 0;
			PARtmr  = 5;
			OSstate = OSPCHG;
			break;

		case OSPCHG : // Fast down
			if( PARval[PARidx] >= 10 ) PARval[PARidx] -= 10;
			break;
	}
}



void RShortMake( void )
{
	flag.DSupd	= 1;

	switch( OSstate )
	{
		case OSRUN  : // Up
			PARidx	= 1;
			PARtmr  = 5;
			OSstate = OSPDSP;
			break;

		case OSPDSP : // Exit display
			OSstate = OSRUN;
			break;

		case OSPCHG  : // Increase Parameter
			if( PARval[PARidx] <= 999 ) PARval[PARidx]++;

			// Extend the timer
			PARtmr  = 5;
			break;
	}
}



void RLongMake( void )
{
	flag.DSupd	= 1;

	switch( OSstate )
	{
		case OSRUN  : // Change parameter 1
		case OSPDSP :
			PARidx	= 1;
			PARtmr  = 5;
			OSstate = OSPCHG;
			break;

		case OSPCHG : // Fast up
			if( PARval[PARidx] <= 999 ) PARval[PARidx] += 10;
			break;
	}
}



void KBDinit( void )
{
	Lbtncnt = 0;
	Rbtncnt = 0;
}



void KBDproc( void )
{
	// Knob switch function
	// 
	//
	if( (P1 & (1<<KB0)) == 0 )
	{
		// Increase debounce counter until top limit
		if ( Lbtncnt < 1500 )
		{
			Lbtncnt++;
		}
		else if ( Lbtncnt >= 1500 )
		{
			// Repeat every 1 Sec as long as the button is pressed
			// Re-arm timer
			Lbtncnt = 500;
			LLongMake();
		}
	}
	else
	{
		// If return from long press
		//
		if ( Lbtncnt >= 500 )
		{
			// Action has been done
			// Just clear the counter
			Lbtncnt = 0;
		}
		else if ( Lbtncnt > 20 )
		{
			// Valid short button press detected
			Lbtncnt = 0;
			LShortMake();
		}
		else if ( Lbtncnt )
		{
			// Decrement debounce
			Lbtncnt--;
		}
	}

	if( (P1 & (1<<KB1)) == 0 )
	{
		// Increase debounce counter until top limit
		if ( Rbtncnt < 1500 )
		{
			Rbtncnt++;
		}
		else if ( Rbtncnt >= 1500 )
		{
			// Repeat every 1 Sec as long as the button is pressed
			// Re-arm timer
			Rbtncnt = 500;
			RLongMake();
		}
	}
	else
	{
		// If return from long press
		//
		if ( Rbtncnt >= 500 )
		{
			// Action has been done
			// Just clear the counter
			Rbtncnt = 0;
		}
		else if ( Rbtncnt > 20 )
		{
			// Valid short button press detected
			Rbtncnt = 0;
			RShortMake();
		}
		else if ( Rbtncnt )
		{
			// Decrement debounce
			Rbtncnt--;
		}
	}
}

