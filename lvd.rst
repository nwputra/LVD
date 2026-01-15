                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ANSI-C Compiler
                                      3 ; Version 3.6.0 #9615 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module lvd
                                      6 	.optsdcc -mmcs51 --model-small
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _main
                                     12 	.globl _GPIOinit
                                     13 	.globl _TMR0init
                                     14 	.globl _Timer0_ISR
                                     15 	.globl _FLinit
                                     16 	.globl _FLwrite
                                     17 	.globl _KBDproc
                                     18 	.globl _KBDinit
                                     19 	.globl _DSPscan
                                     20 	.globl _DSPinit
                                     21 	.globl _ADCproc
                                     22 	.globl _BGread
                                     23 	.globl _ADCinit
                                     24 	.globl _MOSI
                                     25 	.globl _P00
                                     26 	.globl _MISO
                                     27 	.globl _P01
                                     28 	.globl _RXD_1
                                     29 	.globl _P02
                                     30 	.globl _P03
                                     31 	.globl _STADC
                                     32 	.globl _P04
                                     33 	.globl _P05
                                     34 	.globl _TXD
                                     35 	.globl _P06
                                     36 	.globl _RXD
                                     37 	.globl _P07
                                     38 	.globl _IT0
                                     39 	.globl _IE0
                                     40 	.globl _IT1
                                     41 	.globl _IE1
                                     42 	.globl _TR0
                                     43 	.globl _TF0
                                     44 	.globl _TR1
                                     45 	.globl _TF1
                                     46 	.globl _P10
                                     47 	.globl _P11
                                     48 	.globl _P12
                                     49 	.globl _SCL
                                     50 	.globl _P13
                                     51 	.globl _SDA
                                     52 	.globl _P14
                                     53 	.globl _P15
                                     54 	.globl _TXD_1
                                     55 	.globl _P16
                                     56 	.globl _P17
                                     57 	.globl _RI
                                     58 	.globl _TI
                                     59 	.globl _RB8
                                     60 	.globl _TB8
                                     61 	.globl _REN
                                     62 	.globl _SM2
                                     63 	.globl _SM1
                                     64 	.globl _FE
                                     65 	.globl _SM0
                                     66 	.globl _P20
                                     67 	.globl _EX0
                                     68 	.globl _ET0
                                     69 	.globl _EX1
                                     70 	.globl _ET1
                                     71 	.globl _ES
                                     72 	.globl _EBOD
                                     73 	.globl _EADC
                                     74 	.globl _EA
                                     75 	.globl _P30
                                     76 	.globl _PX0
                                     77 	.globl _PT0
                                     78 	.globl _PX1
                                     79 	.globl _PT1
                                     80 	.globl _PS
                                     81 	.globl _PBOD
                                     82 	.globl _PADC
                                     83 	.globl _I2CPX
                                     84 	.globl _AA
                                     85 	.globl _SI
                                     86 	.globl _STO
                                     87 	.globl _STA
                                     88 	.globl _I2CEN
                                     89 	.globl _CM_RL2
                                     90 	.globl _TR2
                                     91 	.globl _TF2
                                     92 	.globl _P
                                     93 	.globl _OV
                                     94 	.globl _RS0
                                     95 	.globl _RS1
                                     96 	.globl _F0
                                     97 	.globl _AC
                                     98 	.globl _CY
                                     99 	.globl _CLRPWM
                                    100 	.globl _PWMF
                                    101 	.globl _LOAD
                                    102 	.globl _PWMRUN
                                    103 	.globl _ADCHS0
                                    104 	.globl _ADCHS1
                                    105 	.globl _ADCHS2
                                    106 	.globl _ADCHS3
                                    107 	.globl _ETGSEL0
                                    108 	.globl _ETGSEL1
                                    109 	.globl _ADCS
                                    110 	.globl _ADCF
                                    111 	.globl _RI_1
                                    112 	.globl _TI_1
                                    113 	.globl _RB8_1
                                    114 	.globl _TB8_1
                                    115 	.globl _REN_1
                                    116 	.globl _SM2_1
                                    117 	.globl _SM1_1
                                    118 	.globl _FE_1
                                    119 	.globl _SM0_1
                                    120 	.globl _EIPH1
                                    121 	.globl _EIP1
                                    122 	.globl _PMD
                                    123 	.globl _PMEN
                                    124 	.globl _PDTCNT
                                    125 	.globl _PDTEN
                                    126 	.globl _SCON_1
                                    127 	.globl _EIPH
                                    128 	.globl _AINDIDS
                                    129 	.globl _SPDR
                                    130 	.globl _SPSR
                                    131 	.globl _SPCR2
                                    132 	.globl _SPCR
                                    133 	.globl _CAPCON4
                                    134 	.globl _CAPCON3
                                    135 	.globl _B
                                    136 	.globl _EIP
                                    137 	.globl _C2H
                                    138 	.globl _C2L
                                    139 	.globl _PIF
                                    140 	.globl _PIPEN
                                    141 	.globl _PINEN
                                    142 	.globl _PICON
                                    143 	.globl _ADCCON0
                                    144 	.globl _C1H
                                    145 	.globl _C1L
                                    146 	.globl _C0H
                                    147 	.globl _C0L
                                    148 	.globl _ADCDLY
                                    149 	.globl _ADCCON2
                                    150 	.globl _ADCCON1
                                    151 	.globl _ACC
                                    152 	.globl _PWMCON1
                                    153 	.globl _PIOCON0
                                    154 	.globl _PWM3L
                                    155 	.globl _PWM2L
                                    156 	.globl _PWM1L
                                    157 	.globl _PWM0L
                                    158 	.globl _PWMPL
                                    159 	.globl _PWMCON0
                                    160 	.globl _FBD
                                    161 	.globl _PNP
                                    162 	.globl _PWM3H
                                    163 	.globl _PWM2H
                                    164 	.globl _PWM1H
                                    165 	.globl _PWM0H
                                    166 	.globl _PWMPH
                                    167 	.globl _PSW
                                    168 	.globl _ADCMPH
                                    169 	.globl _ADCMPL
                                    170 	.globl _PWM5L
                                    171 	.globl _TH2
                                    172 	.globl _PWM4L
                                    173 	.globl _TL2
                                    174 	.globl _RCMP2H
                                    175 	.globl _RCMP2L
                                    176 	.globl _T2MOD
                                    177 	.globl _T2CON
                                    178 	.globl _TA
                                    179 	.globl _PIOCON1
                                    180 	.globl _RH3
                                    181 	.globl _PWM5H
                                    182 	.globl _RL3
                                    183 	.globl _PWM4H
                                    184 	.globl _T3CON
                                    185 	.globl _ADCRH
                                    186 	.globl _ADCRL
                                    187 	.globl _I2ADDR
                                    188 	.globl _I2CON
                                    189 	.globl _I2TOC
                                    190 	.globl _I2CLK
                                    191 	.globl _I2STAT
                                    192 	.globl _I2DAT
                                    193 	.globl _SADDR_1
                                    194 	.globl _SADEN_1
                                    195 	.globl _SADEN
                                    196 	.globl _IP
                                    197 	.globl _PWMINTC
                                    198 	.globl _IPH
                                    199 	.globl _P2S
                                    200 	.globl _P1SR
                                    201 	.globl _P1M2
                                    202 	.globl _P1S
                                    203 	.globl _P1M1
                                    204 	.globl _P0SR
                                    205 	.globl _P0M2
                                    206 	.globl _P0S
                                    207 	.globl _P0M1
                                    208 	.globl _P3
                                    209 	.globl _IAPCN
                                    210 	.globl _IAPFD
                                    211 	.globl _P3SR
                                    212 	.globl _P3M2
                                    213 	.globl _P3S
                                    214 	.globl _P3M1
                                    215 	.globl _BODCON1
                                    216 	.globl _WDCON
                                    217 	.globl _SADDR
                                    218 	.globl _IE
                                    219 	.globl _IAPAH
                                    220 	.globl _IAPAL
                                    221 	.globl _IAPUEN
                                    222 	.globl _IAPTRG
                                    223 	.globl _BODCON0
                                    224 	.globl _AUXR1
                                    225 	.globl _P2
                                    226 	.globl _CHPCON
                                    227 	.globl _EIE1
                                    228 	.globl _EIE
                                    229 	.globl _SBUF_1
                                    230 	.globl _SBUF
                                    231 	.globl _SCON
                                    232 	.globl _CKEN
                                    233 	.globl _CKSWT
                                    234 	.globl _CKDIV
                                    235 	.globl _CAPCON2
                                    236 	.globl _CAPCON1
                                    237 	.globl _CAPCON0
                                    238 	.globl _SFRS
                                    239 	.globl _P1
                                    240 	.globl _WKCON
                                    241 	.globl _CKCON
                                    242 	.globl _TH1
                                    243 	.globl _TH0
                                    244 	.globl _TL1
                                    245 	.globl _TL0
                                    246 	.globl _TMOD
                                    247 	.globl _TCON
                                    248 	.globl _PCON
                                    249 	.globl _RWK
                                    250 	.globl _RCTRIM1
                                    251 	.globl _RCTRIM0
                                    252 	.globl _DPH
                                    253 	.globl _DPL
                                    254 	.globl _SP
                                    255 	.globl _P0
                                    256 	.globl _BIT_TMP
                                    257 	.globl _u8TL0_Tmp
                                    258 	.globl _u8TH0_Tmp
                                    259 	.globl _flag
                                    260 	.globl _mscnt
                                    261 	.globl _OSstate
                                    262 	.globl _PARval
                                    263 	.globl _PARtmr
                                    264 	.globl _PARidx
                                    265 ;--------------------------------------------------------
                                    266 ; special function registers
                                    267 ;--------------------------------------------------------
                                    268 	.area RSEG    (ABS,DATA)
      000000                        269 	.org 0x0000
                           000080   270 _P0	=	0x0080
                           000081   271 _SP	=	0x0081
                           000082   272 _DPL	=	0x0082
                           000083   273 _DPH	=	0x0083
                           000084   274 _RCTRIM0	=	0x0084
                           000085   275 _RCTRIM1	=	0x0085
                           000086   276 _RWK	=	0x0086
                           000087   277 _PCON	=	0x0087
                           000088   278 _TCON	=	0x0088
                           000089   279 _TMOD	=	0x0089
                           00008A   280 _TL0	=	0x008a
                           00008B   281 _TL1	=	0x008b
                           00008C   282 _TH0	=	0x008c
                           00008D   283 _TH1	=	0x008d
                           00008E   284 _CKCON	=	0x008e
                           00008F   285 _WKCON	=	0x008f
                           000090   286 _P1	=	0x0090
                           000091   287 _SFRS	=	0x0091
                           000092   288 _CAPCON0	=	0x0092
                           000093   289 _CAPCON1	=	0x0093
                           000094   290 _CAPCON2	=	0x0094
                           000095   291 _CKDIV	=	0x0095
                           000096   292 _CKSWT	=	0x0096
                           000097   293 _CKEN	=	0x0097
                           000098   294 _SCON	=	0x0098
                           000099   295 _SBUF	=	0x0099
                           00009A   296 _SBUF_1	=	0x009a
                           00009B   297 _EIE	=	0x009b
                           00009C   298 _EIE1	=	0x009c
                           00009F   299 _CHPCON	=	0x009f
                           0000A0   300 _P2	=	0x00a0
                           0000A2   301 _AUXR1	=	0x00a2
                           0000A3   302 _BODCON0	=	0x00a3
                           0000A4   303 _IAPTRG	=	0x00a4
                           0000A5   304 _IAPUEN	=	0x00a5
                           0000A6   305 _IAPAL	=	0x00a6
                           0000A7   306 _IAPAH	=	0x00a7
                           0000A8   307 _IE	=	0x00a8
                           0000A9   308 _SADDR	=	0x00a9
                           0000AA   309 _WDCON	=	0x00aa
                           0000AB   310 _BODCON1	=	0x00ab
                           0000AC   311 _P3M1	=	0x00ac
                           0000AC   312 _P3S	=	0x00ac
                           0000AD   313 _P3M2	=	0x00ad
                           0000AD   314 _P3SR	=	0x00ad
                           0000AE   315 _IAPFD	=	0x00ae
                           0000AF   316 _IAPCN	=	0x00af
                           0000B0   317 _P3	=	0x00b0
                           0000B1   318 _P0M1	=	0x00b1
                           0000B1   319 _P0S	=	0x00b1
                           0000B2   320 _P0M2	=	0x00b2
                           0000B2   321 _P0SR	=	0x00b2
                           0000B3   322 _P1M1	=	0x00b3
                           0000B3   323 _P1S	=	0x00b3
                           0000B4   324 _P1M2	=	0x00b4
                           0000B4   325 _P1SR	=	0x00b4
                           0000B5   326 _P2S	=	0x00b5
                           0000B7   327 _IPH	=	0x00b7
                           0000B7   328 _PWMINTC	=	0x00b7
                           0000B8   329 _IP	=	0x00b8
                           0000B9   330 _SADEN	=	0x00b9
                           0000BA   331 _SADEN_1	=	0x00ba
                           0000BB   332 _SADDR_1	=	0x00bb
                           0000BC   333 _I2DAT	=	0x00bc
                           0000BD   334 _I2STAT	=	0x00bd
                           0000BE   335 _I2CLK	=	0x00be
                           0000BF   336 _I2TOC	=	0x00bf
                           0000C0   337 _I2CON	=	0x00c0
                           0000C1   338 _I2ADDR	=	0x00c1
                           0000C2   339 _ADCRL	=	0x00c2
                           0000C3   340 _ADCRH	=	0x00c3
                           0000C4   341 _T3CON	=	0x00c4
                           0000C4   342 _PWM4H	=	0x00c4
                           0000C5   343 _RL3	=	0x00c5
                           0000C5   344 _PWM5H	=	0x00c5
                           0000C6   345 _RH3	=	0x00c6
                           0000C6   346 _PIOCON1	=	0x00c6
                           0000C7   347 _TA	=	0x00c7
                           0000C8   348 _T2CON	=	0x00c8
                           0000C9   349 _T2MOD	=	0x00c9
                           0000CA   350 _RCMP2L	=	0x00ca
                           0000CB   351 _RCMP2H	=	0x00cb
                           0000CC   352 _TL2	=	0x00cc
                           0000CC   353 _PWM4L	=	0x00cc
                           0000CD   354 _TH2	=	0x00cd
                           0000CD   355 _PWM5L	=	0x00cd
                           0000CE   356 _ADCMPL	=	0x00ce
                           0000CF   357 _ADCMPH	=	0x00cf
                           0000D0   358 _PSW	=	0x00d0
                           0000D1   359 _PWMPH	=	0x00d1
                           0000D2   360 _PWM0H	=	0x00d2
                           0000D3   361 _PWM1H	=	0x00d3
                           0000D4   362 _PWM2H	=	0x00d4
                           0000D5   363 _PWM3H	=	0x00d5
                           0000D6   364 _PNP	=	0x00d6
                           0000D7   365 _FBD	=	0x00d7
                           0000D8   366 _PWMCON0	=	0x00d8
                           0000D9   367 _PWMPL	=	0x00d9
                           0000DA   368 _PWM0L	=	0x00da
                           0000DB   369 _PWM1L	=	0x00db
                           0000DC   370 _PWM2L	=	0x00dc
                           0000DD   371 _PWM3L	=	0x00dd
                           0000DE   372 _PIOCON0	=	0x00de
                           0000DF   373 _PWMCON1	=	0x00df
                           0000E0   374 _ACC	=	0x00e0
                           0000E1   375 _ADCCON1	=	0x00e1
                           0000E2   376 _ADCCON2	=	0x00e2
                           0000E3   377 _ADCDLY	=	0x00e3
                           0000E4   378 _C0L	=	0x00e4
                           0000E5   379 _C0H	=	0x00e5
                           0000E6   380 _C1L	=	0x00e6
                           0000E7   381 _C1H	=	0x00e7
                           0000E8   382 _ADCCON0	=	0x00e8
                           0000E9   383 _PICON	=	0x00e9
                           0000EA   384 _PINEN	=	0x00ea
                           0000EB   385 _PIPEN	=	0x00eb
                           0000EC   386 _PIF	=	0x00ec
                           0000ED   387 _C2L	=	0x00ed
                           0000EE   388 _C2H	=	0x00ee
                           0000EF   389 _EIP	=	0x00ef
                           0000F0   390 _B	=	0x00f0
                           0000F1   391 _CAPCON3	=	0x00f1
                           0000F2   392 _CAPCON4	=	0x00f2
                           0000F3   393 _SPCR	=	0x00f3
                           0000F3   394 _SPCR2	=	0x00f3
                           0000F4   395 _SPSR	=	0x00f4
                           0000F5   396 _SPDR	=	0x00f5
                           0000F6   397 _AINDIDS	=	0x00f6
                           0000F7   398 _EIPH	=	0x00f7
                           0000F8   399 _SCON_1	=	0x00f8
                           0000F9   400 _PDTEN	=	0x00f9
                           0000FA   401 _PDTCNT	=	0x00fa
                           0000FB   402 _PMEN	=	0x00fb
                           0000FC   403 _PMD	=	0x00fc
                           0000FE   404 _EIP1	=	0x00fe
                           0000FF   405 _EIPH1	=	0x00ff
                                    406 ;--------------------------------------------------------
                                    407 ; special function bits
                                    408 ;--------------------------------------------------------
                                    409 	.area RSEG    (ABS,DATA)
      000000                        410 	.org 0x0000
                           0000FF   411 _SM0_1	=	0x00ff
                           0000FF   412 _FE_1	=	0x00ff
                           0000FE   413 _SM1_1	=	0x00fe
                           0000FD   414 _SM2_1	=	0x00fd
                           0000FC   415 _REN_1	=	0x00fc
                           0000FB   416 _TB8_1	=	0x00fb
                           0000FA   417 _RB8_1	=	0x00fa
                           0000F9   418 _TI_1	=	0x00f9
                           0000F8   419 _RI_1	=	0x00f8
                           0000EF   420 _ADCF	=	0x00ef
                           0000EE   421 _ADCS	=	0x00ee
                           0000ED   422 _ETGSEL1	=	0x00ed
                           0000EC   423 _ETGSEL0	=	0x00ec
                           0000EB   424 _ADCHS3	=	0x00eb
                           0000EA   425 _ADCHS2	=	0x00ea
                           0000E9   426 _ADCHS1	=	0x00e9
                           0000E8   427 _ADCHS0	=	0x00e8
                           0000DF   428 _PWMRUN	=	0x00df
                           0000DE   429 _LOAD	=	0x00de
                           0000DD   430 _PWMF	=	0x00dd
                           0000DC   431 _CLRPWM	=	0x00dc
                           0000D7   432 _CY	=	0x00d7
                           0000D6   433 _AC	=	0x00d6
                           0000D5   434 _F0	=	0x00d5
                           0000D4   435 _RS1	=	0x00d4
                           0000D3   436 _RS0	=	0x00d3
                           0000D2   437 _OV	=	0x00d2
                           0000D0   438 _P	=	0x00d0
                           0000CF   439 _TF2	=	0x00cf
                           0000CA   440 _TR2	=	0x00ca
                           0000C8   441 _CM_RL2	=	0x00c8
                           0000C6   442 _I2CEN	=	0x00c6
                           0000C5   443 _STA	=	0x00c5
                           0000C4   444 _STO	=	0x00c4
                           0000C3   445 _SI	=	0x00c3
                           0000C2   446 _AA	=	0x00c2
                           0000C0   447 _I2CPX	=	0x00c0
                           0000BE   448 _PADC	=	0x00be
                           0000BD   449 _PBOD	=	0x00bd
                           0000BC   450 _PS	=	0x00bc
                           0000BB   451 _PT1	=	0x00bb
                           0000BA   452 _PX1	=	0x00ba
                           0000B9   453 _PT0	=	0x00b9
                           0000B8   454 _PX0	=	0x00b8
                           0000B0   455 _P30	=	0x00b0
                           0000AF   456 _EA	=	0x00af
                           0000AE   457 _EADC	=	0x00ae
                           0000AD   458 _EBOD	=	0x00ad
                           0000AC   459 _ES	=	0x00ac
                           0000AB   460 _ET1	=	0x00ab
                           0000AA   461 _EX1	=	0x00aa
                           0000A9   462 _ET0	=	0x00a9
                           0000A8   463 _EX0	=	0x00a8
                           0000A0   464 _P20	=	0x00a0
                           00009F   465 _SM0	=	0x009f
                           00009F   466 _FE	=	0x009f
                           00009E   467 _SM1	=	0x009e
                           00009D   468 _SM2	=	0x009d
                           00009C   469 _REN	=	0x009c
                           00009B   470 _TB8	=	0x009b
                           00009A   471 _RB8	=	0x009a
                           000099   472 _TI	=	0x0099
                           000098   473 _RI	=	0x0098
                           000097   474 _P17	=	0x0097
                           000096   475 _P16	=	0x0096
                           000096   476 _TXD_1	=	0x0096
                           000095   477 _P15	=	0x0095
                           000094   478 _P14	=	0x0094
                           000094   479 _SDA	=	0x0094
                           000093   480 _P13	=	0x0093
                           000093   481 _SCL	=	0x0093
                           000092   482 _P12	=	0x0092
                           000091   483 _P11	=	0x0091
                           000090   484 _P10	=	0x0090
                           00008F   485 _TF1	=	0x008f
                           00008E   486 _TR1	=	0x008e
                           00008D   487 _TF0	=	0x008d
                           00008C   488 _TR0	=	0x008c
                           00008B   489 _IE1	=	0x008b
                           00008A   490 _IT1	=	0x008a
                           000089   491 _IE0	=	0x0089
                           000088   492 _IT0	=	0x0088
                           000087   493 _P07	=	0x0087
                           000087   494 _RXD	=	0x0087
                           000086   495 _P06	=	0x0086
                           000086   496 _TXD	=	0x0086
                           000085   497 _P05	=	0x0085
                           000084   498 _P04	=	0x0084
                           000084   499 _STADC	=	0x0084
                           000083   500 _P03	=	0x0083
                           000082   501 _P02	=	0x0082
                           000082   502 _RXD_1	=	0x0082
                           000081   503 _P01	=	0x0081
                           000081   504 _MISO	=	0x0081
                           000080   505 _P00	=	0x0080
                           000080   506 _MOSI	=	0x0080
                                    507 ;--------------------------------------------------------
                                    508 ; overlayable register banks
                                    509 ;--------------------------------------------------------
                                    510 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        511 	.ds 8
                                    512 	.area REG_BANK_1	(REL,OVR,DATA)
      000008                        513 	.ds 8
                                    514 ;--------------------------------------------------------
                                    515 ; internal ram data
                                    516 ;--------------------------------------------------------
                                    517 	.area DSEG    (DATA)
      000021                        518 _PARidx::
      000021                        519 	.ds 1
      000022                        520 _PARtmr::
      000022                        521 	.ds 1
      000023                        522 _PARval::
      000023                        523 	.ds 6
      000029                        524 _OSstate::
      000029                        525 	.ds 2
      00002B                        526 _mscnt::
      00002B                        527 	.ds 2
      00002D                        528 _flag::
      00002D                        529 	.ds 1
      00002E                        530 _u8TH0_Tmp::
      00002E                        531 	.ds 2
      000030                        532 _u8TL0_Tmp::
      000030                        533 	.ds 2
                                    534 ;--------------------------------------------------------
                                    535 ; overlayable items in internal ram 
                                    536 ;--------------------------------------------------------
                                    537 ;--------------------------------------------------------
                                    538 ; Stack segment in internal ram 
                                    539 ;--------------------------------------------------------
                                    540 	.area	SSEG
      00004B                        541 __start__stack:
      00004B                        542 	.ds	1
                                    543 
                                    544 ;--------------------------------------------------------
                                    545 ; indirectly addressable internal ram data
                                    546 ;--------------------------------------------------------
                                    547 	.area ISEG    (DATA)
                                    548 ;--------------------------------------------------------
                                    549 ; absolute internal ram data
                                    550 ;--------------------------------------------------------
                                    551 	.area IABS    (ABS,DATA)
                                    552 	.area IABS    (ABS,DATA)
                                    553 ;--------------------------------------------------------
                                    554 ; bit data
                                    555 ;--------------------------------------------------------
                                    556 	.area BSEG    (BIT)
      000000                        557 _BIT_TMP::
      000000                        558 	.ds 1
                                    559 ;--------------------------------------------------------
                                    560 ; paged external ram data
                                    561 ;--------------------------------------------------------
                                    562 	.area PSEG    (PAG,XDATA)
                                    563 ;--------------------------------------------------------
                                    564 ; external ram data
                                    565 ;--------------------------------------------------------
                                    566 	.area XSEG    (XDATA)
                                    567 ;--------------------------------------------------------
                                    568 ; absolute external ram data
                                    569 ;--------------------------------------------------------
                                    570 	.area XABS    (ABS,XDATA)
                                    571 ;--------------------------------------------------------
                                    572 ; external initialized ram data
                                    573 ;--------------------------------------------------------
                                    574 	.area XISEG   (XDATA)
                                    575 	.area HOME    (CODE)
                                    576 	.area GSINIT0 (CODE)
                                    577 	.area GSINIT1 (CODE)
                                    578 	.area GSINIT2 (CODE)
                                    579 	.area GSINIT3 (CODE)
                                    580 	.area GSINIT4 (CODE)
                                    581 	.area GSINIT5 (CODE)
                                    582 	.area GSINIT  (CODE)
                                    583 	.area GSFINAL (CODE)
                                    584 	.area CSEG    (CODE)
                                    585 ;--------------------------------------------------------
                                    586 ; interrupt vector 
                                    587 ;--------------------------------------------------------
                                    588 	.area HOME    (CODE)
      000000                        589 __interrupt_vect:
      000000 02 00 11         [24]  590 	ljmp	__sdcc_gsinit_startup
      000003 32               [24]  591 	reti
      000004                        592 	.ds	7
      00000B 02 00 79         [24]  593 	ljmp	_Timer0_ISR
                                    594 ;--------------------------------------------------------
                                    595 ; global & static initialisations
                                    596 ;--------------------------------------------------------
                                    597 	.area HOME    (CODE)
                                    598 	.area GSINIT  (CODE)
                                    599 	.area GSFINAL (CODE)
                                    600 	.area GSINIT  (CODE)
                                    601 	.globl __sdcc_gsinit_startup
                                    602 	.globl __sdcc_program_startup
                                    603 	.globl __start__stack
                                    604 	.globl __mcs51_genXINIT
                                    605 	.globl __mcs51_genXRAMCLEAR
                                    606 	.globl __mcs51_genRAMCLEAR
                                    607 ;	lvd.c:15: unsigned int	PARval[MAXPAR] = { 120, 20 };
      00006A 75 23 78         [24]  608 	mov	(_PARval + 0),#0x78
      00006D 75 24 00         [24]  609 	mov	(_PARval + 1),#0x00
      000070 75 25 14         [24]  610 	mov	((_PARval + 0x0002) + 0),#0x14
      000073 75 26 00         [24]  611 	mov	((_PARval + 0x0002) + 1),#0x00
                                    612 	.area GSFINAL (CODE)
      000076 02 00 0E         [24]  613 	ljmp	__sdcc_program_startup
                                    614 ;--------------------------------------------------------
                                    615 ; Home
                                    616 ;--------------------------------------------------------
                                    617 	.area HOME    (CODE)
                                    618 	.area HOME    (CODE)
      00000E                        619 __sdcc_program_startup:
      00000E 02 01 24         [24]  620 	ljmp	_main
                                    621 ;	return from main will return to caller
                                    622 ;--------------------------------------------------------
                                    623 ; code
                                    624 ;--------------------------------------------------------
                                    625 	.area CSEG    (CODE)
                                    626 ;------------------------------------------------------------
                                    627 ;Allocation info for local variables in function 'Timer0_ISR'
                                    628 ;------------------------------------------------------------
                                    629 ;	lvd.c:29: void Timer0_ISR( void ) __interrupt ( 1 ) __using ( 1 ) 
                                    630 ;	-----------------------------------------
                                    631 ;	 function Timer0_ISR
                                    632 ;	-----------------------------------------
      000079                        633 _Timer0_ISR:
                           00000F   634 	ar7 = 0x0f
                           00000E   635 	ar6 = 0x0e
                           00000D   636 	ar5 = 0x0d
                           00000C   637 	ar4 = 0x0c
                           00000B   638 	ar3 = 0x0b
                           00000A   639 	ar2 = 0x0a
                           000009   640 	ar1 = 0x09
                           000008   641 	ar0 = 0x08
      000079 C0 E0            [24]  642 	push	acc
      00007B C0 D0            [24]  643 	push	psw
      00007D 75 D0 08         [24]  644 	mov	psw,#0x08
                                    645 ;	lvd.c:35: TH0 = u8TH0_Tmp;
      000080 85 2E 8C         [24]  646 	mov	_TH0,_u8TH0_Tmp
                                    647 ;	lvd.c:36: TL0 = u8TL0_Tmp;	
      000083 85 30 8A         [24]  648 	mov	_TL0,_u8TL0_Tmp
                                    649 ;	lvd.c:38: mscnt++;
      000086 74 01            [12]  650 	mov	a,#0x01
      000088 25 2B            [12]  651 	add	a,_mscnt
      00008A F5 2B            [12]  652 	mov	_mscnt,a
      00008C E4               [12]  653 	clr	a
      00008D 35 2C            [12]  654 	addc	a,(_mscnt + 1)
      00008F F5 2C            [12]  655 	mov	(_mscnt + 1),a
                                    656 ;	lvd.c:41: if( mscnt == 500 )
      000091 74 F4            [12]  657 	mov	a,#0xf4
      000093 B5 2B 13         [24]  658 	cjne	a,_mscnt,00106$
      000096 74 01            [12]  659 	mov	a,#0x01
      000098 B5 2C 0E         [24]  660 	cjne	a,(_mscnt + 1),00106$
                                    661 ;	lvd.c:44: flag.DSena = 0;
      00009B 78 2D            [12]  662 	mov	r0,#_flag
      00009D E6               [12]  663 	mov	a,@r0
      00009E 54 FD            [12]  664 	anl	a,#0xfd
      0000A0 F6               [12]  665 	mov	@r0,a
                                    666 ;	lvd.c:45: flag.DSdot = 0;
      0000A1 78 2D            [12]  667 	mov	r0,#_flag
      0000A3 E6               [12]  668 	mov	a,@r0
      0000A4 54 FB            [12]  669 	anl	a,#0xfb
      0000A6 F6               [12]  670 	mov	@r0,a
      0000A7 80 28            [24]  671 	sjmp	00107$
      0000A9                        672 00106$:
                                    673 ;	lvd.c:47: else if( mscnt > 1000 )
      0000A9 C3               [12]  674 	clr	c
      0000AA 74 E8            [12]  675 	mov	a,#0xe8
      0000AC 95 2B            [12]  676 	subb	a,_mscnt
      0000AE 74 03            [12]  677 	mov	a,#0x03
      0000B0 95 2C            [12]  678 	subb	a,(_mscnt + 1)
      0000B2 50 1D            [24]  679 	jnc	00107$
                                    680 ;	lvd.c:49: mscnt = 0;
      0000B4 E4               [12]  681 	clr	a
      0000B5 F5 2B            [12]  682 	mov	_mscnt,a
      0000B7 F5 2C            [12]  683 	mov	(_mscnt + 1),a
                                    684 ;	lvd.c:50: flag.DSupd = 1;
      0000B9 78 2D            [12]  685 	mov	r0,#_flag
      0000BB E6               [12]  686 	mov	a,@r0
      0000BC 44 01            [12]  687 	orl	a,#0x01
      0000BE F6               [12]  688 	mov	@r0,a
                                    689 ;	lvd.c:53: flag.DSena = 1;
      0000BF 78 2D            [12]  690 	mov	r0,#_flag
      0000C1 E6               [12]  691 	mov	a,@r0
      0000C2 44 02            [12]  692 	orl	a,#0x02
      0000C4 F6               [12]  693 	mov	@r0,a
                                    694 ;	lvd.c:54: flag.DSdot = 1;
      0000C5 78 2D            [12]  695 	mov	r0,#_flag
      0000C7 E6               [12]  696 	mov	a,@r0
      0000C8 44 04            [12]  697 	orl	a,#0x04
      0000CA F6               [12]  698 	mov	@r0,a
                                    699 ;	lvd.c:57: if( PARtmr )
      0000CB E5 22            [12]  700 	mov	a,_PARtmr
      0000CD 60 02            [24]  701 	jz	00107$
                                    702 ;	lvd.c:59: PARtmr--;
      0000CF 15 22            [12]  703 	dec	_PARtmr
      0000D1                        704 00107$:
                                    705 ;	lvd.c:64: flag.OSrun = 1;
      0000D1 78 2D            [12]  706 	mov	r0,#_flag
      0000D3 E6               [12]  707 	mov	a,@r0
      0000D4 44 08            [12]  708 	orl	a,#0x08
      0000D6 F6               [12]  709 	mov	@r0,a
      0000D7 D0 D0            [24]  710 	pop	psw
      0000D9 D0 E0            [24]  711 	pop	acc
      0000DB 32               [24]  712 	reti
                                    713 ;	eliminated unneeded push/pop dpl
                                    714 ;	eliminated unneeded push/pop dph
                                    715 ;	eliminated unneeded push/pop b
                                    716 ;------------------------------------------------------------
                                    717 ;Allocation info for local variables in function 'TMR0init'
                                    718 ;------------------------------------------------------------
                                    719 ;	lvd.c:70: void	TMR0init( void )
                                    720 ;	-----------------------------------------
                                    721 ;	 function TMR0init
                                    722 ;	-----------------------------------------
      0000DC                        723 _TMR0init:
                           000007   724 	ar7 = 0x07
                           000006   725 	ar6 = 0x06
                           000005   726 	ar5 = 0x05
                           000004   727 	ar4 = 0x04
                           000003   728 	ar3 = 0x03
                           000002   729 	ar2 = 0x02
                           000001   730 	ar1 = 0x01
                           000000   731 	ar0 = 0x00
                                    732 ;	lvd.c:75: u8TH0_Tmp = (65536-TH0_INIT) / 256;
      0000DC 75 2E C1         [24]  733 	mov	_u8TH0_Tmp,#0xc1
      0000DF 75 2F 00         [24]  734 	mov	(_u8TH0_Tmp + 1),#0x00
                                    735 ;	lvd.c:76: u8TL0_Tmp = (65536-TL0_INIT) % 256;     
      0000E2 75 30 80         [24]  736 	mov	_u8TL0_Tmp,#0x80
                                    737 ;	lvd.c:78: mscnt		= 0;
      0000E5 E4               [12]  738 	clr	a
      0000E6 F5 31            [12]  739 	mov	(_u8TL0_Tmp + 1),a
      0000E8 F5 2B            [12]  740 	mov	_mscnt,a
      0000EA F5 2C            [12]  741 	mov	(_mscnt + 1),a
                                    742 ;	lvd.c:79: flag.OSrun	= 0;
      0000EC 78 2D            [12]  743 	mov	r0,#_flag
      0000EE E6               [12]  744 	mov	a,@r0
      0000EF 54 F7            [12]  745 	anl	a,#0xf7
      0000F1 F6               [12]  746 	mov	@r0,a
                                    747 ;	lvd.c:81: CKCON   = CKCON | 0x08;                         // Timer 0 clock is 16MHz, not divided by 12
      0000F2 43 8E 08         [24]  748 	orl	_CKCON,#0x08
                                    749 ;	lvd.c:82: TMOD    = 0x01;                                 // Timer 0 mode 1
      0000F5 75 89 01         [24]  750 	mov	_TMOD,#0x01
                                    751 ;	lvd.c:83: IE      = 0x82;                                 // enable Timer0 interrupt
      0000F8 75 A8 82         [24]  752 	mov	_IE,#0x82
                                    753 ;	lvd.c:86: TCON    = 0x10;                                 // Timer0 run
      0000FB 75 88 10         [24]  754 	mov	_TCON,#0x10
      0000FE 22               [24]  755 	ret
                                    756 ;------------------------------------------------------------
                                    757 ;Allocation info for local variables in function 'GPIOinit'
                                    758 ;------------------------------------------------------------
                                    759 ;	lvd.c:92: void	GPIOinit( void )
                                    760 ;	-----------------------------------------
                                    761 ;	 function GPIOinit
                                    762 ;	-----------------------------------------
      0000FF                        763 _GPIOinit:
                                    764 ;	lvd.c:115: P0M1	 = 0x08;
      0000FF 75 B1 08         [24]  765 	mov	_P0M1,#0x08
                                    766 ;	lvd.c:116: P0M2	 = 0xF7;
      000102 75 B2 F7         [24]  767 	mov	_P0M2,#0xf7
                                    768 ;	lvd.c:121: P1M1	 = 0x00;
      000105 75 B3 00         [24]  769 	mov	_P1M1,#0x00
                                    770 ;	lvd.c:122: P1M2	 = 0xE7;
      000108 75 B4 E7         [24]  771 	mov	_P1M2,#0xe7
                                    772 ;	lvd.c:127: P3M1	 = 0x00;
      00010B 75 AC 00         [24]  773 	mov	_P3M1,#0x00
                                    774 ;	lvd.c:128: P3M2	 = 0x01;
      00010E 75 AD 01         [24]  775 	mov	_P3M2,#0x01
                                    776 ;	lvd.c:131: P0	|= 0xE0;
      000111 43 80 E0         [24]  777 	orl	_P0,#0xe0
                                    778 ;	lvd.c:135: P0	&= 0xF8;
      000114 53 80 F8         [24]  779 	anl	_P0,#0xf8
                                    780 ;	lvd.c:136: P1	&= 0x58;
      000117 53 90 58         [24]  781 	anl	_P1,#0x58
                                    782 ;	lvd.c:137: P3	&= 0xFE;
      00011A 53 B0 FE         [24]  783 	anl	_P3,#0xfe
                                    784 ;	lvd.c:140: P1	|= 0x18;
      00011D 43 90 18         [24]  785 	orl	_P1,#0x18
                                    786 ;	lvd.c:143: AINDIDS          = 0x40;
      000120 75 F6 40         [24]  787 	mov	_AINDIDS,#0x40
      000123 22               [24]  788 	ret
                                    789 ;------------------------------------------------------------
                                    790 ;Allocation info for local variables in function 'main'
                                    791 ;------------------------------------------------------------
                                    792 ;sel                       Allocated to registers r4 
                                    793 ;ptr                       Allocated to registers 
                                    794 ;------------------------------------------------------------
                                    795 ;	lvd.c:150: int main( void ) 
                                    796 ;	-----------------------------------------
                                    797 ;	 function main
                                    798 ;	-----------------------------------------
      000124                        799 _main:
                                    800 ;	lvd.c:154: flag.DSupd	= 0;
      000124 78 2D            [12]  801 	mov	r0,#_flag
      000126 E6               [12]  802 	mov	a,@r0
      000127 54 FE            [12]  803 	anl	a,#0xfe
      000129 F6               [12]  804 	mov	@r0,a
                                    805 ;	lvd.c:155: flag.DSena	= 0;
      00012A 78 2D            [12]  806 	mov	r0,#_flag
      00012C E6               [12]  807 	mov	a,@r0
      00012D 54 FD            [12]  808 	anl	a,#0xfd
      00012F F6               [12]  809 	mov	@r0,a
                                    810 ;	lvd.c:156: flag.DSdot	= 0;
      000130 78 2D            [12]  811 	mov	r0,#_flag
      000132 E6               [12]  812 	mov	a,@r0
      000133 54 FB            [12]  813 	anl	a,#0xfb
      000135 F6               [12]  814 	mov	@r0,a
                                    815 ;	lvd.c:159: GPIOinit();
      000136 12 00 FF         [24]  816 	lcall	_GPIOinit
                                    817 ;	lvd.c:160: ADCinit();
      000139 12 06 80         [24]  818 	lcall	_ADCinit
                                    819 ;	lvd.c:161: BGread();
      00013C 12 03 0C         [24]  820 	lcall	_BGread
                                    821 ;	lvd.c:162: KBDinit();
      00013F 12 07 D5         [24]  822 	lcall	_KBDinit
                                    823 ;	lvd.c:163: DSPinit();
      000142 12 09 48         [24]  824 	lcall	_DSPinit
                                    825 ;	lvd.c:164: TMR0init();
      000145 12 00 DC         [24]  826 	lcall	_TMR0init
                                    827 ;	lvd.c:165: FLinit();
      000148 12 09 BA         [24]  828 	lcall	_FLinit
                                    829 ;	lvd.c:168: EA 	= 1;
      00014B D2 AF            [12]  830 	setb	_EA
                                    831 ;	lvd.c:172: while( 1 )
      00014D                        832 00116$:
                                    833 ;	lvd.c:174: if( flag.OSrun )
      00014D 78 2D            [12]  834 	mov	r0,#_flag
      00014F E6               [12]  835 	mov	a,@r0
      000150 30 E3 FA         [24]  836 	jnb	acc.3,00116$
                                    837 ;	lvd.c:176: flag.OSrun = 0;
      000153 78 2D            [12]  838 	mov	r0,#_flag
      000155 E6               [12]  839 	mov	a,@r0
      000156 54 F7            [12]  840 	anl	a,#0xf7
      000158 F6               [12]  841 	mov	@r0,a
                                    842 ;	lvd.c:179: ADCproc();
      000159 12 04 CC         [24]  843 	lcall	_ADCproc
                                    844 ;	lvd.c:182: KBDproc();
      00015C 12 07 DF         [24]  845 	lcall	_KBDproc
                                    846 ;	lvd.c:185: if( flag.DSupd )
      00015F 78 2D            [12]  847 	mov	r0,#_flag
      000161 E6               [12]  848 	mov	a,@r0
      000162 20 E0 03         [24]  849 	jb	acc.0,00157$
      000165 02 02 91         [24]  850 	ljmp	00112$
      000168                        851 00157$:
                                    852 ;	lvd.c:187: flag.DSupd = 0;
      000168 78 2D            [12]  853 	mov	r0,#_flag
      00016A E6               [12]  854 	mov	a,@r0
      00016B 54 FE            [12]  855 	anl	a,#0xfe
      00016D F6               [12]  856 	mov	@r0,a
                                    857 ;	lvd.c:190: if( OSstate != OSRUN && PARtmr == 0 )
      00016E E5 29            [12]  858 	mov	a,_OSstate
      000170 45 2A            [12]  859 	orl	a,(_OSstate + 1)
      000172 60 4D            [24]  860 	jz	00105$
      000174 E5 22            [12]  861 	mov	a,_PARtmr
      000176 70 49            [24]  862 	jnz	00105$
                                    863 ;	lvd.c:192: if( OSstate == OSPCHG )
      000178 74 02            [12]  864 	mov	a,#0x02
      00017A B5 29 06         [24]  865 	cjne	a,_OSstate,00160$
      00017D E4               [12]  866 	clr	a
      00017E B5 2A 02         [24]  867 	cjne	a,(_OSstate + 1),00160$
      000181 80 02            [24]  868 	sjmp	00161$
      000183                        869 00160$:
      000183 80 37            [24]  870 	sjmp	00103$
      000185                        871 00161$:
                                    872 ;	lvd.c:197: EA	= 0;
      000185 C2 AF            [12]  873 	clr	_EA
                                    874 ;	lvd.c:198: ptr	= PARval;
      000187 7D 23            [12]  875 	mov	r5,#_PARval
      000189 7E 00            [12]  876 	mov	r6,#0x00
      00018B 7F 40            [12]  877 	mov	r7,#0x40
                                    878 ;	lvd.c:200: for( sel = 0; sel < 4; sel++ )
      00018D 7C 00            [12]  879 	mov	r4,#0x00
      00018F                        880 00118$:
                                    881 ;	lvd.c:202: FLwrite( sel, *ptr );
      00018F 8D 82            [24]  882 	mov	dpl,r5
      000191 8E 83            [24]  883 	mov	dph,r6
      000193 8F F0            [24]  884 	mov	b,r7
      000195 12 0C 15         [24]  885 	lcall	__gptrget
      000198 F5 18            [12]  886 	mov	_FLwrite_PARM_2,a
      00019A A3               [24]  887 	inc	dptr
      00019B AD 82            [24]  888 	mov	r5,dpl
      00019D AE 83            [24]  889 	mov	r6,dph
      00019F 8C 82            [24]  890 	mov	dpl,r4
      0001A1 C0 07            [24]  891 	push	ar7
      0001A3 C0 06            [24]  892 	push	ar6
      0001A5 C0 05            [24]  893 	push	ar5
      0001A7 C0 04            [24]  894 	push	ar4
      0001A9 12 09 52         [24]  895 	lcall	_FLwrite
      0001AC D0 04            [24]  896 	pop	ar4
      0001AE D0 05            [24]  897 	pop	ar5
      0001B0 D0 06            [24]  898 	pop	ar6
      0001B2 D0 07            [24]  899 	pop	ar7
                                    900 ;	lvd.c:203: ptr++;
                                    901 ;	lvd.c:200: for( sel = 0; sel < 4; sel++ )
      0001B4 0C               [12]  902 	inc	r4
      0001B5 BC 04 00         [24]  903 	cjne	r4,#0x04,00162$
      0001B8                        904 00162$:
      0001B8 40 D5            [24]  905 	jc	00118$
                                    906 ;	lvd.c:207: EA	= 1;
      0001BA D2 AF            [12]  907 	setb	_EA
      0001BC                        908 00103$:
                                    909 ;	lvd.c:209: OSstate = OSRUN;
      0001BC E4               [12]  910 	clr	a
      0001BD F5 29            [12]  911 	mov	_OSstate,a
      0001BF F5 2A            [12]  912 	mov	(_OSstate + 1),a
      0001C1                        913 00105$:
                                    914 ;	lvd.c:213: switch( OSstate )
      0001C1 AE 29            [24]  915 	mov	r6,_OSstate
      0001C3 AF 2A            [24]  916 	mov	r7,(_OSstate + 1)
      0001C5 BE 00 05         [24]  917 	cjne	r6,#0x00,00164$
      0001C8 BF 00 02         [24]  918 	cjne	r7,#0x00,00164$
      0001CB 80 13            [24]  919 	sjmp	00107$
      0001CD                        920 00164$:
      0001CD BE 02 05         [24]  921 	cjne	r6,#0x02,00165$
      0001D0 BF 00 02         [24]  922 	cjne	r7,#0x00,00165$
      0001D3 80 5A            [24]  923 	sjmp	00109$
      0001D5                        924 00165$:
      0001D5 BE 03 05         [24]  925 	cjne	r6,#0x03,00166$
      0001D8 BF 00 02         [24]  926 	cjne	r7,#0x00,00166$
      0001DB 80 52            [24]  927 	sjmp	00109$
      0001DD                        928 00166$:
      0001DD 02 02 91         [24]  929 	ljmp	00112$
                                    930 ;	lvd.c:215: case OSRUN :	// Convert digit to buffer
      0001E0                        931 00107$:
                                    932 ;	lvd.c:217: dgt[0] 	= ADCv6         % 10;
      0001E0 75 18 0A         [24]  933 	mov	__moduint_PARM_2,#0x0a
      0001E3 75 19 00         [24]  934 	mov	(__moduint_PARM_2 + 1),#0x00
      0001E6 85 42 82         [24]  935 	mov	dpl,_ADCv6
      0001E9 85 43 83         [24]  936 	mov	dph,(_ADCv6 + 1)
      0001EC 12 0B 76         [24]  937 	lcall	__moduint
      0001EF AE 82            [24]  938 	mov	r6,dpl
      0001F1 8E 15            [24]  939 	mov	_dgt,r6
                                    940 ;	lvd.c:218: dgt[1] 	= (ADCv6 / 10)  % 10;
      0001F3 75 18 0A         [24]  941 	mov	__divuint_PARM_2,#0x0a
      0001F6 75 19 00         [24]  942 	mov	(__divuint_PARM_2 + 1),#0x00
      0001F9 85 42 82         [24]  943 	mov	dpl,_ADCv6
      0001FC 85 43 83         [24]  944 	mov	dph,(_ADCv6 + 1)
      0001FF 12 0A 42         [24]  945 	lcall	__divuint
      000202 75 18 0A         [24]  946 	mov	__moduint_PARM_2,#0x0a
      000205 75 19 00         [24]  947 	mov	(__moduint_PARM_2 + 1),#0x00
      000208 12 0B 76         [24]  948 	lcall	__moduint
      00020B AE 82            [24]  949 	mov	r6,dpl
      00020D 8E 16            [24]  950 	mov	(_dgt + 0x0001),r6
                                    951 ;	lvd.c:219: dgt[2] 	= (ADCv6 / 100) % 10;
      00020F 75 18 64         [24]  952 	mov	__divuint_PARM_2,#0x64
      000212 75 19 00         [24]  953 	mov	(__divuint_PARM_2 + 1),#0x00
      000215 85 42 82         [24]  954 	mov	dpl,_ADCv6
      000218 85 43 83         [24]  955 	mov	dph,(_ADCv6 + 1)
      00021B 12 0A 42         [24]  956 	lcall	__divuint
      00021E 75 18 0A         [24]  957 	mov	__moduint_PARM_2,#0x0a
      000221 75 19 00         [24]  958 	mov	(__moduint_PARM_2 + 1),#0x00
      000224 12 0B 76         [24]  959 	lcall	__moduint
      000227 AE 82            [24]  960 	mov	r6,dpl
      000229 AF 83            [24]  961 	mov	r7,dph
      00022B 8E 17            [24]  962 	mov	(_dgt + 0x0002),r6
                                    963 ;	lvd.c:220: break;
                                    964 ;	lvd.c:223: case OSPDSP :
      00022D 80 62            [24]  965 	sjmp	00112$
      00022F                        966 00109$:
                                    967 ;	lvd.c:225: dgt[0] 	=  PARval[PARidx]        % 10;
      00022F E5 21            [12]  968 	mov	a,_PARidx
      000231 25 21            [12]  969 	add	a,_PARidx
      000233 24 23            [12]  970 	add	a,#_PARval
      000235 F9               [12]  971 	mov	r1,a
      000236 87 82            [24]  972 	mov	dpl,@r1
      000238 09               [12]  973 	inc	r1
      000239 87 83            [24]  974 	mov	dph,@r1
      00023B 19               [12]  975 	dec	r1
      00023C 75 18 0A         [24]  976 	mov	__moduint_PARM_2,#0x0a
      00023F 75 19 00         [24]  977 	mov	(__moduint_PARM_2 + 1),#0x00
      000242 12 0B 76         [24]  978 	lcall	__moduint
      000245 AE 82            [24]  979 	mov	r6,dpl
      000247 8E 15            [24]  980 	mov	_dgt,r6
                                    981 ;	lvd.c:226: dgt[1] 	= (PARval[PARidx] / 10)  % 10;
      000249 E5 21            [12]  982 	mov	a,_PARidx
      00024B 25 21            [12]  983 	add	a,_PARidx
      00024D 24 23            [12]  984 	add	a,#_PARval
      00024F F9               [12]  985 	mov	r1,a
      000250 87 82            [24]  986 	mov	dpl,@r1
      000252 09               [12]  987 	inc	r1
      000253 87 83            [24]  988 	mov	dph,@r1
      000255 19               [12]  989 	dec	r1
      000256 75 18 0A         [24]  990 	mov	__divuint_PARM_2,#0x0a
      000259 75 19 00         [24]  991 	mov	(__divuint_PARM_2 + 1),#0x00
      00025C 12 0A 42         [24]  992 	lcall	__divuint
      00025F 75 18 0A         [24]  993 	mov	__moduint_PARM_2,#0x0a
      000262 75 19 00         [24]  994 	mov	(__moduint_PARM_2 + 1),#0x00
      000265 12 0B 76         [24]  995 	lcall	__moduint
      000268 AE 82            [24]  996 	mov	r6,dpl
      00026A 8E 16            [24]  997 	mov	(_dgt + 0x0001),r6
                                    998 ;	lvd.c:227: dgt[2] 	= (PARval[PARidx] / 100) % 10;
      00026C E5 21            [12]  999 	mov	a,_PARidx
      00026E 25 21            [12] 1000 	add	a,_PARidx
      000270 24 23            [12] 1001 	add	a,#_PARval
      000272 F9               [12] 1002 	mov	r1,a
      000273 87 82            [24] 1003 	mov	dpl,@r1
      000275 09               [12] 1004 	inc	r1
      000276 87 83            [24] 1005 	mov	dph,@r1
      000278 19               [12] 1006 	dec	r1
      000279 75 18 64         [24] 1007 	mov	__divuint_PARM_2,#0x64
      00027C 75 19 00         [24] 1008 	mov	(__divuint_PARM_2 + 1),#0x00
      00027F 12 0A 42         [24] 1009 	lcall	__divuint
      000282 75 18 0A         [24] 1010 	mov	__moduint_PARM_2,#0x0a
      000285 75 19 00         [24] 1011 	mov	(__moduint_PARM_2 + 1),#0x00
      000288 12 0B 76         [24] 1012 	lcall	__moduint
      00028B AE 82            [24] 1013 	mov	r6,dpl
      00028D AF 83            [24] 1014 	mov	r7,dph
      00028F 8E 17            [24] 1015 	mov	(_dgt + 0x0002),r6
                                   1016 ;	lvd.c:229: }
      000291                       1017 00112$:
                                   1018 ;	lvd.c:233: DSPscan();
      000291 12 08 A4         [24] 1019 	lcall	_DSPscan
      000294 02 01 4D         [24] 1020 	ljmp	00116$
                                   1021 	.area CSEG    (CODE)
                                   1022 	.area CONST   (CODE)
                                   1023 	.area XINIT   (CODE)
                                   1024 	.area CABS    (ABS,CODE)
