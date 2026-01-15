                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ANSI-C Compiler
                                      3 ; Version 3.6.0 #9615 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module flmem
                                      6 	.optsdcc -mmcs51 --model-small
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _FLwrite_PARM_2
                                     12 	.globl _FLdata
                                     13 	.globl _MOSI
                                     14 	.globl _P00
                                     15 	.globl _MISO
                                     16 	.globl _P01
                                     17 	.globl _RXD_1
                                     18 	.globl _P02
                                     19 	.globl _P03
                                     20 	.globl _STADC
                                     21 	.globl _P04
                                     22 	.globl _P05
                                     23 	.globl _TXD
                                     24 	.globl _P06
                                     25 	.globl _RXD
                                     26 	.globl _P07
                                     27 	.globl _IT0
                                     28 	.globl _IE0
                                     29 	.globl _IT1
                                     30 	.globl _IE1
                                     31 	.globl _TR0
                                     32 	.globl _TF0
                                     33 	.globl _TR1
                                     34 	.globl _TF1
                                     35 	.globl _P10
                                     36 	.globl _P11
                                     37 	.globl _P12
                                     38 	.globl _SCL
                                     39 	.globl _P13
                                     40 	.globl _SDA
                                     41 	.globl _P14
                                     42 	.globl _P15
                                     43 	.globl _TXD_1
                                     44 	.globl _P16
                                     45 	.globl _P17
                                     46 	.globl _RI
                                     47 	.globl _TI
                                     48 	.globl _RB8
                                     49 	.globl _TB8
                                     50 	.globl _REN
                                     51 	.globl _SM2
                                     52 	.globl _SM1
                                     53 	.globl _FE
                                     54 	.globl _SM0
                                     55 	.globl _P20
                                     56 	.globl _EX0
                                     57 	.globl _ET0
                                     58 	.globl _EX1
                                     59 	.globl _ET1
                                     60 	.globl _ES
                                     61 	.globl _EBOD
                                     62 	.globl _EADC
                                     63 	.globl _EA
                                     64 	.globl _P30
                                     65 	.globl _PX0
                                     66 	.globl _PT0
                                     67 	.globl _PX1
                                     68 	.globl _PT1
                                     69 	.globl _PS
                                     70 	.globl _PBOD
                                     71 	.globl _PADC
                                     72 	.globl _I2CPX
                                     73 	.globl _AA
                                     74 	.globl _SI
                                     75 	.globl _STO
                                     76 	.globl _STA
                                     77 	.globl _I2CEN
                                     78 	.globl _CM_RL2
                                     79 	.globl _TR2
                                     80 	.globl _TF2
                                     81 	.globl _P
                                     82 	.globl _OV
                                     83 	.globl _RS0
                                     84 	.globl _RS1
                                     85 	.globl _F0
                                     86 	.globl _AC
                                     87 	.globl _CY
                                     88 	.globl _CLRPWM
                                     89 	.globl _PWMF
                                     90 	.globl _LOAD
                                     91 	.globl _PWMRUN
                                     92 	.globl _ADCHS0
                                     93 	.globl _ADCHS1
                                     94 	.globl _ADCHS2
                                     95 	.globl _ADCHS3
                                     96 	.globl _ETGSEL0
                                     97 	.globl _ETGSEL1
                                     98 	.globl _ADCS
                                     99 	.globl _ADCF
                                    100 	.globl _RI_1
                                    101 	.globl _TI_1
                                    102 	.globl _RB8_1
                                    103 	.globl _TB8_1
                                    104 	.globl _REN_1
                                    105 	.globl _SM2_1
                                    106 	.globl _SM1_1
                                    107 	.globl _FE_1
                                    108 	.globl _SM0_1
                                    109 	.globl _EIPH1
                                    110 	.globl _EIP1
                                    111 	.globl _PMD
                                    112 	.globl _PMEN
                                    113 	.globl _PDTCNT
                                    114 	.globl _PDTEN
                                    115 	.globl _SCON_1
                                    116 	.globl _EIPH
                                    117 	.globl _AINDIDS
                                    118 	.globl _SPDR
                                    119 	.globl _SPSR
                                    120 	.globl _SPCR2
                                    121 	.globl _SPCR
                                    122 	.globl _CAPCON4
                                    123 	.globl _CAPCON3
                                    124 	.globl _B
                                    125 	.globl _EIP
                                    126 	.globl _C2H
                                    127 	.globl _C2L
                                    128 	.globl _PIF
                                    129 	.globl _PIPEN
                                    130 	.globl _PINEN
                                    131 	.globl _PICON
                                    132 	.globl _ADCCON0
                                    133 	.globl _C1H
                                    134 	.globl _C1L
                                    135 	.globl _C0H
                                    136 	.globl _C0L
                                    137 	.globl _ADCDLY
                                    138 	.globl _ADCCON2
                                    139 	.globl _ADCCON1
                                    140 	.globl _ACC
                                    141 	.globl _PWMCON1
                                    142 	.globl _PIOCON0
                                    143 	.globl _PWM3L
                                    144 	.globl _PWM2L
                                    145 	.globl _PWM1L
                                    146 	.globl _PWM0L
                                    147 	.globl _PWMPL
                                    148 	.globl _PWMCON0
                                    149 	.globl _FBD
                                    150 	.globl _PNP
                                    151 	.globl _PWM3H
                                    152 	.globl _PWM2H
                                    153 	.globl _PWM1H
                                    154 	.globl _PWM0H
                                    155 	.globl _PWMPH
                                    156 	.globl _PSW
                                    157 	.globl _ADCMPH
                                    158 	.globl _ADCMPL
                                    159 	.globl _PWM5L
                                    160 	.globl _TH2
                                    161 	.globl _PWM4L
                                    162 	.globl _TL2
                                    163 	.globl _RCMP2H
                                    164 	.globl _RCMP2L
                                    165 	.globl _T2MOD
                                    166 	.globl _T2CON
                                    167 	.globl _TA
                                    168 	.globl _PIOCON1
                                    169 	.globl _RH3
                                    170 	.globl _PWM5H
                                    171 	.globl _RL3
                                    172 	.globl _PWM4H
                                    173 	.globl _T3CON
                                    174 	.globl _ADCRH
                                    175 	.globl _ADCRL
                                    176 	.globl _I2ADDR
                                    177 	.globl _I2CON
                                    178 	.globl _I2TOC
                                    179 	.globl _I2CLK
                                    180 	.globl _I2STAT
                                    181 	.globl _I2DAT
                                    182 	.globl _SADDR_1
                                    183 	.globl _SADEN_1
                                    184 	.globl _SADEN
                                    185 	.globl _IP
                                    186 	.globl _PWMINTC
                                    187 	.globl _IPH
                                    188 	.globl _P2S
                                    189 	.globl _P1SR
                                    190 	.globl _P1M2
                                    191 	.globl _P1S
                                    192 	.globl _P1M1
                                    193 	.globl _P0SR
                                    194 	.globl _P0M2
                                    195 	.globl _P0S
                                    196 	.globl _P0M1
                                    197 	.globl _P3
                                    198 	.globl _IAPCN
                                    199 	.globl _IAPFD
                                    200 	.globl _P3SR
                                    201 	.globl _P3M2
                                    202 	.globl _P3S
                                    203 	.globl _P3M1
                                    204 	.globl _BODCON1
                                    205 	.globl _WDCON
                                    206 	.globl _SADDR
                                    207 	.globl _IE
                                    208 	.globl _IAPAH
                                    209 	.globl _IAPAL
                                    210 	.globl _IAPUEN
                                    211 	.globl _IAPTRG
                                    212 	.globl _BODCON0
                                    213 	.globl _AUXR1
                                    214 	.globl _P2
                                    215 	.globl _CHPCON
                                    216 	.globl _EIE1
                                    217 	.globl _EIE
                                    218 	.globl _SBUF_1
                                    219 	.globl _SBUF
                                    220 	.globl _SCON
                                    221 	.globl _CKEN
                                    222 	.globl _CKSWT
                                    223 	.globl _CKDIV
                                    224 	.globl _CAPCON2
                                    225 	.globl _CAPCON1
                                    226 	.globl _CAPCON0
                                    227 	.globl _SFRS
                                    228 	.globl _P1
                                    229 	.globl _WKCON
                                    230 	.globl _CKCON
                                    231 	.globl _TH1
                                    232 	.globl _TH0
                                    233 	.globl _TL1
                                    234 	.globl _TL0
                                    235 	.globl _TMOD
                                    236 	.globl _TCON
                                    237 	.globl _PCON
                                    238 	.globl _RWK
                                    239 	.globl _RCTRIM1
                                    240 	.globl _RCTRIM0
                                    241 	.globl _DPH
                                    242 	.globl _DPL
                                    243 	.globl _SP
                                    244 	.globl _P0
                                    245 	.globl _FLwrite
                                    246 	.globl _FLread
                                    247 	.globl _FLinit
                                    248 ;--------------------------------------------------------
                                    249 ; special function registers
                                    250 ;--------------------------------------------------------
                                    251 	.area RSEG    (ABS,DATA)
      000000                        252 	.org 0x0000
                           000080   253 _P0	=	0x0080
                           000081   254 _SP	=	0x0081
                           000082   255 _DPL	=	0x0082
                           000083   256 _DPH	=	0x0083
                           000084   257 _RCTRIM0	=	0x0084
                           000085   258 _RCTRIM1	=	0x0085
                           000086   259 _RWK	=	0x0086
                           000087   260 _PCON	=	0x0087
                           000088   261 _TCON	=	0x0088
                           000089   262 _TMOD	=	0x0089
                           00008A   263 _TL0	=	0x008a
                           00008B   264 _TL1	=	0x008b
                           00008C   265 _TH0	=	0x008c
                           00008D   266 _TH1	=	0x008d
                           00008E   267 _CKCON	=	0x008e
                           00008F   268 _WKCON	=	0x008f
                           000090   269 _P1	=	0x0090
                           000091   270 _SFRS	=	0x0091
                           000092   271 _CAPCON0	=	0x0092
                           000093   272 _CAPCON1	=	0x0093
                           000094   273 _CAPCON2	=	0x0094
                           000095   274 _CKDIV	=	0x0095
                           000096   275 _CKSWT	=	0x0096
                           000097   276 _CKEN	=	0x0097
                           000098   277 _SCON	=	0x0098
                           000099   278 _SBUF	=	0x0099
                           00009A   279 _SBUF_1	=	0x009a
                           00009B   280 _EIE	=	0x009b
                           00009C   281 _EIE1	=	0x009c
                           00009F   282 _CHPCON	=	0x009f
                           0000A0   283 _P2	=	0x00a0
                           0000A2   284 _AUXR1	=	0x00a2
                           0000A3   285 _BODCON0	=	0x00a3
                           0000A4   286 _IAPTRG	=	0x00a4
                           0000A5   287 _IAPUEN	=	0x00a5
                           0000A6   288 _IAPAL	=	0x00a6
                           0000A7   289 _IAPAH	=	0x00a7
                           0000A8   290 _IE	=	0x00a8
                           0000A9   291 _SADDR	=	0x00a9
                           0000AA   292 _WDCON	=	0x00aa
                           0000AB   293 _BODCON1	=	0x00ab
                           0000AC   294 _P3M1	=	0x00ac
                           0000AC   295 _P3S	=	0x00ac
                           0000AD   296 _P3M2	=	0x00ad
                           0000AD   297 _P3SR	=	0x00ad
                           0000AE   298 _IAPFD	=	0x00ae
                           0000AF   299 _IAPCN	=	0x00af
                           0000B0   300 _P3	=	0x00b0
                           0000B1   301 _P0M1	=	0x00b1
                           0000B1   302 _P0S	=	0x00b1
                           0000B2   303 _P0M2	=	0x00b2
                           0000B2   304 _P0SR	=	0x00b2
                           0000B3   305 _P1M1	=	0x00b3
                           0000B3   306 _P1S	=	0x00b3
                           0000B4   307 _P1M2	=	0x00b4
                           0000B4   308 _P1SR	=	0x00b4
                           0000B5   309 _P2S	=	0x00b5
                           0000B7   310 _IPH	=	0x00b7
                           0000B7   311 _PWMINTC	=	0x00b7
                           0000B8   312 _IP	=	0x00b8
                           0000B9   313 _SADEN	=	0x00b9
                           0000BA   314 _SADEN_1	=	0x00ba
                           0000BB   315 _SADDR_1	=	0x00bb
                           0000BC   316 _I2DAT	=	0x00bc
                           0000BD   317 _I2STAT	=	0x00bd
                           0000BE   318 _I2CLK	=	0x00be
                           0000BF   319 _I2TOC	=	0x00bf
                           0000C0   320 _I2CON	=	0x00c0
                           0000C1   321 _I2ADDR	=	0x00c1
                           0000C2   322 _ADCRL	=	0x00c2
                           0000C3   323 _ADCRH	=	0x00c3
                           0000C4   324 _T3CON	=	0x00c4
                           0000C4   325 _PWM4H	=	0x00c4
                           0000C5   326 _RL3	=	0x00c5
                           0000C5   327 _PWM5H	=	0x00c5
                           0000C6   328 _RH3	=	0x00c6
                           0000C6   329 _PIOCON1	=	0x00c6
                           0000C7   330 _TA	=	0x00c7
                           0000C8   331 _T2CON	=	0x00c8
                           0000C9   332 _T2MOD	=	0x00c9
                           0000CA   333 _RCMP2L	=	0x00ca
                           0000CB   334 _RCMP2H	=	0x00cb
                           0000CC   335 _TL2	=	0x00cc
                           0000CC   336 _PWM4L	=	0x00cc
                           0000CD   337 _TH2	=	0x00cd
                           0000CD   338 _PWM5L	=	0x00cd
                           0000CE   339 _ADCMPL	=	0x00ce
                           0000CF   340 _ADCMPH	=	0x00cf
                           0000D0   341 _PSW	=	0x00d0
                           0000D1   342 _PWMPH	=	0x00d1
                           0000D2   343 _PWM0H	=	0x00d2
                           0000D3   344 _PWM1H	=	0x00d3
                           0000D4   345 _PWM2H	=	0x00d4
                           0000D5   346 _PWM3H	=	0x00d5
                           0000D6   347 _PNP	=	0x00d6
                           0000D7   348 _FBD	=	0x00d7
                           0000D8   349 _PWMCON0	=	0x00d8
                           0000D9   350 _PWMPL	=	0x00d9
                           0000DA   351 _PWM0L	=	0x00da
                           0000DB   352 _PWM1L	=	0x00db
                           0000DC   353 _PWM2L	=	0x00dc
                           0000DD   354 _PWM3L	=	0x00dd
                           0000DE   355 _PIOCON0	=	0x00de
                           0000DF   356 _PWMCON1	=	0x00df
                           0000E0   357 _ACC	=	0x00e0
                           0000E1   358 _ADCCON1	=	0x00e1
                           0000E2   359 _ADCCON2	=	0x00e2
                           0000E3   360 _ADCDLY	=	0x00e3
                           0000E4   361 _C0L	=	0x00e4
                           0000E5   362 _C0H	=	0x00e5
                           0000E6   363 _C1L	=	0x00e6
                           0000E7   364 _C1H	=	0x00e7
                           0000E8   365 _ADCCON0	=	0x00e8
                           0000E9   366 _PICON	=	0x00e9
                           0000EA   367 _PINEN	=	0x00ea
                           0000EB   368 _PIPEN	=	0x00eb
                           0000EC   369 _PIF	=	0x00ec
                           0000ED   370 _C2L	=	0x00ed
                           0000EE   371 _C2H	=	0x00ee
                           0000EF   372 _EIP	=	0x00ef
                           0000F0   373 _B	=	0x00f0
                           0000F1   374 _CAPCON3	=	0x00f1
                           0000F2   375 _CAPCON4	=	0x00f2
                           0000F3   376 _SPCR	=	0x00f3
                           0000F3   377 _SPCR2	=	0x00f3
                           0000F4   378 _SPSR	=	0x00f4
                           0000F5   379 _SPDR	=	0x00f5
                           0000F6   380 _AINDIDS	=	0x00f6
                           0000F7   381 _EIPH	=	0x00f7
                           0000F8   382 _SCON_1	=	0x00f8
                           0000F9   383 _PDTEN	=	0x00f9
                           0000FA   384 _PDTCNT	=	0x00fa
                           0000FB   385 _PMEN	=	0x00fb
                           0000FC   386 _PMD	=	0x00fc
                           0000FE   387 _EIP1	=	0x00fe
                           0000FF   388 _EIPH1	=	0x00ff
                                    389 ;--------------------------------------------------------
                                    390 ; special function bits
                                    391 ;--------------------------------------------------------
                                    392 	.area RSEG    (ABS,DATA)
      000000                        393 	.org 0x0000
                           0000FF   394 _SM0_1	=	0x00ff
                           0000FF   395 _FE_1	=	0x00ff
                           0000FE   396 _SM1_1	=	0x00fe
                           0000FD   397 _SM2_1	=	0x00fd
                           0000FC   398 _REN_1	=	0x00fc
                           0000FB   399 _TB8_1	=	0x00fb
                           0000FA   400 _RB8_1	=	0x00fa
                           0000F9   401 _TI_1	=	0x00f9
                           0000F8   402 _RI_1	=	0x00f8
                           0000EF   403 _ADCF	=	0x00ef
                           0000EE   404 _ADCS	=	0x00ee
                           0000ED   405 _ETGSEL1	=	0x00ed
                           0000EC   406 _ETGSEL0	=	0x00ec
                           0000EB   407 _ADCHS3	=	0x00eb
                           0000EA   408 _ADCHS2	=	0x00ea
                           0000E9   409 _ADCHS1	=	0x00e9
                           0000E8   410 _ADCHS0	=	0x00e8
                           0000DF   411 _PWMRUN	=	0x00df
                           0000DE   412 _LOAD	=	0x00de
                           0000DD   413 _PWMF	=	0x00dd
                           0000DC   414 _CLRPWM	=	0x00dc
                           0000D7   415 _CY	=	0x00d7
                           0000D6   416 _AC	=	0x00d6
                           0000D5   417 _F0	=	0x00d5
                           0000D4   418 _RS1	=	0x00d4
                           0000D3   419 _RS0	=	0x00d3
                           0000D2   420 _OV	=	0x00d2
                           0000D0   421 _P	=	0x00d0
                           0000CF   422 _TF2	=	0x00cf
                           0000CA   423 _TR2	=	0x00ca
                           0000C8   424 _CM_RL2	=	0x00c8
                           0000C6   425 _I2CEN	=	0x00c6
                           0000C5   426 _STA	=	0x00c5
                           0000C4   427 _STO	=	0x00c4
                           0000C3   428 _SI	=	0x00c3
                           0000C2   429 _AA	=	0x00c2
                           0000C0   430 _I2CPX	=	0x00c0
                           0000BE   431 _PADC	=	0x00be
                           0000BD   432 _PBOD	=	0x00bd
                           0000BC   433 _PS	=	0x00bc
                           0000BB   434 _PT1	=	0x00bb
                           0000BA   435 _PX1	=	0x00ba
                           0000B9   436 _PT0	=	0x00b9
                           0000B8   437 _PX0	=	0x00b8
                           0000B0   438 _P30	=	0x00b0
                           0000AF   439 _EA	=	0x00af
                           0000AE   440 _EADC	=	0x00ae
                           0000AD   441 _EBOD	=	0x00ad
                           0000AC   442 _ES	=	0x00ac
                           0000AB   443 _ET1	=	0x00ab
                           0000AA   444 _EX1	=	0x00aa
                           0000A9   445 _ET0	=	0x00a9
                           0000A8   446 _EX0	=	0x00a8
                           0000A0   447 _P20	=	0x00a0
                           00009F   448 _SM0	=	0x009f
                           00009F   449 _FE	=	0x009f
                           00009E   450 _SM1	=	0x009e
                           00009D   451 _SM2	=	0x009d
                           00009C   452 _REN	=	0x009c
                           00009B   453 _TB8	=	0x009b
                           00009A   454 _RB8	=	0x009a
                           000099   455 _TI	=	0x0099
                           000098   456 _RI	=	0x0098
                           000097   457 _P17	=	0x0097
                           000096   458 _P16	=	0x0096
                           000096   459 _TXD_1	=	0x0096
                           000095   460 _P15	=	0x0095
                           000094   461 _P14	=	0x0094
                           000094   462 _SDA	=	0x0094
                           000093   463 _P13	=	0x0093
                           000093   464 _SCL	=	0x0093
                           000092   465 _P12	=	0x0092
                           000091   466 _P11	=	0x0091
                           000090   467 _P10	=	0x0090
                           00008F   468 _TF1	=	0x008f
                           00008E   469 _TR1	=	0x008e
                           00008D   470 _TF0	=	0x008d
                           00008C   471 _TR0	=	0x008c
                           00008B   472 _IE1	=	0x008b
                           00008A   473 _IT1	=	0x008a
                           000089   474 _IE0	=	0x0089
                           000088   475 _IT0	=	0x0088
                           000087   476 _P07	=	0x0087
                           000087   477 _RXD	=	0x0087
                           000086   478 _P06	=	0x0086
                           000086   479 _TXD	=	0x0086
                           000085   480 _P05	=	0x0085
                           000084   481 _P04	=	0x0084
                           000084   482 _STADC	=	0x0084
                           000083   483 _P03	=	0x0083
                           000082   484 _P02	=	0x0082
                           000082   485 _RXD_1	=	0x0082
                           000081   486 _P01	=	0x0081
                           000081   487 _MISO	=	0x0081
                           000080   488 _P00	=	0x0080
                           000080   489 _MOSI	=	0x0080
                                    490 ;--------------------------------------------------------
                                    491 ; overlayable register banks
                                    492 ;--------------------------------------------------------
                                    493 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        494 	.ds 8
                                    495 ;--------------------------------------------------------
                                    496 ; internal ram data
                                    497 ;--------------------------------------------------------
                                    498 	.area DSEG    (DATA)
                                    499 ;--------------------------------------------------------
                                    500 ; overlayable items in internal ram 
                                    501 ;--------------------------------------------------------
                                    502 	.area	OSEG    (OVR,DATA)
      000018                        503 _FLwrite_PARM_2:
      000018                        504 	.ds 1
                                    505 	.area	OSEG    (OVR,DATA)
                                    506 ;--------------------------------------------------------
                                    507 ; indirectly addressable internal ram data
                                    508 ;--------------------------------------------------------
                                    509 	.area ISEG    (DATA)
                                    510 ;--------------------------------------------------------
                                    511 ; absolute internal ram data
                                    512 ;--------------------------------------------------------
                                    513 	.area IABS    (ABS,DATA)
                                    514 	.area IABS    (ABS,DATA)
                                    515 ;--------------------------------------------------------
                                    516 ; bit data
                                    517 ;--------------------------------------------------------
                                    518 	.area BSEG    (BIT)
                                    519 ;--------------------------------------------------------
                                    520 ; paged external ram data
                                    521 ;--------------------------------------------------------
                                    522 	.area PSEG    (PAG,XDATA)
                                    523 ;--------------------------------------------------------
                                    524 ; external ram data
                                    525 ;--------------------------------------------------------
                                    526 	.area XSEG    (XDATA)
                                    527 ;--------------------------------------------------------
                                    528 ; absolute external ram data
                                    529 ;--------------------------------------------------------
                                    530 	.area XABS    (ABS,XDATA)
                                    531 ;--------------------------------------------------------
                                    532 ; external initialized ram data
                                    533 ;--------------------------------------------------------
                                    534 	.area XISEG   (XDATA)
                                    535 	.area HOME    (CODE)
                                    536 	.area GSINIT0 (CODE)
                                    537 	.area GSINIT1 (CODE)
                                    538 	.area GSINIT2 (CODE)
                                    539 	.area GSINIT3 (CODE)
                                    540 	.area GSINIT4 (CODE)
                                    541 	.area GSINIT5 (CODE)
                                    542 	.area GSINIT  (CODE)
                                    543 	.area GSFINAL (CODE)
                                    544 	.area CSEG    (CODE)
                                    545 ;--------------------------------------------------------
                                    546 ; global & static initialisations
                                    547 ;--------------------------------------------------------
                                    548 	.area HOME    (CODE)
                                    549 	.area GSINIT  (CODE)
                                    550 	.area GSFINAL (CODE)
                                    551 	.area GSINIT  (CODE)
                                    552 ;--------------------------------------------------------
                                    553 ; Home
                                    554 ;--------------------------------------------------------
                                    555 	.area HOME    (CODE)
                                    556 	.area HOME    (CODE)
                                    557 ;--------------------------------------------------------
                                    558 ; code
                                    559 ;--------------------------------------------------------
                                    560 	.area CSEG    (CODE)
                                    561 ;------------------------------------------------------------
                                    562 ;Allocation info for local variables in function 'FLwrite'
                                    563 ;------------------------------------------------------------
                                    564 ;val                       Allocated with name '_FLwrite_PARM_2'
                                    565 ;idx                       Allocated to registers r7 
                                    566 ;try                       Allocated to registers r6 
                                    567 ;------------------------------------------------------------
                                    568 ;	flmem.c:22: void FLwrite( unsigned char idx, unsigned char val )
                                    569 ;	-----------------------------------------
                                    570 ;	 function FLwrite
                                    571 ;	-----------------------------------------
      000952                        572 _FLwrite:
                           000007   573 	ar7 = 0x07
                           000006   574 	ar6 = 0x06
                           000005   575 	ar5 = 0x05
                           000004   576 	ar4 = 0x04
                           000003   577 	ar3 = 0x03
                           000002   578 	ar2 = 0x02
                           000001   579 	ar1 = 0x01
                           000000   580 	ar0 = 0x00
      000952 AF 82            [24]  581 	mov	r7,dpl
                                    582 ;	flmem.c:26: while( try < 3 )
      000954 7E 00            [12]  583 	mov	r6,#0x00
      000956                        584 00104$:
      000956 BE 03 00         [24]  585 	cjne	r6,#0x03,00119$
      000959                        586 00119$:
      000959 50 56            [24]  587 	jnc	00107$
                                    588 ;	flmem.c:29: TA	 = 0xAA;
      00095B 75 C7 AA         [24]  589 	mov	_TA,#0xaa
                                    590 ;	flmem.c:30: TA	 = 0x55;
      00095E 75 C7 55         [24]  591 	mov	_TA,#0x55
                                    592 ;	flmem.c:31: CHPCON	|= 0x01;		// IAPEN = 1, enable IAP mode
      000961 43 9F 01         [24]  593 	orl	_CHPCON,#0x01
                                    594 ;	flmem.c:34: TA	 = 0xAA;
      000964 75 C7 AA         [24]  595 	mov	_TA,#0xaa
                                    596 ;	flmem.c:35: TA	 = 0x55;
      000967 75 C7 55         [24]  597 	mov	_TA,#0x55
                                    598 ;	flmem.c:36: IAPUEN	|= 0x01;		// APUEN = 1, enable APROM update
      00096A 43 A5 01         [24]  599 	orl	_IAPUEN,#0x01
                                    600 ;	flmem.c:39: IAPCN   = PAGE_ERASE_AP;
      00096D 75 AF 22         [24]  601 	mov	_IAPCN,#0x22
                                    602 ;	flmem.c:40: IAPAH	= (FLASHAREA) >> 8;
      000970 75 A7 20         [24]  603 	mov	_IAPAH,#0x20
                                    604 ;	flmem.c:41: IAPAL   = 0x00;
      000973 75 A6 00         [24]  605 	mov	_IAPAL,#0x00
                                    606 ;	flmem.c:42: IAPFD   = 0xFF;
      000976 75 AE FF         [24]  607 	mov	_IAPFD,#0xff
                                    608 ;	flmem.c:45: IAPCN	= BYTE_PROGRAM_AP;
      000979 75 AF 21         [24]  609 	mov	_IAPCN,#0x21
                                    610 ;	flmem.c:46: IAPAH	= (FLASHAREA) >> 8;
      00097C 75 A7 20         [24]  611 	mov	_IAPAH,#0x20
                                    612 ;	flmem.c:47: IAPAL	= (idx) & 0xFF; 
      00097F 8F A6            [24]  613 	mov	_IAPAL,r7
                                    614 ;	flmem.c:48: IAPFD	= val;
      000981 85 18 AE         [24]  615 	mov	_IAPFD,_FLwrite_PARM_2
                                    616 ;	flmem.c:51: TA	= 0xAA;
      000984 75 C7 AA         [24]  617 	mov	_TA,#0xaa
                                    618 ;	flmem.c:52: TA	= 0xAA;
      000987 75 C7 AA         [24]  619 	mov	_TA,#0xaa
                                    620 ;	flmem.c:53: TA	= 0x55;
      00098A 75 C7 55         [24]  621 	mov	_TA,#0x55
                                    622 ;	flmem.c:54: IAPTRG |= 0x01;			// Write ‘1’ to IAPGO to trigger IAP process
      00098D 43 A4 01         [24]  623 	orl	_IAPTRG,#0x01
                                    624 ;	flmem.c:57: TA	= 0xAA;
      000990 75 C7 AA         [24]  625 	mov	_TA,#0xaa
                                    626 ;	flmem.c:58: TA	= 0x55;
      000993 75 C7 55         [24]  627 	mov	_TA,#0x55
                                    628 ;	flmem.c:59: IAPUEN &= ~0x01;		// APUEN = 0, disable APROM update
      000996 53 A5 FE         [24]  629 	anl	_IAPUEN,#0xfe
                                    630 ;	flmem.c:62: TA	= 0xAA;
      000999 75 C7 AA         [24]  631 	mov	_TA,#0xaa
                                    632 ;	flmem.c:63: TA	= 0x55;
      00099C 75 C7 55         [24]  633 	mov	_TA,#0x55
                                    634 ;	flmem.c:64: CHPCON	&= ~0x01;		// IAPEN = 0, disable IAP mode
      00099F 53 9F FE         [24]  635 	anl	_CHPCON,#0xfe
                                    636 ;	flmem.c:67: if( FLdata[idx] == val )
      0009A2 8F 82            [24]  637 	mov	dpl,r7
      0009A4 75 83 20         [24]  638 	mov	dph,#(_FLdata >> 8)
      0009A7 E4               [12]  639 	clr	a
      0009A8 93               [24]  640 	movc	a,@a+dptr
      0009A9 FD               [12]  641 	mov	r5,a
      0009AA B5 18 01         [24]  642 	cjne	a,_FLwrite_PARM_2,00121$
      0009AD 22               [24]  643 	ret
      0009AE                        644 00121$:
                                    645 ;	flmem.c:75: try++;
      0009AE 0E               [12]  646 	inc	r6
      0009AF 80 A5            [24]  647 	sjmp	00104$
      0009B1                        648 00107$:
      0009B1 22               [24]  649 	ret
                                    650 ;------------------------------------------------------------
                                    651 ;Allocation info for local variables in function 'FLread'
                                    652 ;------------------------------------------------------------
                                    653 ;idx                       Allocated to registers r7 
                                    654 ;------------------------------------------------------------
                                    655 ;	flmem.c:81: unsigned char FLread( unsigned char idx )
                                    656 ;	-----------------------------------------
                                    657 ;	 function FLread
                                    658 ;	-----------------------------------------
      0009B2                        659 _FLread:
                                    660 ;	flmem.c:83: return FLdata[idx];
      0009B2 75 83 20         [24]  661 	mov	dph,#(_FLdata >> 8)
      0009B5 E4               [12]  662 	clr	a
      0009B6 93               [24]  663 	movc	a,@a+dptr
      0009B7 F5 82            [12]  664 	mov	dpl,a
      0009B9 22               [24]  665 	ret
                                    666 ;------------------------------------------------------------
                                    667 ;Allocation info for local variables in function 'FLinit'
                                    668 ;------------------------------------------------------------
                                    669 ;sel                       Allocated to registers r7 
                                    670 ;ptr                       Allocated to registers r5 r6 r7 
                                    671 ;------------------------------------------------------------
                                    672 ;	flmem.c:87: void FLinit( void )
                                    673 ;	-----------------------------------------
                                    674 ;	 function FLinit
                                    675 ;	-----------------------------------------
      0009BA                        676 _FLinit:
                                    677 ;	flmem.c:95: sel = FLread( 4 );
      0009BA 75 82 04         [24]  678 	mov	dpl,#0x04
      0009BD 12 09 B2         [24]  679 	lcall	_FLread
      0009C0 AF 82            [24]  680 	mov	r7,dpl
                                    681 ;	flmem.c:96: if( sel == 0xAA )
      0009C2 BF AA 35         [24]  682 	cjne	r7,#0xaa,00104$
                                    683 ;	flmem.c:98: ptr    = PARval;
      0009C5 7D 23            [12]  684 	mov	r5,#_PARval
      0009C7 7E 00            [12]  685 	mov	r6,#0x00
      0009C9 7F 40            [12]  686 	mov	r7,#0x40
                                    687 ;	flmem.c:99: for( sel = 0; sel < 4; sel++ )
      0009CB 7C 00            [12]  688 	mov	r4,#0x00
      0009CD                        689 00106$:
                                    690 ;	flmem.c:101: *ptr = FLread( sel );
      0009CD 8C 82            [24]  691 	mov	dpl,r4
      0009CF C0 07            [24]  692 	push	ar7
      0009D1 C0 06            [24]  693 	push	ar6
      0009D3 C0 05            [24]  694 	push	ar5
      0009D5 C0 04            [24]  695 	push	ar4
      0009D7 12 09 B2         [24]  696 	lcall	_FLread
      0009DA AB 82            [24]  697 	mov	r3,dpl
      0009DC D0 04            [24]  698 	pop	ar4
      0009DE D0 05            [24]  699 	pop	ar5
      0009E0 D0 06            [24]  700 	pop	ar6
      0009E2 D0 07            [24]  701 	pop	ar7
      0009E4 8D 82            [24]  702 	mov	dpl,r5
      0009E6 8E 83            [24]  703 	mov	dph,r6
      0009E8 8F F0            [24]  704 	mov	b,r7
      0009EA EB               [12]  705 	mov	a,r3
      0009EB 12 0A D0         [24]  706 	lcall	__gptrput
      0009EE A3               [24]  707 	inc	dptr
      0009EF AD 82            [24]  708 	mov	r5,dpl
      0009F1 AE 83            [24]  709 	mov	r6,dph
                                    710 ;	flmem.c:102: ptr++;
                                    711 ;	flmem.c:99: for( sel = 0; sel < 4; sel++ )
      0009F3 0C               [12]  712 	inc	r4
      0009F4 BC 04 00         [24]  713 	cjne	r4,#0x04,00131$
      0009F7                        714 00131$:
      0009F7 40 D4            [24]  715 	jc	00106$
      0009F9 22               [24]  716 	ret
      0009FA                        717 00104$:
                                    718 ;	flmem.c:109: PARval[0] = 120;
      0009FA 75 23 78         [24]  719 	mov	(_PARval + 0),#0x78
      0009FD 75 24 00         [24]  720 	mov	(_PARval + 1),#0x00
                                    721 ;	flmem.c:110: PARval[1] =  20;
      000A00 75 25 14         [24]  722 	mov	((_PARval + 0x0002) + 0),#0x14
      000A03 75 26 00         [24]  723 	mov	((_PARval + 0x0002) + 1),#0x00
                                    724 ;	flmem.c:112: ptr    = PARval;
      000A06 7D 23            [12]  725 	mov	r5,#_PARval
      000A08 7E 00            [12]  726 	mov	r6,#0x00
      000A0A 7F 40            [12]  727 	mov	r7,#0x40
                                    728 ;	flmem.c:114: for( sel = 0; sel < 4; sel++ )
      000A0C 7C 00            [12]  729 	mov	r4,#0x00
      000A0E                        730 00108$:
                                    731 ;	flmem.c:116: FLwrite( sel, *ptr );
      000A0E 8D 82            [24]  732 	mov	dpl,r5
      000A10 8E 83            [24]  733 	mov	dph,r6
      000A12 8F F0            [24]  734 	mov	b,r7
      000A14 12 0C 15         [24]  735 	lcall	__gptrget
      000A17 F5 18            [12]  736 	mov	_FLwrite_PARM_2,a
      000A19 A3               [24]  737 	inc	dptr
      000A1A AD 82            [24]  738 	mov	r5,dpl
      000A1C AE 83            [24]  739 	mov	r6,dph
      000A1E 8C 82            [24]  740 	mov	dpl,r4
      000A20 C0 07            [24]  741 	push	ar7
      000A22 C0 06            [24]  742 	push	ar6
      000A24 C0 05            [24]  743 	push	ar5
      000A26 C0 04            [24]  744 	push	ar4
      000A28 12 09 52         [24]  745 	lcall	_FLwrite
      000A2B D0 04            [24]  746 	pop	ar4
      000A2D D0 05            [24]  747 	pop	ar5
      000A2F D0 06            [24]  748 	pop	ar6
      000A31 D0 07            [24]  749 	pop	ar7
                                    750 ;	flmem.c:117: ptr++;
                                    751 ;	flmem.c:114: for( sel = 0; sel < 4; sel++ )
      000A33 0C               [12]  752 	inc	r4
      000A34 BC 04 00         [24]  753 	cjne	r4,#0x04,00133$
      000A37                        754 00133$:
      000A37 40 D5            [24]  755 	jc	00108$
                                    756 ;	flmem.c:121: FLwrite( 4, 0xAA );
      000A39 75 18 AA         [24]  757 	mov	_FLwrite_PARM_2,#0xaa
      000A3C 75 82 04         [24]  758 	mov	dpl,#0x04
      000A3F 02 09 52         [24]  759 	ljmp	_FLwrite
                                    760 	.area CSEG    (CODE)
                                    761 	.area CONST   (CODE)
                           002000   762 _FLdata	=	0x2000
                                    763 	.area XINIT   (CODE)
                                    764 	.area CABS    (ABS,CODE)
