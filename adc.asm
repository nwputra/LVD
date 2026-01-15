;--------------------------------------------------------
; File Created by SDCC : free open source ANSI-C Compiler
; Version 3.6.0 #9615 (Linux)
;--------------------------------------------------------
	.module adc
	.optsdcc -mmcs51 --model-small
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _median
	.globl _MOSI
	.globl _P00
	.globl _MISO
	.globl _P01
	.globl _RXD_1
	.globl _P02
	.globl _P03
	.globl _STADC
	.globl _P04
	.globl _P05
	.globl _TXD
	.globl _P06
	.globl _RXD
	.globl _P07
	.globl _IT0
	.globl _IE0
	.globl _IT1
	.globl _IE1
	.globl _TR0
	.globl _TF0
	.globl _TR1
	.globl _TF1
	.globl _P10
	.globl _P11
	.globl _P12
	.globl _SCL
	.globl _P13
	.globl _SDA
	.globl _P14
	.globl _P15
	.globl _TXD_1
	.globl _P16
	.globl _P17
	.globl _RI
	.globl _TI
	.globl _RB8
	.globl _TB8
	.globl _REN
	.globl _SM2
	.globl _SM1
	.globl _FE
	.globl _SM0
	.globl _P20
	.globl _EX0
	.globl _ET0
	.globl _EX1
	.globl _ET1
	.globl _ES
	.globl _EBOD
	.globl _EADC
	.globl _EA
	.globl _P30
	.globl _PX0
	.globl _PT0
	.globl _PX1
	.globl _PT1
	.globl _PS
	.globl _PBOD
	.globl _PADC
	.globl _I2CPX
	.globl _AA
	.globl _SI
	.globl _STO
	.globl _STA
	.globl _I2CEN
	.globl _CM_RL2
	.globl _TR2
	.globl _TF2
	.globl _P
	.globl _OV
	.globl _RS0
	.globl _RS1
	.globl _F0
	.globl _AC
	.globl _CY
	.globl _CLRPWM
	.globl _PWMF
	.globl _LOAD
	.globl _PWMRUN
	.globl _ADCHS0
	.globl _ADCHS1
	.globl _ADCHS2
	.globl _ADCHS3
	.globl _ETGSEL0
	.globl _ETGSEL1
	.globl _ADCS
	.globl _ADCF
	.globl _RI_1
	.globl _TI_1
	.globl _RB8_1
	.globl _TB8_1
	.globl _REN_1
	.globl _SM2_1
	.globl _SM1_1
	.globl _FE_1
	.globl _SM0_1
	.globl _EIPH1
	.globl _EIP1
	.globl _PMD
	.globl _PMEN
	.globl _PDTCNT
	.globl _PDTEN
	.globl _SCON_1
	.globl _EIPH
	.globl _AINDIDS
	.globl _SPDR
	.globl _SPSR
	.globl _SPCR2
	.globl _SPCR
	.globl _CAPCON4
	.globl _CAPCON3
	.globl _B
	.globl _EIP
	.globl _C2H
	.globl _C2L
	.globl _PIF
	.globl _PIPEN
	.globl _PINEN
	.globl _PICON
	.globl _ADCCON0
	.globl _C1H
	.globl _C1L
	.globl _C0H
	.globl _C0L
	.globl _ADCDLY
	.globl _ADCCON2
	.globl _ADCCON1
	.globl _ACC
	.globl _PWMCON1
	.globl _PIOCON0
	.globl _PWM3L
	.globl _PWM2L
	.globl _PWM1L
	.globl _PWM0L
	.globl _PWMPL
	.globl _PWMCON0
	.globl _FBD
	.globl _PNP
	.globl _PWM3H
	.globl _PWM2H
	.globl _PWM1H
	.globl _PWM0H
	.globl _PWMPH
	.globl _PSW
	.globl _ADCMPH
	.globl _ADCMPL
	.globl _PWM5L
	.globl _TH2
	.globl _PWM4L
	.globl _TL2
	.globl _RCMP2H
	.globl _RCMP2L
	.globl _T2MOD
	.globl _T2CON
	.globl _TA
	.globl _PIOCON1
	.globl _RH3
	.globl _PWM5H
	.globl _RL3
	.globl _PWM4H
	.globl _T3CON
	.globl _ADCRH
	.globl _ADCRL
	.globl _I2ADDR
	.globl _I2CON
	.globl _I2TOC
	.globl _I2CLK
	.globl _I2STAT
	.globl _I2DAT
	.globl _SADDR_1
	.globl _SADEN_1
	.globl _SADEN
	.globl _IP
	.globl _PWMINTC
	.globl _IPH
	.globl _P2S
	.globl _P1SR
	.globl _P1M2
	.globl _P1S
	.globl _P1M1
	.globl _P0SR
	.globl _P0M2
	.globl _P0S
	.globl _P0M1
	.globl _P3
	.globl _IAPCN
	.globl _IAPFD
	.globl _P3SR
	.globl _P3M2
	.globl _P3S
	.globl _P3M1
	.globl _BODCON1
	.globl _WDCON
	.globl _SADDR
	.globl _IE
	.globl _IAPAH
	.globl _IAPAL
	.globl _IAPUEN
	.globl _IAPTRG
	.globl _BODCON0
	.globl _AUXR1
	.globl _P2
	.globl _CHPCON
	.globl _EIE1
	.globl _EIE
	.globl _SBUF_1
	.globl _SBUF
	.globl _SCON
	.globl _CKEN
	.globl _CKSWT
	.globl _CKDIV
	.globl _CAPCON2
	.globl _CAPCON1
	.globl _CAPCON0
	.globl _SFRS
	.globl _P1
	.globl _WKCON
	.globl _CKCON
	.globl _TH1
	.globl _TH0
	.globl _TL1
	.globl _TL0
	.globl _TMOD
	.globl _TCON
	.globl _PCON
	.globl _RWK
	.globl _RCTRIM1
	.globl _RCTRIM0
	.globl _DPH
	.globl _DPL
	.globl _SP
	.globl _P0
	.globl _BGflash
	.globl _BGMark
	.globl _BG_Voltage
	.globl _ADCvdd
	.globl _ADCv6
	.globl _ADCch6
	.globl _vBG
	.globl _ADCbg
	.globl _ADCsmp
	.globl _ADCcc
	.globl _ADCstate
	.globl _v3
	.globl _v2
	.globl _v1
	.globl _BGread
	.globl _ADCread
	.globl _ADCproc
	.globl _ADCinit
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area RSEG    (ABS,DATA)
	.org 0x0000
_P0	=	0x0080
_SP	=	0x0081
_DPL	=	0x0082
_DPH	=	0x0083
_RCTRIM0	=	0x0084
_RCTRIM1	=	0x0085
_RWK	=	0x0086
_PCON	=	0x0087
_TCON	=	0x0088
_TMOD	=	0x0089
_TL0	=	0x008a
_TL1	=	0x008b
_TH0	=	0x008c
_TH1	=	0x008d
_CKCON	=	0x008e
_WKCON	=	0x008f
_P1	=	0x0090
_SFRS	=	0x0091
_CAPCON0	=	0x0092
_CAPCON1	=	0x0093
_CAPCON2	=	0x0094
_CKDIV	=	0x0095
_CKSWT	=	0x0096
_CKEN	=	0x0097
_SCON	=	0x0098
_SBUF	=	0x0099
_SBUF_1	=	0x009a
_EIE	=	0x009b
_EIE1	=	0x009c
_CHPCON	=	0x009f
_P2	=	0x00a0
_AUXR1	=	0x00a2
_BODCON0	=	0x00a3
_IAPTRG	=	0x00a4
_IAPUEN	=	0x00a5
_IAPAL	=	0x00a6
_IAPAH	=	0x00a7
_IE	=	0x00a8
_SADDR	=	0x00a9
_WDCON	=	0x00aa
_BODCON1	=	0x00ab
_P3M1	=	0x00ac
_P3S	=	0x00ac
_P3M2	=	0x00ad
_P3SR	=	0x00ad
_IAPFD	=	0x00ae
_IAPCN	=	0x00af
_P3	=	0x00b0
_P0M1	=	0x00b1
_P0S	=	0x00b1
_P0M2	=	0x00b2
_P0SR	=	0x00b2
_P1M1	=	0x00b3
_P1S	=	0x00b3
_P1M2	=	0x00b4
_P1SR	=	0x00b4
_P2S	=	0x00b5
_IPH	=	0x00b7
_PWMINTC	=	0x00b7
_IP	=	0x00b8
_SADEN	=	0x00b9
_SADEN_1	=	0x00ba
_SADDR_1	=	0x00bb
_I2DAT	=	0x00bc
_I2STAT	=	0x00bd
_I2CLK	=	0x00be
_I2TOC	=	0x00bf
_I2CON	=	0x00c0
_I2ADDR	=	0x00c1
_ADCRL	=	0x00c2
_ADCRH	=	0x00c3
_T3CON	=	0x00c4
_PWM4H	=	0x00c4
_RL3	=	0x00c5
_PWM5H	=	0x00c5
_RH3	=	0x00c6
_PIOCON1	=	0x00c6
_TA	=	0x00c7
_T2CON	=	0x00c8
_T2MOD	=	0x00c9
_RCMP2L	=	0x00ca
_RCMP2H	=	0x00cb
_TL2	=	0x00cc
_PWM4L	=	0x00cc
_TH2	=	0x00cd
_PWM5L	=	0x00cd
_ADCMPL	=	0x00ce
_ADCMPH	=	0x00cf
_PSW	=	0x00d0
_PWMPH	=	0x00d1
_PWM0H	=	0x00d2
_PWM1H	=	0x00d3
_PWM2H	=	0x00d4
_PWM3H	=	0x00d5
_PNP	=	0x00d6
_FBD	=	0x00d7
_PWMCON0	=	0x00d8
_PWMPL	=	0x00d9
_PWM0L	=	0x00da
_PWM1L	=	0x00db
_PWM2L	=	0x00dc
_PWM3L	=	0x00dd
_PIOCON0	=	0x00de
_PWMCON1	=	0x00df
_ACC	=	0x00e0
_ADCCON1	=	0x00e1
_ADCCON2	=	0x00e2
_ADCDLY	=	0x00e3
_C0L	=	0x00e4
_C0H	=	0x00e5
_C1L	=	0x00e6
_C1H	=	0x00e7
_ADCCON0	=	0x00e8
_PICON	=	0x00e9
_PINEN	=	0x00ea
_PIPEN	=	0x00eb
_PIF	=	0x00ec
_C2L	=	0x00ed
_C2H	=	0x00ee
_EIP	=	0x00ef
_B	=	0x00f0
_CAPCON3	=	0x00f1
_CAPCON4	=	0x00f2
_SPCR	=	0x00f3
_SPCR2	=	0x00f3
_SPSR	=	0x00f4
_SPDR	=	0x00f5
_AINDIDS	=	0x00f6
_EIPH	=	0x00f7
_SCON_1	=	0x00f8
_PDTEN	=	0x00f9
_PDTCNT	=	0x00fa
_PMEN	=	0x00fb
_PMD	=	0x00fc
_EIP1	=	0x00fe
_EIPH1	=	0x00ff
;--------------------------------------------------------
; special function bits
;--------------------------------------------------------
	.area RSEG    (ABS,DATA)
	.org 0x0000
_SM0_1	=	0x00ff
_FE_1	=	0x00ff
_SM1_1	=	0x00fe
_SM2_1	=	0x00fd
_REN_1	=	0x00fc
_TB8_1	=	0x00fb
_RB8_1	=	0x00fa
_TI_1	=	0x00f9
_RI_1	=	0x00f8
_ADCF	=	0x00ef
_ADCS	=	0x00ee
_ETGSEL1	=	0x00ed
_ETGSEL0	=	0x00ec
_ADCHS3	=	0x00eb
_ADCHS2	=	0x00ea
_ADCHS1	=	0x00e9
_ADCHS0	=	0x00e8
_PWMRUN	=	0x00df
_LOAD	=	0x00de
_PWMF	=	0x00dd
_CLRPWM	=	0x00dc
_CY	=	0x00d7
_AC	=	0x00d6
_F0	=	0x00d5
_RS1	=	0x00d4
_RS0	=	0x00d3
_OV	=	0x00d2
_P	=	0x00d0
_TF2	=	0x00cf
_TR2	=	0x00ca
_CM_RL2	=	0x00c8
_I2CEN	=	0x00c6
_STA	=	0x00c5
_STO	=	0x00c4
_SI	=	0x00c3
_AA	=	0x00c2
_I2CPX	=	0x00c0
_PADC	=	0x00be
_PBOD	=	0x00bd
_PS	=	0x00bc
_PT1	=	0x00bb
_PX1	=	0x00ba
_PT0	=	0x00b9
_PX0	=	0x00b8
_P30	=	0x00b0
_EA	=	0x00af
_EADC	=	0x00ae
_EBOD	=	0x00ad
_ES	=	0x00ac
_ET1	=	0x00ab
_EX1	=	0x00aa
_ET0	=	0x00a9
_EX0	=	0x00a8
_P20	=	0x00a0
_SM0	=	0x009f
_FE	=	0x009f
_SM1	=	0x009e
_SM2	=	0x009d
_REN	=	0x009c
_TB8	=	0x009b
_RB8	=	0x009a
_TI	=	0x0099
_RI	=	0x0098
_P17	=	0x0097
_P16	=	0x0096
_TXD_1	=	0x0096
_P15	=	0x0095
_P14	=	0x0094
_SDA	=	0x0094
_P13	=	0x0093
_SCL	=	0x0093
_P12	=	0x0092
_P11	=	0x0091
_P10	=	0x0090
_TF1	=	0x008f
_TR1	=	0x008e
_TF0	=	0x008d
_TR0	=	0x008c
_IE1	=	0x008b
_IT1	=	0x008a
_IE0	=	0x0089
_IT0	=	0x0088
_P07	=	0x0087
_RXD	=	0x0087
_P06	=	0x0086
_TXD	=	0x0086
_P05	=	0x0085
_P04	=	0x0084
_STADC	=	0x0084
_P03	=	0x0083
_P02	=	0x0082
_RXD_1	=	0x0082
_P01	=	0x0081
_MISO	=	0x0081
_P00	=	0x0080
_MOSI	=	0x0080
;--------------------------------------------------------
; overlayable register banks
;--------------------------------------------------------
	.area REG_BANK_0	(REL,OVR,DATA)
	.ds 8
;--------------------------------------------------------
; internal ram data
;--------------------------------------------------------
	.area DSEG    (DATA)
_v1::
	.ds 2
_v2::
	.ds 2
_v3::
	.ds 2
_ADCstate::
	.ds 1
_ADCcc::
	.ds 1
_ADCsmp::
	.ds 2
_ADCbg::
	.ds 2
_vBG::
	.ds 2
_ADCch6::
	.ds 2
_ADCv6::
	.ds 2
_ADCvdd::
	.ds 2
_BG_Voltage::
	.ds 2
_BGMark::
	.ds 1
_BGflash::
	.ds 2
;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
	.area	OSEG    (OVR,DATA)
;--------------------------------------------------------
; indirectly addressable internal ram data
;--------------------------------------------------------
	.area ISEG    (DATA)
;--------------------------------------------------------
; absolute internal ram data
;--------------------------------------------------------
	.area IABS    (ABS,DATA)
	.area IABS    (ABS,DATA)
;--------------------------------------------------------
; bit data
;--------------------------------------------------------
	.area BSEG    (BIT)
_median_sloc0_1_0:
	.ds 1
_median_sloc1_1_0:
	.ds 1
;--------------------------------------------------------
; paged external ram data
;--------------------------------------------------------
	.area PSEG    (PAG,XDATA)
;--------------------------------------------------------
; external ram data
;--------------------------------------------------------
	.area XSEG    (XDATA)
;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area XABS    (ABS,XDATA)
;--------------------------------------------------------
; external initialized ram data
;--------------------------------------------------------
	.area XISEG   (XDATA)
	.area HOME    (CODE)
	.area GSINIT0 (CODE)
	.area GSINIT1 (CODE)
	.area GSINIT2 (CODE)
	.area GSINIT3 (CODE)
	.area GSINIT4 (CODE)
	.area GSINIT5 (CODE)
	.area GSINIT  (CODE)
	.area GSFINAL (CODE)
	.area CSEG    (CODE)
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area HOME    (CODE)
	.area GSINIT  (CODE)
	.area GSFINAL (CODE)
	.area GSINIT  (CODE)
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area HOME    (CODE)
	.area HOME    (CODE)
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area CSEG    (CODE)
;------------------------------------------------------------
;Allocation info for local variables in function 'median'
;------------------------------------------------------------
;	adc.c:14: unsigned int median( void )
;	-----------------------------------------
;	 function median
;	-----------------------------------------
_median:
	ar7 = 0x07
	ar6 = 0x06
	ar5 = 0x05
	ar4 = 0x04
	ar3 = 0x03
	ar2 = 0x02
	ar1 = 0x01
	ar0 = 0x00
;	adc.c:16: if( (v1 <= v2) && (v1 <= v3) )
	clr	c
	mov	a,_v2
	subb	a,_v1
	mov	a,(_v2 + 1)
	subb	a,(_v1 + 1)
	mov	_median_sloc0_1_0,c
	jc	00106$
	clr	c
	mov	a,_v3
	subb	a,_v1
	mov	a,(_v3 + 1)
	subb	a,(_v1 + 1)
;	adc.c:18: return (v2 <= v3) ? v2 : v3;
	jc	00106$
	mov	a,_v3
	subb	a,_v2
	mov	a,(_v3 + 1)
	subb	a,(_v2 + 1)
	mov	_median_sloc1_1_0,c
	jc	00111$
	mov	r6,_v2
	mov	r7,(_v2 + 1)
	sjmp	00112$
00111$:
	mov	r6,_v3
	mov	r7,(_v3 + 1)
00112$:
	mov	dpl,r6
	mov	dph,r7
	ret
00106$:
;	adc.c:22: if( (v2 <= v1) && (v2 <= v3) )
	clr	c
	mov	a,_v1
	subb	a,_v2
	mov	a,(_v1 + 1)
	subb	a,(_v2 + 1)
	jc	00102$
	mov	a,_v3
	subb	a,_v2
	mov	a,(_v3 + 1)
	subb	a,(_v2 + 1)
;	adc.c:24: return (v1 <= v3) ? v1 : v3;
	jc	00102$
	mov	a,_v3
	subb	a,_v1
	mov	a,(_v3 + 1)
	subb	a,(_v1 + 1)
	mov	_median_sloc1_1_0,c
	jc	00113$
	mov	r6,_v1
	mov	r7,(_v1 + 1)
	sjmp	00114$
00113$:
	mov	r6,_v3
	mov	r7,(_v3 + 1)
00114$:
	mov	dpl,r6
	mov	dph,r7
	ret
00102$:
;	adc.c:28: return (v1 <= v2) ? v1 : v2;
	jb	_median_sloc0_1_0,00115$
	mov	r6,_v1
	mov	r7,(_v1 + 1)
	sjmp	00116$
00115$:
	mov	r6,_v2
	mov	r7,(_v2 + 1)
00116$:
	mov	dpl,r6
	mov	dph,r7
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'BGread'
;------------------------------------------------------------
;BGHigh                    Allocated to registers r4 r5 
;BGLow                     Allocated to registers r6 r7 
;BG_Voltage_Temp           Allocated to registers r2 r3 
;------------------------------------------------------------
;	adc.c:48: void BGread( void )
;	-----------------------------------------
;	 function BGread
;	-----------------------------------------
_BGread:
;	adc.c:53: set_IAPEN;
	mov	c,_EA
	mov	_BIT_TMP,c
	clr	_EA
	mov	_TA,#0xaa
	mov	_TA,#0x55
	orl	_CHPCON,#0x01
	mov	c,_BIT_TMP
	mov	_EA,c
;	adc.c:54: IAPCN 		= READ_UID;
	mov	_IAPCN,#0x04
;	adc.c:55: IAPAL 		= 0x0d;
	mov	_IAPAL,#0x0d
;	adc.c:56: IAPAH 		= 0x00;
	mov	_IAPAH,#0x00
;	adc.c:57: set_IAPGO;
	mov	c,_EA
	mov	_BIT_TMP,c
	clr	_EA
	mov	_TA,#0xaa
	mov	_TA,#0x55
	orl	_IAPTRG,#0x01
	mov	c,_BIT_TMP
	mov	_EA,c
;	adc.c:59: BGLow 	= IAPFD;
	mov	r6,_IAPFD
	mov	r7,#0x00
;	adc.c:60: BGMark 	= BGLow & 0xF0;
	mov	a,#0xf0
	anl	a,r6
	mov	r4,a
	mov	r5,#0x00
	mov	_BGMark,r4
;	adc.c:62: if( BGMark == 0x80 )
	mov	a,#0x80
	cjne	a,_BGMark,00102$
;	adc.c:64: BGLow 		= BGLow & 0x0F;
	anl	ar6,#0x0f
	mov	r7,#0x00
;	adc.c:66: IAPAL 		= 0x0C;
	mov	_IAPAL,#0x0c
;	adc.c:67: IAPAH 		= 0x00;
;	1-genFromRTrack replaced	mov	_IAPAH,#0x00
	mov	_IAPAH,r7
;	adc.c:68: set_IAPGO;
	mov	c,_EA
	mov	_BIT_TMP,c
	clr	_EA
	mov	_TA,#0xaa
	mov	_TA,#0x55
	orl	_IAPTRG,#0x01
	mov	c,_BIT_TMP
	mov	_EA,c
;	adc.c:69: BGHigh 		= IAPFD;
	mov	r4,_IAPFD
	mov	r5,#0x00
;	adc.c:71: BGflash 	= (BGHigh << 4) + BGLow;
	mov	ar2,r4
	mov	a,r5
	swap	a
	anl	a,#0xf0
	xch	a,r2
	swap	a
	xch	a,r2
	xrl	a,r2
	xch	a,r2
	anl	a,#0xf0
	xch	a,r2
	xrl	a,r2
	mov	r3,a
	mov	a,r6
	add	a,r2
	mov	_BGflash,a
	mov	a,r7
	addc	a,r3
	mov	(_BGflash + 1),a
;	adc.c:72: BG_Voltage_Temp = BGflash * 3/4;
	mov	__mulint_PARM_2,_BGflash
	mov	(__mulint_PARM_2 + 1),(_BGflash + 1)
	mov	dptr,#0x0003
	push	ar7
	push	ar6
	lcall	__mulint
	mov	r2,dpl
	mov	r3,dph
	pop	ar6
	pop	ar7
	mov	a,r3
	clr	c
	rrc	a
	xch	a,r2
	rrc	a
	xch	a,r2
	clr	c
	rrc	a
	xch	a,r2
	rrc	a
	xch	a,r2
	mov	r3,a
;	adc.c:74: BG_Voltage 	= BG_Voltage_Temp - 33;			// the actually band gap voltage value is similar this value.
	mov	a,r2
	add	a,#0xdf
	mov	_BG_Voltage,a
	mov	a,r3
	addc	a,#0xff
	mov	(_BG_Voltage + 1),a
00102$:
;	adc.c:77: if( BGMark == 0x00 )
	mov	a,_BGMark
	jnz	00104$
;	adc.c:79: BGLow 		= BGLow & 0x0F;
	anl	ar6,#0x0f
	mov	r7,#0x00
;	adc.c:80: IAPAL 		= 0x0C;
	mov	_IAPAL,#0x0c
;	adc.c:81: IAPAH 		= 0x00;
;	1-genFromRTrack replaced	mov	_IAPAH,#0x00
	mov	_IAPAH,r7
;	adc.c:82: set_IAPGO;
	mov	c,_EA
	mov	_BIT_TMP,c
	clr	_EA
	mov	_TA,#0xaa
	mov	_TA,#0x55
	orl	_IAPTRG,#0x01
	mov	c,_BIT_TMP
	mov	_EA,c
;	adc.c:83: BGHigh 		= IAPFD;
	mov	r4,_IAPFD
	mov	r5,#0x00
;	adc.c:85: BGflash 	= (BGHigh << 4) + BGLow;
	mov	ar2,r4
	mov	a,r5
	swap	a
	anl	a,#0xf0
	xch	a,r2
	swap	a
	xch	a,r2
	xrl	a,r2
	xch	a,r2
	anl	a,#0xf0
	xch	a,r2
	xrl	a,r2
	mov	r3,a
	mov	a,r6
	add	a,r2
	mov	_BGflash,a
	mov	a,r7
	addc	a,r3
	mov	(_BGflash + 1),a
;	adc.c:86: BG_Voltage	= BGflash * 3/4;
	mov	__mulint_PARM_2,_BGflash
	mov	(__mulint_PARM_2 + 1),(_BGflash + 1)
	mov	dptr,#0x0003
	lcall	__mulint
	mov	r2,dpl
	mov	r3,dph
	mov	_BG_Voltage,r2
	mov	a,r3
	clr	c
	rrc	a
	xch	a,_BG_Voltage
	rrc	a
	xch	a,_BG_Voltage
	clr	c
	rrc	a
	xch	a,_BG_Voltage
	rrc	a
	xch	a,_BG_Voltage
	mov	(_BG_Voltage + 1),a
00104$:
;	adc.c:89: if( BGMark == 0x90 )
	mov	a,#0x90
	cjne	a,_BGMark,00106$
;	adc.c:91: IAPAL 		= 0x0E;
	mov	_IAPAL,#0x0e
;	adc.c:92: IAPAH 		= 0x00;
	mov	_IAPAH,#0x00
;	adc.c:93: set_IAPGO;
	mov	c,_EA
	mov	_BIT_TMP,c
	clr	_EA
	mov	_TA,#0xaa
	mov	_TA,#0x55
	orl	_IAPTRG,#0x01
	mov	c,_BIT_TMP
	mov	_EA,c
;	adc.c:94: BGHigh 		= IAPFD;
	mov	r4,_IAPFD
	mov	r5,#0x00
;	adc.c:96: IAPAL 		= 0x0F;
	mov	_IAPAL,#0x0f
;	adc.c:97: IAPAH 		= 0x00;
;	1-genFromRTrack replaced	mov	_IAPAH,#0x00
	mov	_IAPAH,r5
;	adc.c:98: set_IAPGO;
	mov	c,_EA
	mov	_BIT_TMP,c
	clr	_EA
	mov	_TA,#0xaa
	mov	_TA,#0x55
	orl	_IAPTRG,#0x01
	mov	c,_BIT_TMP
	mov	_EA,c
;	adc.c:99: BGLow 		= IAPFD;
	mov	r6,_IAPFD
;	adc.c:101: BGLow 		= BGLow & 0x0F;
	anl	ar6,#0x0f
	mov	r7,#0x00
;	adc.c:102: BGflash 	= (BGHigh << 4) + BGLow;
	mov	a,r5
	swap	a
	anl	a,#0xf0
	xch	a,r4
	swap	a
	xch	a,r4
	xrl	a,r4
	xch	a,r4
	anl	a,#0xf0
	xch	a,r4
	xrl	a,r4
	mov	r5,a
	mov	a,r6
	add	a,r4
	mov	_BGflash,a
	mov	a,r7
	addc	a,r5
	mov	(_BGflash + 1),a
;	adc.c:103: BG_Voltage	= BGflash * 3/4;
	mov	__mulint_PARM_2,_BGflash
	mov	(__mulint_PARM_2 + 1),(_BGflash + 1)
	mov	dptr,#0x0003
	lcall	__mulint
	mov	r6,dpl
	mov	r7,dph
	mov	_BG_Voltage,r6
	mov	a,r7
	clr	c
	rrc	a
	xch	a,_BG_Voltage
	rrc	a
	xch	a,_BG_Voltage
	clr	c
	rrc	a
	xch	a,_BG_Voltage
	rrc	a
	xch	a,_BG_Voltage
	mov	(_BG_Voltage + 1),a
00106$:
;	adc.c:106: clr_IAPEN;
	mov	c,_EA
	mov	_BIT_TMP,c
	clr	_EA
	mov	_TA,#0xaa
	mov	_TA,#0x55
	anl	_CHPCON,#0xfe
	mov	c,_BIT_TMP
	mov	_EA,c
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'ADCread'
;------------------------------------------------------------
;chan                      Allocated to registers r7 
;res                       Allocated to registers 
;------------------------------------------------------------
;	adc.c:111: unsigned int ADCread( unsigned char chan )
;	-----------------------------------------
;	 function ADCread
;	-----------------------------------------
_ADCread:
	mov	r7,dpl
;	adc.c:116: ADCCON0		= (ADCCON0 & 0xF0) | chan;
	mov	a,#0xf0
	anl	a,_ADCCON0
	orl	a,r7
	mov	_ADCCON0,a
;	adc.c:119: clr_ADCF;
	clr	_ADCF
;	adc.c:120: set_ADCS;
	setb	_ADCS
;	adc.c:123: while( ADCF == 0 );
00101$:
	jnb	_ADCF,00101$
;	adc.c:125: res = (ADCRH << 4) + (ADCRL & 0x0F);
	mov	r6,_ADCRH
	clr	a
	xch	a,r6
	swap	a
	xch	a,r6
	xrl	a,r6
	xch	a,r6
	anl	a,#0xf0
	xch	a,r6
	xrl	a,r6
	mov	r7,a
	mov	a,#0x0f
	anl	a,_ADCRL
	mov	r4,#0x00
	add	a,r6
	mov	dpl,a
	mov	a,r4
	addc	a,r7
	mov	dph,a
;	adc.c:126: return res;
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'ADCproc'
;------------------------------------------------------------
;	adc.c:131: void ADCproc( void )
;	-----------------------------------------
;	 function ADCproc
;	-----------------------------------------
_ADCproc:
;	adc.c:134: if( ADCstate > 5 ) ADCstate = 0;
	mov	a,_ADCstate
	add	a,#0xff - 0x05
	jnc	00102$
	mov	_ADCstate,#0x00
00102$:
;	adc.c:136: switch ( ADCstate )
	mov	a,_ADCstate
	add	a,#0xff - 0x05
	jnc	00129$
	ret
00129$:
	mov	a,_ADCstate
	mov	b,#0x03
	mul	ab
	mov	dptr,#00130$
	jmp	@a+dptr
00130$:
	ljmp	00103$
	ljmp	00104$
	ljmp	00107$
	ljmp	00108$
	ljmp	00109$
	ljmp	00112$
;	adc.c:138: case 0 : // Start
00103$:
;	adc.c:139: ADCsmp	 	= 0;
	clr	a
	mov	_ADCsmp,a
	mov	(_ADCsmp + 1),a
;	adc.c:140: ADCcc	 	= 0;
;	1-genFromRTrack replaced	mov	_ADCcc,#0x00
	mov	_ADCcc,a
;	adc.c:141: ADCstate 	= 1;
	mov	_ADCstate,#0x01
;	adc.c:142: break;
	ret
;	adc.c:144: case 1 : // Read 3 samples
00104$:
;	adc.c:147: CKDIV  	= 0x02;
	mov	_CKDIV,#0x02
;	adc.c:149: v1 	= ADCread( 0x08 );
	mov	dpl,#0x08
	lcall	_ADCread
	mov	_v1,dpl
	mov	(_v1 + 1),dph
;	adc.c:150: v2 	= ADCread( 0x08 );
	mov	dpl,#0x08
	lcall	_ADCread
	mov	_v2,dpl
	mov	(_v2 + 1),dph
;	adc.c:151: v3	= ADCread( 0x08 );
	mov	dpl,#0x08
	lcall	_ADCread
	mov	_v3,dpl
	mov	(_v3 + 1),dph
;	adc.c:154: CKDIV 	= 0x00;
	mov	_CKDIV,#0x00
;	adc.c:156: ADCsmp	= ADCsmp + median();
	lcall	_median
	mov	r6,dpl
	mov	r7,dph
	mov	a,r6
	add	a,_ADCsmp
	mov	_ADCsmp,a
	mov	a,r7
	addc	a,(_ADCsmp + 1)
	mov	(_ADCsmp + 1),a
;	adc.c:158: ADCcc++;
	inc	_ADCcc
;	adc.c:159: if ( ADCcc >= 16 )
	mov	a,#0x100 - 0x10
	add	a,_ADCcc
	jc	00131$
	ret
00131$:
;	adc.c:162: ADCstate  = 2;
	mov	_ADCstate,#0x02
;	adc.c:164: break;
	ret
;	adc.c:166: case 2 : // Filtering
00107$:
;	adc.c:168: ADCbg 		= ADCsmp / 16;
	mov	_ADCbg,_ADCsmp
	mov	a,(_ADCsmp + 1)
	swap	a
	xch	a,_ADCbg
	swap	a
	anl	a,#0x0f
	xrl	a,_ADCbg
	xch	a,_ADCbg
	anl	a,#0x0f
	xch	a,_ADCbg
	xrl	a,_ADCbg
	xch	a,_ADCbg
	mov	(_ADCbg + 1),a
;	adc.c:169: ADCvdd	 	= 0x1000L * BG_Voltage / ADCbg;
	mov	r4,_BG_Voltage
	mov	r5,(_BG_Voltage + 1)
	clr	a
	mov	r6,a
	mov	a,r5
	xch	a,r6
	swap	a
	anl	a,#0xf0
	xch	a,r6
	swap	a
	xch	a,r6
	xrl	a,r6
	xch	a,r6
	anl	a,#0xf0
	xch	a,r6
	xrl	a,r6
	mov	r7,a
	mov	a,r4
	swap	a
	anl	a,#0xf0
	mov	r5,a
	mov	a,r4
	swap	a
	anl	a,#0x0f
	orl	a,r6
	mov	r6,a
	mov	r4,#0x00
	mov	__divslong_PARM_2,_ADCbg
	mov	(__divslong_PARM_2 + 1),(_ADCbg + 1)
;	1-genFromRTrack replaced	mov	(__divslong_PARM_2 + 2),#0x00
	mov	(__divslong_PARM_2 + 2),r4
;	1-genFromRTrack replaced	mov	(__divslong_PARM_2 + 3),#0x00
	mov	(__divslong_PARM_2 + 3),r4
	mov	dpl,r4
	mov	dph,r5
	mov	b,r6
	mov	a,r7
	lcall	__divslong
	mov	r4,dpl
	mov	r5,dph
	mov	_ADCvdd,r4
	mov	(_ADCvdd + 1),r5
;	adc.c:172: ADCstate = 3;
	mov	_ADCstate,#0x03
;	adc.c:173: break;
	ret
;	adc.c:175: case 3 : // Start
00108$:
;	adc.c:177: ADCsmp	 	= 0;
	clr	a
	mov	_ADCsmp,a
	mov	(_ADCsmp + 1),a
;	adc.c:178: ADCcc	 	= 0;
;	1-genFromRTrack replaced	mov	_ADCcc,#0x00
	mov	_ADCcc,a
;	adc.c:179: ADCstate 	= 4;
	mov	_ADCstate,#0x04
;	adc.c:180: break;
	ret
;	adc.c:182: case 4 : // Read 3 samples
00109$:
;	adc.c:184: CKDIV  	= 0x02;
	mov	_CKDIV,#0x02
;	adc.c:186: v1 = ADCread( 0x06 );
	mov	dpl,#0x06
	lcall	_ADCread
	mov	_v1,dpl
	mov	(_v1 + 1),dph
;	adc.c:187: v2 = ADCread( 0x06 );
	mov	dpl,#0x06
	lcall	_ADCread
	mov	_v2,dpl
	mov	(_v2 + 1),dph
;	adc.c:188: v3 = ADCread( 0x06 );
	mov	dpl,#0x06
	lcall	_ADCread
	mov	_v3,dpl
	mov	(_v3 + 1),dph
;	adc.c:191: CKDIV 	= 0x00;
	mov	_CKDIV,#0x00
;	adc.c:193: ADCsmp   = ADCsmp + median();
	lcall	_median
	mov	r6,dpl
	mov	r7,dph
	mov	a,r6
	add	a,_ADCsmp
	mov	_ADCsmp,a
	mov	a,r7
	addc	a,(_ADCsmp + 1)
	mov	(_ADCsmp + 1),a
;	adc.c:195: ADCcc++;
	inc	_ADCcc
;	adc.c:196: if ( ADCcc >= 16 )
	mov	a,#0x100 - 0x10
	add	a,_ADCcc
	jc	00132$
	ret
00132$:
;	adc.c:199: ADCstate  = 5;
	mov	_ADCstate,#0x05
;	adc.c:201: break;
	ret
;	adc.c:203: case 5 : // Filtering
00112$:
;	adc.c:205: ADCch6 = ADCsmp / 16;
	mov	_ADCch6,_ADCsmp
	mov	a,(_ADCsmp + 1)
	swap	a
	xch	a,_ADCch6
	swap	a
	anl	a,#0x0f
	xrl	a,_ADCch6
	xch	a,_ADCch6
	anl	a,#0x0f
	xch	a,_ADCch6
	xrl	a,_ADCch6
	xch	a,_ADCch6
	mov	(_ADCch6 + 1),a
;	adc.c:208: ADCv6  = 324L * (ADCch6 + 6) / 1000 * ADCvdd / 0x1000; 
	mov	a,#0x06
	add	a,_ADCch6
	mov	r6,a
	clr	a
	addc	a,(_ADCch6 + 1)
	mov	r7,a
	mov	__mullong_PARM_2,r6
	mov	(__mullong_PARM_2 + 1),r7
	mov	(__mullong_PARM_2 + 2),#0x00
	mov	(__mullong_PARM_2 + 3),#0x00
	mov	dptr,#0x0144
	clr	a
	mov	b,a
	lcall	__mullong
	mov	r4,dpl
	mov	r5,dph
	mov	r6,b
	mov	r7,a
	mov	__divslong_PARM_2,#0xe8
	mov	(__divslong_PARM_2 + 1),#0x03
	clr	a
	mov	(__divslong_PARM_2 + 2),a
	mov	(__divslong_PARM_2 + 3),a
	mov	dpl,r4
	mov	dph,r5
	mov	b,r6
	mov	a,r7
	lcall	__divslong
	mov	__mullong_PARM_2,_ADCvdd
	mov	(__mullong_PARM_2 + 1),(_ADCvdd + 1)
	mov	(__mullong_PARM_2 + 2),#0x00
	mov	(__mullong_PARM_2 + 3),#0x00
	lcall	__mullong
	mov	r4,dpl
	mov	r5,dph
	mov	r6,b
	mov	r7,a
	clr	a
	mov	__divslong_PARM_2,a
	mov	(__divslong_PARM_2 + 1),#0x10
	mov	(__divslong_PARM_2 + 2),a
	mov	(__divslong_PARM_2 + 3),a
	mov	dpl,r4
	mov	dph,r5
	mov	b,r6
	mov	a,r7
	lcall	__divslong
	mov	r4,dpl
	mov	r5,dph
	mov	_ADCv6,r4
	mov	(_ADCv6 + 1),r5
;	adc.c:214: ADCstate = 0;
	mov	_ADCstate,#0x00
;	adc.c:216: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'ADCinit'
;------------------------------------------------------------
;	adc.c:221: void	ADCinit( void )
;	-----------------------------------------
;	 function ADCinit
;	-----------------------------------------
_ADCinit:
;	adc.c:224: ADCCON1		|= SET_BIT0;
	orl	_ADCCON1,#0x01
;	adc.c:225: ADCstate 	 = 0;
	mov	_ADCstate,#0x00
	ret
	.area CSEG    (CODE)
	.area CONST   (CODE)
	.area XINIT   (CODE)
	.area CABS    (ABS,CODE)
