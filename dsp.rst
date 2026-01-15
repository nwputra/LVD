                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ANSI-C Compiler
                                      3 ; Version 3.6.0 #9615 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module dsp
                                      6 	.optsdcc -mmcs51 --model-small
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _P3dgt
                                     12 	.globl _P1dgt
                                     13 	.globl _P0dgt
                                     14 	.globl _MOSI
                                     15 	.globl _P00
                                     16 	.globl _MISO
                                     17 	.globl _P01
                                     18 	.globl _RXD_1
                                     19 	.globl _P02
                                     20 	.globl _P03
                                     21 	.globl _STADC
                                     22 	.globl _P04
                                     23 	.globl _P05
                                     24 	.globl _TXD
                                     25 	.globl _P06
                                     26 	.globl _RXD
                                     27 	.globl _P07
                                     28 	.globl _IT0
                                     29 	.globl _IE0
                                     30 	.globl _IT1
                                     31 	.globl _IE1
                                     32 	.globl _TR0
                                     33 	.globl _TF0
                                     34 	.globl _TR1
                                     35 	.globl _TF1
                                     36 	.globl _P10
                                     37 	.globl _P11
                                     38 	.globl _P12
                                     39 	.globl _SCL
                                     40 	.globl _P13
                                     41 	.globl _SDA
                                     42 	.globl _P14
                                     43 	.globl _P15
                                     44 	.globl _TXD_1
                                     45 	.globl _P16
                                     46 	.globl _P17
                                     47 	.globl _RI
                                     48 	.globl _TI
                                     49 	.globl _RB8
                                     50 	.globl _TB8
                                     51 	.globl _REN
                                     52 	.globl _SM2
                                     53 	.globl _SM1
                                     54 	.globl _FE
                                     55 	.globl _SM0
                                     56 	.globl _P20
                                     57 	.globl _EX0
                                     58 	.globl _ET0
                                     59 	.globl _EX1
                                     60 	.globl _ET1
                                     61 	.globl _ES
                                     62 	.globl _EBOD
                                     63 	.globl _EADC
                                     64 	.globl _EA
                                     65 	.globl _P30
                                     66 	.globl _PX0
                                     67 	.globl _PT0
                                     68 	.globl _PX1
                                     69 	.globl _PT1
                                     70 	.globl _PS
                                     71 	.globl _PBOD
                                     72 	.globl _PADC
                                     73 	.globl _I2CPX
                                     74 	.globl _AA
                                     75 	.globl _SI
                                     76 	.globl _STO
                                     77 	.globl _STA
                                     78 	.globl _I2CEN
                                     79 	.globl _CM_RL2
                                     80 	.globl _TR2
                                     81 	.globl _TF2
                                     82 	.globl _P
                                     83 	.globl _OV
                                     84 	.globl _RS0
                                     85 	.globl _RS1
                                     86 	.globl _F0
                                     87 	.globl _AC
                                     88 	.globl _CY
                                     89 	.globl _CLRPWM
                                     90 	.globl _PWMF
                                     91 	.globl _LOAD
                                     92 	.globl _PWMRUN
                                     93 	.globl _ADCHS0
                                     94 	.globl _ADCHS1
                                     95 	.globl _ADCHS2
                                     96 	.globl _ADCHS3
                                     97 	.globl _ETGSEL0
                                     98 	.globl _ETGSEL1
                                     99 	.globl _ADCS
                                    100 	.globl _ADCF
                                    101 	.globl _RI_1
                                    102 	.globl _TI_1
                                    103 	.globl _RB8_1
                                    104 	.globl _TB8_1
                                    105 	.globl _REN_1
                                    106 	.globl _SM2_1
                                    107 	.globl _SM1_1
                                    108 	.globl _FE_1
                                    109 	.globl _SM0_1
                                    110 	.globl _EIPH1
                                    111 	.globl _EIP1
                                    112 	.globl _PMD
                                    113 	.globl _PMEN
                                    114 	.globl _PDTCNT
                                    115 	.globl _PDTEN
                                    116 	.globl _SCON_1
                                    117 	.globl _EIPH
                                    118 	.globl _AINDIDS
                                    119 	.globl _SPDR
                                    120 	.globl _SPSR
                                    121 	.globl _SPCR2
                                    122 	.globl _SPCR
                                    123 	.globl _CAPCON4
                                    124 	.globl _CAPCON3
                                    125 	.globl _B
                                    126 	.globl _EIP
                                    127 	.globl _C2H
                                    128 	.globl _C2L
                                    129 	.globl _PIF
                                    130 	.globl _PIPEN
                                    131 	.globl _PINEN
                                    132 	.globl _PICON
                                    133 	.globl _ADCCON0
                                    134 	.globl _C1H
                                    135 	.globl _C1L
                                    136 	.globl _C0H
                                    137 	.globl _C0L
                                    138 	.globl _ADCDLY
                                    139 	.globl _ADCCON2
                                    140 	.globl _ADCCON1
                                    141 	.globl _ACC
                                    142 	.globl _PWMCON1
                                    143 	.globl _PIOCON0
                                    144 	.globl _PWM3L
                                    145 	.globl _PWM2L
                                    146 	.globl _PWM1L
                                    147 	.globl _PWM0L
                                    148 	.globl _PWMPL
                                    149 	.globl _PWMCON0
                                    150 	.globl _FBD
                                    151 	.globl _PNP
                                    152 	.globl _PWM3H
                                    153 	.globl _PWM2H
                                    154 	.globl _PWM1H
                                    155 	.globl _PWM0H
                                    156 	.globl _PWMPH
                                    157 	.globl _PSW
                                    158 	.globl _ADCMPH
                                    159 	.globl _ADCMPL
                                    160 	.globl _PWM5L
                                    161 	.globl _TH2
                                    162 	.globl _PWM4L
                                    163 	.globl _TL2
                                    164 	.globl _RCMP2H
                                    165 	.globl _RCMP2L
                                    166 	.globl _T2MOD
                                    167 	.globl _T2CON
                                    168 	.globl _TA
                                    169 	.globl _PIOCON1
                                    170 	.globl _RH3
                                    171 	.globl _PWM5H
                                    172 	.globl _RL3
                                    173 	.globl _PWM4H
                                    174 	.globl _T3CON
                                    175 	.globl _ADCRH
                                    176 	.globl _ADCRL
                                    177 	.globl _I2ADDR
                                    178 	.globl _I2CON
                                    179 	.globl _I2TOC
                                    180 	.globl _I2CLK
                                    181 	.globl _I2STAT
                                    182 	.globl _I2DAT
                                    183 	.globl _SADDR_1
                                    184 	.globl _SADEN_1
                                    185 	.globl _SADEN
                                    186 	.globl _IP
                                    187 	.globl _PWMINTC
                                    188 	.globl _IPH
                                    189 	.globl _P2S
                                    190 	.globl _P1SR
                                    191 	.globl _P1M2
                                    192 	.globl _P1S
                                    193 	.globl _P1M1
                                    194 	.globl _P0SR
                                    195 	.globl _P0M2
                                    196 	.globl _P0S
                                    197 	.globl _P0M1
                                    198 	.globl _P3
                                    199 	.globl _IAPCN
                                    200 	.globl _IAPFD
                                    201 	.globl _P3SR
                                    202 	.globl _P3M2
                                    203 	.globl _P3S
                                    204 	.globl _P3M1
                                    205 	.globl _BODCON1
                                    206 	.globl _WDCON
                                    207 	.globl _SADDR
                                    208 	.globl _IE
                                    209 	.globl _IAPAH
                                    210 	.globl _IAPAL
                                    211 	.globl _IAPUEN
                                    212 	.globl _IAPTRG
                                    213 	.globl _BODCON0
                                    214 	.globl _AUXR1
                                    215 	.globl _P2
                                    216 	.globl _CHPCON
                                    217 	.globl _EIE1
                                    218 	.globl _EIE
                                    219 	.globl _SBUF_1
                                    220 	.globl _SBUF
                                    221 	.globl _SCON
                                    222 	.globl _CKEN
                                    223 	.globl _CKSWT
                                    224 	.globl _CKDIV
                                    225 	.globl _CAPCON2
                                    226 	.globl _CAPCON1
                                    227 	.globl _CAPCON0
                                    228 	.globl _SFRS
                                    229 	.globl _P1
                                    230 	.globl _WKCON
                                    231 	.globl _CKCON
                                    232 	.globl _TH1
                                    233 	.globl _TH0
                                    234 	.globl _TL1
                                    235 	.globl _TL0
                                    236 	.globl _TMOD
                                    237 	.globl _TCON
                                    238 	.globl _PCON
                                    239 	.globl _RWK
                                    240 	.globl _RCTRIM1
                                    241 	.globl _RCTRIM0
                                    242 	.globl _DPH
                                    243 	.globl _DPL
                                    244 	.globl _SP
                                    245 	.globl _P0
                                    246 	.globl _dgt
                                    247 	.globl _DSPstate
                                    248 	.globl _DSPscan
                                    249 	.globl _DSPinit
                                    250 ;--------------------------------------------------------
                                    251 ; special function registers
                                    252 ;--------------------------------------------------------
                                    253 	.area RSEG    (ABS,DATA)
      000000                        254 	.org 0x0000
                           000080   255 _P0	=	0x0080
                           000081   256 _SP	=	0x0081
                           000082   257 _DPL	=	0x0082
                           000083   258 _DPH	=	0x0083
                           000084   259 _RCTRIM0	=	0x0084
                           000085   260 _RCTRIM1	=	0x0085
                           000086   261 _RWK	=	0x0086
                           000087   262 _PCON	=	0x0087
                           000088   263 _TCON	=	0x0088
                           000089   264 _TMOD	=	0x0089
                           00008A   265 _TL0	=	0x008a
                           00008B   266 _TL1	=	0x008b
                           00008C   267 _TH0	=	0x008c
                           00008D   268 _TH1	=	0x008d
                           00008E   269 _CKCON	=	0x008e
                           00008F   270 _WKCON	=	0x008f
                           000090   271 _P1	=	0x0090
                           000091   272 _SFRS	=	0x0091
                           000092   273 _CAPCON0	=	0x0092
                           000093   274 _CAPCON1	=	0x0093
                           000094   275 _CAPCON2	=	0x0094
                           000095   276 _CKDIV	=	0x0095
                           000096   277 _CKSWT	=	0x0096
                           000097   278 _CKEN	=	0x0097
                           000098   279 _SCON	=	0x0098
                           000099   280 _SBUF	=	0x0099
                           00009A   281 _SBUF_1	=	0x009a
                           00009B   282 _EIE	=	0x009b
                           00009C   283 _EIE1	=	0x009c
                           00009F   284 _CHPCON	=	0x009f
                           0000A0   285 _P2	=	0x00a0
                           0000A2   286 _AUXR1	=	0x00a2
                           0000A3   287 _BODCON0	=	0x00a3
                           0000A4   288 _IAPTRG	=	0x00a4
                           0000A5   289 _IAPUEN	=	0x00a5
                           0000A6   290 _IAPAL	=	0x00a6
                           0000A7   291 _IAPAH	=	0x00a7
                           0000A8   292 _IE	=	0x00a8
                           0000A9   293 _SADDR	=	0x00a9
                           0000AA   294 _WDCON	=	0x00aa
                           0000AB   295 _BODCON1	=	0x00ab
                           0000AC   296 _P3M1	=	0x00ac
                           0000AC   297 _P3S	=	0x00ac
                           0000AD   298 _P3M2	=	0x00ad
                           0000AD   299 _P3SR	=	0x00ad
                           0000AE   300 _IAPFD	=	0x00ae
                           0000AF   301 _IAPCN	=	0x00af
                           0000B0   302 _P3	=	0x00b0
                           0000B1   303 _P0M1	=	0x00b1
                           0000B1   304 _P0S	=	0x00b1
                           0000B2   305 _P0M2	=	0x00b2
                           0000B2   306 _P0SR	=	0x00b2
                           0000B3   307 _P1M1	=	0x00b3
                           0000B3   308 _P1S	=	0x00b3
                           0000B4   309 _P1M2	=	0x00b4
                           0000B4   310 _P1SR	=	0x00b4
                           0000B5   311 _P2S	=	0x00b5
                           0000B7   312 _IPH	=	0x00b7
                           0000B7   313 _PWMINTC	=	0x00b7
                           0000B8   314 _IP	=	0x00b8
                           0000B9   315 _SADEN	=	0x00b9
                           0000BA   316 _SADEN_1	=	0x00ba
                           0000BB   317 _SADDR_1	=	0x00bb
                           0000BC   318 _I2DAT	=	0x00bc
                           0000BD   319 _I2STAT	=	0x00bd
                           0000BE   320 _I2CLK	=	0x00be
                           0000BF   321 _I2TOC	=	0x00bf
                           0000C0   322 _I2CON	=	0x00c0
                           0000C1   323 _I2ADDR	=	0x00c1
                           0000C2   324 _ADCRL	=	0x00c2
                           0000C3   325 _ADCRH	=	0x00c3
                           0000C4   326 _T3CON	=	0x00c4
                           0000C4   327 _PWM4H	=	0x00c4
                           0000C5   328 _RL3	=	0x00c5
                           0000C5   329 _PWM5H	=	0x00c5
                           0000C6   330 _RH3	=	0x00c6
                           0000C6   331 _PIOCON1	=	0x00c6
                           0000C7   332 _TA	=	0x00c7
                           0000C8   333 _T2CON	=	0x00c8
                           0000C9   334 _T2MOD	=	0x00c9
                           0000CA   335 _RCMP2L	=	0x00ca
                           0000CB   336 _RCMP2H	=	0x00cb
                           0000CC   337 _TL2	=	0x00cc
                           0000CC   338 _PWM4L	=	0x00cc
                           0000CD   339 _TH2	=	0x00cd
                           0000CD   340 _PWM5L	=	0x00cd
                           0000CE   341 _ADCMPL	=	0x00ce
                           0000CF   342 _ADCMPH	=	0x00cf
                           0000D0   343 _PSW	=	0x00d0
                           0000D1   344 _PWMPH	=	0x00d1
                           0000D2   345 _PWM0H	=	0x00d2
                           0000D3   346 _PWM1H	=	0x00d3
                           0000D4   347 _PWM2H	=	0x00d4
                           0000D5   348 _PWM3H	=	0x00d5
                           0000D6   349 _PNP	=	0x00d6
                           0000D7   350 _FBD	=	0x00d7
                           0000D8   351 _PWMCON0	=	0x00d8
                           0000D9   352 _PWMPL	=	0x00d9
                           0000DA   353 _PWM0L	=	0x00da
                           0000DB   354 _PWM1L	=	0x00db
                           0000DC   355 _PWM2L	=	0x00dc
                           0000DD   356 _PWM3L	=	0x00dd
                           0000DE   357 _PIOCON0	=	0x00de
                           0000DF   358 _PWMCON1	=	0x00df
                           0000E0   359 _ACC	=	0x00e0
                           0000E1   360 _ADCCON1	=	0x00e1
                           0000E2   361 _ADCCON2	=	0x00e2
                           0000E3   362 _ADCDLY	=	0x00e3
                           0000E4   363 _C0L	=	0x00e4
                           0000E5   364 _C0H	=	0x00e5
                           0000E6   365 _C1L	=	0x00e6
                           0000E7   366 _C1H	=	0x00e7
                           0000E8   367 _ADCCON0	=	0x00e8
                           0000E9   368 _PICON	=	0x00e9
                           0000EA   369 _PINEN	=	0x00ea
                           0000EB   370 _PIPEN	=	0x00eb
                           0000EC   371 _PIF	=	0x00ec
                           0000ED   372 _C2L	=	0x00ed
                           0000EE   373 _C2H	=	0x00ee
                           0000EF   374 _EIP	=	0x00ef
                           0000F0   375 _B	=	0x00f0
                           0000F1   376 _CAPCON3	=	0x00f1
                           0000F2   377 _CAPCON4	=	0x00f2
                           0000F3   378 _SPCR	=	0x00f3
                           0000F3   379 _SPCR2	=	0x00f3
                           0000F4   380 _SPSR	=	0x00f4
                           0000F5   381 _SPDR	=	0x00f5
                           0000F6   382 _AINDIDS	=	0x00f6
                           0000F7   383 _EIPH	=	0x00f7
                           0000F8   384 _SCON_1	=	0x00f8
                           0000F9   385 _PDTEN	=	0x00f9
                           0000FA   386 _PDTCNT	=	0x00fa
                           0000FB   387 _PMEN	=	0x00fb
                           0000FC   388 _PMD	=	0x00fc
                           0000FE   389 _EIP1	=	0x00fe
                           0000FF   390 _EIPH1	=	0x00ff
                                    391 ;--------------------------------------------------------
                                    392 ; special function bits
                                    393 ;--------------------------------------------------------
                                    394 	.area RSEG    (ABS,DATA)
      000000                        395 	.org 0x0000
                           0000FF   396 _SM0_1	=	0x00ff
                           0000FF   397 _FE_1	=	0x00ff
                           0000FE   398 _SM1_1	=	0x00fe
                           0000FD   399 _SM2_1	=	0x00fd
                           0000FC   400 _REN_1	=	0x00fc
                           0000FB   401 _TB8_1	=	0x00fb
                           0000FA   402 _RB8_1	=	0x00fa
                           0000F9   403 _TI_1	=	0x00f9
                           0000F8   404 _RI_1	=	0x00f8
                           0000EF   405 _ADCF	=	0x00ef
                           0000EE   406 _ADCS	=	0x00ee
                           0000ED   407 _ETGSEL1	=	0x00ed
                           0000EC   408 _ETGSEL0	=	0x00ec
                           0000EB   409 _ADCHS3	=	0x00eb
                           0000EA   410 _ADCHS2	=	0x00ea
                           0000E9   411 _ADCHS1	=	0x00e9
                           0000E8   412 _ADCHS0	=	0x00e8
                           0000DF   413 _PWMRUN	=	0x00df
                           0000DE   414 _LOAD	=	0x00de
                           0000DD   415 _PWMF	=	0x00dd
                           0000DC   416 _CLRPWM	=	0x00dc
                           0000D7   417 _CY	=	0x00d7
                           0000D6   418 _AC	=	0x00d6
                           0000D5   419 _F0	=	0x00d5
                           0000D4   420 _RS1	=	0x00d4
                           0000D3   421 _RS0	=	0x00d3
                           0000D2   422 _OV	=	0x00d2
                           0000D0   423 _P	=	0x00d0
                           0000CF   424 _TF2	=	0x00cf
                           0000CA   425 _TR2	=	0x00ca
                           0000C8   426 _CM_RL2	=	0x00c8
                           0000C6   427 _I2CEN	=	0x00c6
                           0000C5   428 _STA	=	0x00c5
                           0000C4   429 _STO	=	0x00c4
                           0000C3   430 _SI	=	0x00c3
                           0000C2   431 _AA	=	0x00c2
                           0000C0   432 _I2CPX	=	0x00c0
                           0000BE   433 _PADC	=	0x00be
                           0000BD   434 _PBOD	=	0x00bd
                           0000BC   435 _PS	=	0x00bc
                           0000BB   436 _PT1	=	0x00bb
                           0000BA   437 _PX1	=	0x00ba
                           0000B9   438 _PT0	=	0x00b9
                           0000B8   439 _PX0	=	0x00b8
                           0000B0   440 _P30	=	0x00b0
                           0000AF   441 _EA	=	0x00af
                           0000AE   442 _EADC	=	0x00ae
                           0000AD   443 _EBOD	=	0x00ad
                           0000AC   444 _ES	=	0x00ac
                           0000AB   445 _ET1	=	0x00ab
                           0000AA   446 _EX1	=	0x00aa
                           0000A9   447 _ET0	=	0x00a9
                           0000A8   448 _EX0	=	0x00a8
                           0000A0   449 _P20	=	0x00a0
                           00009F   450 _SM0	=	0x009f
                           00009F   451 _FE	=	0x009f
                           00009E   452 _SM1	=	0x009e
                           00009D   453 _SM2	=	0x009d
                           00009C   454 _REN	=	0x009c
                           00009B   455 _TB8	=	0x009b
                           00009A   456 _RB8	=	0x009a
                           000099   457 _TI	=	0x0099
                           000098   458 _RI	=	0x0098
                           000097   459 _P17	=	0x0097
                           000096   460 _P16	=	0x0096
                           000096   461 _TXD_1	=	0x0096
                           000095   462 _P15	=	0x0095
                           000094   463 _P14	=	0x0094
                           000094   464 _SDA	=	0x0094
                           000093   465 _P13	=	0x0093
                           000093   466 _SCL	=	0x0093
                           000092   467 _P12	=	0x0092
                           000091   468 _P11	=	0x0091
                           000090   469 _P10	=	0x0090
                           00008F   470 _TF1	=	0x008f
                           00008E   471 _TR1	=	0x008e
                           00008D   472 _TF0	=	0x008d
                           00008C   473 _TR0	=	0x008c
                           00008B   474 _IE1	=	0x008b
                           00008A   475 _IT1	=	0x008a
                           000089   476 _IE0	=	0x0089
                           000088   477 _IT0	=	0x0088
                           000087   478 _P07	=	0x0087
                           000087   479 _RXD	=	0x0087
                           000086   480 _P06	=	0x0086
                           000086   481 _TXD	=	0x0086
                           000085   482 _P05	=	0x0085
                           000084   483 _P04	=	0x0084
                           000084   484 _STADC	=	0x0084
                           000083   485 _P03	=	0x0083
                           000082   486 _P02	=	0x0082
                           000082   487 _RXD_1	=	0x0082
                           000081   488 _P01	=	0x0081
                           000081   489 _MISO	=	0x0081
                           000080   490 _P00	=	0x0080
                           000080   491 _MOSI	=	0x0080
                                    492 ;--------------------------------------------------------
                                    493 ; overlayable register banks
                                    494 ;--------------------------------------------------------
                                    495 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        496 	.ds 8
                                    497 ;--------------------------------------------------------
                                    498 ; internal ram data
                                    499 ;--------------------------------------------------------
                                    500 	.area DSEG    (DATA)
      000014                        501 _DSPstate::
      000014                        502 	.ds 1
      000015                        503 _dgt::
      000015                        504 	.ds 3
                                    505 ;--------------------------------------------------------
                                    506 ; overlayable items in internal ram 
                                    507 ;--------------------------------------------------------
                                    508 	.area	OSEG    (OVR,DATA)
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
                                    565 ;Allocation info for local variables in function 'DSPscan'
                                    566 ;------------------------------------------------------------
                                    567 ;ch                        Allocated to registers r7 
                                    568 ;------------------------------------------------------------
                                    569 ;	dsp.c:40: void DSPscan( void )
                                    570 ;	-----------------------------------------
                                    571 ;	 function DSPscan
                                    572 ;	-----------------------------------------
      0008A4                        573 _DSPscan:
                           000007   574 	ar7 = 0x07
                           000006   575 	ar6 = 0x06
                           000005   576 	ar5 = 0x05
                           000004   577 	ar4 = 0x04
                           000003   578 	ar3 = 0x03
                           000002   579 	ar2 = 0x02
                           000001   580 	ar1 = 0x01
                           000000   581 	ar0 = 0x00
                                    582 ;	dsp.c:45: P0	 = 0xF0;
      0008A4 75 80 F0         [24]  583 	mov	_P0,#0xf0
                                    584 ;	dsp.c:46: P1	&= 0x78;
      0008A7 53 90 78         [24]  585 	anl	_P1,#0x78
                                    586 ;	dsp.c:47: P3	&= 0xFE;
      0008AA 53 B0 FE         [24]  587 	anl	_P3,#0xfe
                                    588 ;	dsp.c:50: if( ++DSPstate > 2 ) DSPstate = 0;
      0008AD 05 14            [12]  589 	inc	_DSPstate
      0008AF E5 14            [12]  590 	mov	a,_DSPstate
      0008B1 24 FD            [12]  591 	add	a,#0xff - 0x02
      0008B3 50 03            [24]  592 	jnc	00102$
      0008B5 75 14 00         [24]  593 	mov	_DSPstate,#0x00
      0008B8                        594 00102$:
                                    595 ;	dsp.c:52: if( OSstate == OSPCHG && flag.DSena == 0 )
      0008B8 74 02            [12]  596 	mov	a,#0x02
      0008BA B5 29 06         [24]  597 	cjne	a,_OSstate,00142$
      0008BD E4               [12]  598 	clr	a
      0008BE B5 2A 02         [24]  599 	cjne	a,(_OSstate + 1),00142$
      0008C1 80 02            [24]  600 	sjmp	00143$
      0008C3                        601 00142$:
      0008C3 80 07            [24]  602 	sjmp	00104$
      0008C5                        603 00143$:
      0008C5 78 2D            [12]  604 	mov	r0,#_flag
      0008C7 E6               [12]  605 	mov	a,@r0
      0008C8 20 E1 01         [24]  606 	jb	acc.1,00104$
                                    607 ;	dsp.c:55: return;
      0008CB 22               [24]  608 	ret
      0008CC                        609 00104$:
                                    610 ;	dsp.c:58: switch( DSPstate )
      0008CC E4               [12]  611 	clr	a
      0008CD B5 14 02         [24]  612 	cjne	a,_DSPstate,00145$
      0008D0 80 10            [24]  613 	sjmp	00106$
      0008D2                        614 00145$:
      0008D2 74 01            [12]  615 	mov	a,#0x01
      0008D4 B5 14 02         [24]  616 	cjne	a,_DSPstate,00146$
      0008D7 80 23            [24]  617 	sjmp	00107$
      0008D9                        618 00146$:
      0008D9 74 02            [12]  619 	mov	a,#0x02
      0008DB B5 14 03         [24]  620 	cjne	a,_DSPstate,00147$
      0008DE 02 09 29         [24]  621 	ljmp	00111$
      0008E1                        622 00147$:
      0008E1 22               [24]  623 	ret
                                    624 ;	dsp.c:60: case 0 :	// Show Voltage digit
      0008E2                        625 00106$:
                                    626 ;	dsp.c:61: ch	 = dgt[0];
                                    627 ;	dsp.c:62: P0	|= P0dgt[ ch ];
      0008E2 E5 15            [12]  628 	mov	a,_dgt
      0008E4 FF               [12]  629 	mov	r7,a
      0008E5 90 0C 35         [24]  630 	mov	dptr,#_P0dgt
      0008E8 93               [24]  631 	movc	a,@a+dptr
      0008E9 42 80            [12]  632 	orl	_P0,a
                                    633 ;	dsp.c:63: P1	|= P1dgt[ ch ];
      0008EB EF               [12]  634 	mov	a,r7
      0008EC 90 0C 47         [24]  635 	mov	dptr,#_P1dgt
      0008EF 93               [24]  636 	movc	a,@a+dptr
      0008F0 42 90            [12]  637 	orl	_P1,a
                                    638 ;	dsp.c:64: P3	|= P3dgt[ ch ];
      0008F2 EF               [12]  639 	mov	a,r7
      0008F3 90 0C 59         [24]  640 	mov	dptr,#_P3dgt
      0008F6 93               [24]  641 	movc	a,@a+dptr
      0008F7 42 B0            [12]  642 	orl	_P3,a
                                    643 ;	dsp.c:67: VS0 = 0;
      0008F9 C2 85            [12]  644 	clr	_P05
                                    645 ;	dsp.c:68: break;
      0008FB 22               [24]  646 	ret
                                    647 ;	dsp.c:70: case 1 :	// Show Voltage digit
      0008FC                        648 00107$:
                                    649 ;	dsp.c:71: ch	 = dgt[1];
                                    650 ;	dsp.c:72: P0	|= P0dgt[ ch ];
      0008FC E5 16            [12]  651 	mov	a,(_dgt + 0x0001)
      0008FE FF               [12]  652 	mov	r7,a
      0008FF 90 0C 35         [24]  653 	mov	dptr,#_P0dgt
      000902 93               [24]  654 	movc	a,@a+dptr
      000903 42 80            [12]  655 	orl	_P0,a
                                    656 ;	dsp.c:73: P1	|= P1dgt[ ch ];
      000905 EF               [12]  657 	mov	a,r7
      000906 90 0C 47         [24]  658 	mov	dptr,#_P1dgt
      000909 93               [24]  659 	movc	a,@a+dptr
      00090A 42 90            [12]  660 	orl	_P1,a
                                    661 ;	dsp.c:74: P3	|= P3dgt[ ch ];
      00090C EF               [12]  662 	mov	a,r7
      00090D 90 0C 59         [24]  663 	mov	dptr,#_P3dgt
      000910 93               [24]  664 	movc	a,@a+dptr
      000911 42 B0            [12]  665 	orl	_P3,a
                                    666 ;	dsp.c:76: if( flag.DSdot & 0x01 )
      000913 78 2D            [12]  667 	mov	r0,#_flag
      000915 E6               [12]  668 	mov	a,@r0
      000916 03               [12]  669 	rr	a
      000917 03               [12]  670 	rr	a
      000918 54 01            [12]  671 	anl	a,#0x01
      00091A FE               [12]  672 	mov	r6,a
      00091B 30 E0 05         [24]  673 	jnb	acc.0,00109$
                                    674 ;	dsp.c:78: P1 |= 0x01;
      00091E 43 90 01         [24]  675 	orl	_P1,#0x01
      000921 80 03            [24]  676 	sjmp	00110$
      000923                        677 00109$:
                                    678 ;	dsp.c:82: P1 &= 0xFE;
      000923 53 90 FE         [24]  679 	anl	_P1,#0xfe
      000926                        680 00110$:
                                    681 ;	dsp.c:86: VS1 = 0;
      000926 C2 86            [12]  682 	clr	_P06
                                    683 ;	dsp.c:87: break;
                                    684 ;	dsp.c:90: case 2 :	// Show Voltage digit
      000928 22               [24]  685 	ret
      000929                        686 00111$:
                                    687 ;	dsp.c:91: ch	 = dgt[2];
                                    688 ;	dsp.c:94: if( ch == 0 ) ch = 17;
      000929 E5 17            [12]  689 	mov	a,(_dgt + 0x0002)
      00092B FF               [12]  690 	mov	r7,a
      00092C 70 02            [24]  691 	jnz	00113$
      00092E 7F 11            [12]  692 	mov	r7,#0x11
      000930                        693 00113$:
                                    694 ;	dsp.c:96: P0	|= P0dgt[ ch ];
      000930 EF               [12]  695 	mov	a,r7
      000931 90 0C 35         [24]  696 	mov	dptr,#_P0dgt
      000934 93               [24]  697 	movc	a,@a+dptr
      000935 42 80            [12]  698 	orl	_P0,a
                                    699 ;	dsp.c:97: P1	|= P1dgt[ ch ];
      000937 EF               [12]  700 	mov	a,r7
      000938 90 0C 47         [24]  701 	mov	dptr,#_P1dgt
      00093B 93               [24]  702 	movc	a,@a+dptr
      00093C 42 90            [12]  703 	orl	_P1,a
                                    704 ;	dsp.c:98: P3	|= P3dgt[ ch ];
      00093E EF               [12]  705 	mov	a,r7
      00093F 90 0C 59         [24]  706 	mov	dptr,#_P3dgt
      000942 93               [24]  707 	movc	a,@a+dptr
      000943 42 B0            [12]  708 	orl	_P3,a
                                    709 ;	dsp.c:101: VS2 = 0;
      000945 C2 87            [12]  710 	clr	_P07
                                    711 ;	dsp.c:103: }
      000947 22               [24]  712 	ret
                                    713 ;------------------------------------------------------------
                                    714 ;Allocation info for local variables in function 'DSPinit'
                                    715 ;------------------------------------------------------------
                                    716 ;	dsp.c:108: void DSPinit( void )
                                    717 ;	-----------------------------------------
                                    718 ;	 function DSPinit
                                    719 ;	-----------------------------------------
      000948                        720 _DSPinit:
                                    721 ;	dsp.c:111: DSPstate	= 0;
      000948 75 14 00         [24]  722 	mov	_DSPstate,#0x00
                                    723 ;	dsp.c:112: flag.DSena	= 1;
      00094B 78 2D            [12]  724 	mov	r0,#_flag
      00094D E6               [12]  725 	mov	a,@r0
      00094E 44 02            [12]  726 	orl	a,#0x02
      000950 F6               [12]  727 	mov	@r0,a
      000951 22               [24]  728 	ret
                                    729 	.area CSEG    (CODE)
                                    730 	.area CONST   (CODE)
      000C35                        731 _P0dgt:
      000C35 05                     732 	.db #0x05	; 5
      000C36 05                     733 	.db #0x05	; 5
      000C37 06                     734 	.db #0x06	; 6
      000C38 07                     735 	.db #0x07	; 7
      000C39 07                     736 	.db #0x07	; 7
      000C3A 03                     737 	.db #0x03	; 3
      000C3B 03                     738 	.db #0x03	; 3
      000C3C 05                     739 	.db #0x05	; 5
      000C3D 07                     740 	.db #0x07	; 7
      000C3E 07                     741 	.db #0x07	; 7
      000C3F 07                     742 	.db #0x07	; 7
      000C40 03                     743 	.db #0x03	; 3
      000C41 00                     744 	.db #0x00	; 0
      000C42 07                     745 	.db #0x07	; 7
      000C43 02                     746 	.db #0x02	; 2
      000C44 02                     747 	.db #0x02	; 2
      000C45 06                     748 	.db #0x06	; 6
      000C46 00                     749 	.db #0x00	; 0
      000C47                        750 _P1dgt:
      000C47 86                     751 	.db #0x86	; 134
      000C48 00                     752 	.db #0x00	; 0
      000C49 06                     753 	.db #0x06	; 6
      000C4A 02                     754 	.db #0x02	; 2
      000C4B 80                     755 	.db #0x80	; 128
      000C4C 82                     756 	.db #0x82	; 130
      000C4D 86                     757 	.db #0x86	; 134
      000C4E 00                     758 	.db #0x00	; 0
      000C4F 86                     759 	.db #0x86	; 134
      000C50 82                     760 	.db #0x82	; 130
      000C51 80                     761 	.db #0x80	; 128
      000C52 86                     762 	.db #0x86	; 134
      000C53 86                     763 	.db #0x86	; 134
      000C54 06                     764 	.db #0x06	; 6
      000C55 86                     765 	.db #0x86	; 134
      000C56 84                     766 	.db #0x84	; 132
      000C57 84                     767 	.db #0x84	; 132
      000C58 00                     768 	.db #0x00	; 0
      000C59                        769 _P3dgt:
      000C59 01                     770 	.db #0x01	; 1
      000C5A 00                     771 	.db #0x00	; 0
      000C5B 01                     772 	.db #0x01	; 1
      000C5C 01                     773 	.db #0x01	; 1
      000C5D 00                     774 	.db #0x00	; 0
      000C5E 01                     775 	.db #0x01	; 1
      000C5F 01                     776 	.db #0x01	; 1
      000C60 01                     777 	.db #0x01	; 1
      000C61 01                     778 	.db #0x01	; 1
      000C62 01                     779 	.db #0x01	; 1
      000C63 01                     780 	.db #0x01	; 1
      000C64 00                     781 	.db #0x00	; 0
      000C65 01                     782 	.db #0x01	; 1
      000C66 00                     783 	.db #0x00	; 0
      000C67 01                     784 	.db #0x01	; 1
      000C68 01                     785 	.db #0x01	; 1
      000C69 01                     786 	.db #0x01	; 1
      000C6A 00                     787 	.db #0x00	; 0
                                    788 	.area XINIT   (CODE)
                                    789 	.area CABS    (ABS,CODE)
