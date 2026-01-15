#ifndef		_LVD_
#define		_LVD_

// Used by macros
extern 		__bit		BIT_TMP;
#define		SET_BIT0	0x01
#define		READ_UID	0x04


#define		VS0		P05
#define		VS1		P06
#define		VS2		P07

#define		RLY		P15

#define		OSRUN		0
#define		OSPSEL		1
#define		OSPCHG		2
#define		OSPDSP		3

#define         MAXPAR          3

typedef struct	{
		int	DSupd : 1;
		int	DSena : 1;
		int	DSdot : 1;
		int	OSrun : 1;
} Sysflags;

extern		volatile unsigned int	OSstate, mscnt;
extern		unsigned char		PARidx;
extern		unsigned char		PARtmr;
extern		unsigned int		PARval[MAXPAR];
extern		volatile Sysflags	flag;


#endif

