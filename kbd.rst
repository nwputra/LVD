                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ANSI-C Compiler
                                      3 ; Version 3.6.0 #9615 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module kbd
                                      6 	.optsdcc -mmcs51 --model-small
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _MOSI
                                     12 	.globl _P00
                                     13 	.globl _MISO
                                     14 	.globl _P01
                                     15 	.globl _RXD_1
                                     16 	.globl _P02
                                     17 	.globl _P03
                                     18 	.globl _STADC
                                     19 	.globl _P04
                                     20 	.globl _P05
                                     21 	.globl _TXD
                                     22 	.globl _P06
                                     23 	.globl _RXD
                                     24 	.globl _P07
                                     25 	.globl _IT0
                                     26 	.globl _IE0
                                     27 	.globl _IT1
                                     28 	.globl _IE1
                                     29 	.globl _TR0
                                     30 	.globl _TF0
                                     31 	.globl _TR1
                                     32 	.globl _TF1
                                     33 	.globl _P10
                                     34 	.globl _P11
                                     35 	.globl _P12
                                     36 	.globl _SCL
                                     37 	.globl _P13
                                     38 	.globl _SDA
                                     39 	.globl _P14
                                     40 	.globl _P15
                                     41 	.globl _TXD_1
                                     42 	.globl _P16
                                     43 	.globl _P17
                                     44 	.globl _RI
                                     45 	.globl _TI
                                     46 	.globl _RB8
                                     47 	.globl _TB8
                                     48 	.globl _REN
                                     49 	.globl _SM2
                                     50 	.globl _SM1
                                     51 	.globl _FE
                                     52 	.globl _SM0
                                     53 	.globl _P20
                                     54 	.globl _EX0
                                     55 	.globl _ET0
                                     56 	.globl _EX1
                                     57 	.globl _ET1
                                     58 	.globl _ES
                                     59 	.globl _EBOD
                                     60 	.globl _EADC
                                     61 	.globl _EA
                                     62 	.globl _P30
                                     63 	.globl _PX0
                                     64 	.globl _PT0
                                     65 	.globl _PX1
                                     66 	.globl _PT1
                                     67 	.globl _PS
                                     68 	.globl _PBOD
                                     69 	.globl _PADC
                                     70 	.globl _I2CPX
                                     71 	.globl _AA
                                     72 	.globl _SI
                                     73 	.globl _STO
                                     74 	.globl _STA
                                     75 	.globl _I2CEN
                                     76 	.globl _CM_RL2
                                     77 	.globl _TR2
                                     78 	.globl _TF2
                                     79 	.globl _P
                                     80 	.globl _OV
                                     81 	.globl _RS0
                                     82 	.globl _RS1
                                     83 	.globl _F0
                                     84 	.globl _AC
                                     85 	.globl _CY
                                     86 	.globl _CLRPWM
                                     87 	.globl _PWMF
                                     88 	.globl _LOAD
                                     89 	.globl _PWMRUN
                                     90 	.globl _ADCHS0
                                     91 	.globl _ADCHS1
                                     92 	.globl _ADCHS2
                                     93 	.globl _ADCHS3
                                     94 	.globl _ETGSEL0
                                     95 	.globl _ETGSEL1
                                     96 	.globl _ADCS
                                     97 	.globl _ADCF
                                     98 	.globl _RI_1
                                     99 	.globl _TI_1
                                    100 	.globl _RB8_1
                                    101 	.globl _TB8_1
                                    102 	.globl _REN_1
                                    103 	.globl _SM2_1
                                    104 	.globl _SM1_1
                                    105 	.globl _FE_1
                                    106 	.globl _SM0_1
                                    107 	.globl _EIPH1
                                    108 	.globl _EIP1
                                    109 	.globl _PMD
                                    110 	.globl _PMEN
                                    111 	.globl _PDTCNT
                                    112 	.globl _PDTEN
                                    113 	.globl _SCON_1
                                    114 	.globl _EIPH
                                    115 	.globl _AINDIDS
                                    116 	.globl _SPDR
                                    117 	.globl _SPSR
                                    118 	.globl _SPCR2
                                    119 	.globl _SPCR
                                    120 	.globl _CAPCON4
                                    121 	.globl _CAPCON3
                                    122 	.globl _B
                                    123 	.globl _EIP
                                    124 	.globl _C2H
                                    125 	.globl _C2L
                                    126 	.globl _PIF
                                    127 	.globl _PIPEN
                                    128 	.globl _PINEN
                                    129 	.globl _PICON
                                    130 	.globl _ADCCON0
                                    131 	.globl _C1H
                                    132 	.globl _C1L
                                    133 	.globl _C0H
                                    134 	.globl _C0L
                                    135 	.globl _ADCDLY
                                    136 	.globl _ADCCON2
                                    137 	.globl _ADCCON1
                                    138 	.globl _ACC
                                    139 	.globl _PWMCON1
                                    140 	.globl _PIOCON0
                                    141 	.globl _PWM3L
                                    142 	.globl _PWM2L
                                    143 	.globl _PWM1L
                                    144 	.globl _PWM0L
                                    145 	.globl _PWMPL
                                    146 	.globl _PWMCON0
                                    147 	.globl _FBD
                                    148 	.globl _PNP
                                    149 	.globl _PWM3H
                                    150 	.globl _PWM2H
                                    151 	.globl _PWM1H
                                    152 	.globl _PWM0H
                                    153 	.globl _PWMPH
                                    154 	.globl _PSW
                                    155 	.globl _ADCMPH
                                    156 	.globl _ADCMPL
                                    157 	.globl _PWM5L
                                    158 	.globl _TH2
                                    159 	.globl _PWM4L
                                    160 	.globl _TL2
                                    161 	.globl _RCMP2H
                                    162 	.globl _RCMP2L
                                    163 	.globl _T2MOD
                                    164 	.globl _T2CON
                                    165 	.globl _TA
                                    166 	.globl _PIOCON1
                                    167 	.globl _RH3
                                    168 	.globl _PWM5H
                                    169 	.globl _RL3
                                    170 	.globl _PWM4H
                                    171 	.globl _T3CON
                                    172 	.globl _ADCRH
                                    173 	.globl _ADCRL
                                    174 	.globl _I2ADDR
                                    175 	.globl _I2CON
                                    176 	.globl _I2TOC
                                    177 	.globl _I2CLK
                                    178 	.globl _I2STAT
                                    179 	.globl _I2DAT
                                    180 	.globl _SADDR_1
                                    181 	.globl _SADEN_1
                                    182 	.globl _SADEN
                                    183 	.globl _IP
                                    184 	.globl _PWMINTC
                                    185 	.globl _IPH
                                    186 	.globl _P2S
                                    187 	.globl _P1SR
                                    188 	.globl _P1M2
                                    189 	.globl _P1S
                                    190 	.globl _P1M1
                                    191 	.globl _P0SR
                                    192 	.globl _P0M2
                                    193 	.globl _P0S
                                    194 	.globl _P0M1
                                    195 	.globl _P3
                                    196 	.globl _IAPCN
                                    197 	.globl _IAPFD
                                    198 	.globl _P3SR
                                    199 	.globl _P3M2
                                    200 	.globl _P3S
                                    201 	.globl _P3M1
                                    202 	.globl _BODCON1
                                    203 	.globl _WDCON
                                    204 	.globl _SADDR
                                    205 	.globl _IE
                                    206 	.globl _IAPAH
                                    207 	.globl _IAPAL
                                    208 	.globl _IAPUEN
                                    209 	.globl _IAPTRG
                                    210 	.globl _BODCON0
                                    211 	.globl _AUXR1
                                    212 	.globl _P2
                                    213 	.globl _CHPCON
                                    214 	.globl _EIE1
                                    215 	.globl _EIE
                                    216 	.globl _SBUF_1
                                    217 	.globl _SBUF
                                    218 	.globl _SCON
                                    219 	.globl _CKEN
                                    220 	.globl _CKSWT
                                    221 	.globl _CKDIV
                                    222 	.globl _CAPCON2
                                    223 	.globl _CAPCON1
                                    224 	.globl _CAPCON0
                                    225 	.globl _SFRS
                                    226 	.globl _P1
                                    227 	.globl _WKCON
                                    228 	.globl _CKCON
                                    229 	.globl _TH1
                                    230 	.globl _TH0
                                    231 	.globl _TL1
                                    232 	.globl _TL0
                                    233 	.globl _TMOD
                                    234 	.globl _TCON
                                    235 	.globl _PCON
                                    236 	.globl _RWK
                                    237 	.globl _RCTRIM1
                                    238 	.globl _RCTRIM0
                                    239 	.globl _DPH
                                    240 	.globl _DPL
                                    241 	.globl _SP
                                    242 	.globl _P0
                                    243 	.globl _Rbtncnt
                                    244 	.globl _Lbtncnt
                                    245 	.globl _LShortMake
                                    246 	.globl _LLongMake
                                    247 	.globl _RShortMake
                                    248 	.globl _RLongMake
                                    249 	.globl _KBDinit
                                    250 	.globl _KBDproc
                                    251 ;--------------------------------------------------------
                                    252 ; special function registers
                                    253 ;--------------------------------------------------------
                                    254 	.area RSEG    (ABS,DATA)
      000000                        255 	.org 0x0000
                           000080   256 _P0	=	0x0080
                           000081   257 _SP	=	0x0081
                           000082   258 _DPL	=	0x0082
                           000083   259 _DPH	=	0x0083
                           000084   260 _RCTRIM0	=	0x0084
                           000085   261 _RCTRIM1	=	0x0085
                           000086   262 _RWK	=	0x0086
                           000087   263 _PCON	=	0x0087
                           000088   264 _TCON	=	0x0088
                           000089   265 _TMOD	=	0x0089
                           00008A   266 _TL0	=	0x008a
                           00008B   267 _TL1	=	0x008b
                           00008C   268 _TH0	=	0x008c
                           00008D   269 _TH1	=	0x008d
                           00008E   270 _CKCON	=	0x008e
                           00008F   271 _WKCON	=	0x008f
                           000090   272 _P1	=	0x0090
                           000091   273 _SFRS	=	0x0091
                           000092   274 _CAPCON0	=	0x0092
                           000093   275 _CAPCON1	=	0x0093
                           000094   276 _CAPCON2	=	0x0094
                           000095   277 _CKDIV	=	0x0095
                           000096   278 _CKSWT	=	0x0096
                           000097   279 _CKEN	=	0x0097
                           000098   280 _SCON	=	0x0098
                           000099   281 _SBUF	=	0x0099
                           00009A   282 _SBUF_1	=	0x009a
                           00009B   283 _EIE	=	0x009b
                           00009C   284 _EIE1	=	0x009c
                           00009F   285 _CHPCON	=	0x009f
                           0000A0   286 _P2	=	0x00a0
                           0000A2   287 _AUXR1	=	0x00a2
                           0000A3   288 _BODCON0	=	0x00a3
                           0000A4   289 _IAPTRG	=	0x00a4
                           0000A5   290 _IAPUEN	=	0x00a5
                           0000A6   291 _IAPAL	=	0x00a6
                           0000A7   292 _IAPAH	=	0x00a7
                           0000A8   293 _IE	=	0x00a8
                           0000A9   294 _SADDR	=	0x00a9
                           0000AA   295 _WDCON	=	0x00aa
                           0000AB   296 _BODCON1	=	0x00ab
                           0000AC   297 _P3M1	=	0x00ac
                           0000AC   298 _P3S	=	0x00ac
                           0000AD   299 _P3M2	=	0x00ad
                           0000AD   300 _P3SR	=	0x00ad
                           0000AE   301 _IAPFD	=	0x00ae
                           0000AF   302 _IAPCN	=	0x00af
                           0000B0   303 _P3	=	0x00b0
                           0000B1   304 _P0M1	=	0x00b1
                           0000B1   305 _P0S	=	0x00b1
                           0000B2   306 _P0M2	=	0x00b2
                           0000B2   307 _P0SR	=	0x00b2
                           0000B3   308 _P1M1	=	0x00b3
                           0000B3   309 _P1S	=	0x00b3
                           0000B4   310 _P1M2	=	0x00b4
                           0000B4   311 _P1SR	=	0x00b4
                           0000B5   312 _P2S	=	0x00b5
                           0000B7   313 _IPH	=	0x00b7
                           0000B7   314 _PWMINTC	=	0x00b7
                           0000B8   315 _IP	=	0x00b8
                           0000B9   316 _SADEN	=	0x00b9
                           0000BA   317 _SADEN_1	=	0x00ba
                           0000BB   318 _SADDR_1	=	0x00bb
                           0000BC   319 _I2DAT	=	0x00bc
                           0000BD   320 _I2STAT	=	0x00bd
                           0000BE   321 _I2CLK	=	0x00be
                           0000BF   322 _I2TOC	=	0x00bf
                           0000C0   323 _I2CON	=	0x00c0
                           0000C1   324 _I2ADDR	=	0x00c1
                           0000C2   325 _ADCRL	=	0x00c2
                           0000C3   326 _ADCRH	=	0x00c3
                           0000C4   327 _T3CON	=	0x00c4
                           0000C4   328 _PWM4H	=	0x00c4
                           0000C5   329 _RL3	=	0x00c5
                           0000C5   330 _PWM5H	=	0x00c5
                           0000C6   331 _RH3	=	0x00c6
                           0000C6   332 _PIOCON1	=	0x00c6
                           0000C7   333 _TA	=	0x00c7
                           0000C8   334 _T2CON	=	0x00c8
                           0000C9   335 _T2MOD	=	0x00c9
                           0000CA   336 _RCMP2L	=	0x00ca
                           0000CB   337 _RCMP2H	=	0x00cb
                           0000CC   338 _TL2	=	0x00cc
                           0000CC   339 _PWM4L	=	0x00cc
                           0000CD   340 _TH2	=	0x00cd
                           0000CD   341 _PWM5L	=	0x00cd
                           0000CE   342 _ADCMPL	=	0x00ce
                           0000CF   343 _ADCMPH	=	0x00cf
                           0000D0   344 _PSW	=	0x00d0
                           0000D1   345 _PWMPH	=	0x00d1
                           0000D2   346 _PWM0H	=	0x00d2
                           0000D3   347 _PWM1H	=	0x00d3
                           0000D4   348 _PWM2H	=	0x00d4
                           0000D5   349 _PWM3H	=	0x00d5
                           0000D6   350 _PNP	=	0x00d6
                           0000D7   351 _FBD	=	0x00d7
                           0000D8   352 _PWMCON0	=	0x00d8
                           0000D9   353 _PWMPL	=	0x00d9
                           0000DA   354 _PWM0L	=	0x00da
                           0000DB   355 _PWM1L	=	0x00db
                           0000DC   356 _PWM2L	=	0x00dc
                           0000DD   357 _PWM3L	=	0x00dd
                           0000DE   358 _PIOCON0	=	0x00de
                           0000DF   359 _PWMCON1	=	0x00df
                           0000E0   360 _ACC	=	0x00e0
                           0000E1   361 _ADCCON1	=	0x00e1
                           0000E2   362 _ADCCON2	=	0x00e2
                           0000E3   363 _ADCDLY	=	0x00e3
                           0000E4   364 _C0L	=	0x00e4
                           0000E5   365 _C0H	=	0x00e5
                           0000E6   366 _C1L	=	0x00e6
                           0000E7   367 _C1H	=	0x00e7
                           0000E8   368 _ADCCON0	=	0x00e8
                           0000E9   369 _PICON	=	0x00e9
                           0000EA   370 _PINEN	=	0x00ea
                           0000EB   371 _PIPEN	=	0x00eb
                           0000EC   372 _PIF	=	0x00ec
                           0000ED   373 _C2L	=	0x00ed
                           0000EE   374 _C2H	=	0x00ee
                           0000EF   375 _EIP	=	0x00ef
                           0000F0   376 _B	=	0x00f0
                           0000F1   377 _CAPCON3	=	0x00f1
                           0000F2   378 _CAPCON4	=	0x00f2
                           0000F3   379 _SPCR	=	0x00f3
                           0000F3   380 _SPCR2	=	0x00f3
                           0000F4   381 _SPSR	=	0x00f4
                           0000F5   382 _SPDR	=	0x00f5
                           0000F6   383 _AINDIDS	=	0x00f6
                           0000F7   384 _EIPH	=	0x00f7
                           0000F8   385 _SCON_1	=	0x00f8
                           0000F9   386 _PDTEN	=	0x00f9
                           0000FA   387 _PDTCNT	=	0x00fa
                           0000FB   388 _PMEN	=	0x00fb
                           0000FC   389 _PMD	=	0x00fc
                           0000FE   390 _EIP1	=	0x00fe
                           0000FF   391 _EIPH1	=	0x00ff
                                    392 ;--------------------------------------------------------
                                    393 ; special function bits
                                    394 ;--------------------------------------------------------
                                    395 	.area RSEG    (ABS,DATA)
      000000                        396 	.org 0x0000
                           0000FF   397 _SM0_1	=	0x00ff
                           0000FF   398 _FE_1	=	0x00ff
                           0000FE   399 _SM1_1	=	0x00fe
                           0000FD   400 _SM2_1	=	0x00fd
                           0000FC   401 _REN_1	=	0x00fc
                           0000FB   402 _TB8_1	=	0x00fb
                           0000FA   403 _RB8_1	=	0x00fa
                           0000F9   404 _TI_1	=	0x00f9
                           0000F8   405 _RI_1	=	0x00f8
                           0000EF   406 _ADCF	=	0x00ef
                           0000EE   407 _ADCS	=	0x00ee
                           0000ED   408 _ETGSEL1	=	0x00ed
                           0000EC   409 _ETGSEL0	=	0x00ec
                           0000EB   410 _ADCHS3	=	0x00eb
                           0000EA   411 _ADCHS2	=	0x00ea
                           0000E9   412 _ADCHS1	=	0x00e9
                           0000E8   413 _ADCHS0	=	0x00e8
                           0000DF   414 _PWMRUN	=	0x00df
                           0000DE   415 _LOAD	=	0x00de
                           0000DD   416 _PWMF	=	0x00dd
                           0000DC   417 _CLRPWM	=	0x00dc
                           0000D7   418 _CY	=	0x00d7
                           0000D6   419 _AC	=	0x00d6
                           0000D5   420 _F0	=	0x00d5
                           0000D4   421 _RS1	=	0x00d4
                           0000D3   422 _RS0	=	0x00d3
                           0000D2   423 _OV	=	0x00d2
                           0000D0   424 _P	=	0x00d0
                           0000CF   425 _TF2	=	0x00cf
                           0000CA   426 _TR2	=	0x00ca
                           0000C8   427 _CM_RL2	=	0x00c8
                           0000C6   428 _I2CEN	=	0x00c6
                           0000C5   429 _STA	=	0x00c5
                           0000C4   430 _STO	=	0x00c4
                           0000C3   431 _SI	=	0x00c3
                           0000C2   432 _AA	=	0x00c2
                           0000C0   433 _I2CPX	=	0x00c0
                           0000BE   434 _PADC	=	0x00be
                           0000BD   435 _PBOD	=	0x00bd
                           0000BC   436 _PS	=	0x00bc
                           0000BB   437 _PT1	=	0x00bb
                           0000BA   438 _PX1	=	0x00ba
                           0000B9   439 _PT0	=	0x00b9
                           0000B8   440 _PX0	=	0x00b8
                           0000B0   441 _P30	=	0x00b0
                           0000AF   442 _EA	=	0x00af
                           0000AE   443 _EADC	=	0x00ae
                           0000AD   444 _EBOD	=	0x00ad
                           0000AC   445 _ES	=	0x00ac
                           0000AB   446 _ET1	=	0x00ab
                           0000AA   447 _EX1	=	0x00aa
                           0000A9   448 _ET0	=	0x00a9
                           0000A8   449 _EX0	=	0x00a8
                           0000A0   450 _P20	=	0x00a0
                           00009F   451 _SM0	=	0x009f
                           00009F   452 _FE	=	0x009f
                           00009E   453 _SM1	=	0x009e
                           00009D   454 _SM2	=	0x009d
                           00009C   455 _REN	=	0x009c
                           00009B   456 _TB8	=	0x009b
                           00009A   457 _RB8	=	0x009a
                           000099   458 _TI	=	0x0099
                           000098   459 _RI	=	0x0098
                           000097   460 _P17	=	0x0097
                           000096   461 _P16	=	0x0096
                           000096   462 _TXD_1	=	0x0096
                           000095   463 _P15	=	0x0095
                           000094   464 _P14	=	0x0094
                           000094   465 _SDA	=	0x0094
                           000093   466 _P13	=	0x0093
                           000093   467 _SCL	=	0x0093
                           000092   468 _P12	=	0x0092
                           000091   469 _P11	=	0x0091
                           000090   470 _P10	=	0x0090
                           00008F   471 _TF1	=	0x008f
                           00008E   472 _TR1	=	0x008e
                           00008D   473 _TF0	=	0x008d
                           00008C   474 _TR0	=	0x008c
                           00008B   475 _IE1	=	0x008b
                           00008A   476 _IT1	=	0x008a
                           000089   477 _IE0	=	0x0089
                           000088   478 _IT0	=	0x0088
                           000087   479 _P07	=	0x0087
                           000087   480 _RXD	=	0x0087
                           000086   481 _P06	=	0x0086
                           000086   482 _TXD	=	0x0086
                           000085   483 _P05	=	0x0085
                           000084   484 _P04	=	0x0084
                           000084   485 _STADC	=	0x0084
                           000083   486 _P03	=	0x0083
                           000082   487 _P02	=	0x0082
                           000082   488 _RXD_1	=	0x0082
                           000081   489 _P01	=	0x0081
                           000081   490 _MISO	=	0x0081
                           000080   491 _P00	=	0x0080
                           000080   492 _MOSI	=	0x0080
                                    493 ;--------------------------------------------------------
                                    494 ; overlayable register banks
                                    495 ;--------------------------------------------------------
                                    496 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        497 	.ds 8
                                    498 ;--------------------------------------------------------
                                    499 ; internal ram data
                                    500 ;--------------------------------------------------------
                                    501 	.area DSEG    (DATA)
      000010                        502 _Lbtncnt::
      000010                        503 	.ds 2
      000012                        504 _Rbtncnt::
      000012                        505 	.ds 2
                                    506 ;--------------------------------------------------------
                                    507 ; overlayable items in internal ram 
                                    508 ;--------------------------------------------------------
                                    509 ;--------------------------------------------------------
                                    510 ; indirectly addressable internal ram data
                                    511 ;--------------------------------------------------------
                                    512 	.area ISEG    (DATA)
                                    513 ;--------------------------------------------------------
                                    514 ; absolute internal ram data
                                    515 ;--------------------------------------------------------
                                    516 	.area IABS    (ABS,DATA)
                                    517 	.area IABS    (ABS,DATA)
                                    518 ;--------------------------------------------------------
                                    519 ; bit data
                                    520 ;--------------------------------------------------------
                                    521 	.area BSEG    (BIT)
                                    522 ;--------------------------------------------------------
                                    523 ; paged external ram data
                                    524 ;--------------------------------------------------------
                                    525 	.area PSEG    (PAG,XDATA)
                                    526 ;--------------------------------------------------------
                                    527 ; external ram data
                                    528 ;--------------------------------------------------------
                                    529 	.area XSEG    (XDATA)
                                    530 ;--------------------------------------------------------
                                    531 ; absolute external ram data
                                    532 ;--------------------------------------------------------
                                    533 	.area XABS    (ABS,XDATA)
                                    534 ;--------------------------------------------------------
                                    535 ; external initialized ram data
                                    536 ;--------------------------------------------------------
                                    537 	.area XISEG   (XDATA)
                                    538 	.area HOME    (CODE)
                                    539 	.area GSINIT0 (CODE)
                                    540 	.area GSINIT1 (CODE)
                                    541 	.area GSINIT2 (CODE)
                                    542 	.area GSINIT3 (CODE)
                                    543 	.area GSINIT4 (CODE)
                                    544 	.area GSINIT5 (CODE)
                                    545 	.area GSINIT  (CODE)
                                    546 	.area GSFINAL (CODE)
                                    547 	.area CSEG    (CODE)
                                    548 ;--------------------------------------------------------
                                    549 ; global & static initialisations
                                    550 ;--------------------------------------------------------
                                    551 	.area HOME    (CODE)
                                    552 	.area GSINIT  (CODE)
                                    553 	.area GSFINAL (CODE)
                                    554 	.area GSINIT  (CODE)
                                    555 ;--------------------------------------------------------
                                    556 ; Home
                                    557 ;--------------------------------------------------------
                                    558 	.area HOME    (CODE)
                                    559 	.area HOME    (CODE)
                                    560 ;--------------------------------------------------------
                                    561 ; code
                                    562 ;--------------------------------------------------------
                                    563 	.area CSEG    (CODE)
                                    564 ;------------------------------------------------------------
                                    565 ;Allocation info for local variables in function 'LShortMake'
                                    566 ;------------------------------------------------------------
                                    567 ;	kbd.c:12: void LShortMake( void )
                                    568 ;	-----------------------------------------
                                    569 ;	 function LShortMake
                                    570 ;	-----------------------------------------
      000687                        571 _LShortMake:
                           000007   572 	ar7 = 0x07
                           000006   573 	ar6 = 0x06
                           000005   574 	ar5 = 0x05
                           000004   575 	ar4 = 0x04
                           000003   576 	ar3 = 0x03
                           000002   577 	ar2 = 0x02
                           000001   578 	ar1 = 0x01
                           000000   579 	ar0 = 0x00
                                    580 ;	kbd.c:14: flag.DSupd	= 1;
      000687 78 2D            [12]  581 	mov	r0,#_flag
      000689 E6               [12]  582 	mov	a,@r0
      00068A 44 01            [12]  583 	orl	a,#0x01
      00068C F6               [12]  584 	mov	@r0,a
                                    585 ;	kbd.c:16: switch( OSstate )
      00068D AE 29            [24]  586 	mov	r6,_OSstate
      00068F AF 2A            [24]  587 	mov	r7,(_OSstate + 1)
      000691 BE 00 05         [24]  588 	cjne	r6,#0x00,00121$
      000694 BF 00 02         [24]  589 	cjne	r7,#0x00,00121$
      000697 80 10            [24]  590 	sjmp	00101$
      000699                        591 00121$:
      000699 BE 02 05         [24]  592 	cjne	r6,#0x02,00122$
      00069C BF 00 02         [24]  593 	cjne	r7,#0x00,00122$
      00069F 80 1B            [24]  594 	sjmp	00103$
      0006A1                        595 00122$:
                                    596 ;	kbd.c:18: case OSRUN  : // Down
      0006A1 BE 03 36         [24]  597 	cjne	r6,#0x03,00107$
      0006A4 BF 00 33         [24]  598 	cjne	r7,#0x00,00107$
      0006A7 80 0D            [24]  599 	sjmp	00102$
      0006A9                        600 00101$:
                                    601 ;	kbd.c:19: PARidx	= 0;
      0006A9 75 21 00         [24]  602 	mov	_PARidx,#0x00
                                    603 ;	kbd.c:20: PARtmr  = 5;
      0006AC 75 22 05         [24]  604 	mov	_PARtmr,#0x05
                                    605 ;	kbd.c:21: OSstate = OSPDSP;
      0006AF 75 29 03         [24]  606 	mov	_OSstate,#0x03
      0006B2 75 2A 00         [24]  607 	mov	(_OSstate + 1),#0x00
                                    608 ;	kbd.c:22: break;
                                    609 ;	kbd.c:24: case OSPDSP : // Exit display
      0006B5 22               [24]  610 	ret
      0006B6                        611 00102$:
                                    612 ;	kbd.c:25: OSstate = OSRUN;
      0006B6 E4               [12]  613 	clr	a
      0006B7 F5 29            [12]  614 	mov	_OSstate,a
      0006B9 F5 2A            [12]  615 	mov	(_OSstate + 1),a
                                    616 ;	kbd.c:26: break;
                                    617 ;	kbd.c:28: case OSPCHG  : // Decrease Parameter
      0006BB 22               [24]  618 	ret
      0006BC                        619 00103$:
                                    620 ;	kbd.c:29: if( PARval[PARidx] ) PARval[PARidx]--;
      0006BC E5 21            [12]  621 	mov	a,_PARidx
      0006BE 25 21            [12]  622 	add	a,_PARidx
      0006C0 24 23            [12]  623 	add	a,#_PARval
      0006C2 F9               [12]  624 	mov	r1,a
      0006C3 87 06            [24]  625 	mov	ar6,@r1
      0006C5 09               [12]  626 	inc	r1
      0006C6 87 07            [24]  627 	mov	ar7,@r1
      0006C8 19               [12]  628 	dec	r1
      0006C9 EE               [12]  629 	mov	a,r6
      0006CA 4F               [12]  630 	orl	a,r7
      0006CB 60 0A            [24]  631 	jz	00105$
      0006CD 1E               [12]  632 	dec	r6
      0006CE BE FF 01         [24]  633 	cjne	r6,#0xff,00125$
      0006D1 1F               [12]  634 	dec	r7
      0006D2                        635 00125$:
      0006D2 A7 06            [24]  636 	mov	@r1,ar6
      0006D4 09               [12]  637 	inc	r1
      0006D5 A7 07            [24]  638 	mov	@r1,ar7
      0006D7                        639 00105$:
                                    640 ;	kbd.c:32: PARtmr  = 5;
      0006D7 75 22 05         [24]  641 	mov	_PARtmr,#0x05
                                    642 ;	kbd.c:34: }
      0006DA                        643 00107$:
      0006DA 22               [24]  644 	ret
                                    645 ;------------------------------------------------------------
                                    646 ;Allocation info for local variables in function 'LLongMake'
                                    647 ;------------------------------------------------------------
                                    648 ;	kbd.c:39: void LLongMake( void )
                                    649 ;	-----------------------------------------
                                    650 ;	 function LLongMake
                                    651 ;	-----------------------------------------
      0006DB                        652 _LLongMake:
                                    653 ;	kbd.c:41: flag.DSupd	= 1;
      0006DB 78 2D            [12]  654 	mov	r0,#_flag
      0006DD E6               [12]  655 	mov	a,@r0
      0006DE 44 01            [12]  656 	orl	a,#0x01
      0006E0 F6               [12]  657 	mov	@r0,a
                                    658 ;	kbd.c:43: switch( OSstate )
      0006E1 AE 29            [24]  659 	mov	r6,_OSstate
      0006E3 AF 2A            [24]  660 	mov	r7,(_OSstate + 1)
      0006E5 BE 00 05         [24]  661 	cjne	r6,#0x00,00118$
      0006E8 BF 00 02         [24]  662 	cjne	r7,#0x00,00118$
      0006EB 80 0E            [24]  663 	sjmp	00102$
      0006ED                        664 00118$:
      0006ED BE 02 05         [24]  665 	cjne	r6,#0x02,00119$
      0006F0 BF 00 02         [24]  666 	cjne	r7,#0x00,00119$
      0006F3 80 13            [24]  667 	sjmp	00103$
      0006F5                        668 00119$:
      0006F5 BE 03 33         [24]  669 	cjne	r6,#0x03,00107$
      0006F8 BF 00 30         [24]  670 	cjne	r7,#0x00,00107$
                                    671 ;	kbd.c:46: case OSPDSP :
      0006FB                        672 00102$:
                                    673 ;	kbd.c:47: PARidx	= 0;
      0006FB 75 21 00         [24]  674 	mov	_PARidx,#0x00
                                    675 ;	kbd.c:48: PARtmr  = 5;
      0006FE 75 22 05         [24]  676 	mov	_PARtmr,#0x05
                                    677 ;	kbd.c:49: OSstate = OSPCHG;
      000701 75 29 02         [24]  678 	mov	_OSstate,#0x02
      000704 75 2A 00         [24]  679 	mov	(_OSstate + 1),#0x00
                                    680 ;	kbd.c:50: break;
                                    681 ;	kbd.c:52: case OSPCHG : // Fast down
      000707 22               [24]  682 	ret
      000708                        683 00103$:
                                    684 ;	kbd.c:53: if( PARval[PARidx] >= 10 ) PARval[PARidx] -= 10;
      000708 E5 21            [12]  685 	mov	a,_PARidx
      00070A 25 21            [12]  686 	add	a,_PARidx
      00070C 24 23            [12]  687 	add	a,#_PARval
      00070E F9               [12]  688 	mov	r1,a
      00070F 87 06            [24]  689 	mov	ar6,@r1
      000711 09               [12]  690 	inc	r1
      000712 87 07            [24]  691 	mov	ar7,@r1
      000714 19               [12]  692 	dec	r1
      000715 C3               [12]  693 	clr	c
      000716 EE               [12]  694 	mov	a,r6
      000717 94 0A            [12]  695 	subb	a,#0x0a
      000719 EF               [12]  696 	mov	a,r7
      00071A 94 00            [12]  697 	subb	a,#0x00
      00071C 40 0D            [24]  698 	jc	00107$
      00071E EE               [12]  699 	mov	a,r6
      00071F 24 F6            [12]  700 	add	a,#0xf6
      000721 FE               [12]  701 	mov	r6,a
      000722 EF               [12]  702 	mov	a,r7
      000723 34 FF            [12]  703 	addc	a,#0xff
      000725 FF               [12]  704 	mov	r7,a
      000726 A7 06            [24]  705 	mov	@r1,ar6
      000728 09               [12]  706 	inc	r1
      000729 A7 07            [24]  707 	mov	@r1,ar7
                                    708 ;	kbd.c:55: }
      00072B                        709 00107$:
      00072B 22               [24]  710 	ret
                                    711 ;------------------------------------------------------------
                                    712 ;Allocation info for local variables in function 'RShortMake'
                                    713 ;------------------------------------------------------------
                                    714 ;	kbd.c:60: void RShortMake( void )
                                    715 ;	-----------------------------------------
                                    716 ;	 function RShortMake
                                    717 ;	-----------------------------------------
      00072C                        718 _RShortMake:
                                    719 ;	kbd.c:62: flag.DSupd	= 1;
      00072C 78 2D            [12]  720 	mov	r0,#_flag
      00072E E6               [12]  721 	mov	a,@r0
      00072F 44 01            [12]  722 	orl	a,#0x01
      000731 F6               [12]  723 	mov	@r0,a
                                    724 ;	kbd.c:64: switch( OSstate )
      000732 AE 29            [24]  725 	mov	r6,_OSstate
      000734 AF 2A            [24]  726 	mov	r7,(_OSstate + 1)
      000736 BE 00 05         [24]  727 	cjne	r6,#0x00,00121$
      000739 BF 00 02         [24]  728 	cjne	r7,#0x00,00121$
      00073C 80 10            [24]  729 	sjmp	00101$
      00073E                        730 00121$:
      00073E BE 02 05         [24]  731 	cjne	r6,#0x02,00122$
      000741 BF 00 02         [24]  732 	cjne	r7,#0x00,00122$
      000744 80 1B            [24]  733 	sjmp	00103$
      000746                        734 00122$:
                                    735 ;	kbd.c:66: case OSRUN  : // Up
      000746 BE 03 3B         [24]  736 	cjne	r6,#0x03,00107$
      000749 BF 00 38         [24]  737 	cjne	r7,#0x00,00107$
      00074C 80 0D            [24]  738 	sjmp	00102$
      00074E                        739 00101$:
                                    740 ;	kbd.c:67: PARidx	= 1;
      00074E 75 21 01         [24]  741 	mov	_PARidx,#0x01
                                    742 ;	kbd.c:68: PARtmr  = 5;
      000751 75 22 05         [24]  743 	mov	_PARtmr,#0x05
                                    744 ;	kbd.c:69: OSstate = OSPDSP;
      000754 75 29 03         [24]  745 	mov	_OSstate,#0x03
      000757 75 2A 00         [24]  746 	mov	(_OSstate + 1),#0x00
                                    747 ;	kbd.c:70: break;
                                    748 ;	kbd.c:72: case OSPDSP : // Exit display
      00075A 22               [24]  749 	ret
      00075B                        750 00102$:
                                    751 ;	kbd.c:73: OSstate = OSRUN;
      00075B E4               [12]  752 	clr	a
      00075C F5 29            [12]  753 	mov	_OSstate,a
      00075E F5 2A            [12]  754 	mov	(_OSstate + 1),a
                                    755 ;	kbd.c:74: break;
                                    756 ;	kbd.c:76: case OSPCHG  : // Increase Parameter
      000760 22               [24]  757 	ret
      000761                        758 00103$:
                                    759 ;	kbd.c:77: if( PARval[PARidx] <= 999 ) PARval[PARidx]++;
      000761 E5 21            [12]  760 	mov	a,_PARidx
      000763 25 21            [12]  761 	add	a,_PARidx
      000765 24 23            [12]  762 	add	a,#_PARval
      000767 F9               [12]  763 	mov	r1,a
      000768 87 06            [24]  764 	mov	ar6,@r1
      00076A 09               [12]  765 	inc	r1
      00076B 87 07            [24]  766 	mov	ar7,@r1
      00076D 19               [12]  767 	dec	r1
      00076E C3               [12]  768 	clr	c
      00076F 74 E7            [12]  769 	mov	a,#0xe7
      000771 9E               [12]  770 	subb	a,r6
      000772 74 03            [12]  771 	mov	a,#0x03
      000774 9F               [12]  772 	subb	a,r7
      000775 40 0A            [24]  773 	jc	00105$
      000777 0E               [12]  774 	inc	r6
      000778 BE 00 01         [24]  775 	cjne	r6,#0x00,00125$
      00077B 0F               [12]  776 	inc	r7
      00077C                        777 00125$:
      00077C A7 06            [24]  778 	mov	@r1,ar6
      00077E 09               [12]  779 	inc	r1
      00077F A7 07            [24]  780 	mov	@r1,ar7
      000781                        781 00105$:
                                    782 ;	kbd.c:80: PARtmr  = 5;
      000781 75 22 05         [24]  783 	mov	_PARtmr,#0x05
                                    784 ;	kbd.c:82: }
      000784                        785 00107$:
      000784 22               [24]  786 	ret
                                    787 ;------------------------------------------------------------
                                    788 ;Allocation info for local variables in function 'RLongMake'
                                    789 ;------------------------------------------------------------
                                    790 ;	kbd.c:87: void RLongMake( void )
                                    791 ;	-----------------------------------------
                                    792 ;	 function RLongMake
                                    793 ;	-----------------------------------------
      000785                        794 _RLongMake:
                                    795 ;	kbd.c:89: flag.DSupd	= 1;
      000785 78 2D            [12]  796 	mov	r0,#_flag
      000787 E6               [12]  797 	mov	a,@r0
      000788 44 01            [12]  798 	orl	a,#0x01
      00078A F6               [12]  799 	mov	@r0,a
                                    800 ;	kbd.c:91: switch( OSstate )
      00078B AE 29            [24]  801 	mov	r6,_OSstate
      00078D AF 2A            [24]  802 	mov	r7,(_OSstate + 1)
      00078F BE 00 05         [24]  803 	cjne	r6,#0x00,00118$
      000792 BF 00 02         [24]  804 	cjne	r7,#0x00,00118$
      000795 80 0E            [24]  805 	sjmp	00102$
      000797                        806 00118$:
      000797 BE 02 05         [24]  807 	cjne	r6,#0x02,00119$
      00079A BF 00 02         [24]  808 	cjne	r7,#0x00,00119$
      00079D 80 13            [24]  809 	sjmp	00103$
      00079F                        810 00119$:
      00079F BE 03 32         [24]  811 	cjne	r6,#0x03,00107$
      0007A2 BF 00 2F         [24]  812 	cjne	r7,#0x00,00107$
                                    813 ;	kbd.c:94: case OSPDSP :
      0007A5                        814 00102$:
                                    815 ;	kbd.c:95: PARidx	= 1;
      0007A5 75 21 01         [24]  816 	mov	_PARidx,#0x01
                                    817 ;	kbd.c:96: PARtmr  = 5;
      0007A8 75 22 05         [24]  818 	mov	_PARtmr,#0x05
                                    819 ;	kbd.c:97: OSstate = OSPCHG;
      0007AB 75 29 02         [24]  820 	mov	_OSstate,#0x02
      0007AE 75 2A 00         [24]  821 	mov	(_OSstate + 1),#0x00
                                    822 ;	kbd.c:98: break;
                                    823 ;	kbd.c:100: case OSPCHG : // Fast up
      0007B1 22               [24]  824 	ret
      0007B2                        825 00103$:
                                    826 ;	kbd.c:101: if( PARval[PARidx] <= 999 ) PARval[PARidx] += 10;
      0007B2 E5 21            [12]  827 	mov	a,_PARidx
      0007B4 25 21            [12]  828 	add	a,_PARidx
      0007B6 24 23            [12]  829 	add	a,#_PARval
      0007B8 F9               [12]  830 	mov	r1,a
      0007B9 87 06            [24]  831 	mov	ar6,@r1
      0007BB 09               [12]  832 	inc	r1
      0007BC 87 07            [24]  833 	mov	ar7,@r1
      0007BE 19               [12]  834 	dec	r1
      0007BF C3               [12]  835 	clr	c
      0007C0 74 E7            [12]  836 	mov	a,#0xe7
      0007C2 9E               [12]  837 	subb	a,r6
      0007C3 74 03            [12]  838 	mov	a,#0x03
      0007C5 9F               [12]  839 	subb	a,r7
      0007C6 40 0C            [24]  840 	jc	00107$
      0007C8 74 0A            [12]  841 	mov	a,#0x0a
      0007CA 2E               [12]  842 	add	a,r6
      0007CB FE               [12]  843 	mov	r6,a
      0007CC E4               [12]  844 	clr	a
      0007CD 3F               [12]  845 	addc	a,r7
      0007CE FF               [12]  846 	mov	r7,a
      0007CF A7 06            [24]  847 	mov	@r1,ar6
      0007D1 09               [12]  848 	inc	r1
      0007D2 A7 07            [24]  849 	mov	@r1,ar7
                                    850 ;	kbd.c:103: }
      0007D4                        851 00107$:
      0007D4 22               [24]  852 	ret
                                    853 ;------------------------------------------------------------
                                    854 ;Allocation info for local variables in function 'KBDinit'
                                    855 ;------------------------------------------------------------
                                    856 ;	kbd.c:108: void KBDinit( void )
                                    857 ;	-----------------------------------------
                                    858 ;	 function KBDinit
                                    859 ;	-----------------------------------------
      0007D5                        860 _KBDinit:
                                    861 ;	kbd.c:110: Lbtncnt = 0;
      0007D5 E4               [12]  862 	clr	a
      0007D6 F5 10            [12]  863 	mov	_Lbtncnt,a
      0007D8 F5 11            [12]  864 	mov	(_Lbtncnt + 1),a
                                    865 ;	kbd.c:111: Rbtncnt = 0;
      0007DA F5 12            [12]  866 	mov	_Rbtncnt,a
      0007DC F5 13            [12]  867 	mov	(_Rbtncnt + 1),a
      0007DE 22               [24]  868 	ret
                                    869 ;------------------------------------------------------------
                                    870 ;Allocation info for local variables in function 'KBDproc'
                                    871 ;------------------------------------------------------------
                                    872 ;	kbd.c:116: void KBDproc( void )
                                    873 ;	-----------------------------------------
                                    874 ;	 function KBDproc
                                    875 ;	-----------------------------------------
      0007DF                        876 _KBDproc:
                                    877 ;	kbd.c:121: if( (P1 & (1<<KB0)) == 0 )
      0007DF E5 90            [12]  878 	mov	a,_P1
      0007E1 20 E4 2B         [24]  879 	jb	acc.4,00115$
                                    880 ;	kbd.c:124: if ( Lbtncnt < 1500 )
      0007E4 C3               [12]  881 	clr	c
      0007E5 E5 10            [12]  882 	mov	a,_Lbtncnt
      0007E7 94 DC            [12]  883 	subb	a,#0xdc
      0007E9 E5 11            [12]  884 	mov	a,(_Lbtncnt + 1)
      0007EB 94 05            [12]  885 	subb	a,#0x05
      0007ED 50 0A            [24]  886 	jnc	00104$
                                    887 ;	kbd.c:126: Lbtncnt++;
      0007EF 05 10            [12]  888 	inc	_Lbtncnt
      0007F1 E4               [12]  889 	clr	a
      0007F2 B5 10 4F         [24]  890 	cjne	a,_Lbtncnt,00116$
      0007F5 05 11            [12]  891 	inc	(_Lbtncnt + 1)
      0007F7 80 4B            [24]  892 	sjmp	00116$
      0007F9                        893 00104$:
                                    894 ;	kbd.c:128: else if ( Lbtncnt >= 1500 )
      0007F9 C3               [12]  895 	clr	c
      0007FA E5 10            [12]  896 	mov	a,_Lbtncnt
      0007FC 94 DC            [12]  897 	subb	a,#0xdc
      0007FE E5 11            [12]  898 	mov	a,(_Lbtncnt + 1)
      000800 94 05            [12]  899 	subb	a,#0x05
      000802 40 40            [24]  900 	jc	00116$
                                    901 ;	kbd.c:132: Lbtncnt = 500;
      000804 75 10 F4         [24]  902 	mov	_Lbtncnt,#0xf4
      000807 75 11 01         [24]  903 	mov	(_Lbtncnt + 1),#0x01
                                    904 ;	kbd.c:133: LLongMake();
      00080A 12 06 DB         [24]  905 	lcall	_LLongMake
      00080D 80 35            [24]  906 	sjmp	00116$
      00080F                        907 00115$:
                                    908 ;	kbd.c:140: if ( Lbtncnt >= 500 )
      00080F C3               [12]  909 	clr	c
      000810 E5 10            [12]  910 	mov	a,_Lbtncnt
      000812 94 F4            [12]  911 	subb	a,#0xf4
      000814 E5 11            [12]  912 	mov	a,(_Lbtncnt + 1)
      000816 94 01            [12]  913 	subb	a,#0x01
      000818 40 07            [24]  914 	jc	00112$
                                    915 ;	kbd.c:144: Lbtncnt = 0;
      00081A E4               [12]  916 	clr	a
      00081B F5 10            [12]  917 	mov	_Lbtncnt,a
      00081D F5 11            [12]  918 	mov	(_Lbtncnt + 1),a
      00081F 80 23            [24]  919 	sjmp	00116$
      000821                        920 00112$:
                                    921 ;	kbd.c:146: else if ( Lbtncnt > 20 )
      000821 C3               [12]  922 	clr	c
      000822 74 14            [12]  923 	mov	a,#0x14
      000824 95 10            [12]  924 	subb	a,_Lbtncnt
      000826 E4               [12]  925 	clr	a
      000827 95 11            [12]  926 	subb	a,(_Lbtncnt + 1)
      000829 50 0A            [24]  927 	jnc	00109$
                                    928 ;	kbd.c:149: Lbtncnt = 0;
      00082B E4               [12]  929 	clr	a
      00082C F5 10            [12]  930 	mov	_Lbtncnt,a
      00082E F5 11            [12]  931 	mov	(_Lbtncnt + 1),a
                                    932 ;	kbd.c:150: LShortMake();
      000830 12 06 87         [24]  933 	lcall	_LShortMake
      000833 80 0F            [24]  934 	sjmp	00116$
      000835                        935 00109$:
                                    936 ;	kbd.c:152: else if ( Lbtncnt )
      000835 E5 10            [12]  937 	mov	a,_Lbtncnt
      000837 45 11            [12]  938 	orl	a,(_Lbtncnt + 1)
      000839 60 09            [24]  939 	jz	00116$
                                    940 ;	kbd.c:155: Lbtncnt--;
      00083B 15 10            [12]  941 	dec	_Lbtncnt
      00083D 74 FF            [12]  942 	mov	a,#0xff
      00083F B5 10 02         [24]  943 	cjne	a,_Lbtncnt,00178$
      000842 15 11            [12]  944 	dec	(_Lbtncnt + 1)
      000844                        945 00178$:
      000844                        946 00116$:
                                    947 ;	kbd.c:159: if( (P1 & (1<<KB1)) == 0 )
      000844 E5 90            [12]  948 	mov	a,_P1
      000846 20 E3 28         [24]  949 	jb	acc.3,00131$
                                    950 ;	kbd.c:162: if ( Rbtncnt < 1500 )
      000849 C3               [12]  951 	clr	c
      00084A E5 12            [12]  952 	mov	a,_Rbtncnt
      00084C 94 DC            [12]  953 	subb	a,#0xdc
      00084E E5 13            [12]  954 	mov	a,(_Rbtncnt + 1)
      000850 94 05            [12]  955 	subb	a,#0x05
      000852 50 09            [24]  956 	jnc	00120$
                                    957 ;	kbd.c:164: Rbtncnt++;
      000854 05 12            [12]  958 	inc	_Rbtncnt
      000856 E4               [12]  959 	clr	a
      000857 B5 12 49         [24]  960 	cjne	a,_Rbtncnt,00133$
      00085A 05 13            [12]  961 	inc	(_Rbtncnt + 1)
      00085C 22               [24]  962 	ret
      00085D                        963 00120$:
                                    964 ;	kbd.c:166: else if ( Rbtncnt >= 1500 )
      00085D C3               [12]  965 	clr	c
      00085E E5 12            [12]  966 	mov	a,_Rbtncnt
      000860 94 DC            [12]  967 	subb	a,#0xdc
      000862 E5 13            [12]  968 	mov	a,(_Rbtncnt + 1)
      000864 94 05            [12]  969 	subb	a,#0x05
      000866 40 3B            [24]  970 	jc	00133$
                                    971 ;	kbd.c:170: Rbtncnt = 500;
      000868 75 12 F4         [24]  972 	mov	_Rbtncnt,#0xf4
      00086B 75 13 01         [24]  973 	mov	(_Rbtncnt + 1),#0x01
                                    974 ;	kbd.c:171: RLongMake();
      00086E 02 07 85         [24]  975 	ljmp	_RLongMake
      000871                        976 00131$:
                                    977 ;	kbd.c:178: if ( Rbtncnt >= 500 )
      000871 C3               [12]  978 	clr	c
      000872 E5 12            [12]  979 	mov	a,_Rbtncnt
      000874 94 F4            [12]  980 	subb	a,#0xf4
      000876 E5 13            [12]  981 	mov	a,(_Rbtncnt + 1)
      000878 94 01            [12]  982 	subb	a,#0x01
      00087A 40 06            [24]  983 	jc	00128$
                                    984 ;	kbd.c:182: Rbtncnt = 0;
      00087C E4               [12]  985 	clr	a
      00087D F5 12            [12]  986 	mov	_Rbtncnt,a
      00087F F5 13            [12]  987 	mov	(_Rbtncnt + 1),a
      000881 22               [24]  988 	ret
      000882                        989 00128$:
                                    990 ;	kbd.c:184: else if ( Rbtncnt > 20 )
      000882 C3               [12]  991 	clr	c
      000883 74 14            [12]  992 	mov	a,#0x14
      000885 95 12            [12]  993 	subb	a,_Rbtncnt
      000887 E4               [12]  994 	clr	a
      000888 95 13            [12]  995 	subb	a,(_Rbtncnt + 1)
      00088A 50 08            [24]  996 	jnc	00125$
                                    997 ;	kbd.c:187: Rbtncnt = 0;
      00088C E4               [12]  998 	clr	a
      00088D F5 12            [12]  999 	mov	_Rbtncnt,a
      00088F F5 13            [12] 1000 	mov	(_Rbtncnt + 1),a
                                   1001 ;	kbd.c:188: RShortMake();
      000891 02 07 2C         [24] 1002 	ljmp	_RShortMake
      000894                       1003 00125$:
                                   1004 ;	kbd.c:190: else if ( Rbtncnt )
      000894 E5 12            [12] 1005 	mov	a,_Rbtncnt
      000896 45 13            [12] 1006 	orl	a,(_Rbtncnt + 1)
      000898 60 09            [24] 1007 	jz	00133$
                                   1008 ;	kbd.c:193: Rbtncnt--;
      00089A 15 12            [12] 1009 	dec	_Rbtncnt
      00089C 74 FF            [12] 1010 	mov	a,#0xff
      00089E B5 12 02         [24] 1011 	cjne	a,_Rbtncnt,00186$
      0008A1 15 13            [12] 1012 	dec	(_Rbtncnt + 1)
      0008A3                       1013 00186$:
      0008A3                       1014 00133$:
      0008A3 22               [24] 1015 	ret
                                   1016 	.area CSEG    (CODE)
                                   1017 	.area CONST   (CODE)
                                   1018 	.area XINIT   (CODE)
                                   1019 	.area CABS    (ABS,CODE)
