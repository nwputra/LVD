                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ANSI-C Compiler
                                      3 ; Version 3.6.0 #9615 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module adc
                                      6 	.optsdcc -mmcs51 --model-small
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _median
                                     12 	.globl _MOSI
                                     13 	.globl _P00
                                     14 	.globl _MISO
                                     15 	.globl _P01
                                     16 	.globl _RXD_1
                                     17 	.globl _P02
                                     18 	.globl _P03
                                     19 	.globl _STADC
                                     20 	.globl _P04
                                     21 	.globl _P05
                                     22 	.globl _TXD
                                     23 	.globl _P06
                                     24 	.globl _RXD
                                     25 	.globl _P07
                                     26 	.globl _IT0
                                     27 	.globl _IE0
                                     28 	.globl _IT1
                                     29 	.globl _IE1
                                     30 	.globl _TR0
                                     31 	.globl _TF0
                                     32 	.globl _TR1
                                     33 	.globl _TF1
                                     34 	.globl _P10
                                     35 	.globl _P11
                                     36 	.globl _P12
                                     37 	.globl _SCL
                                     38 	.globl _P13
                                     39 	.globl _SDA
                                     40 	.globl _P14
                                     41 	.globl _P15
                                     42 	.globl _TXD_1
                                     43 	.globl _P16
                                     44 	.globl _P17
                                     45 	.globl _RI
                                     46 	.globl _TI
                                     47 	.globl _RB8
                                     48 	.globl _TB8
                                     49 	.globl _REN
                                     50 	.globl _SM2
                                     51 	.globl _SM1
                                     52 	.globl _FE
                                     53 	.globl _SM0
                                     54 	.globl _P20
                                     55 	.globl _EX0
                                     56 	.globl _ET0
                                     57 	.globl _EX1
                                     58 	.globl _ET1
                                     59 	.globl _ES
                                     60 	.globl _EBOD
                                     61 	.globl _EADC
                                     62 	.globl _EA
                                     63 	.globl _P30
                                     64 	.globl _PX0
                                     65 	.globl _PT0
                                     66 	.globl _PX1
                                     67 	.globl _PT1
                                     68 	.globl _PS
                                     69 	.globl _PBOD
                                     70 	.globl _PADC
                                     71 	.globl _I2CPX
                                     72 	.globl _AA
                                     73 	.globl _SI
                                     74 	.globl _STO
                                     75 	.globl _STA
                                     76 	.globl _I2CEN
                                     77 	.globl _CM_RL2
                                     78 	.globl _TR2
                                     79 	.globl _TF2
                                     80 	.globl _P
                                     81 	.globl _OV
                                     82 	.globl _RS0
                                     83 	.globl _RS1
                                     84 	.globl _F0
                                     85 	.globl _AC
                                     86 	.globl _CY
                                     87 	.globl _CLRPWM
                                     88 	.globl _PWMF
                                     89 	.globl _LOAD
                                     90 	.globl _PWMRUN
                                     91 	.globl _ADCHS0
                                     92 	.globl _ADCHS1
                                     93 	.globl _ADCHS2
                                     94 	.globl _ADCHS3
                                     95 	.globl _ETGSEL0
                                     96 	.globl _ETGSEL1
                                     97 	.globl _ADCS
                                     98 	.globl _ADCF
                                     99 	.globl _RI_1
                                    100 	.globl _TI_1
                                    101 	.globl _RB8_1
                                    102 	.globl _TB8_1
                                    103 	.globl _REN_1
                                    104 	.globl _SM2_1
                                    105 	.globl _SM1_1
                                    106 	.globl _FE_1
                                    107 	.globl _SM0_1
                                    108 	.globl _EIPH1
                                    109 	.globl _EIP1
                                    110 	.globl _PMD
                                    111 	.globl _PMEN
                                    112 	.globl _PDTCNT
                                    113 	.globl _PDTEN
                                    114 	.globl _SCON_1
                                    115 	.globl _EIPH
                                    116 	.globl _AINDIDS
                                    117 	.globl _SPDR
                                    118 	.globl _SPSR
                                    119 	.globl _SPCR2
                                    120 	.globl _SPCR
                                    121 	.globl _CAPCON4
                                    122 	.globl _CAPCON3
                                    123 	.globl _B
                                    124 	.globl _EIP
                                    125 	.globl _C2H
                                    126 	.globl _C2L
                                    127 	.globl _PIF
                                    128 	.globl _PIPEN
                                    129 	.globl _PINEN
                                    130 	.globl _PICON
                                    131 	.globl _ADCCON0
                                    132 	.globl _C1H
                                    133 	.globl _C1L
                                    134 	.globl _C0H
                                    135 	.globl _C0L
                                    136 	.globl _ADCDLY
                                    137 	.globl _ADCCON2
                                    138 	.globl _ADCCON1
                                    139 	.globl _ACC
                                    140 	.globl _PWMCON1
                                    141 	.globl _PIOCON0
                                    142 	.globl _PWM3L
                                    143 	.globl _PWM2L
                                    144 	.globl _PWM1L
                                    145 	.globl _PWM0L
                                    146 	.globl _PWMPL
                                    147 	.globl _PWMCON0
                                    148 	.globl _FBD
                                    149 	.globl _PNP
                                    150 	.globl _PWM3H
                                    151 	.globl _PWM2H
                                    152 	.globl _PWM1H
                                    153 	.globl _PWM0H
                                    154 	.globl _PWMPH
                                    155 	.globl _PSW
                                    156 	.globl _ADCMPH
                                    157 	.globl _ADCMPL
                                    158 	.globl _PWM5L
                                    159 	.globl _TH2
                                    160 	.globl _PWM4L
                                    161 	.globl _TL2
                                    162 	.globl _RCMP2H
                                    163 	.globl _RCMP2L
                                    164 	.globl _T2MOD
                                    165 	.globl _T2CON
                                    166 	.globl _TA
                                    167 	.globl _PIOCON1
                                    168 	.globl _RH3
                                    169 	.globl _PWM5H
                                    170 	.globl _RL3
                                    171 	.globl _PWM4H
                                    172 	.globl _T3CON
                                    173 	.globl _ADCRH
                                    174 	.globl _ADCRL
                                    175 	.globl _I2ADDR
                                    176 	.globl _I2CON
                                    177 	.globl _I2TOC
                                    178 	.globl _I2CLK
                                    179 	.globl _I2STAT
                                    180 	.globl _I2DAT
                                    181 	.globl _SADDR_1
                                    182 	.globl _SADEN_1
                                    183 	.globl _SADEN
                                    184 	.globl _IP
                                    185 	.globl _PWMINTC
                                    186 	.globl _IPH
                                    187 	.globl _P2S
                                    188 	.globl _P1SR
                                    189 	.globl _P1M2
                                    190 	.globl _P1S
                                    191 	.globl _P1M1
                                    192 	.globl _P0SR
                                    193 	.globl _P0M2
                                    194 	.globl _P0S
                                    195 	.globl _P0M1
                                    196 	.globl _P3
                                    197 	.globl _IAPCN
                                    198 	.globl _IAPFD
                                    199 	.globl _P3SR
                                    200 	.globl _P3M2
                                    201 	.globl _P3S
                                    202 	.globl _P3M1
                                    203 	.globl _BODCON1
                                    204 	.globl _WDCON
                                    205 	.globl _SADDR
                                    206 	.globl _IE
                                    207 	.globl _IAPAH
                                    208 	.globl _IAPAL
                                    209 	.globl _IAPUEN
                                    210 	.globl _IAPTRG
                                    211 	.globl _BODCON0
                                    212 	.globl _AUXR1
                                    213 	.globl _P2
                                    214 	.globl _CHPCON
                                    215 	.globl _EIE1
                                    216 	.globl _EIE
                                    217 	.globl _SBUF_1
                                    218 	.globl _SBUF
                                    219 	.globl _SCON
                                    220 	.globl _CKEN
                                    221 	.globl _CKSWT
                                    222 	.globl _CKDIV
                                    223 	.globl _CAPCON2
                                    224 	.globl _CAPCON1
                                    225 	.globl _CAPCON0
                                    226 	.globl _SFRS
                                    227 	.globl _P1
                                    228 	.globl _WKCON
                                    229 	.globl _CKCON
                                    230 	.globl _TH1
                                    231 	.globl _TH0
                                    232 	.globl _TL1
                                    233 	.globl _TL0
                                    234 	.globl _TMOD
                                    235 	.globl _TCON
                                    236 	.globl _PCON
                                    237 	.globl _RWK
                                    238 	.globl _RCTRIM1
                                    239 	.globl _RCTRIM0
                                    240 	.globl _DPH
                                    241 	.globl _DPL
                                    242 	.globl _SP
                                    243 	.globl _P0
                                    244 	.globl _BGflash
                                    245 	.globl _BGMark
                                    246 	.globl _BG_Voltage
                                    247 	.globl _ADCvdd
                                    248 	.globl _ADCv6
                                    249 	.globl _ADCch6
                                    250 	.globl _vBG
                                    251 	.globl _ADCbg
                                    252 	.globl _ADCsmp
                                    253 	.globl _ADCcc
                                    254 	.globl _ADCstate
                                    255 	.globl _v3
                                    256 	.globl _v2
                                    257 	.globl _v1
                                    258 	.globl _BGread
                                    259 	.globl _ADCread
                                    260 	.globl _ADCproc
                                    261 	.globl _ADCinit
                                    262 ;--------------------------------------------------------
                                    263 ; special function registers
                                    264 ;--------------------------------------------------------
                                    265 	.area RSEG    (ABS,DATA)
      000000                        266 	.org 0x0000
                           000080   267 _P0	=	0x0080
                           000081   268 _SP	=	0x0081
                           000082   269 _DPL	=	0x0082
                           000083   270 _DPH	=	0x0083
                           000084   271 _RCTRIM0	=	0x0084
                           000085   272 _RCTRIM1	=	0x0085
                           000086   273 _RWK	=	0x0086
                           000087   274 _PCON	=	0x0087
                           000088   275 _TCON	=	0x0088
                           000089   276 _TMOD	=	0x0089
                           00008A   277 _TL0	=	0x008a
                           00008B   278 _TL1	=	0x008b
                           00008C   279 _TH0	=	0x008c
                           00008D   280 _TH1	=	0x008d
                           00008E   281 _CKCON	=	0x008e
                           00008F   282 _WKCON	=	0x008f
                           000090   283 _P1	=	0x0090
                           000091   284 _SFRS	=	0x0091
                           000092   285 _CAPCON0	=	0x0092
                           000093   286 _CAPCON1	=	0x0093
                           000094   287 _CAPCON2	=	0x0094
                           000095   288 _CKDIV	=	0x0095
                           000096   289 _CKSWT	=	0x0096
                           000097   290 _CKEN	=	0x0097
                           000098   291 _SCON	=	0x0098
                           000099   292 _SBUF	=	0x0099
                           00009A   293 _SBUF_1	=	0x009a
                           00009B   294 _EIE	=	0x009b
                           00009C   295 _EIE1	=	0x009c
                           00009F   296 _CHPCON	=	0x009f
                           0000A0   297 _P2	=	0x00a0
                           0000A2   298 _AUXR1	=	0x00a2
                           0000A3   299 _BODCON0	=	0x00a3
                           0000A4   300 _IAPTRG	=	0x00a4
                           0000A5   301 _IAPUEN	=	0x00a5
                           0000A6   302 _IAPAL	=	0x00a6
                           0000A7   303 _IAPAH	=	0x00a7
                           0000A8   304 _IE	=	0x00a8
                           0000A9   305 _SADDR	=	0x00a9
                           0000AA   306 _WDCON	=	0x00aa
                           0000AB   307 _BODCON1	=	0x00ab
                           0000AC   308 _P3M1	=	0x00ac
                           0000AC   309 _P3S	=	0x00ac
                           0000AD   310 _P3M2	=	0x00ad
                           0000AD   311 _P3SR	=	0x00ad
                           0000AE   312 _IAPFD	=	0x00ae
                           0000AF   313 _IAPCN	=	0x00af
                           0000B0   314 _P3	=	0x00b0
                           0000B1   315 _P0M1	=	0x00b1
                           0000B1   316 _P0S	=	0x00b1
                           0000B2   317 _P0M2	=	0x00b2
                           0000B2   318 _P0SR	=	0x00b2
                           0000B3   319 _P1M1	=	0x00b3
                           0000B3   320 _P1S	=	0x00b3
                           0000B4   321 _P1M2	=	0x00b4
                           0000B4   322 _P1SR	=	0x00b4
                           0000B5   323 _P2S	=	0x00b5
                           0000B7   324 _IPH	=	0x00b7
                           0000B7   325 _PWMINTC	=	0x00b7
                           0000B8   326 _IP	=	0x00b8
                           0000B9   327 _SADEN	=	0x00b9
                           0000BA   328 _SADEN_1	=	0x00ba
                           0000BB   329 _SADDR_1	=	0x00bb
                           0000BC   330 _I2DAT	=	0x00bc
                           0000BD   331 _I2STAT	=	0x00bd
                           0000BE   332 _I2CLK	=	0x00be
                           0000BF   333 _I2TOC	=	0x00bf
                           0000C0   334 _I2CON	=	0x00c0
                           0000C1   335 _I2ADDR	=	0x00c1
                           0000C2   336 _ADCRL	=	0x00c2
                           0000C3   337 _ADCRH	=	0x00c3
                           0000C4   338 _T3CON	=	0x00c4
                           0000C4   339 _PWM4H	=	0x00c4
                           0000C5   340 _RL3	=	0x00c5
                           0000C5   341 _PWM5H	=	0x00c5
                           0000C6   342 _RH3	=	0x00c6
                           0000C6   343 _PIOCON1	=	0x00c6
                           0000C7   344 _TA	=	0x00c7
                           0000C8   345 _T2CON	=	0x00c8
                           0000C9   346 _T2MOD	=	0x00c9
                           0000CA   347 _RCMP2L	=	0x00ca
                           0000CB   348 _RCMP2H	=	0x00cb
                           0000CC   349 _TL2	=	0x00cc
                           0000CC   350 _PWM4L	=	0x00cc
                           0000CD   351 _TH2	=	0x00cd
                           0000CD   352 _PWM5L	=	0x00cd
                           0000CE   353 _ADCMPL	=	0x00ce
                           0000CF   354 _ADCMPH	=	0x00cf
                           0000D0   355 _PSW	=	0x00d0
                           0000D1   356 _PWMPH	=	0x00d1
                           0000D2   357 _PWM0H	=	0x00d2
                           0000D3   358 _PWM1H	=	0x00d3
                           0000D4   359 _PWM2H	=	0x00d4
                           0000D5   360 _PWM3H	=	0x00d5
                           0000D6   361 _PNP	=	0x00d6
                           0000D7   362 _FBD	=	0x00d7
                           0000D8   363 _PWMCON0	=	0x00d8
                           0000D9   364 _PWMPL	=	0x00d9
                           0000DA   365 _PWM0L	=	0x00da
                           0000DB   366 _PWM1L	=	0x00db
                           0000DC   367 _PWM2L	=	0x00dc
                           0000DD   368 _PWM3L	=	0x00dd
                           0000DE   369 _PIOCON0	=	0x00de
                           0000DF   370 _PWMCON1	=	0x00df
                           0000E0   371 _ACC	=	0x00e0
                           0000E1   372 _ADCCON1	=	0x00e1
                           0000E2   373 _ADCCON2	=	0x00e2
                           0000E3   374 _ADCDLY	=	0x00e3
                           0000E4   375 _C0L	=	0x00e4
                           0000E5   376 _C0H	=	0x00e5
                           0000E6   377 _C1L	=	0x00e6
                           0000E7   378 _C1H	=	0x00e7
                           0000E8   379 _ADCCON0	=	0x00e8
                           0000E9   380 _PICON	=	0x00e9
                           0000EA   381 _PINEN	=	0x00ea
                           0000EB   382 _PIPEN	=	0x00eb
                           0000EC   383 _PIF	=	0x00ec
                           0000ED   384 _C2L	=	0x00ed
                           0000EE   385 _C2H	=	0x00ee
                           0000EF   386 _EIP	=	0x00ef
                           0000F0   387 _B	=	0x00f0
                           0000F1   388 _CAPCON3	=	0x00f1
                           0000F2   389 _CAPCON4	=	0x00f2
                           0000F3   390 _SPCR	=	0x00f3
                           0000F3   391 _SPCR2	=	0x00f3
                           0000F4   392 _SPSR	=	0x00f4
                           0000F5   393 _SPDR	=	0x00f5
                           0000F6   394 _AINDIDS	=	0x00f6
                           0000F7   395 _EIPH	=	0x00f7
                           0000F8   396 _SCON_1	=	0x00f8
                           0000F9   397 _PDTEN	=	0x00f9
                           0000FA   398 _PDTCNT	=	0x00fa
                           0000FB   399 _PMEN	=	0x00fb
                           0000FC   400 _PMD	=	0x00fc
                           0000FE   401 _EIP1	=	0x00fe
                           0000FF   402 _EIPH1	=	0x00ff
                                    403 ;--------------------------------------------------------
                                    404 ; special function bits
                                    405 ;--------------------------------------------------------
                                    406 	.area RSEG    (ABS,DATA)
      000000                        407 	.org 0x0000
                           0000FF   408 _SM0_1	=	0x00ff
                           0000FF   409 _FE_1	=	0x00ff
                           0000FE   410 _SM1_1	=	0x00fe
                           0000FD   411 _SM2_1	=	0x00fd
                           0000FC   412 _REN_1	=	0x00fc
                           0000FB   413 _TB8_1	=	0x00fb
                           0000FA   414 _RB8_1	=	0x00fa
                           0000F9   415 _TI_1	=	0x00f9
                           0000F8   416 _RI_1	=	0x00f8
                           0000EF   417 _ADCF	=	0x00ef
                           0000EE   418 _ADCS	=	0x00ee
                           0000ED   419 _ETGSEL1	=	0x00ed
                           0000EC   420 _ETGSEL0	=	0x00ec
                           0000EB   421 _ADCHS3	=	0x00eb
                           0000EA   422 _ADCHS2	=	0x00ea
                           0000E9   423 _ADCHS1	=	0x00e9
                           0000E8   424 _ADCHS0	=	0x00e8
                           0000DF   425 _PWMRUN	=	0x00df
                           0000DE   426 _LOAD	=	0x00de
                           0000DD   427 _PWMF	=	0x00dd
                           0000DC   428 _CLRPWM	=	0x00dc
                           0000D7   429 _CY	=	0x00d7
                           0000D6   430 _AC	=	0x00d6
                           0000D5   431 _F0	=	0x00d5
                           0000D4   432 _RS1	=	0x00d4
                           0000D3   433 _RS0	=	0x00d3
                           0000D2   434 _OV	=	0x00d2
                           0000D0   435 _P	=	0x00d0
                           0000CF   436 _TF2	=	0x00cf
                           0000CA   437 _TR2	=	0x00ca
                           0000C8   438 _CM_RL2	=	0x00c8
                           0000C6   439 _I2CEN	=	0x00c6
                           0000C5   440 _STA	=	0x00c5
                           0000C4   441 _STO	=	0x00c4
                           0000C3   442 _SI	=	0x00c3
                           0000C2   443 _AA	=	0x00c2
                           0000C0   444 _I2CPX	=	0x00c0
                           0000BE   445 _PADC	=	0x00be
                           0000BD   446 _PBOD	=	0x00bd
                           0000BC   447 _PS	=	0x00bc
                           0000BB   448 _PT1	=	0x00bb
                           0000BA   449 _PX1	=	0x00ba
                           0000B9   450 _PT0	=	0x00b9
                           0000B8   451 _PX0	=	0x00b8
                           0000B0   452 _P30	=	0x00b0
                           0000AF   453 _EA	=	0x00af
                           0000AE   454 _EADC	=	0x00ae
                           0000AD   455 _EBOD	=	0x00ad
                           0000AC   456 _ES	=	0x00ac
                           0000AB   457 _ET1	=	0x00ab
                           0000AA   458 _EX1	=	0x00aa
                           0000A9   459 _ET0	=	0x00a9
                           0000A8   460 _EX0	=	0x00a8
                           0000A0   461 _P20	=	0x00a0
                           00009F   462 _SM0	=	0x009f
                           00009F   463 _FE	=	0x009f
                           00009E   464 _SM1	=	0x009e
                           00009D   465 _SM2	=	0x009d
                           00009C   466 _REN	=	0x009c
                           00009B   467 _TB8	=	0x009b
                           00009A   468 _RB8	=	0x009a
                           000099   469 _TI	=	0x0099
                           000098   470 _RI	=	0x0098
                           000097   471 _P17	=	0x0097
                           000096   472 _P16	=	0x0096
                           000096   473 _TXD_1	=	0x0096
                           000095   474 _P15	=	0x0095
                           000094   475 _P14	=	0x0094
                           000094   476 _SDA	=	0x0094
                           000093   477 _P13	=	0x0093
                           000093   478 _SCL	=	0x0093
                           000092   479 _P12	=	0x0092
                           000091   480 _P11	=	0x0091
                           000090   481 _P10	=	0x0090
                           00008F   482 _TF1	=	0x008f
                           00008E   483 _TR1	=	0x008e
                           00008D   484 _TF0	=	0x008d
                           00008C   485 _TR0	=	0x008c
                           00008B   486 _IE1	=	0x008b
                           00008A   487 _IT1	=	0x008a
                           000089   488 _IE0	=	0x0089
                           000088   489 _IT0	=	0x0088
                           000087   490 _P07	=	0x0087
                           000087   491 _RXD	=	0x0087
                           000086   492 _P06	=	0x0086
                           000086   493 _TXD	=	0x0086
                           000085   494 _P05	=	0x0085
                           000084   495 _P04	=	0x0084
                           000084   496 _STADC	=	0x0084
                           000083   497 _P03	=	0x0083
                           000082   498 _P02	=	0x0082
                           000082   499 _RXD_1	=	0x0082
                           000081   500 _P01	=	0x0081
                           000081   501 _MISO	=	0x0081
                           000080   502 _P00	=	0x0080
                           000080   503 _MOSI	=	0x0080
                                    504 ;--------------------------------------------------------
                                    505 ; overlayable register banks
                                    506 ;--------------------------------------------------------
                                    507 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        508 	.ds 8
                                    509 ;--------------------------------------------------------
                                    510 ; internal ram data
                                    511 ;--------------------------------------------------------
                                    512 	.area DSEG    (DATA)
      000032                        513 _v1::
      000032                        514 	.ds 2
      000034                        515 _v2::
      000034                        516 	.ds 2
      000036                        517 _v3::
      000036                        518 	.ds 2
      000038                        519 _ADCstate::
      000038                        520 	.ds 1
      000039                        521 _ADCcc::
      000039                        522 	.ds 1
      00003A                        523 _ADCsmp::
      00003A                        524 	.ds 2
      00003C                        525 _ADCbg::
      00003C                        526 	.ds 2
      00003E                        527 _vBG::
      00003E                        528 	.ds 2
      000040                        529 _ADCch6::
      000040                        530 	.ds 2
      000042                        531 _ADCv6::
      000042                        532 	.ds 2
      000044                        533 _ADCvdd::
      000044                        534 	.ds 2
      000046                        535 _BG_Voltage::
      000046                        536 	.ds 2
      000048                        537 _BGMark::
      000048                        538 	.ds 1
      000049                        539 _BGflash::
      000049                        540 	.ds 2
                                    541 ;--------------------------------------------------------
                                    542 ; overlayable items in internal ram 
                                    543 ;--------------------------------------------------------
                                    544 	.area	OSEG    (OVR,DATA)
                                    545 ;--------------------------------------------------------
                                    546 ; indirectly addressable internal ram data
                                    547 ;--------------------------------------------------------
                                    548 	.area ISEG    (DATA)
                                    549 ;--------------------------------------------------------
                                    550 ; absolute internal ram data
                                    551 ;--------------------------------------------------------
                                    552 	.area IABS    (ABS,DATA)
                                    553 	.area IABS    (ABS,DATA)
                                    554 ;--------------------------------------------------------
                                    555 ; bit data
                                    556 ;--------------------------------------------------------
                                    557 	.area BSEG    (BIT)
      000001                        558 _median_sloc0_1_0:
      000001                        559 	.ds 1
      000002                        560 _median_sloc1_1_0:
      000002                        561 	.ds 1
                                    562 ;--------------------------------------------------------
                                    563 ; paged external ram data
                                    564 ;--------------------------------------------------------
                                    565 	.area PSEG    (PAG,XDATA)
                                    566 ;--------------------------------------------------------
                                    567 ; external ram data
                                    568 ;--------------------------------------------------------
                                    569 	.area XSEG    (XDATA)
                                    570 ;--------------------------------------------------------
                                    571 ; absolute external ram data
                                    572 ;--------------------------------------------------------
                                    573 	.area XABS    (ABS,XDATA)
                                    574 ;--------------------------------------------------------
                                    575 ; external initialized ram data
                                    576 ;--------------------------------------------------------
                                    577 	.area XISEG   (XDATA)
                                    578 	.area HOME    (CODE)
                                    579 	.area GSINIT0 (CODE)
                                    580 	.area GSINIT1 (CODE)
                                    581 	.area GSINIT2 (CODE)
                                    582 	.area GSINIT3 (CODE)
                                    583 	.area GSINIT4 (CODE)
                                    584 	.area GSINIT5 (CODE)
                                    585 	.area GSINIT  (CODE)
                                    586 	.area GSFINAL (CODE)
                                    587 	.area CSEG    (CODE)
                                    588 ;--------------------------------------------------------
                                    589 ; global & static initialisations
                                    590 ;--------------------------------------------------------
                                    591 	.area HOME    (CODE)
                                    592 	.area GSINIT  (CODE)
                                    593 	.area GSFINAL (CODE)
                                    594 	.area GSINIT  (CODE)
                                    595 ;--------------------------------------------------------
                                    596 ; Home
                                    597 ;--------------------------------------------------------
                                    598 	.area HOME    (CODE)
                                    599 	.area HOME    (CODE)
                                    600 ;--------------------------------------------------------
                                    601 ; code
                                    602 ;--------------------------------------------------------
                                    603 	.area CSEG    (CODE)
                                    604 ;------------------------------------------------------------
                                    605 ;Allocation info for local variables in function 'median'
                                    606 ;------------------------------------------------------------
                                    607 ;	adc.c:14: unsigned int median( void )
                                    608 ;	-----------------------------------------
                                    609 ;	 function median
                                    610 ;	-----------------------------------------
      000297                        611 _median:
                           000007   612 	ar7 = 0x07
                           000006   613 	ar6 = 0x06
                           000005   614 	ar5 = 0x05
                           000004   615 	ar4 = 0x04
                           000003   616 	ar3 = 0x03
                           000002   617 	ar2 = 0x02
                           000001   618 	ar1 = 0x01
                           000000   619 	ar0 = 0x00
                                    620 ;	adc.c:16: if( (v1 <= v2) && (v1 <= v3) )
      000297 C3               [12]  621 	clr	c
      000298 E5 34            [12]  622 	mov	a,_v2
      00029A 95 32            [12]  623 	subb	a,_v1
      00029C E5 35            [12]  624 	mov	a,(_v2 + 1)
      00029E 95 33            [12]  625 	subb	a,(_v1 + 1)
      0002A0 92 01            [24]  626 	mov	_median_sloc0_1_0,c
      0002A2 40 26            [24]  627 	jc	00106$
      0002A4 C3               [12]  628 	clr	c
      0002A5 E5 36            [12]  629 	mov	a,_v3
      0002A7 95 32            [12]  630 	subb	a,_v1
      0002A9 E5 37            [12]  631 	mov	a,(_v3 + 1)
      0002AB 95 33            [12]  632 	subb	a,(_v1 + 1)
                                    633 ;	adc.c:18: return (v2 <= v3) ? v2 : v3;
      0002AD 40 1B            [24]  634 	jc	00106$
      0002AF E5 36            [12]  635 	mov	a,_v3
      0002B1 95 34            [12]  636 	subb	a,_v2
      0002B3 E5 37            [12]  637 	mov	a,(_v3 + 1)
      0002B5 95 35            [12]  638 	subb	a,(_v2 + 1)
      0002B7 92 02            [24]  639 	mov	_median_sloc1_1_0,c
      0002B9 40 06            [24]  640 	jc	00111$
      0002BB AE 34            [24]  641 	mov	r6,_v2
      0002BD AF 35            [24]  642 	mov	r7,(_v2 + 1)
      0002BF 80 04            [24]  643 	sjmp	00112$
      0002C1                        644 00111$:
      0002C1 AE 36            [24]  645 	mov	r6,_v3
      0002C3 AF 37            [24]  646 	mov	r7,(_v3 + 1)
      0002C5                        647 00112$:
      0002C5 8E 82            [24]  648 	mov	dpl,r6
      0002C7 8F 83            [24]  649 	mov	dph,r7
      0002C9 22               [24]  650 	ret
      0002CA                        651 00106$:
                                    652 ;	adc.c:22: if( (v2 <= v1) && (v2 <= v3) )
      0002CA C3               [12]  653 	clr	c
      0002CB E5 32            [12]  654 	mov	a,_v1
      0002CD 95 34            [12]  655 	subb	a,_v2
      0002CF E5 33            [12]  656 	mov	a,(_v1 + 1)
      0002D1 95 35            [12]  657 	subb	a,(_v2 + 1)
      0002D3 40 25            [24]  658 	jc	00102$
      0002D5 E5 36            [12]  659 	mov	a,_v3
      0002D7 95 34            [12]  660 	subb	a,_v2
      0002D9 E5 37            [12]  661 	mov	a,(_v3 + 1)
      0002DB 95 35            [12]  662 	subb	a,(_v2 + 1)
                                    663 ;	adc.c:24: return (v1 <= v3) ? v1 : v3;
      0002DD 40 1B            [24]  664 	jc	00102$
      0002DF E5 36            [12]  665 	mov	a,_v3
      0002E1 95 32            [12]  666 	subb	a,_v1
      0002E3 E5 37            [12]  667 	mov	a,(_v3 + 1)
      0002E5 95 33            [12]  668 	subb	a,(_v1 + 1)
      0002E7 92 02            [24]  669 	mov	_median_sloc1_1_0,c
      0002E9 40 06            [24]  670 	jc	00113$
      0002EB AE 32            [24]  671 	mov	r6,_v1
      0002ED AF 33            [24]  672 	mov	r7,(_v1 + 1)
      0002EF 80 04            [24]  673 	sjmp	00114$
      0002F1                        674 00113$:
      0002F1 AE 36            [24]  675 	mov	r6,_v3
      0002F3 AF 37            [24]  676 	mov	r7,(_v3 + 1)
      0002F5                        677 00114$:
      0002F5 8E 82            [24]  678 	mov	dpl,r6
      0002F7 8F 83            [24]  679 	mov	dph,r7
      0002F9 22               [24]  680 	ret
      0002FA                        681 00102$:
                                    682 ;	adc.c:28: return (v1 <= v2) ? v1 : v2;
      0002FA 20 01 06         [24]  683 	jb	_median_sloc0_1_0,00115$
      0002FD AE 32            [24]  684 	mov	r6,_v1
      0002FF AF 33            [24]  685 	mov	r7,(_v1 + 1)
      000301 80 04            [24]  686 	sjmp	00116$
      000303                        687 00115$:
      000303 AE 34            [24]  688 	mov	r6,_v2
      000305 AF 35            [24]  689 	mov	r7,(_v2 + 1)
      000307                        690 00116$:
      000307 8E 82            [24]  691 	mov	dpl,r6
      000309 8F 83            [24]  692 	mov	dph,r7
      00030B 22               [24]  693 	ret
                                    694 ;------------------------------------------------------------
                                    695 ;Allocation info for local variables in function 'BGread'
                                    696 ;------------------------------------------------------------
                                    697 ;BGHigh                    Allocated to registers r4 r5 
                                    698 ;BGLow                     Allocated to registers r6 r7 
                                    699 ;BG_Voltage_Temp           Allocated to registers r2 r3 
                                    700 ;------------------------------------------------------------
                                    701 ;	adc.c:48: void BGread( void )
                                    702 ;	-----------------------------------------
                                    703 ;	 function BGread
                                    704 ;	-----------------------------------------
      00030C                        705 _BGread:
                                    706 ;	adc.c:53: set_IAPEN;
      00030C A2 AF            [12]  707 	mov	c,_EA
      00030E 92 00            [24]  708 	mov	_BIT_TMP,c
      000310 C2 AF            [12]  709 	clr	_EA
      000312 75 C7 AA         [24]  710 	mov	_TA,#0xaa
      000315 75 C7 55         [24]  711 	mov	_TA,#0x55
      000318 43 9F 01         [24]  712 	orl	_CHPCON,#0x01
      00031B A2 00            [12]  713 	mov	c,_BIT_TMP
      00031D 92 AF            [24]  714 	mov	_EA,c
                                    715 ;	adc.c:54: IAPCN 		= READ_UID;
      00031F 75 AF 04         [24]  716 	mov	_IAPCN,#0x04
                                    717 ;	adc.c:55: IAPAL 		= 0x0d;
      000322 75 A6 0D         [24]  718 	mov	_IAPAL,#0x0d
                                    719 ;	adc.c:56: IAPAH 		= 0x00;
      000325 75 A7 00         [24]  720 	mov	_IAPAH,#0x00
                                    721 ;	adc.c:57: set_IAPGO;
      000328 A2 AF            [12]  722 	mov	c,_EA
      00032A 92 00            [24]  723 	mov	_BIT_TMP,c
      00032C C2 AF            [12]  724 	clr	_EA
      00032E 75 C7 AA         [24]  725 	mov	_TA,#0xaa
      000331 75 C7 55         [24]  726 	mov	_TA,#0x55
      000334 43 A4 01         [24]  727 	orl	_IAPTRG,#0x01
      000337 A2 00            [12]  728 	mov	c,_BIT_TMP
      000339 92 AF            [24]  729 	mov	_EA,c
                                    730 ;	adc.c:59: BGLow 	= IAPFD;
      00033B AE AE            [24]  731 	mov	r6,_IAPFD
      00033D 7F 00            [12]  732 	mov	r7,#0x00
                                    733 ;	adc.c:60: BGMark 	= BGLow & 0xF0;
      00033F 74 F0            [12]  734 	mov	a,#0xf0
      000341 5E               [12]  735 	anl	a,r6
      000342 FC               [12]  736 	mov	r4,a
      000343 7D 00            [12]  737 	mov	r5,#0x00
      000345 8C 48            [24]  738 	mov	_BGMark,r4
                                    739 ;	adc.c:62: if( BGMark == 0x80 )
      000347 74 80            [12]  740 	mov	a,#0x80
      000349 B5 48 67         [24]  741 	cjne	a,_BGMark,00102$
                                    742 ;	adc.c:64: BGLow 		= BGLow & 0x0F;
      00034C 53 06 0F         [24]  743 	anl	ar6,#0x0f
      00034F 7F 00            [12]  744 	mov	r7,#0x00
                                    745 ;	adc.c:66: IAPAL 		= 0x0C;
      000351 75 A6 0C         [24]  746 	mov	_IAPAL,#0x0c
                                    747 ;	adc.c:67: IAPAH 		= 0x00;
                                    748 ;	1-genFromRTrack replaced	mov	_IAPAH,#0x00
      000354 8F A7            [24]  749 	mov	_IAPAH,r7
                                    750 ;	adc.c:68: set_IAPGO;
      000356 A2 AF            [12]  751 	mov	c,_EA
      000358 92 00            [24]  752 	mov	_BIT_TMP,c
      00035A C2 AF            [12]  753 	clr	_EA
      00035C 75 C7 AA         [24]  754 	mov	_TA,#0xaa
      00035F 75 C7 55         [24]  755 	mov	_TA,#0x55
      000362 43 A4 01         [24]  756 	orl	_IAPTRG,#0x01
      000365 A2 00            [12]  757 	mov	c,_BIT_TMP
      000367 92 AF            [24]  758 	mov	_EA,c
                                    759 ;	adc.c:69: BGHigh 		= IAPFD;
      000369 AC AE            [24]  760 	mov	r4,_IAPFD
      00036B 7D 00            [12]  761 	mov	r5,#0x00
                                    762 ;	adc.c:71: BGflash 	= (BGHigh << 4) + BGLow;
      00036D 8C 02            [24]  763 	mov	ar2,r4
      00036F ED               [12]  764 	mov	a,r5
      000370 C4               [12]  765 	swap	a
      000371 54 F0            [12]  766 	anl	a,#0xf0
      000373 CA               [12]  767 	xch	a,r2
      000374 C4               [12]  768 	swap	a
      000375 CA               [12]  769 	xch	a,r2
      000376 6A               [12]  770 	xrl	a,r2
      000377 CA               [12]  771 	xch	a,r2
      000378 54 F0            [12]  772 	anl	a,#0xf0
      00037A CA               [12]  773 	xch	a,r2
      00037B 6A               [12]  774 	xrl	a,r2
      00037C FB               [12]  775 	mov	r3,a
      00037D EE               [12]  776 	mov	a,r6
      00037E 2A               [12]  777 	add	a,r2
      00037F F5 49            [12]  778 	mov	_BGflash,a
      000381 EF               [12]  779 	mov	a,r7
      000382 3B               [12]  780 	addc	a,r3
      000383 F5 4A            [12]  781 	mov	(_BGflash + 1),a
                                    782 ;	adc.c:72: BG_Voltage_Temp = BGflash * 3/4;
      000385 85 49 18         [24]  783 	mov	__mulint_PARM_2,_BGflash
      000388 85 4A 19         [24]  784 	mov	(__mulint_PARM_2 + 1),(_BGflash + 1)
      00038B 90 00 03         [24]  785 	mov	dptr,#0x0003
      00038E C0 07            [24]  786 	push	ar7
      000390 C0 06            [24]  787 	push	ar6
      000392 12 0A EB         [24]  788 	lcall	__mulint
      000395 AA 82            [24]  789 	mov	r2,dpl
      000397 AB 83            [24]  790 	mov	r3,dph
      000399 D0 06            [24]  791 	pop	ar6
      00039B D0 07            [24]  792 	pop	ar7
      00039D EB               [12]  793 	mov	a,r3
      00039E C3               [12]  794 	clr	c
      00039F 13               [12]  795 	rrc	a
      0003A0 CA               [12]  796 	xch	a,r2
      0003A1 13               [12]  797 	rrc	a
      0003A2 CA               [12]  798 	xch	a,r2
      0003A3 C3               [12]  799 	clr	c
      0003A4 13               [12]  800 	rrc	a
      0003A5 CA               [12]  801 	xch	a,r2
      0003A6 13               [12]  802 	rrc	a
      0003A7 CA               [12]  803 	xch	a,r2
      0003A8 FB               [12]  804 	mov	r3,a
                                    805 ;	adc.c:74: BG_Voltage 	= BG_Voltage_Temp - 33;			// the actually band gap voltage value is similar this value.
      0003A9 EA               [12]  806 	mov	a,r2
      0003AA 24 DF            [12]  807 	add	a,#0xdf
      0003AC F5 46            [12]  808 	mov	_BG_Voltage,a
      0003AE EB               [12]  809 	mov	a,r3
      0003AF 34 FF            [12]  810 	addc	a,#0xff
      0003B1 F5 47            [12]  811 	mov	(_BG_Voltage + 1),a
      0003B3                        812 00102$:
                                    813 ;	adc.c:77: if( BGMark == 0x00 )
      0003B3 E5 48            [12]  814 	mov	a,_BGMark
      0003B5 70 5C            [24]  815 	jnz	00104$
                                    816 ;	adc.c:79: BGLow 		= BGLow & 0x0F;
      0003B7 53 06 0F         [24]  817 	anl	ar6,#0x0f
      0003BA 7F 00            [12]  818 	mov	r7,#0x00
                                    819 ;	adc.c:80: IAPAL 		= 0x0C;
      0003BC 75 A6 0C         [24]  820 	mov	_IAPAL,#0x0c
                                    821 ;	adc.c:81: IAPAH 		= 0x00;
                                    822 ;	1-genFromRTrack replaced	mov	_IAPAH,#0x00
      0003BF 8F A7            [24]  823 	mov	_IAPAH,r7
                                    824 ;	adc.c:82: set_IAPGO;
      0003C1 A2 AF            [12]  825 	mov	c,_EA
      0003C3 92 00            [24]  826 	mov	_BIT_TMP,c
      0003C5 C2 AF            [12]  827 	clr	_EA
      0003C7 75 C7 AA         [24]  828 	mov	_TA,#0xaa
      0003CA 75 C7 55         [24]  829 	mov	_TA,#0x55
      0003CD 43 A4 01         [24]  830 	orl	_IAPTRG,#0x01
      0003D0 A2 00            [12]  831 	mov	c,_BIT_TMP
      0003D2 92 AF            [24]  832 	mov	_EA,c
                                    833 ;	adc.c:83: BGHigh 		= IAPFD;
      0003D4 AC AE            [24]  834 	mov	r4,_IAPFD
      0003D6 7D 00            [12]  835 	mov	r5,#0x00
                                    836 ;	adc.c:85: BGflash 	= (BGHigh << 4) + BGLow;
      0003D8 8C 02            [24]  837 	mov	ar2,r4
      0003DA ED               [12]  838 	mov	a,r5
      0003DB C4               [12]  839 	swap	a
      0003DC 54 F0            [12]  840 	anl	a,#0xf0
      0003DE CA               [12]  841 	xch	a,r2
      0003DF C4               [12]  842 	swap	a
      0003E0 CA               [12]  843 	xch	a,r2
      0003E1 6A               [12]  844 	xrl	a,r2
      0003E2 CA               [12]  845 	xch	a,r2
      0003E3 54 F0            [12]  846 	anl	a,#0xf0
      0003E5 CA               [12]  847 	xch	a,r2
      0003E6 6A               [12]  848 	xrl	a,r2
      0003E7 FB               [12]  849 	mov	r3,a
      0003E8 EE               [12]  850 	mov	a,r6
      0003E9 2A               [12]  851 	add	a,r2
      0003EA F5 49            [12]  852 	mov	_BGflash,a
      0003EC EF               [12]  853 	mov	a,r7
      0003ED 3B               [12]  854 	addc	a,r3
      0003EE F5 4A            [12]  855 	mov	(_BGflash + 1),a
                                    856 ;	adc.c:86: BG_Voltage	= BGflash * 3/4;
      0003F0 85 49 18         [24]  857 	mov	__mulint_PARM_2,_BGflash
      0003F3 85 4A 19         [24]  858 	mov	(__mulint_PARM_2 + 1),(_BGflash + 1)
      0003F6 90 00 03         [24]  859 	mov	dptr,#0x0003
      0003F9 12 0A EB         [24]  860 	lcall	__mulint
      0003FC AA 82            [24]  861 	mov	r2,dpl
      0003FE AB 83            [24]  862 	mov	r3,dph
      000400 8A 46            [24]  863 	mov	_BG_Voltage,r2
      000402 EB               [12]  864 	mov	a,r3
      000403 C3               [12]  865 	clr	c
      000404 13               [12]  866 	rrc	a
      000405 C5 46            [12]  867 	xch	a,_BG_Voltage
      000407 13               [12]  868 	rrc	a
      000408 C5 46            [12]  869 	xch	a,_BG_Voltage
      00040A C3               [12]  870 	clr	c
      00040B 13               [12]  871 	rrc	a
      00040C C5 46            [12]  872 	xch	a,_BG_Voltage
      00040E 13               [12]  873 	rrc	a
      00040F C5 46            [12]  874 	xch	a,_BG_Voltage
      000411 F5 47            [12]  875 	mov	(_BG_Voltage + 1),a
      000413                        876 00104$:
                                    877 ;	adc.c:89: if( BGMark == 0x90 )
      000413 74 90            [12]  878 	mov	a,#0x90
      000415 B5 48 75         [24]  879 	cjne	a,_BGMark,00106$
                                    880 ;	adc.c:91: IAPAL 		= 0x0E;
      000418 75 A6 0E         [24]  881 	mov	_IAPAL,#0x0e
                                    882 ;	adc.c:92: IAPAH 		= 0x00;
      00041B 75 A7 00         [24]  883 	mov	_IAPAH,#0x00
                                    884 ;	adc.c:93: set_IAPGO;
      00041E A2 AF            [12]  885 	mov	c,_EA
      000420 92 00            [24]  886 	mov	_BIT_TMP,c
      000422 C2 AF            [12]  887 	clr	_EA
      000424 75 C7 AA         [24]  888 	mov	_TA,#0xaa
      000427 75 C7 55         [24]  889 	mov	_TA,#0x55
      00042A 43 A4 01         [24]  890 	orl	_IAPTRG,#0x01
      00042D A2 00            [12]  891 	mov	c,_BIT_TMP
      00042F 92 AF            [24]  892 	mov	_EA,c
                                    893 ;	adc.c:94: BGHigh 		= IAPFD;
      000431 AC AE            [24]  894 	mov	r4,_IAPFD
      000433 7D 00            [12]  895 	mov	r5,#0x00
                                    896 ;	adc.c:96: IAPAL 		= 0x0F;
      000435 75 A6 0F         [24]  897 	mov	_IAPAL,#0x0f
                                    898 ;	adc.c:97: IAPAH 		= 0x00;
                                    899 ;	1-genFromRTrack replaced	mov	_IAPAH,#0x00
      000438 8D A7            [24]  900 	mov	_IAPAH,r5
                                    901 ;	adc.c:98: set_IAPGO;
      00043A A2 AF            [12]  902 	mov	c,_EA
      00043C 92 00            [24]  903 	mov	_BIT_TMP,c
      00043E C2 AF            [12]  904 	clr	_EA
      000440 75 C7 AA         [24]  905 	mov	_TA,#0xaa
      000443 75 C7 55         [24]  906 	mov	_TA,#0x55
      000446 43 A4 01         [24]  907 	orl	_IAPTRG,#0x01
      000449 A2 00            [12]  908 	mov	c,_BIT_TMP
      00044B 92 AF            [24]  909 	mov	_EA,c
                                    910 ;	adc.c:99: BGLow 		= IAPFD;
      00044D AE AE            [24]  911 	mov	r6,_IAPFD
                                    912 ;	adc.c:101: BGLow 		= BGLow & 0x0F;
      00044F 53 06 0F         [24]  913 	anl	ar6,#0x0f
      000452 7F 00            [12]  914 	mov	r7,#0x00
                                    915 ;	adc.c:102: BGflash 	= (BGHigh << 4) + BGLow;
      000454 ED               [12]  916 	mov	a,r5
      000455 C4               [12]  917 	swap	a
      000456 54 F0            [12]  918 	anl	a,#0xf0
      000458 CC               [12]  919 	xch	a,r4
      000459 C4               [12]  920 	swap	a
      00045A CC               [12]  921 	xch	a,r4
      00045B 6C               [12]  922 	xrl	a,r4
      00045C CC               [12]  923 	xch	a,r4
      00045D 54 F0            [12]  924 	anl	a,#0xf0
      00045F CC               [12]  925 	xch	a,r4
      000460 6C               [12]  926 	xrl	a,r4
      000461 FD               [12]  927 	mov	r5,a
      000462 EE               [12]  928 	mov	a,r6
      000463 2C               [12]  929 	add	a,r4
      000464 F5 49            [12]  930 	mov	_BGflash,a
      000466 EF               [12]  931 	mov	a,r7
      000467 3D               [12]  932 	addc	a,r5
      000468 F5 4A            [12]  933 	mov	(_BGflash + 1),a
                                    934 ;	adc.c:103: BG_Voltage	= BGflash * 3/4;
      00046A 85 49 18         [24]  935 	mov	__mulint_PARM_2,_BGflash
      00046D 85 4A 19         [24]  936 	mov	(__mulint_PARM_2 + 1),(_BGflash + 1)
      000470 90 00 03         [24]  937 	mov	dptr,#0x0003
      000473 12 0A EB         [24]  938 	lcall	__mulint
      000476 AE 82            [24]  939 	mov	r6,dpl
      000478 AF 83            [24]  940 	mov	r7,dph
      00047A 8E 46            [24]  941 	mov	_BG_Voltage,r6
      00047C EF               [12]  942 	mov	a,r7
      00047D C3               [12]  943 	clr	c
      00047E 13               [12]  944 	rrc	a
      00047F C5 46            [12]  945 	xch	a,_BG_Voltage
      000481 13               [12]  946 	rrc	a
      000482 C5 46            [12]  947 	xch	a,_BG_Voltage
      000484 C3               [12]  948 	clr	c
      000485 13               [12]  949 	rrc	a
      000486 C5 46            [12]  950 	xch	a,_BG_Voltage
      000488 13               [12]  951 	rrc	a
      000489 C5 46            [12]  952 	xch	a,_BG_Voltage
      00048B F5 47            [12]  953 	mov	(_BG_Voltage + 1),a
      00048D                        954 00106$:
                                    955 ;	adc.c:106: clr_IAPEN;
      00048D A2 AF            [12]  956 	mov	c,_EA
      00048F 92 00            [24]  957 	mov	_BIT_TMP,c
      000491 C2 AF            [12]  958 	clr	_EA
      000493 75 C7 AA         [24]  959 	mov	_TA,#0xaa
      000496 75 C7 55         [24]  960 	mov	_TA,#0x55
      000499 53 9F FE         [24]  961 	anl	_CHPCON,#0xfe
      00049C A2 00            [12]  962 	mov	c,_BIT_TMP
      00049E 92 AF            [24]  963 	mov	_EA,c
      0004A0 22               [24]  964 	ret
                                    965 ;------------------------------------------------------------
                                    966 ;Allocation info for local variables in function 'ADCread'
                                    967 ;------------------------------------------------------------
                                    968 ;chan                      Allocated to registers r7 
                                    969 ;res                       Allocated to registers 
                                    970 ;------------------------------------------------------------
                                    971 ;	adc.c:111: unsigned int ADCread( unsigned char chan )
                                    972 ;	-----------------------------------------
                                    973 ;	 function ADCread
                                    974 ;	-----------------------------------------
      0004A1                        975 _ADCread:
      0004A1 AF 82            [24]  976 	mov	r7,dpl
                                    977 ;	adc.c:116: ADCCON0		= (ADCCON0 & 0xF0) | chan;
      0004A3 74 F0            [12]  978 	mov	a,#0xf0
      0004A5 55 E8            [12]  979 	anl	a,_ADCCON0
      0004A7 4F               [12]  980 	orl	a,r7
      0004A8 F5 E8            [12]  981 	mov	_ADCCON0,a
                                    982 ;	adc.c:119: clr_ADCF;
      0004AA C2 EF            [12]  983 	clr	_ADCF
                                    984 ;	adc.c:120: set_ADCS;
      0004AC D2 EE            [12]  985 	setb	_ADCS
                                    986 ;	adc.c:123: while( ADCF == 0 );
      0004AE                        987 00101$:
      0004AE 30 EF FD         [24]  988 	jnb	_ADCF,00101$
                                    989 ;	adc.c:125: res = (ADCRH << 4) + (ADCRL & 0x0F);
      0004B1 AE C3            [24]  990 	mov	r6,_ADCRH
      0004B3 E4               [12]  991 	clr	a
      0004B4 CE               [12]  992 	xch	a,r6
      0004B5 C4               [12]  993 	swap	a
      0004B6 CE               [12]  994 	xch	a,r6
      0004B7 6E               [12]  995 	xrl	a,r6
      0004B8 CE               [12]  996 	xch	a,r6
      0004B9 54 F0            [12]  997 	anl	a,#0xf0
      0004BB CE               [12]  998 	xch	a,r6
      0004BC 6E               [12]  999 	xrl	a,r6
      0004BD FF               [12] 1000 	mov	r7,a
      0004BE 74 0F            [12] 1001 	mov	a,#0x0f
      0004C0 55 C2            [12] 1002 	anl	a,_ADCRL
      0004C2 7C 00            [12] 1003 	mov	r4,#0x00
      0004C4 2E               [12] 1004 	add	a,r6
      0004C5 F5 82            [12] 1005 	mov	dpl,a
      0004C7 EC               [12] 1006 	mov	a,r4
      0004C8 3F               [12] 1007 	addc	a,r7
      0004C9 F5 83            [12] 1008 	mov	dph,a
                                   1009 ;	adc.c:126: return res;
      0004CB 22               [24] 1010 	ret
                                   1011 ;------------------------------------------------------------
                                   1012 ;Allocation info for local variables in function 'ADCproc'
                                   1013 ;------------------------------------------------------------
                                   1014 ;	adc.c:131: void ADCproc( void )
                                   1015 ;	-----------------------------------------
                                   1016 ;	 function ADCproc
                                   1017 ;	-----------------------------------------
      0004CC                       1018 _ADCproc:
                                   1019 ;	adc.c:134: if( ADCstate > 5 ) ADCstate = 0;
      0004CC E5 38            [12] 1020 	mov	a,_ADCstate
      0004CE 24 FA            [12] 1021 	add	a,#0xff - 0x05
      0004D0 50 03            [24] 1022 	jnc	00102$
      0004D2 75 38 00         [24] 1023 	mov	_ADCstate,#0x00
      0004D5                       1024 00102$:
                                   1025 ;	adc.c:136: switch ( ADCstate )
      0004D5 E5 38            [12] 1026 	mov	a,_ADCstate
      0004D7 24 FA            [12] 1027 	add	a,#0xff - 0x05
      0004D9 50 01            [24] 1028 	jnc	00129$
      0004DB 22               [24] 1029 	ret
      0004DC                       1030 00129$:
      0004DC E5 38            [12] 1031 	mov	a,_ADCstate
      0004DE 75 F0 03         [24] 1032 	mov	b,#0x03
      0004E1 A4               [48] 1033 	mul	ab
      0004E2 90 04 E6         [24] 1034 	mov	dptr,#00130$
      0004E5 73               [24] 1035 	jmp	@a+dptr
      0004E6                       1036 00130$:
      0004E6 02 04 F8         [24] 1037 	ljmp	00103$
      0004E9 02 05 03         [24] 1038 	ljmp	00104$
      0004EC 02 05 4B         [24] 1039 	ljmp	00107$
      0004EF 02 05 A6         [24] 1040 	ljmp	00108$
      0004F2 02 05 B1         [24] 1041 	ljmp	00109$
      0004F5 02 05 F9         [24] 1042 	ljmp	00112$
                                   1043 ;	adc.c:138: case 0 : // Start
      0004F8                       1044 00103$:
                                   1045 ;	adc.c:139: ADCsmp	 	= 0;
      0004F8 E4               [12] 1046 	clr	a
      0004F9 F5 3A            [12] 1047 	mov	_ADCsmp,a
      0004FB F5 3B            [12] 1048 	mov	(_ADCsmp + 1),a
                                   1049 ;	adc.c:140: ADCcc	 	= 0;
                                   1050 ;	1-genFromRTrack replaced	mov	_ADCcc,#0x00
      0004FD F5 39            [12] 1051 	mov	_ADCcc,a
                                   1052 ;	adc.c:141: ADCstate 	= 1;
      0004FF 75 38 01         [24] 1053 	mov	_ADCstate,#0x01
                                   1054 ;	adc.c:142: break;
      000502 22               [24] 1055 	ret
                                   1056 ;	adc.c:144: case 1 : // Read 3 samples
      000503                       1057 00104$:
                                   1058 ;	adc.c:147: CKDIV  	= 0x02;
      000503 75 95 02         [24] 1059 	mov	_CKDIV,#0x02
                                   1060 ;	adc.c:149: v1 	= ADCread( 0x08 );
      000506 75 82 08         [24] 1061 	mov	dpl,#0x08
      000509 12 04 A1         [24] 1062 	lcall	_ADCread
      00050C 85 82 32         [24] 1063 	mov	_v1,dpl
      00050F 85 83 33         [24] 1064 	mov	(_v1 + 1),dph
                                   1065 ;	adc.c:150: v2 	= ADCread( 0x08 );
      000512 75 82 08         [24] 1066 	mov	dpl,#0x08
      000515 12 04 A1         [24] 1067 	lcall	_ADCread
      000518 85 82 34         [24] 1068 	mov	_v2,dpl
      00051B 85 83 35         [24] 1069 	mov	(_v2 + 1),dph
                                   1070 ;	adc.c:151: v3	= ADCread( 0x08 );
      00051E 75 82 08         [24] 1071 	mov	dpl,#0x08
      000521 12 04 A1         [24] 1072 	lcall	_ADCread
      000524 85 82 36         [24] 1073 	mov	_v3,dpl
      000527 85 83 37         [24] 1074 	mov	(_v3 + 1),dph
                                   1075 ;	adc.c:154: CKDIV 	= 0x00;
      00052A 75 95 00         [24] 1076 	mov	_CKDIV,#0x00
                                   1077 ;	adc.c:156: ADCsmp	= ADCsmp + median();
      00052D 12 02 97         [24] 1078 	lcall	_median
      000530 AE 82            [24] 1079 	mov	r6,dpl
      000532 AF 83            [24] 1080 	mov	r7,dph
      000534 EE               [12] 1081 	mov	a,r6
      000535 25 3A            [12] 1082 	add	a,_ADCsmp
      000537 F5 3A            [12] 1083 	mov	_ADCsmp,a
      000539 EF               [12] 1084 	mov	a,r7
      00053A 35 3B            [12] 1085 	addc	a,(_ADCsmp + 1)
      00053C F5 3B            [12] 1086 	mov	(_ADCsmp + 1),a
                                   1087 ;	adc.c:158: ADCcc++;
      00053E 05 39            [12] 1088 	inc	_ADCcc
                                   1089 ;	adc.c:159: if ( ADCcc >= 16 )
      000540 74 F0            [12] 1090 	mov	a,#0x100 - 0x10
      000542 25 39            [12] 1091 	add	a,_ADCcc
      000544 40 01            [24] 1092 	jc	00131$
      000546 22               [24] 1093 	ret
      000547                       1094 00131$:
                                   1095 ;	adc.c:162: ADCstate  = 2;
      000547 75 38 02         [24] 1096 	mov	_ADCstate,#0x02
                                   1097 ;	adc.c:164: break;
      00054A 22               [24] 1098 	ret
                                   1099 ;	adc.c:166: case 2 : // Filtering
      00054B                       1100 00107$:
                                   1101 ;	adc.c:168: ADCbg 		= ADCsmp / 16;
      00054B 85 3A 3C         [24] 1102 	mov	_ADCbg,_ADCsmp
      00054E E5 3B            [12] 1103 	mov	a,(_ADCsmp + 1)
      000550 C4               [12] 1104 	swap	a
      000551 C5 3C            [12] 1105 	xch	a,_ADCbg
      000553 C4               [12] 1106 	swap	a
      000554 54 0F            [12] 1107 	anl	a,#0x0f
      000556 65 3C            [12] 1108 	xrl	a,_ADCbg
      000558 C5 3C            [12] 1109 	xch	a,_ADCbg
      00055A 54 0F            [12] 1110 	anl	a,#0x0f
      00055C C5 3C            [12] 1111 	xch	a,_ADCbg
      00055E 65 3C            [12] 1112 	xrl	a,_ADCbg
      000560 C5 3C            [12] 1113 	xch	a,_ADCbg
      000562 F5 3D            [12] 1114 	mov	(_ADCbg + 1),a
                                   1115 ;	adc.c:169: ADCvdd	 	= 0x1000L * BG_Voltage / ADCbg;
      000564 AC 46            [24] 1116 	mov	r4,_BG_Voltage
      000566 AD 47            [24] 1117 	mov	r5,(_BG_Voltage + 1)
      000568 E4               [12] 1118 	clr	a
      000569 FE               [12] 1119 	mov	r6,a
      00056A ED               [12] 1120 	mov	a,r5
      00056B CE               [12] 1121 	xch	a,r6
      00056C C4               [12] 1122 	swap	a
      00056D 54 F0            [12] 1123 	anl	a,#0xf0
      00056F CE               [12] 1124 	xch	a,r6
      000570 C4               [12] 1125 	swap	a
      000571 CE               [12] 1126 	xch	a,r6
      000572 6E               [12] 1127 	xrl	a,r6
      000573 CE               [12] 1128 	xch	a,r6
      000574 54 F0            [12] 1129 	anl	a,#0xf0
      000576 CE               [12] 1130 	xch	a,r6
      000577 6E               [12] 1131 	xrl	a,r6
      000578 FF               [12] 1132 	mov	r7,a
      000579 EC               [12] 1133 	mov	a,r4
      00057A C4               [12] 1134 	swap	a
      00057B 54 F0            [12] 1135 	anl	a,#0xf0
      00057D FD               [12] 1136 	mov	r5,a
      00057E EC               [12] 1137 	mov	a,r4
      00057F C4               [12] 1138 	swap	a
      000580 54 0F            [12] 1139 	anl	a,#0x0f
      000582 4E               [12] 1140 	orl	a,r6
      000583 FE               [12] 1141 	mov	r6,a
      000584 7C 00            [12] 1142 	mov	r4,#0x00
      000586 85 3C 18         [24] 1143 	mov	__divslong_PARM_2,_ADCbg
      000589 85 3D 19         [24] 1144 	mov	(__divslong_PARM_2 + 1),(_ADCbg + 1)
                                   1145 ;	1-genFromRTrack replaced	mov	(__divslong_PARM_2 + 2),#0x00
      00058C 8C 1A            [24] 1146 	mov	(__divslong_PARM_2 + 2),r4
                                   1147 ;	1-genFromRTrack replaced	mov	(__divslong_PARM_2 + 3),#0x00
      00058E 8C 1B            [24] 1148 	mov	(__divslong_PARM_2 + 3),r4
      000590 8C 82            [24] 1149 	mov	dpl,r4
      000592 8D 83            [24] 1150 	mov	dph,r5
      000594 8E F0            [24] 1151 	mov	b,r6
      000596 EF               [12] 1152 	mov	a,r7
      000597 12 0B C3         [24] 1153 	lcall	__divslong
      00059A AC 82            [24] 1154 	mov	r4,dpl
      00059C AD 83            [24] 1155 	mov	r5,dph
      00059E 8C 44            [24] 1156 	mov	_ADCvdd,r4
      0005A0 8D 45            [24] 1157 	mov	(_ADCvdd + 1),r5
                                   1158 ;	adc.c:172: ADCstate = 3;
      0005A2 75 38 03         [24] 1159 	mov	_ADCstate,#0x03
                                   1160 ;	adc.c:173: break;
      0005A5 22               [24] 1161 	ret
                                   1162 ;	adc.c:175: case 3 : // Start
      0005A6                       1163 00108$:
                                   1164 ;	adc.c:177: ADCsmp	 	= 0;
      0005A6 E4               [12] 1165 	clr	a
      0005A7 F5 3A            [12] 1166 	mov	_ADCsmp,a
      0005A9 F5 3B            [12] 1167 	mov	(_ADCsmp + 1),a
                                   1168 ;	adc.c:178: ADCcc	 	= 0;
                                   1169 ;	1-genFromRTrack replaced	mov	_ADCcc,#0x00
      0005AB F5 39            [12] 1170 	mov	_ADCcc,a
                                   1171 ;	adc.c:179: ADCstate 	= 4;
      0005AD 75 38 04         [24] 1172 	mov	_ADCstate,#0x04
                                   1173 ;	adc.c:180: break;
      0005B0 22               [24] 1174 	ret
                                   1175 ;	adc.c:182: case 4 : // Read 3 samples
      0005B1                       1176 00109$:
                                   1177 ;	adc.c:184: CKDIV  	= 0x02;
      0005B1 75 95 02         [24] 1178 	mov	_CKDIV,#0x02
                                   1179 ;	adc.c:186: v1 = ADCread( 0x06 );
      0005B4 75 82 06         [24] 1180 	mov	dpl,#0x06
      0005B7 12 04 A1         [24] 1181 	lcall	_ADCread
      0005BA 85 82 32         [24] 1182 	mov	_v1,dpl
      0005BD 85 83 33         [24] 1183 	mov	(_v1 + 1),dph
                                   1184 ;	adc.c:187: v2 = ADCread( 0x06 );
      0005C0 75 82 06         [24] 1185 	mov	dpl,#0x06
      0005C3 12 04 A1         [24] 1186 	lcall	_ADCread
      0005C6 85 82 34         [24] 1187 	mov	_v2,dpl
      0005C9 85 83 35         [24] 1188 	mov	(_v2 + 1),dph
                                   1189 ;	adc.c:188: v3 = ADCread( 0x06 );
      0005CC 75 82 06         [24] 1190 	mov	dpl,#0x06
      0005CF 12 04 A1         [24] 1191 	lcall	_ADCread
      0005D2 85 82 36         [24] 1192 	mov	_v3,dpl
      0005D5 85 83 37         [24] 1193 	mov	(_v3 + 1),dph
                                   1194 ;	adc.c:191: CKDIV 	= 0x00;
      0005D8 75 95 00         [24] 1195 	mov	_CKDIV,#0x00
                                   1196 ;	adc.c:193: ADCsmp   = ADCsmp + median();
      0005DB 12 02 97         [24] 1197 	lcall	_median
      0005DE AE 82            [24] 1198 	mov	r6,dpl
      0005E0 AF 83            [24] 1199 	mov	r7,dph
      0005E2 EE               [12] 1200 	mov	a,r6
      0005E3 25 3A            [12] 1201 	add	a,_ADCsmp
      0005E5 F5 3A            [12] 1202 	mov	_ADCsmp,a
      0005E7 EF               [12] 1203 	mov	a,r7
      0005E8 35 3B            [12] 1204 	addc	a,(_ADCsmp + 1)
      0005EA F5 3B            [12] 1205 	mov	(_ADCsmp + 1),a
                                   1206 ;	adc.c:195: ADCcc++;
      0005EC 05 39            [12] 1207 	inc	_ADCcc
                                   1208 ;	adc.c:196: if ( ADCcc >= 16 )
      0005EE 74 F0            [12] 1209 	mov	a,#0x100 - 0x10
      0005F0 25 39            [12] 1210 	add	a,_ADCcc
      0005F2 40 01            [24] 1211 	jc	00132$
      0005F4 22               [24] 1212 	ret
      0005F5                       1213 00132$:
                                   1214 ;	adc.c:199: ADCstate  = 5;
      0005F5 75 38 05         [24] 1215 	mov	_ADCstate,#0x05
                                   1216 ;	adc.c:201: break;
      0005F8 22               [24] 1217 	ret
                                   1218 ;	adc.c:203: case 5 : // Filtering
      0005F9                       1219 00112$:
                                   1220 ;	adc.c:205: ADCch6 = ADCsmp / 16;
      0005F9 85 3A 40         [24] 1221 	mov	_ADCch6,_ADCsmp
      0005FC E5 3B            [12] 1222 	mov	a,(_ADCsmp + 1)
      0005FE C4               [12] 1223 	swap	a
      0005FF C5 40            [12] 1224 	xch	a,_ADCch6
      000601 C4               [12] 1225 	swap	a
      000602 54 0F            [12] 1226 	anl	a,#0x0f
      000604 65 40            [12] 1227 	xrl	a,_ADCch6
      000606 C5 40            [12] 1228 	xch	a,_ADCch6
      000608 54 0F            [12] 1229 	anl	a,#0x0f
      00060A C5 40            [12] 1230 	xch	a,_ADCch6
      00060C 65 40            [12] 1231 	xrl	a,_ADCch6
      00060E C5 40            [12] 1232 	xch	a,_ADCch6
      000610 F5 41            [12] 1233 	mov	(_ADCch6 + 1),a
                                   1234 ;	adc.c:208: ADCv6  = 324L * (ADCch6 + 6) / 1000 * ADCvdd / 0x1000; 
      000612 74 06            [12] 1235 	mov	a,#0x06
      000614 25 40            [12] 1236 	add	a,_ADCch6
      000616 FE               [12] 1237 	mov	r6,a
      000617 E4               [12] 1238 	clr	a
      000618 35 41            [12] 1239 	addc	a,(_ADCch6 + 1)
      00061A FF               [12] 1240 	mov	r7,a
      00061B 8E 18            [24] 1241 	mov	__mullong_PARM_2,r6
      00061D 8F 19            [24] 1242 	mov	(__mullong_PARM_2 + 1),r7
      00061F 75 1A 00         [24] 1243 	mov	(__mullong_PARM_2 + 2),#0x00
      000622 75 1B 00         [24] 1244 	mov	(__mullong_PARM_2 + 3),#0x00
      000625 90 01 44         [24] 1245 	mov	dptr,#0x0144
      000628 E4               [12] 1246 	clr	a
      000629 F5 F0            [12] 1247 	mov	b,a
      00062B 12 0B 08         [24] 1248 	lcall	__mullong
      00062E AC 82            [24] 1249 	mov	r4,dpl
      000630 AD 83            [24] 1250 	mov	r5,dph
      000632 AE F0            [24] 1251 	mov	r6,b
      000634 FF               [12] 1252 	mov	r7,a
      000635 75 18 E8         [24] 1253 	mov	__divslong_PARM_2,#0xe8
      000638 75 19 03         [24] 1254 	mov	(__divslong_PARM_2 + 1),#0x03
      00063B E4               [12] 1255 	clr	a
      00063C F5 1A            [12] 1256 	mov	(__divslong_PARM_2 + 2),a
      00063E F5 1B            [12] 1257 	mov	(__divslong_PARM_2 + 3),a
      000640 8C 82            [24] 1258 	mov	dpl,r4
      000642 8D 83            [24] 1259 	mov	dph,r5
      000644 8E F0            [24] 1260 	mov	b,r6
      000646 EF               [12] 1261 	mov	a,r7
      000647 12 0B C3         [24] 1262 	lcall	__divslong
      00064A 85 44 18         [24] 1263 	mov	__mullong_PARM_2,_ADCvdd
      00064D 85 45 19         [24] 1264 	mov	(__mullong_PARM_2 + 1),(_ADCvdd + 1)
      000650 75 1A 00         [24] 1265 	mov	(__mullong_PARM_2 + 2),#0x00
      000653 75 1B 00         [24] 1266 	mov	(__mullong_PARM_2 + 3),#0x00
      000656 12 0B 08         [24] 1267 	lcall	__mullong
      000659 AC 82            [24] 1268 	mov	r4,dpl
      00065B AD 83            [24] 1269 	mov	r5,dph
      00065D AE F0            [24] 1270 	mov	r6,b
      00065F FF               [12] 1271 	mov	r7,a
      000660 E4               [12] 1272 	clr	a
      000661 F5 18            [12] 1273 	mov	__divslong_PARM_2,a
      000663 75 19 10         [24] 1274 	mov	(__divslong_PARM_2 + 1),#0x10
      000666 F5 1A            [12] 1275 	mov	(__divslong_PARM_2 + 2),a
      000668 F5 1B            [12] 1276 	mov	(__divslong_PARM_2 + 3),a
      00066A 8C 82            [24] 1277 	mov	dpl,r4
      00066C 8D 83            [24] 1278 	mov	dph,r5
      00066E 8E F0            [24] 1279 	mov	b,r6
      000670 EF               [12] 1280 	mov	a,r7
      000671 12 0B C3         [24] 1281 	lcall	__divslong
      000674 AC 82            [24] 1282 	mov	r4,dpl
      000676 AD 83            [24] 1283 	mov	r5,dph
      000678 8C 42            [24] 1284 	mov	_ADCv6,r4
      00067A 8D 43            [24] 1285 	mov	(_ADCv6 + 1),r5
                                   1286 ;	adc.c:214: ADCstate = 0;
      00067C 75 38 00         [24] 1287 	mov	_ADCstate,#0x00
                                   1288 ;	adc.c:216: }
      00067F 22               [24] 1289 	ret
                                   1290 ;------------------------------------------------------------
                                   1291 ;Allocation info for local variables in function 'ADCinit'
                                   1292 ;------------------------------------------------------------
                                   1293 ;	adc.c:221: void	ADCinit( void )
                                   1294 ;	-----------------------------------------
                                   1295 ;	 function ADCinit
                                   1296 ;	-----------------------------------------
      000680                       1297 _ADCinit:
                                   1298 ;	adc.c:224: ADCCON1		|= SET_BIT0;
      000680 43 E1 01         [24] 1299 	orl	_ADCCON1,#0x01
                                   1300 ;	adc.c:225: ADCstate 	 = 0;
      000683 75 38 00         [24] 1301 	mov	_ADCstate,#0x00
      000686 22               [24] 1302 	ret
                                   1303 	.area CSEG    (CODE)
                                   1304 	.area CONST   (CODE)
                                   1305 	.area XINIT   (CODE)
                                   1306 	.area CABS    (ABS,CODE)
