#ifndef		_FLMEM_
#define		_FLMEM_

#define         FLASHAREA               0x2000

void		FLwrite( unsigned char idx, unsigned char val );
unsigned char	FLread( unsigned char idx );
void		FLinit( void );
extern		volatile unsigned char __code __at (FLASHAREA) FLdata[128];


#endif

