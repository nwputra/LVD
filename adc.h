#ifndef		_ADC_
#define		_ADC_

void		ADCinit( void );
void		BGread( void );
void		ADCproc( void );
unsigned int 	ADCread( unsigned char chan );
extern		unsigned int ADCvdd, ADCv6, ADCch6, BG_Voltage;

#endif
