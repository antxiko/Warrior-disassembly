; ==========================================================================
; Warrior - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB", sin INIT ni nada mas que la direccion del programa en
;   BASIC, 0x8012
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,000h,000h,000h,000h,000h,000h,012h,080h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ----------------------------------------------------------------------
; DATOS donde_la_firma: 0xBEE0: donde esta la marca "ASCII-MSX". No lo lee
;   nadie
;   0x8010..0x8012  (2 bytes)
DATA_donde_la_firma:
	defb 0e0h,0beh	; 8010

; ----------------------------------------------------------------------
; DATOS cero_del_basic: El cero que el BASIC exige delante del programa
;   0x8012..0x8013  (1 bytes)
DATA_cero_del_basic:
	defb 000h	; 8012

; ===== EL PROGRAMA EN BASIC: 106 lineas. En texto, src/warrior.bas =====
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0
;
; LAS VARIABLES
;   A    lo que gana o pierde en el asalto, o lo que devuelven las rutinas
;   A$   los nombres de los monstruos
;   AP   el ataque del dragon y, como lista, el de cada monstruo
;   AR   no es una variable: es de ARM.CLASS, en un DATA
;   AS#  no es una variable: es el AS de OPEN
;   AT   1, el monstruo lo ha cogido
;   BA   no es una variable: es el BAT de un DATA
;   BL   no es una variable: es el BLACK de un DATA
;   C    el color de cada monstruo
;   CL   no es una variable: es de ARM.CLASS, en un DATA
;   D    los seis numeros del guerrero: fuerza, golpes, armadura, ataque, dinero y experiencia; y que cosa habia en el cofre
;   D$   una letra del nombre
;   D1   lo que tenia
;   D2   lo que va a tener
;   DE   no es una variable: es DEVIL y DEMON, en un DATA
;   EX   no es una variable: es EXPERIENCE, en un DATA
;   F    que monstruo hay; 0, ninguno
;   FX   la X del monstruo, en decimas de casilla
;   FY   la Y del monstruo, en decimas de casilla
;   H    nada: no existe, y por eso la linea 1600 escribe un 0
;   HI   no es una variable: es HIT POINT, en un DATA
;   HP   los golpes que aguantaba el monstruo, los del dragon y, como lista, los de cada uno
;   I    para contar, o cuanto cambia
;   I$   la tecla
;   J    para contar, o que numero cambia
;   K    para contar
;   L    para contar
;   M    para contar
;   M1$  la melodia de la primera parte
;   M2$  su segunda voz
;   M3$  la melodia de la segunda parte
;   M4$  su segunda voz
;   M5$  el bajo de la primera parte
;   M6$  el bajo de la segunda
;   MA$  un trozo de bajo
;   MB$  otro
;   MC$  otro
;   MD$  otro
;   ME$  otro
;   MO   no es una variable: es MONSTER y MOUTH, en un DATA
;   N$   los nombres de los seis numeros
;   O$   las 34 cosas
;   OC   no es una variable: es OCTOPUS, en un DATA
;   PO   no es una variable: es POINT, en un DATA
;   Q$   una raya del cartel
;   R    lo que tiembla el dragon
;   RE   cuantos golpes quita el asalto
;   S    la palanca y, como lista, que dibujo toca en cada postura
;   S%   la palanca: es la misma variable que S
;   SN   no es una variable: es SNAKE, en un DATA
;   SP   no es una variable: es SPIDER, en un DATA
;   ST   con que se juega: 0 teclado, 1 y 2 mandos
;   T    los pasos, o para contar
;   V    una casilla de la pantalla
;   X    la columna del guerrero en la pantalla
;   X1   la de antes
;   Y    su fila
;   Y1   la de antes
;   Z    la X del dibujo del final
;   Z$   un renglon vacio del cartel

programa:

; ===== EL ARRANQUE =====
; El saludo: un emblema pequeno en medio de la pantalla, y un rato
l50:
	defw l50_fin,50		;8013   50
	defb 0ach,041h,0f2h,05ah,03ah	;8017   DEFINTA-Z:
	defb 097h,0ddh,0efh,00ch,000h,0bfh,03ah	;801c   DEFUSR=&HBF00:
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;8023   A=USR(0):
	defb 082h,054h,0efh,011h,0d9h,01ch,0e8h,003h,03ah	;802a   FORT=0TO1000:
	defb 083h	;8033   NEXT
	defb 000h	;8034
l50_fin:
; Errores, a la 7000. Sprites, caracteres y colores; pinta la primera habitacion
l100:
	defw l100_fin,100		;8035   100
	defb 092h,01ch,0e8h,003h,03ah	;8039   CLEAR1000:
	defb 095h,0a6h,089h,00eh,058h,01bh,03ah	;803e   ONERRORGOTO7000:
	defb 0ach,041h,0f2h,05ah,03ah	;8045   DEFINTA-Z:
	defb 0c5h,012h,02ch,014h,02ch,02ch,013h,03ah	;804a   SCREEN1,3,,2:
	defb 097h,0ddh,0efh,00ch,065h,09ch,03ah	;8052   DEFUSR=&H9C65:
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;8059   A=USR(0):
	defb 0bdh,00fh,00fh,02ch,012h,02ch,00fh,00ch,03ah	;8060   COLOR15,1,12:
	defb 0cch,0ebh,03ah	;8069   KEYOFF:
	defb 097h,0ddh,0efh,00ch,000h,0a3h,03ah	;806c   DEFUSR=&HA300:
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;8073   A=USR(0):
	defb 097h,0ddh,012h,0efh,00ch,0c9h,0a3h,03ah	;807a   DEFUSR1=&HA3C9:
	defb 09fh,03ah	;8082   CLS:
	defb 097h,0ddh,015h,0efh,00ch,0e8h,0a0h,03ah	;8084   DEFUSR4=&HA0E8:
	defb 041h,0efh,0ddh,015h,028h,011h,029h,03ah	;808c   A=USR4(0):
	defb 097h,0ddh,016h,0efh,00ch,0a5h,0a0h,03ah	;8094   DEFUSR5=&HA0A5:
	defb 041h,0efh,0ddh,016h,028h,011h,029h,03ah	;809c   A=USR5(0):
	defb 097h,0ddh,012h,0efh,00ch,0b0h,0a3h,03ah	;80a4   DEFUSR1=&HA3B0:
	defb 097h,0ddh,013h,0efh,00ch,000h,09ch	;80ac   DEFUSR2=&H9C00
	defb 000h	;80b3
l100_fin:
; El guerrero, dos sprites, uno por color; y el titulo
l140:
	defw l140_fin,140		;80b4   140
	defb 08dh,00dh,0ebh,08bh,03ah	;80b8   GOSUB910:
	defb 0b3h,0c7h,013h,02ch,028h,00fh,030h,02ch,00fh,02fh,029h,02ch,01ah,02ch,011h,03ah	;80bd   PUTSPRITE2,(48,47),9,0:
	defb 0b3h,0c7h,012h,02ch,028h,00fh,030h,02ch,00fh,02fh,029h,02ch,017h,02ch,012h,03ah	;80cd   PUTSPRITE1,(48,47),6,1:
	defb 097h,0ddh,0efh,00ch,000h,0a0h,03ah	;80dd   DEFUSR=&HA000:
	defb 0d8h,012h,02ch,00fh,012h,03ah	;80e4   LOCATE1,18:
	defb 091h,022h,052h,04fh,04ch,045h,020h,050h,04ch,041h,059h,049h,04eh,047h,020h,047h,041h,04dh,045h,020h,027h,057h,041h,052h	;80ea   PRINT"ROLE PLAYING GAME 'WARRIOR'
	defb 052h,049h,04fh,052h,027h	;8102
	defb 000h	;8107
l140_fin:
; El ano que pone en la pantalla es 1983. Espera a que se pulse, con la musica
l160:
	defw l160_fin,160		;8108   160
	defb 091h,03ah	;810c   PRINT:
	defb 091h,022h,020h,028h,043h,029h,020h,031h,039h,038h,033h,020h,020h,041h,053h,043h,049h,049h,020h,043h,04fh,052h,050h,04fh	;810e   PRINT" (C) 1983  ASCII CORPORATION":
	defb 052h,041h,054h,049h,04fh,04eh,022h,03ah	;8126
	defb 091h,03ah	;812e   PRINT:
	defb 091h,022h,020h,050h,055h,053h,048h,020h,053h,050h,041h,043h,045h,02dh,042h,041h,052h,020h,04fh,052h,020h,054h,052h,049h	;8130   PRINT" PUSH SPACE-BAR OR TRIGGER":
	defb 047h,047h,045h,052h,022h,03ah	;8148
	defb 08dh,00dh,06fh,097h	;814e   GOSUB5000
	defb 000h	;8152
l160_fin:
; Ya han pulsado: el azar empieza por el reloj
l210:
	defw l210_fin,210		;8153   210
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;8157   A=RND(-TIME):
	defb 0c0h,03ah	;8160   BEEP:
	defb 0c1h,022h,056h,031h,035h,043h,038h,04fh,036h,043h,038h,022h,03ah	;8162   PLAY"V15C8O6C8":
	defb 082h,054h,0efh,00fh,011h,0d9h,00fh,016h,03ah	;816f   FORT=17TO22:
	defb 0d8h,011h,02ch,054h,03ah	;8178   LOCATE0,T:
	defb 091h,0dfh,00fh,01eh,029h,03ah	;817d   PRINTSPC(30):
	defb 083h,03ah	;8183   NEXT:
	defb 0d8h,00fh,00bh,02ch,00fh,013h,03ah	;8185   LOCATE11,19:
	defb 091h,022h,053h,054h,041h,052h,054h,021h,022h,03ah	;818c   PRINT"START!":
	defb 082h,054h,0efh,011h,0d9h,01ch,0dch,005h,03ah	;8196   FORT=0TO1500:
	defb 083h,03ah	;819f   NEXT:
	defb 0d8h,00fh,00bh,02ch,00fh,013h,03ah	;81a1   LOCATE11,19:
	defb 091h,0dfh,017h,029h	;81a8   PRINTSPC(6)
	defb 000h	;81ac
l210_fin:
; Fuerza y golpes, diez y algo; lo demas, cero
l220:
	defw l220_fin,220		;81ad   220
	defb 082h,054h,0efh,011h,0d9h,016h,03ah	;81b1   FORT=0TO5:
	defb 087h,041h,03ah	;81b8   READA:
	defb 044h,028h,054h,029h,0efh,041h,0f1h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,029h,0f3h,028h,041h,0eeh,011h,029h,0f2h,028h	;81bb   D(T)=A+(RND(1)*3)*(A>0)-(A>0):
	defb 041h,0eeh,011h,029h,03ah	;81d3
	defb 083h,03ah	;81d8   NEXT:
	defb 084h,020h,031h,030h,02ch,031h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,03ah	;81da   DATA 10,10,0,0,0,0:
	defb 08dh,00dh,0ebh,08bh	;81ea   GOSUB910
	defb 000h	;81ee
l220_fin:
; Las posturas del guerrero, y las 34 cosas
l230:
	defw l230_fin,230		;81ef   230
	defb 086h,053h,028h,00fh,00fh,029h,02ch,04fh,024h,028h,00fh,022h,029h,02ch,04eh,024h,028h,016h,029h,02ch,041h,024h,028h,00fh	;81f3   DIMS(15),O$(34),N$(5),A$(19),AP(19),HP(19),C(19):
	defb 013h,029h,02ch,041h,050h,028h,00fh,013h,029h,02ch,048h,050h,028h,00fh,013h,029h,02ch,043h,028h,00fh,013h,029h,03ah	;820b
	defb 082h,054h,0efh,011h,0d9h,00fh,00fh,03ah	;8222   FORT=0TO15:
	defb 087h,053h,028h,054h,029h,03ah	;822a   READS(T):
	defb 083h,03ah	;8230   NEXT:
	defb 084h,034h,02ch,035h,02ch,036h,02ch,037h,02ch,031h,032h,02ch,031h,033h,02ch,031h,034h,02ch,031h,035h,02ch,038h,02ch,039h	;8232   DATA4,5,6,7,12,13,14,15,8,9,10,11,0,1,2,3:
	defb 02ch,031h,030h,02ch,031h,031h,02ch,030h,02ch,031h,02ch,032h,02ch,033h,03ah	;824a
	defb 082h,054h,0efh,012h,0d9h,00fh,022h,03ah	;8259   FORT=1TO34:
	defb 087h,04fh,024h,028h,054h,029h,03ah	;8261   READO$(T):
	defb 083h	;8268   NEXT
	defb 000h	;8269
l230_fin:
; Cada cosa: el nombre hasta la A, que cambia, si suma o resta, lo fijo y lo que puede subir
l250:
	defw l250_fin,250		;826a   250
	defb 084h,09ch,0eeh,0deh,0f8h,0e0h,0e3h,020h,0e9h,020h,0d0h,0d9h,0b8h,041h,020h,020h,030h,020h,033h,033h,02ch,095h,092h,09ch	;826e   DATAしほ゛りたて の ミルクA  0 33,おいしそう な おにくA   0 55,しんせん な くた゛ものA  0 44,くさった くた゛ものA    0-33,くさった おにくA      0-55,よくきく やくそうA     1 55,うまそう な おさけA    1 34,おそろしい と゛くやくA   1-95,にくい と゛くく゛もA    1-33,こわい ち を すう ハエA 1-23
	defb 09fh,093h,020h,0e5h,020h,095h,0e6h,098h,041h,020h,020h,020h,030h,020h,035h,035h,02ch,09ch,0fdh,09eh,0fdh,020h,0e5h,020h	;8286
	defb 098h,0e0h,0deh,0f3h,0e9h,041h,020h,020h,030h,020h,034h,034h,02ch,098h,09bh,08fh,0e0h,020h,098h,0e0h,0deh,0f3h,0e9h,041h	;829e
	defb 020h,020h,020h,020h,030h,02dh,033h,033h,02ch,098h,09bh,08fh,0e0h,020h,095h,0e6h,098h,041h,020h,020h,020h,020h,020h,020h	;82b6
	defb 030h,02dh,035h,035h,02ch,0f6h,098h,097h,098h,020h,0f4h,098h,09fh,093h,041h,020h,020h,020h,020h,020h,031h,020h,035h,035h	;82ce
	defb 02ch,093h,0efh,09fh,093h,020h,0e5h,020h,095h,09bh,099h,041h,020h,020h,020h,020h,031h,020h,033h,034h,02ch,095h,09fh,0fbh	;82e6
	defb 09ch,092h,020h,0e4h,0deh,098h,0f4h,098h,041h,020h,020h,020h,031h,02dh,039h,035h,02ch,0e6h,098h,092h,020h,0e4h,0deh,098h	;82fe
	defb 098h,0deh,0f3h,041h,020h,020h,020h,020h,031h,02dh,033h,033h,02ch,09ah,0fch,092h,020h,0e1h,020h,086h,020h,09dh,093h,020h	;8316
	defb 0cah,0b4h,041h,020h,031h,02dh,032h,033h	;832e
	defb 000h	;8336
l250_fin:
; Mas cosas
l260:
	defw l260_fin,260		;8337   260
	defb 084h,0e4h,0f7h,020h,0e9h,020h,096h,0fch,020h,0e9h,020h,0ech,098h,041h,020h,020h,032h,020h,030h,034h,02ch,09ch,0deh,08eh	;833b   DATAとら の かわ の ふくA  2 04,し゛ょうふ゛ な よろいA  2 35,オリハルコン の たてA   2 39,こうてつ の かふ゛とA   2 35,と゛う の つるき゛A    3 33,き゛ん の つるき゛A    3 64,せいなる つるき゛A     3 99,やったね!き゛んの かたまりA4 53,おぉぉっ!きん の かたまりA4 76,と゛わっ!タ゛イヤモント゛A 4 99,とれたて の やさいA    0 25
	defb 093h,0ech,0deh,020h,0e5h,020h,0f6h,0fbh,092h,041h,020h,020h,032h,020h,033h,035h,02ch,0b5h,0d8h,0cah,0d9h,0bah,0ddh,020h	;8353
	defb 0e9h,020h,0e0h,0e3h,041h,020h,020h,020h,032h,020h,033h,039h,02ch,09ah,093h,0e3h,0e2h,020h,0e9h,020h,096h,0ech,0deh,0e4h	;836b
	defb 041h,020h,020h,020h,032h,020h,033h,035h,02ch,0e4h,0deh,093h,020h,0e9h,020h,0e2h,0f9h,097h,0deh,041h,020h,020h,020h,020h	;8383
	defb 033h,020h,033h,033h,02ch,097h,0deh,0fdh,020h,0e9h,020h,0e2h,0f9h,097h,0deh,041h,020h,020h,020h,020h,033h,020h,036h,034h	;839b
	defb 02ch,09eh,092h,0e5h,0f9h,020h,0e2h,0f9h,097h,0deh,041h,020h,020h,020h,020h,020h,033h,020h,039h,039h,02ch,0f4h,08fh,0e0h	;83b3
	defb 0e8h,021h,097h,0deh,0fdh,0e9h,020h,096h,0e0h,0efh,0f8h,041h,034h,020h,035h,033h,02ch,095h,08bh,08bh,08fh,021h,097h,0fdh	;83cb
	defb 020h,0e9h,020h,096h,0e0h,0efh,0f8h,041h,034h,020h,037h,036h,02ch,0e4h,0deh,0fch,08fh,021h,0c0h,0deh,0b2h,0d4h,0d3h,0ddh	;83e3
	defb 0c4h,0deh,041h,020h,034h,020h,039h,039h,02ch,0e4h,0fah,0e0h,0e3h,020h,0e9h,020h,0f4h,09bh,092h,041h,020h,020h,020h,020h	;83fb
	defb 030h,020h,032h,035h	;8413
	defb 000h	;8417
l260_fin:
; Mas cosas
l270:
	defw l270_fin,270		;8418   270
	defb 084h,0efh,0eeh,093h,020h,0e9h,020h,098h,0e0h,0deh,0f3h,0e9h,041h,020h,020h,020h,030h,020h,034h,035h,02ch,09eh,092h,0e5h	;841c   DATAまほう の くた゛ものA   0 45,せいなる みす゛A      1 99,まもの の たへ゛ものA   1-99,ふしき゛な いしころA    1 29,しひ゛れる いしころA    1-27,はか゛ね の くさりA    2 23,りゅう の つるき゛A    3 29
	defb 0f9h,020h,0f0h,09dh,0deh,041h,020h,020h,020h,020h,020h,020h,031h,020h,039h,039h,02ch,0efh,0f3h,0e9h,020h,0e9h,020h,0e0h	;8434
	defb 0edh,0deh,0f3h,0e9h,041h,020h,020h,020h,031h,02dh,039h,039h,02ch,0ech,09ch,097h,0deh,0e5h,020h,092h,09ch,09ah,0fbh,041h	;844c
	defb 020h,020h,020h,020h,031h,020h,032h,039h,02ch,09ch,0ebh,0deh,0fah,0f9h,020h,092h,09ch,09ah,0fbh,041h,020h,020h,020h,020h	;8464
	defb 031h,02dh,032h,037h,02ch,0eah,096h,0deh,0e8h,020h,0e9h,020h,098h,09bh,0f8h,041h,020h,020h,020h,020h,032h,020h,032h,033h	;847c
	defb 02ch,0f8h,08dh,093h,020h,0e9h,020h,0e2h,0f9h,097h,0deh,041h,020h,020h,020h,020h,033h,020h,032h,039h	;8494
	defb 000h	;84a8
l270_fin:
; Mas cosas
l340:
	defw l340_fin,340		;84a9   340
	defb 084h,0e3h,0e2h,020h,0e9h,020h,095h,0e9h,041h,020h,020h,020h,020h,020h,020h,020h,033h,020h,030h,033h,02ch,0f8h,08dh,093h	;84ad   DATAてつ の おのA       3 03,りゅう の いしA      1-64,まほう の すいしょうた゛まA0 39,まほう の ゆひ゛わA    2 99,ハ゛ミュ-タ゛ の たてA  2 03,アトランティス の やりA  3 55
	defb 020h,0e9h,020h,092h,09ch,041h,020h,020h,020h,020h,020h,020h,031h,02dh,036h,034h,02ch,0efh,0eeh,093h,020h,0e9h,020h,09dh	;84c5
	defb 092h,09ch,08eh,093h,0e0h,0deh,0efh,041h,030h,020h,033h,039h,02ch,0efh,0eeh,093h,020h,0e9h,020h,0f5h,0ebh,0deh,0fch,041h	;84dd
	defb 020h,020h,020h,020h,032h,020h,039h,039h,02ch,0cah,0deh,0d0h,0adh,02dh,0c0h,0deh,020h,0e9h,020h,0e0h,0e3h,041h,020h,020h	;84f5
	defb 032h,020h,030h,033h,02ch,0b1h,0c4h,0d7h,0ddh,0c3h,0a8h,0bdh,020h,0e9h,020h,0f4h,0f8h,041h,020h,020h,033h,020h,035h,035h	;850d
	defb 000h	;8525
l340_fin:
; Los seis numeros del guerrero. Y los 19 monstruos: nombre, ataque, golpes que aguanta y color
l400:
	defw l400_fin,400		;8526   400
	defb 082h,054h,0efh,011h,0d9h,016h,03ah	;852a   FORT=0TO5:
	defb 087h,04eh,024h,028h,054h,029h,03ah	;8531   READN$(T):
	defb 083h,03ah	;8538   NEXT:
	defb 084h,053h,054h,052h,045h,04eh,047h,054h,048h,02ch,048h,049h,054h,020h,050h,04fh,049h,04eh,054h,02ch,041h,052h,04dh,02eh	;853a   DATASTRENGTH,HIT POINT,ARM.CLASS,ATK.POINT,MONEY,EXPERIENCE,BLACK BAT,12,3,1,SPIDER,28,5,1,SNAKE,37,9,5,OCTOPUS,40,9,6,DEVIL,99,64,12
	defb 043h,04ch,041h,053h,053h,02ch,041h,054h,04bh,02eh,050h,04fh,049h,04eh,054h,02ch,04dh,04fh,04eh,045h,059h,02ch,045h,058h	;8552
	defb 050h,045h,052h,049h,045h,04eh,043h,045h,02ch,042h,04ch,041h,043h,04bh,020h,042h,041h,054h,02ch,031h,032h,02ch,033h,02ch	;856a
	defb 031h,02ch,053h,050h,049h,044h,045h,052h,02ch,032h,038h,02ch,035h,02ch,031h,02ch,053h,04eh,041h,04bh,045h,02ch,033h,037h	;8582
	defb 02ch,039h,02ch,035h,02ch,04fh,043h,054h,04fh,050h,055h,053h,02ch,034h,030h,02ch,039h,02ch,036h,02ch,044h,045h,056h,049h	;859a
	defb 04ch,02ch,039h,039h,02ch,036h,034h,02ch,031h,032h	;85b2
	defb 000h	;85bc
l400_fin:
; Mas monstruos
l470:
	defw l470_fin,470		;85bd   470
	defb 084h,046h,049h,052h,045h,020h,047h,048h,04fh,053h,054h,02ch,034h,039h,02ch,038h,02ch,038h,02ch,04dh,04fh,04eh,053h,054h	;85c1   DATAFIRE GHOST,49,8,8,MONSTER,38,33,4,SCORPION,32,8,13,INSECT MAN,27,7,4,FOGGY GOBLIN,64,35,1,MOUTH,46,24,4,BIG EYE,52,53,1,DEMON,86,78,13,SLIME,43,76,7,BIG ANT,24,7,1,LITTLE DEVIL,98,9,9,ADUSTAM,28,58,4,BEM,42,42,4,ZONBI,62,8,12
	defb 045h,052h,02ch,033h,038h,02ch,033h,033h,02ch,034h,02ch,053h,043h,04fh,052h,050h,049h,04fh,04eh,02ch,033h,032h,02ch,038h	;85d9
	defb 02ch,031h,033h,02ch,049h,04eh,053h,045h,043h,054h,020h,04dh,041h,04eh,02ch,032h,037h,02ch,037h,02ch,034h,02ch,046h,04fh	;85f1
	defb 047h,047h,059h,020h,047h,04fh,042h,04ch,049h,04eh,02ch,036h,034h,02ch,033h,035h,02ch,031h,02ch,04dh,04fh,055h,054h,048h	;8609
	defb 02ch,034h,036h,02ch,032h,034h,02ch,034h,02ch,042h,049h,047h,020h,045h,059h,045h,02ch,035h,032h,02ch,035h,033h,02ch,031h	;8621
	defb 02ch,044h,045h,04dh,04fh,04eh,02ch,038h,036h,02ch,037h,038h,02ch,031h,033h,02ch,053h,04ch,049h,04dh,045h,02ch,034h,033h	;8639
	defb 02ch,037h,036h,02ch,037h,02ch,042h,049h,047h,020h,041h,04eh,054h,02ch,032h,034h,02ch,037h,02ch,031h,02ch,04ch,049h,054h	;8651
	defb 054h,04ch,045h,020h,044h,045h,056h,049h,04ch,02ch,039h,038h,02ch,039h,02ch,039h,02ch,041h,044h,055h,053h,054h,041h,04dh	;8669
	defb 02ch,032h,038h,02ch,035h,038h,02ch,034h,02ch,042h,045h,04dh,02ch,034h,032h,02ch,034h,032h,02ch,034h,02ch,05ah,04fh,04eh	;8681
	defb 042h,049h,02ch,036h,032h,02ch,038h,02ch,031h,032h	;8699
	defb 000h	;86a3
l470_fin:
; A sus listas, y el guerrero en el centro de la pantalla
l610:
	defw l610_fin,610		;86a4   610
	defb 082h,054h,0efh,012h,0d9h,00fh,013h,03ah	;86a8   FORT=1TO19:
	defb 087h,041h,024h,028h,054h,029h,02ch,041h,050h,028h,054h,029h,02ch,048h,050h,028h,054h,029h,02ch,043h,028h,054h,029h,03ah	;86b0   READA$(T),AP(T),HP(T),C(T):
	defb 083h,03ah	;86c8   NEXT:
	defb 058h,0efh,017h,03ah	;86ca   X=6:
	defb 059h,0efh,017h,03ah	;86ce   Y=6:
	defb 058h,031h,0efh,017h,03ah	;86d2   X1=6:
	defb 059h,031h,0efh,017h	;86d7   Y1=6
	defb 000h	;86db
l610_fin:

; ===== UN PASO =====
; Cuenta los pasos, para mover las piernas
l630:
	defw l630_fin,630		;86dc   630
	defb 054h,0efh,054h,0f1h,012h,03ah	;86e0   T=T+1:
	defb 08bh,054h,0eeh,01ch,030h,075h,0dah	;86e6   IFT>30000THEN
	defb 054h,0efh,011h	;86ed   T=0
	defb 000h	;86f0
l630_fin:
; Si hay un monstruo, se acerca; si ya le ha cogido, a pelear
l640:
	defw l640_fin,640		;86f1   640
	defb 08bh,046h,0eeh,011h,0dah	;86f5   IFF>0THEN
	defb 08dh,00dh,057h,08bh,03ah	;86fa   GOSUB870:
	defb 08bh,041h,054h,0efh,012h,0dah	;86ff   IFAT=1THEN
	defb 00dh,01eh,08dh	;8705   1020
	defb 000h	;8708
l640_fin:
; La barra, para guardar o cargar. Si no, la palanca; quieto, espera un poco
l650:
	defw l650_fin,650		;8709   650
	defb 08bh,0ffh,0a3h,028h,011h,029h,0f6h,046h,0efh,011h,0dah	;870d   IFSTRIG(0)ANDF=0THEN
	defb 08dh,00eh,070h,017h	;8718   GOSUB6000
	defb 03ah,0a1h,053h,0efh,0ffh,0a2h,028h,053h,054h,029h,03ah	;871c   ELSES=STICK(ST):
	defb 08bh,053h,0fbh,013h,0efh,011h,0dah	;8727   IFSMOD2=0THEN
	defb 082h,049h,0efh,011h,0d9h,00fh,0c8h,03ah	;872e   FORI=0TO200:
	defb 083h,03ah	;8736   NEXT:
	defb 089h,00dh,0a9h,088h	;8738   GOTO700
	defb 000h	;873c
l650_fin:
; El sitio nuevo. Si en una esquina hay un cofre, vale
l660:
	defw l660_fin,660		;873d   660
	defb 058h,0efh,058h,0f1h,028h,053h,0efh,018h,029h,0f2h,028h,053h,0efh,014h,029h,03ah	;8741   X=X+(S=7)-(S=3):
	defb 059h,0efh,059h,0f1h,028h,053h,0efh,012h,029h,0f2h,028h,053h,0efh,016h,029h,03ah	;8751   Y=Y+(S=1)-(S=5):
	defb 056h,0efh,00ch,000h,018h,0f1h,058h,0f1h,059h,0f3h,00fh,020h,03ah	;8761   V=&H1800+X+Y*32:
	defb 08bh,0ffh,098h,028h,056h,029h,0efh,00fh,0b0h,0f7h,0ffh,098h,028h,056h,0f1h,014h,029h,0efh,00fh,0b0h,0f7h,0ffh,098h,028h	;876e   IFVPEEK(V)=176ORVPEEK(V+3)=176ORVPEEK(V+96)=176ORVPEEK(V+99)=176THEN
	defb 056h,0f1h,00fh,060h,029h,0efh,00fh,0b0h,0f7h,0ffh,098h,028h,056h,0f1h,00fh,063h,029h,0efh,00fh,0b0h,0dah	;8786
	defb 00dh,0d7h,087h	;879b   680
	defb 000h	;879e
l660_fin:
; Las cuatro esquinas tienen que ser suelo: cuatro casillas distintas que suman 846
l670:
	defw l670_fin,670		;879f   670
	defb 08bh,0ffh,098h,028h,056h,029h,0f1h,0ffh,098h,028h,056h,0f1h,014h,029h,0f1h,0ffh,098h,028h,056h,0f1h,00fh,060h,029h,0f1h	;87a3   IFVPEEK(V)+VPEEK(V+3)+VPEEK(V+96)+VPEEK(V+99)<>846THEN
	defb 0ffh,098h,028h,056h,0f1h,00fh,063h,029h,0f0h,0eeh,01ch,04eh,003h,0dah	;87bb
	defb 058h,0efh,058h,031h,03ah	;87c9   X=X1:
	defb 059h,0efh,059h,031h,03ah	;87ce   Y=Y1:
	defb 089h,00dh,0a9h,088h	;87d3   GOTO700
	defb 000h	;87d7
l670_fin:
; Si se sale del centro, no anda el: corre el mapa. Y al entrar donde hay un monstruo, aparece. El 20 es el dragon
l680:
	defw l680_fin,680		;87d8   680
	defb 08bh,058h,0f0h,015h,0f7h,058h,0eeh,019h,0f7h,059h,0eeh,019h,0f7h,059h,0f0h,015h,0dah	;87dc   IFX<4ORX>8ORY>8ORY<4THEN
	defb 058h,0efh,058h,031h,03ah	;87ed   X=X1:
	defb 059h,0efh,059h,031h,03ah	;87f2   Y=Y1:
	defb 098h,00ch,0a0h,0e9h,02ch,028h,053h,0f1h,012h,029h,0f4h,013h,03ah	;87f7   POKE&HE9A0,(S+1)/2:
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;8804   A=USR(0):
	defb 08bh,046h,0eeh,011h,0dah	;880b   IFF>0THEN
	defb 046h,058h,0efh,046h,058h,0f2h,028h,053h,0efh,018h,029h,0f3h,00fh,00ah,0f1h,028h,053h,0efh,014h,029h,0f3h,00fh,00ah,03ah	;8810   FX=FX-(S=7)*10+(S=3)*10:
	defb 046h,059h,0efh,046h,059h,0f2h,028h,053h,025h,0efh,012h,029h,0f3h,00fh,00ah,0f1h,028h,053h,0efh,016h,029h,0f3h,00fh,00ah	;8828   FY=FY-(S%=1)*10+(S=5)*10
	defb 03ah,0a1h,08bh,0ffh,097h,028h,00ch,0a8h,0e9h,029h,0f0h,0eeh,00fh,0ffh,0f6h,046h,0efh,011h,0dah	;8840   ELSEIFPEEK(&HE9A8)<>255ANDF=0THEN
	defb 046h,0efh,0ffh,097h,028h,00ch,0a8h,0e9h,029h,03ah	;8853   F=PEEK(&HE9A8):
	defb 046h,058h,0efh,00fh,03ch,03ah	;885d   FX=60:
	defb 046h,059h,0efh,00fh,03ch,03ah	;8863   FY=60:
	defb 08bh,046h,0efh,00fh,014h,0dah	;8869   IFF=20THEN
	defb 00eh,0b4h,005h	;886f   1460
	defb 000h	;8872
l680_fin:
; Las dos habitaciones del dragon
l690:
	defw l690_fin,690		;8873   690
	defb 08bh,0ffh,097h,028h,00ch,0a3h,0e9h,029h,0efh,00fh,029h,0f6h,028h,0ffh,097h,028h,00ch,0a4h,0e9h,029h,0efh,00fh,029h,0f7h	;8877   IFPEEK(&HE9A3)=41AND(PEEK(&HE9A4)=41ORPEEK(&HE9A4)=42)THEN
	defb 0ffh,097h,028h,00ch,0a4h,0e9h,029h,0efh,00fh,02ah,029h,0dah	;888f
	defb 00eh,0b4h,005h	;889b   1460
	defb 03ah,0a1h,058h,031h,0efh,058h,03ah	;889e   ELSEX1=X:
	defb 059h,031h,0efh,059h	;88a5   Y1=Y
	defb 000h	;88a9
l690_fin:
; Nada
l700:
	defw l700_fin,700		;88aa   700
	defb 03ah,08fh,0e6h	;88ae   '
	defb 000h	;88b1
l700_fin:
; El monstruo, hacia el guerrero
l710:
	defw l710_fin,710		;88b2   710
	defb 08bh,046h,0eeh,011h,0dah	;88b6   IFF>0THEN
	defb 046h,058h,0efh,046h,058h,0f1h,028h,058h,0f0h,046h,058h,0f4h,00fh,00ah,029h,0f3h,017h,0f2h,028h,046h,058h,0f4h,00fh,00ah	;88bb   FX=FX+(X<FX/10)*6-(FX/10<X)*6:
	defb 0f0h,058h,029h,0f3h,017h,03ah	;88d3
	defb 046h,059h,0efh,046h,059h,0f1h,028h,059h,0f0h,046h,059h,0f4h,00fh,00ah,029h,0f3h,017h,0f2h,028h,046h,059h,0f4h,00fh,00ah	;88d9   FY=FY+(Y<FY/10)*6-(FY/10<Y)*6
	defb 0f0h,059h,029h,0f3h,017h	;88f1
	defb 000h	;88f6
l710_fin:
; El guerrero, con un pie o con el otro, y el ruido del paso
l720:
	defw l720_fin,720		;88f7   720
	defb 08bh,053h,0fbh,013h,0efh,012h,0dah	;88fb   IFSMOD2=1THEN
	defb 0b3h,0c7h,013h,02ch,028h,058h,0f3h,019h,02ch,059h,0f3h,019h,0f2h,012h,029h,02ch,01ah,02ch,053h,028h,028h,053h,0f2h,012h	;8902   PUTSPRITE2,(X*8,Y*8-1),9,S((S-1)*2)+(TMOD2)*2:
	defb 029h,0f3h,013h,029h,0f1h,028h,054h,0fbh,013h,029h,0f3h,013h,03ah	;891a
	defb 0b3h,0c7h,012h,02ch,028h,058h,0f3h,019h,02ch,059h,0f3h,019h,0f2h,012h,029h,02ch,017h,02ch,053h,025h,028h,028h,053h,0f2h	;8927   PUTSPRITE1,(X*8,Y*8-1),6,S%((S-1)*2)+(TMOD2)*2+1:
	defb 012h,029h,0f3h,013h,029h,0f1h,028h,054h,0fbh,013h,029h,0f3h,013h,0f1h,012h,03ah	;893f
	defb 0c4h,017h,02ch,011h,03ah	;894f   SOUND6,0:
	defb 0c4h,018h,02ch,00fh,038h,03ah	;8954   SOUND7,56:
	defb 0c4h,011h,02ch,011h,03ah	;895a   SOUND0,0:
	defb 0c4h,019h,02ch,00fh,00fh,03ah	;895f   SOUND8,15:
	defb 082h,04ch,0efh,00fh,010h,0d9h,019h,0dch,0f2h,012h,03ah	;8965   FORL=16TO8STEP-1:
	defb 0c4h,012h,02ch,04ch,03ah	;8970   SOUND1,L:
	defb 083h,03ah	;8975   NEXT:
	defb 0c4h,019h,02ch,011h	;8977   SOUND8,0
	defb 000h	;897b
l720_fin:
; Si pisa un cofre, lo abre
l740:
	defw l740_fin,740		;897c   740
	defb 056h,0efh,058h,0f1h,059h,0f3h,00fh,020h,0f1h,00ch,001h,018h,03ah	;8980   V=X+Y*32+&H1801:
	defb 08bh,0ffh,098h,028h,056h,029h,0efh,00fh,0b0h,0f7h,0ffh,098h,028h,056h,0f1h,012h,029h,0efh,00fh,0b0h,0dah	;898d   IFVPEEK(V)=176ORVPEEK(V+1)=176THEN
	defb 08dh,00dh,0afh,089h	;89a2   GOSUB770
	defb 000h	;89a6
l740_fin:
; Otro paso
l760:
	defw l760_fin,760		;89a7   760
	defb 089h,00dh,0dbh,086h	;89ab   GOTO630
	defb 000h	;89af
l760_fin:

; ===== UN COFRE =====

abre_un_cofre:
; Lo borra de la lista y de la pantalla, y mira que era
l770:
	defw l770_fin,770		;89b0   770
	defb 098h,028h,0ffh,097h,028h,00ch,0afh,0e9h,029h,0f3h,01ch,000h,001h,0f1h,0ffh,097h,028h,00ch,0aeh,0e9h,029h,029h,02ch,011h	;89b4   POKE(PEEK(&HE9AF)*256+PEEK(&HE9AE)),0:
	defb 03ah	;89cc
	defb 041h,0efh,0ddh,012h,028h,011h,029h,03ah	;89cd   A=USR1(0):
	defb 041h,0efh,0ddh,016h,028h,011h,029h,03ah	;89d5   A=USR5(0):
	defb 044h,0efh,0ffh,097h,028h,00ch,0a6h,0e9h,029h	;89dd   D=PEEK(&HE9A6)
	defb 000h	;89e6
l770_fin:
; Escribe el nombre, letra a letra, hasta la A
l800:
	defw l800_fin,800		;89e7   800
	defb 0d8h,012h,02ch,00fh,011h,03ah	;89eb   LOCATE1,17:
	defb 082h,049h,0efh,012h,0d9h,00fh,012h,03ah	;89f1   FORI=1TO18:
	defb 044h,024h,0efh,0ffh,083h,028h,04fh,024h,028h,044h,029h,02ch,049h,02ch,012h,029h,03ah	;89f9   D$=MID$(O$(D),I,1):
	defb 08bh,044h,024h,0f0h,0eeh,022h,041h,022h,0dah	;8a0a   IFD$<>"A"THEN
	defb 091h,044h,024h,03bh,03ah	;8a13   PRINTD$;:
	defb 083h	;8a18   NEXT
	defb 000h	;8a19
l800_fin:
; "habia."
l810:
	defw l810_fin,810		;8a1a   810
	defb 091h,022h,020h,096h,0deh,091h,0f8h,0efh,09ch,0e0h,02eh	;8a1e   PRINT" か゛ありました.
	defb 000h	;8a29
l810_fin:
; Lo fijo, mas lo que toque al azar; si sale cero, otra vez
l820:
	defw l820_fin,820		;8a2a   820
	defb 049h,0efh,0ffh,085h,028h,0ffh,094h,028h,0ffh,083h,028h,04fh,024h,028h,044h,029h,02ch,00fh,011h,02ch,013h,029h,029h,0f1h	;8a2e   I=INT(VAL(MID$(O$(D),17,2))+RND(1)*VAL(MID$(O$(D),19,1))*VAL(MID$(O$(D),17,1)+"1")):
	defb 0ffh,088h,028h,012h,029h,0f3h,0ffh,094h,028h,0ffh,083h,028h,04fh,024h,028h,044h,029h,02ch,00fh,013h,02ch,012h,029h,029h	;8a46
	defb 0f3h,0ffh,094h,028h,0ffh,083h,028h,04fh,024h,028h,044h,029h,02ch,00fh,011h,02ch,012h,029h,0f1h,022h,031h,022h,029h,029h	;8a5e
	defb 03ah	;8a76
	defb 08bh,049h,0efh,011h,0dah	;8a77   IFI=0THEN
	defb 00dh,029h,08ah	;8a7c   820
	defb 03ah,0a1h,04ah,0efh,0ffh,094h,028h,0ffh,083h,028h,04fh,024h,028h,044h,029h,02ch,00fh,010h,02ch,012h,029h,029h	;8a7f   ELSEJ=VAL(MID$(O$(D),16,1))
	defb 000h	;8a95
l820_fin:
; Dice que cambia, y cuanto
l830:
	defw l830_fin,830		;8a96   830
	defb 0d8h,012h,02ch,00fh,013h,03ah	;8a9a   LOCATE1,19:
	defb 091h,04eh,024h,028h,04ah,029h,03bh,022h,020h,096h,0deh,022h,03bh,049h,022h,096h,0fch,0f8h,0efh,09dh,02eh,02eh,02eh,022h	;8aa0   PRINTN$(J);" か゛";I"かわります...":
	defb 03ah	;8ab8
	defb 0c1h,022h,056h,031h,035h,06fh,035h,04ch,031h,036h,043h,047h,043h,047h,043h,047h,022h,03ah	;8ab9   PLAY"V15o5L16CGCGCG":
	defb 082h,04bh,0efh,011h,0d9h,01ch,0a0h,00fh,03ah	;8acb   FORK=0TO4000:
	defb 083h	;8ad4   NEXT
	defb 000h	;8ad5
l830_fin:
; Lo va sumando de uno en uno. Si algo llega a cero, se acabo
l850:
	defw l850_fin,850		;8ad6   850
	defb 044h,031h,0efh,044h,028h,04ah,029h,03ah	;8ada   D1=D(J):
	defb 044h,032h,0efh,044h,028h,04ah,029h,0f1h,049h,03ah	;8ae2   D2=D(J)+I:
	defb 082h,04bh,0efh,044h,031h,0f1h,028h,049h,0f0h,011h,029h,0f2h,028h,049h,0eeh,011h,029h,0d9h,044h,032h,0dch,028h,049h,0f0h	;8aec   FORK=D1+(I<0)-(I>0)TOD2STEP(I<0)-(I>0):
	defb 011h,029h,0f2h,028h,049h,0eeh,011h,029h,03ah	;8b04
	defb 044h,028h,04ah,029h,0efh,04bh,03ah	;8b0d   D(J)=K:
	defb 08dh,00dh,0ebh,08bh,03ah	;8b14   GOSUB910:
	defb 0c1h,022h,06fh,036h,063h,033h,032h,022h,03ah	;8b19   PLAY"o6c32":
	defb 082h,04ch,0efh,011h,0d9h,00fh,032h,03ah	;8b22   FORL=0TO50:
	defb 083h,03ah	;8b2a   NEXT:
	defb 083h,03ah	;8b2c   NEXT:
	defb 08bh,044h,028h,04ah,029h,0efh,011h,0dah	;8b2e   IFD(J)=0THEN
	defb 00eh,05eh,006h	;8b36   1630
	defb 000h	;8b39
l850_fin:
; Borra el letrero
l860:
	defw l860_fin,860		;8b3a   860
	defb 0d8h,012h,02ch,00fh,011h,03ah	;8b3e   LOCATE1,17:
	defb 091h,0dfh,00fh,020h,029h,03ah	;8b44   PRINTSPC(32):
	defb 0d8h,012h,02ch,00fh,013h,03ah	;8b4a   LOCATE1,19:
	defb 091h,0dfh,00fh,020h,029h,03ah	;8b50   PRINTSPC(32):
	defb 08eh	;8b56   RETURN
	defb 000h	;8b57
l860_fin:

; ===== EL MONSTRUO =====

acerca_al_monstruo:
; Lo pone; si se sale de la habitacion, desaparece
l870:
	defw l870_fin,870		;8b58   870
	defb 0b3h,0c7h,011h,02ch,028h,046h,058h,0f3h,01dh,040h,080h,000h,000h,02ch,046h,059h,0f3h,01dh,040h,080h,000h,000h,029h,02ch	;8b5c   PUTSPRITE0,(FX*.8,FY*.8),C(F),F*2+TMOD2+14:
	defb 043h,028h,046h,029h,02ch,046h,0f3h,013h,0f1h,054h,0fbh,013h,0f1h,00fh,00eh,03ah	;8b74
	defb 08bh,046h,058h,0f0h,011h,0f7h,046h,058h,0eeh,00fh,076h,0f7h,046h,059h,0f0h,011h,0f7h,046h,059h,0eeh,00fh,076h,0dah	;8b84   IFFX<0ORFX>118ORFY<0ORFY>118THEN
	defb 0b3h,0c7h,011h,02ch,028h,046h,058h,0f3h,01dh,040h,080h,000h,000h,02ch,046h,059h,0f3h,01dh,040h,080h,000h,000h,029h,02ch	;8b9b   PUTSPRITE0,(FX*.8,FY*.8),0,0:
	defb 011h,02ch,011h,03ah	;8bb3
	defb 046h,0efh,011h,03ah	;8bb7   F=0:
	defb 098h,00ch,0a8h,0e9h,02ch,00fh,0ffh	;8bbb   POKE&HE9A8,255
	defb 000h	;8bc2
l870_fin:
; A menos de una casilla, lo ha cogido
l890:
	defw l890_fin,890		;8bc3   890
	defb 08bh,0ffh,086h,028h,046h,058h,0f4h,00fh,00ah,0f2h,058h,029h,0f0h,012h,0f6h,0ffh,086h,028h,046h,059h,0f4h,00fh,00ah,0f2h	;8bc7   IFABS(FX/10-X)<1ANDABS(FY/10-Y)<1THEN
	defb 059h,029h,0f0h,012h,0dah	;8bdf
	defb 041h,054h,0efh,012h	;8be4   AT=1
	defb 03ah,0a1h,08eh	;8be8   ELSERETURN
	defb 000h	;8beb
l890_fin:

; ===== EL MARCADOR =====

pinta_el_marcador:
; El rotulo Warrior, hecho de caracteres cambiados
l910:
	defw l910_fin,910		;8bec   910
	defb 0d8h,00fh,00fh,02ch,012h,03ah	;8bf0   LOCATE15,1:
	defb 091h,022h,0b1h,020h,0b2h,020h,020h,020h,020h,020h,020h,0b3h,022h,03ah	;8bf6   PRINT"ア イ      ウ":
	defb 0d8h,00fh,00fh,02ch,013h,03ah	;8c04   LOCATE15,2:
	defb 091h,022h,0b4h,0b5h,0b6h,0b7h,0b8h,0b9h,0bah,0b9h,0bah,0bbh,0bch,0bdh,0b9h,0bah,022h,03ah	;8c0a   PRINT"エオカキクケコケコサシスケコ":
	defb 0d8h,00fh,00fh,02ch,014h,03ah	;8c1c   LOCATE15,3:
	defb 091h,022h,0beh,0bfh,0c0h,0c1h,0c2h,0c3h,0c4h,0c3h,0c4h,0c5h,0c6h,0c7h,0c3h,0c4h,022h,03ah	;8c22   PRINT"セソタチツテトテトナニヌテト":
	defb 0c6h,00ch,07fh,018h,02ch,00fh,0c8h	;8c34   VPOKE&H187F,200
	defb 000h	;8c3b
l910_fin:
; Nada baja de cero
l940:
	defw l940_fin,940		;8c3c   940
	defb 082h,04dh,0efh,011h,0d9h,016h,03ah	;8c40   FORM=0TO5:
	defb 08bh,044h,028h,04dh,029h,0f0h,012h,0dah	;8c47   IFD(M)<1THEN
	defb 044h,028h,04dh,029h,0efh,011h,03ah	;8c4f   D(M)=0:
	defb 083h	;8c56   NEXT
	defb 03ah,0a1h,083h	;8c57   ELSENEXT
	defb 000h	;8c5a
l940_fin:
; Ni sube de 99
l950:
	defw l950_fin,950		;8c5b   950
	defb 082h,04dh,0efh,011h,0d9h,016h,03ah	;8c5f   FORM=0TO5:
	defb 08bh,044h,028h,04dh,029h,0eeh,00fh,063h,0dah	;8c66   IFD(M)>99THEN
	defb 044h,028h,04dh,029h,0efh,00fh,063h,03ah	;8c6f   D(M)=99:
	defb 083h	;8c77   NEXT
	defb 03ah,0a1h,083h	;8c78   ELSENEXT
	defb 000h	;8c7b
l950_fin:
; Los seis numeros
l960:
	defw l960_fin,960		;8c7c   960
	defb 0d8h,00fh,00fh,02ch,016h,03ah	;8c80   LOCATE15,5:
	defb 091h,022h,053h,054h,052h,045h,04eh,047h,054h,048h,020h,020h,022h,03bh,044h,028h,011h,029h,03ah	;8c86   PRINT"STRENGTH  ";D(0):
	defb 0d8h,00fh,00fh,02ch,018h,03ah	;8c99   LOCATE15,7:
	defb 091h,022h,045h,058h,050h,045h,052h,049h,045h,04eh,043h,045h,022h,03bh,044h,028h,016h,029h,03ah	;8c9f   PRINT"EXPERIENCE";D(5):
	defb 0d8h,00fh,00fh,02ch,01ah,03ah	;8cb2   LOCATE15,9:
	defb 091h,022h,041h,052h,04dh,02eh,043h,04ch,041h,053h,053h,020h,022h,03bh,044h,028h,013h,029h,03ah	;8cb8   PRINT"ARM.CLASS ";D(2):
	defb 0d8h,00fh,00fh,02ch,00fh,00bh,03ah	;8ccb   LOCATE15,11:
	defb 091h,022h,048h,049h,054h,020h,050h,04fh,049h,04eh,054h,020h,022h,03bh,044h,028h,012h,029h	;8cd2   PRINT"HIT POINT ";D(1)
	defb 000h	;8ce4
l960_fin:
; Los seis numeros
l1000:
	defw l1000_fin,1000		;8ce5   1000
	defb 0d8h,00fh,00fh,02ch,00fh,00dh,03ah	;8ce9   LOCATE15,13:
	defb 091h,022h,041h,054h,04bh,02eh,050h,04fh,049h,04eh,054h,020h,022h,03bh,044h,028h,014h,029h,03ah	;8cf0   PRINT"ATK.POINT ";D(3):
	defb 0d8h,00fh,00fh,02ch,00fh,00fh,03ah	;8d03   LOCATE15,15:
	defb 091h,022h,04dh,04fh,04eh,045h,059h,020h,020h,020h,020h,020h,022h,03bh,044h,028h,015h,029h,03ah	;8d0a   PRINT"MONEY     ";D(4):
	defb 08eh	;8d1d   RETURN
	defb 000h	;8d1e
l1000_fin:

; ===== LA PELEA =====
; El aviso. Cada pelea cuesta un punto de fuerza, aunque se gane
l1020:
	defw l1020_fin,1020		;8d1f   1020
	defb 0c1h,022h,056h,031h,035h,04ch,038h,04fh,032h,043h,04fh,033h,043h,04fh,034h,043h,022h,03ah	;8d23   PLAY"V15L8O2CO3CO4C":
	defb 082h,049h,0efh,011h,0d9h,00fh,00fh,03ah	;8d35   FORI=0TO15:
	defb 082h,04ah,0efh,011h,0d9h,00fh,00fh,03ah	;8d3d   FORJ=0TO15:
	defb 0c6h,00ch,000h,018h,0f1h,049h,0f3h,00fh,020h,0f1h,04ah,02ch,00fh,0d5h,03ah	;8d45   VPOKE&H1800+I*32+J,213:
	defb 083h,03ah	;8d54   NEXT:
	defb 083h,03ah	;8d56   NEXT:
	defb 048h,050h,0efh,048h,050h,028h,046h,029h,03ah	;8d58   HP=HP(F):
	defb 082h,049h,0efh,011h,0d9h,013h,03ah	;8d61   FORI=0TO2:
	defb 0b3h,0c7h,049h,02ch,02ch,011h,03ah	;8d68   PUTSPRITEI,,0:
	defb 083h,03ah	;8d6f   NEXT:
	defb 044h,028h,011h,029h,0efh,044h,028h,011h,029h,0f2h,012h,03ah	;8d71   D(0)=D(0)-1:
	defb 08dh,00dh,0ebh,08bh	;8d7d   GOSUB910
	defb 000h	;8d81
l1020_fin:
; El cartel: quien lo ha cogido, y ¡a luchar!
l1040:
	defw l1040_fin,1040		;8d82   1040
	defb 0d8h,011h,02ch,011h,03ah	;8d86   LOCATE0,0:
	defb 051h,024h,0efh,022h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,0d5h,022h,03ah	;8d8b   Q$="ユユユユユユユユユユユユユユ":
	defb 091h,051h,024h,03ah	;8d9f   PRINTQ$:
	defb 091h,051h,024h,03ah	;8da3   PRINTQ$:
	defb 05ah,024h,0efh,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0d5h,0d5h,022h,03ah	;8da7   Z$="            ユユ":
	defb 091h,05ah,024h	;8dbb   PRINTZ$
	defb 000h	;8dbe
l1040_fin:
; El cartel: quien lo ha cogido, y ¡a luchar!
l1080:
	defw l1080_fin,1080		;8dbf   1080
	defb 091h,022h,020h,041h,04ch,045h,052h,054h,021h,020h,020h,020h,020h,020h,0d5h,0d5h,022h,03ah	;8dc3   PRINT" ALERT!     ユユ":
	defb 091h,05ah,024h,03ah	;8dd5   PRINTZ$:
	defb 091h,05ah,024h,03ah	;8dd9   PRINTZ$:
	defb 0d8h,0f2h,028h,0ffh,092h,028h,041h,024h,028h,046h,029h,029h,0f0h,00fh,00ch,029h,02ch,016h,03ah	;8ddd   LOCATE-(LEN(A$(F))<12),5:
	defb 091h,041h,024h,028h,046h,029h	;8df0   PRINTA$(F)
	defb 000h	;8df6
l1080_fin:
; El cartel: quien lo ha cogido, y ¡a luchar!
l1110:
	defw l1110_fin,1110		;8df7   1110
	defb 091h,05ah,024h,03ah	;8dfb   PRINTZ$:
	defb 091h,022h,020h,020h,0e6h,020h,0e2h,096h,0efh,08fh,0e0h,021h,020h,020h,0d5h,0d5h,022h,03ah	;8dff   PRINT"  に つかまった!  ユユ":
	defb 091h,05ah,024h,03ah	;8e11   PRINTZ$:
	defb 091h,022h,020h,020h,020h,0e0h,0e0h,096h,094h,021h,020h,020h,020h,020h,0d5h,0d5h,022h,03ah	;8e15   PRINT"   たたかえ!    ユユ":
	defb 091h,05ah,024h	;8e27   PRINTZ$
	defb 000h	;8e2a
l1110_fin:
; El cartel: quien lo ha cogido, y ¡a luchar!
l1160:
	defw l1160_fin,1160		;8e2b   1160
	defb 091h,022h,020h,057h,041h,052h,052h,049h,04fh,052h,021h,021h,021h,020h,0d5h,0d5h,022h,03ah	;8e2f   PRINT" WARRIOR!!! ユユ":
	defb 091h,05ah,024h,03ah	;8e41   PRINTZ$:
	defb 091h,05ah,024h,03ah	;8e45   PRINTZ$:
	defb 091h,051h,024h,03ah	;8e49   PRINTQ$:
	defb 091h,051h,024h	;8e4d   PRINTQ$
	defb 000h	;8e50
l1160_fin:
; Fuerza y ataque, por un azar, mas la experiencia, menos el ataque del otro por otro azar. Si es mayor que cero, gana el asalto
l1210:
	defw l1210_fin,1210		;8e51   1210
	defb 041h,0efh,028h,044h,028h,011h,029h,0f1h,044h,028h,014h,029h,029h,0f3h,0ffh,088h,028h,012h,029h,0f1h,044h,028h,016h,029h	;8e55   A=(D(0)+D(3))*RND(1)+D(5)-AP(F)*RND(1):
	defb 0f2h,041h,050h,028h,046h,029h,0f3h,0ffh,088h,028h,012h,029h,03ah	;8e6d
	defb 052h,045h,0efh,0ffh,086h,028h,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,0ffh,085h,028h,041h,0f4h,014h,029h,029h,029h	;8e7a   RE=ABS(INT(RND(1)*INT(A/3)))+1
	defb 0f1h,012h	;8e92
	defb 000h	;8e94
l1210_fin:
; El ruido de las espadas
l1230:
	defw l1230_fin,1230		;8e95   1230
	defb 082h,049h,0efh,011h,0d9h,00fh,00ah,03ah	;8e99   FORI=0TO10:
	defb 0c4h,018h,02ch,00fh,038h,03ah	;8ea1   SOUND7,56:
	defb 082h,04ch,0efh,00fh,020h,0d9h,00fh,028h,0dch,013h,03ah	;8ea7   FORL=32TO40STEP2:
	defb 0c4h,011h,02ch,011h,03ah	;8eb2   SOUND0,0:
	defb 0c4h,019h,02ch,00fh,00fh,03ah	;8eb7   SOUND8,15:
	defb 0c4h,012h,02ch,04ch,03ah	;8ebd   SOUND1,L:
	defb 083h,03ah	;8ec2   NEXT:
	defb 0c4h,019h,02ch,011h	;8ec4   SOUND8,0
	defb 000h	;8ec8
l1230_fin:
; Los dos, uno frente a otro
l1240:
	defw l1240_fin,1240		;8ec9   1240
	defb 0b3h,0c7h,013h,02ch,028h,00fh,064h,02ch,00fh,08ch,029h,02ch,01ah,02ch,00fh,00ch,0f1h,028h,049h,0fbh,013h,029h,0f3h,013h	;8ecd   PUTSPRITE2,(100,140),9,12+(IMOD2)*2:
	defb 03ah	;8ee5
	defb 0b3h,0c7h,012h,02ch,028h,00fh,064h,02ch,00fh,08ch,029h,02ch,017h,02ch,00fh,00dh,0f1h,028h,049h,0fbh,013h,029h,0f3h,013h	;8ee6   PUTSPRITE1,(100,140),6,13+(IMOD2)*2:
	defb 03ah	;8efe
	defb 0b3h,0c7h,011h,02ch,028h,00fh,07ch,02ch,00fh,08ch,029h,02ch,043h,028h,046h,029h,02ch,046h,0f3h,013h,0f1h,049h,0fbh,013h	;8eff   PUTSPRITE0,(124,140),C(F),F*2+IMOD2+14:
	defb 0f1h,00fh,00eh,03ah	;8f17
	defb 082h,04ah,0efh,011h,0d9h,00fh,096h,03ah	;8f1b   FORJ=0TO150:
	defb 083h,03ah	;8f23   NEXT:
	defb 083h	;8f25   NEXT
	defb 000h	;8f26
l1240_fin:
; Si gana, avanza hasta el borde; si pierde, retrocede
l1270:
	defw l1270_fin,1270		;8f27   1270
	defb 082h,049h,0efh,00fh,064h,0d9h,0f2h,028h,041h,0eeh,011h,029h,0f3h,00fh,0e0h,0dch,028h,041h,0f0h,012h,029h,0f3h,016h,0f2h	;8f2b   FORI=100TO-(A>0)*224STEP(A<1)*5-(A>0)*5:
	defb 028h,041h,0eeh,011h,029h,0f3h,016h,03ah	;8f43
	defb 0c4h,018h,02ch,00fh,038h,03ah	;8f4b   SOUND7,56:
	defb 082h,04ch,0efh,00fh,020h,0d9h,00fh,030h,0dch,013h,03ah	;8f51   FORL=32TO48STEP2:
	defb 0c4h,011h,02ch,011h,03ah	;8f5c   SOUND0,0:
	defb 0c4h,019h,02ch,00fh,00fh,03ah	;8f61   SOUND8,15:
	defb 0c4h,012h,02ch,04ch,03ah	;8f67   SOUND1,L:
	defb 083h,03ah	;8f6c   NEXT:
	defb 0c4h,019h,02ch,011h	;8f6e   SOUND8,0
	defb 000h	;8f72
l1270_fin:
; Paso a paso
l1290:
	defw l1290_fin,1290		;8f73   1290
	defb 0b3h,0c7h,013h,02ch,028h,049h,02ch,00fh,08ch,029h,02ch,01ah,02ch,00fh,00ch,0f1h,028h,049h,0fbh,013h,029h,0f3h,013h,03ah	;8f77   PUTSPRITE2,(I,140),9,12+(IMOD2)*2:
	defb 0b3h,0c7h,012h,02ch,028h,049h,02ch,00fh,08ch,029h,02ch,017h,02ch,00fh,00dh,0f1h,028h,049h,0fbh,013h,029h,0f3h,013h,03ah	;8f8f   PUTSPRITE1,(I,140),6,13+(IMOD2)*2:
	defb 0b3h,0c7h,011h,02ch,028h,049h,0f1h,00fh,018h,02ch,00fh,08ch,029h,02ch,043h,028h,046h,029h,02ch,046h,0f3h,013h,0f1h,049h	;8fa7   PUTSPRITE0,(I+24,140),C(F),F*2+IMOD2+14:
	defb 0fbh,013h,0f1h,00fh,00eh,03ah	;8fbf
	defb 082h,04ah,0efh,011h,0d9h,00fh,096h,03ah	;8fc5   FORJ=0TO150:
	defb 083h,03ah	;8fcd   NEXT:
	defb 083h	;8fcf   NEXT
	defb 000h	;8fd0
l1290_fin:
; Fuera el monstruo
l1320:
	defw l1320_fin,1320		;8fd1   1320
	defb 0b3h,0c7h,011h,02ch,02ch,011h	;8fd5   PUTSPRITE0,,0
	defb 000h	;8fdb
l1320_fin:
; "¡Has ganado!" o "Has perdido y te han hecho dano"
l1330:
	defw l1330_fin,1330		;8fdc   1330
	defb 0d8h,00fh,00bh,02ch,00fh,011h,03ah	;8fe0   LOCATE11,17:
	defb 08bh,041h,0eeh,011h,0dah	;8fe7   IFA>0THEN
	defb 091h,022h,0b1h,0c5h,0c0h,020h,0e9h,020h,096h,0e1h,021h,022h,03ah	;8fec   PRINT"アナタ の かち!":
	defb 0c1h,022h,06ch,031h,036h,063h,06fh,036h,063h,072h,032h,022h	;8ff9   PLAY"l16co6cr2"
	defb 03ah,0a1h,0d8h,016h,02ch,00fh,011h,03ah	;9005   ELSELOCATE5,17:
	defb 091h,022h,0b1h,0c5h,0c0h,020h,0eah,020h,0efh,099h,0e3h,02ch,0c0h,0deh,0d2h,02dh,0bch,0deh,020h,086h,020h,093h,099h,0e0h	;900d   PRINT"アナタ は まけて,タ゛メ-シ゛ を うけた!!":
	defb 021h,021h,022h,03ah	;9025
	defb 0c1h,022h,06fh,032h,063h,032h,022h,03ah	;9029   PLAY"o2c2":
	defb 089h,00dh,0c9h,091h	;9031   GOTO1400
	defb 000h	;9035
l1330_fin:
; Le quita golpes. Si aun le quedan, "pero sigue vivo". Si no, experiencia
l1340:
	defw l1340_fin,1340		;9036   1340
	defb 048h,050h,028h,046h,029h,0efh,048h,050h,028h,046h,029h,0f2h,052h,045h,03ah	;903a   HP(F)=HP(F)-RE:
	defb 08bh,048h,050h,028h,046h,029h,0eeh,011h,0dah	;9049   IFHP(F)>0THEN
	defb 0d8h,017h,02ch,00fh,013h,03ah	;9052   LOCATE6,19:
	defb 091h,022h,09ch,096h,09ch,02ch,0efh,0e0h,0deh,020h,0e3h,097h,020h,0eah,020h,092h,097h,0e3h,0f9h,09fh,0deh,021h,021h,022h	;9058   PRINT"しかし,また゛ てき は いきてるそ゛!!":
	defb 03ah	;9070
	defb 089h,00eh,08ch,005h	;9071   GOTO1420
	defb 03ah,0a1h,044h,028h,016h,029h,0efh,044h,028h,016h,029h,0f1h,028h,048h,050h,028h,046h,029h,0f1h,041h,050h,028h,046h,029h	;9075   ELSED(5)=D(5)+(HP(F)+AP(F))/30+1:
	defb 029h,0f4h,00fh,01eh,0f1h,012h,03ah	;908d
	defb 08dh,00eh,08eh,003h	;9094   GOSUB910
	defb 000h	;9098
l1340_fin:
; La musica de ganar
l1360:
	defw l1360_fin,1360		;9099   1360
	defb 0c1h,022h,04dh,038h,030h,030h,030h,054h,031h,034h,030h,04ch,038h,04fh,056h,031h,035h,043h,047h,04fh,035h,043h,045h,044h	;909d   PLAY"M8000T140L8OV15CGO5CEDO5C2SC2","M8000T140V15O3L8GOCGO5CORG2SG2","M8000T140L8V13C4R8C16R16C2V12CV11CV10CVC4":
	defb 04fh,035h,043h,032h,053h,043h,032h,022h,02ch,022h,04dh,038h,030h,030h,030h,054h,031h,034h,030h,056h,031h,035h,04fh,033h	;90b5
	defb 04ch,038h,047h,04fh,043h,047h,04fh,035h,043h,04fh,052h,047h,032h,053h,047h,032h,022h,02ch,022h,04dh,038h,030h,030h,030h	;90cd
	defb 054h,031h,034h,030h,04ch,038h,056h,031h,033h,043h,034h,052h,038h,043h,031h,036h,052h,031h,036h,043h,032h,056h,031h,032h	;90e5
	defb 043h,056h,031h,031h,043h,056h,031h,030h,043h,056h,043h,034h,022h,03ah	;90fd
	defb 082h,04ch,0efh,011h,0d9h,01ch,088h,013h,03ah	;910b   FORL=0TO5000:
	defb 083h,03ah	;9114   NEXT:
	defb 0d8h,00fh,00bh,02ch,00fh,011h,03ah	;9116   LOCATE11,17:
	defb 091h,0dfh,00fh,01eh,029h,03ah	;911d   PRINTSPC(30):
	defb 08dh,00eh,08eh,003h	;9123   GOSUB910
	defb 000h	;9127
l1360_fin:
; Lo borra de la lista
l1370:
	defw l1370_fin,1370		;9128   1370
	defb 098h,0ffh,097h,028h,00ch,0adh,0e9h,029h,0f3h,01ch,000h,001h,0f1h,0ffh,097h,028h,00ch,0ach,0e9h,029h,02ch,011h,03ah	;912c   POKEPEEK(&HE9AD)*256+PEEK(&HE9AC),0:
	defb 098h,00ch,0a8h,0e9h,02ch,00fh,0ffh	;9143   POKE&HE9A8,255
	defb 000h	;914a
l1370_fin:
; Pinta otra vez la habitacion, con el guerrero donde estaba
l1380:
	defw l1380_fin,1380		;914b   1380
	defb 041h,0efh,0ddh,016h,028h,011h,029h,03ah	;914f   A=USR5(0):
	defb 0b3h,0c7h,013h,02ch,028h,058h,031h,0f3h,019h,02ch,059h,031h,0f3h,019h,0f2h,012h,029h,03ah	;9157   PUTSPRITE2,(X1*8,Y1*8-1):
	defb 0b3h,0c7h,012h,02ch,028h,058h,031h,0f3h,019h,02ch,059h,031h,0f3h,019h,0f2h,012h,029h,03ah	;9169   PUTSPRITE1,(X1*8,Y1*8-1):
	defb 046h,058h,0efh,00fh,03ch,03ah	;917b   FX=60:
	defb 046h,059h,0efh,00fh,03ch,03ah	;9181   FY=60:
	defb 058h,0efh,058h,031h,03ah	;9187   X=X1:
	defb 059h,0efh,059h,031h	;918c   Y=Y1
	defb 000h	;9190
l1380_fin:
; El monstruo recupera sus golpes, para la proxima
l1390:
	defw l1390_fin,1390		;9191   1390
	defb 041h,0efh,0ddh,016h,028h,011h,029h,03ah	;9195   A=USR5(0):
	defb 046h,0efh,011h,03ah	;919d   F=0:
	defb 048h,050h,028h,046h,029h,0efh,048h,050h,03ah	;91a1   HP(F)=HP:
	defb 041h,054h,0efh,011h,03ah	;91aa   AT=0:
	defb 082h,049h,0efh,00fh,011h,0d9h,00fh,015h,03ah	;91af   FORI=17TO21:
	defb 0d8h,011h,02ch,049h,03ah	;91b8   LOCATE0,I:
	defb 083h,03ah	;91bd   NEXT:
	defb 091h,0dfh,00fh,01eh,029h,03ah	;91bf   PRINTSPC(30):
	defb 089h,00dh,0f6h,088h	;91c5   GOTO720
	defb 000h	;91c9
l1390_fin:
; Pierde golpes, menos lo que pare la armadura, que se gasta; y un punto de fuerza
l1400:
	defw l1400_fin,1400		;91ca   1400
	defb 044h,028h,012h,029h,0efh,044h,028h,012h,029h,0f1h,028h,052h,045h,0f2h,044h,028h,013h,029h,0f3h,0ffh,088h,028h,012h,029h	;91ce   D(1)=D(1)+(RE-D(2)*RND(1))*(D(2)<RE):
	defb 029h,0f3h,028h,044h,028h,013h,029h,0f0h,052h,045h,029h,03ah	;91e6
	defb 044h,028h,013h,029h,0efh,044h,028h,013h,029h,0f2h,0ffh,088h,028h,012h,029h,0f3h,014h,03ah	;91f2   D(2)=D(2)-RND(1)*3:
	defb 044h,028h,011h,029h,0efh,044h,028h,011h,029h,0f2h,012h,03ah	;9204   D(0)=D(0)-1:
	defb 08dh,00dh,0ebh,08bh	;9210   GOSUB910
	defb 000h	;9214
l1400_fin:
; Sin fuerza o sin golpes, se acabo
l1410:
	defw l1410_fin,1410		;9215   1410
	defb 08bh,044h,028h,011h,029h,0f0h,012h,0f7h,044h,028h,012h,029h,0f0h,012h,0dah	;9219   IFD(0)<1ORD(1)<1THEN
	defb 00eh,05eh,006h	;9228   1630
	defb 000h	;922b
l1410_fin:
; "¿Luchas otra vez?"
l1420:
	defw l1420_fin,1420		;922c   1420
	defb 0d8h,018h,02ch,00fh,015h,03ah	;9230   LOCATE7,21:
	defb 091h,022h,0f3h,093h,020h,092h,0e1h,0e4h,0deh,0e0h,0e0h,096h,092h,0efh,09dh,096h,03fh	;9236   PRINT"もう いちと゛たたかいますか?
	defb 000h	;9247
l1420_fin:
; El boton, si
l1440:
	defw l1440_fin,1440		;9248   1440
	defb 08bh,0ffh,0a3h,028h,053h,054h,029h,0dah	;924c   IFSTRIG(ST)THEN
	defb 082h,049h,0efh,00fh,011h,0d9h,00fh,015h,03ah	;9254   FORI=17TO21:
	defb 0d8h,011h,02ch,049h,03ah	;925d   LOCATE0,I:
	defb 091h,0dfh,00fh,01eh,029h,03ah	;9262   PRINTSPC(30):
	defb 083h,03ah	;9268   NEXT:
	defb 089h,00eh,0bah,004h	;926a   GOTO1210
	defb 000h	;926e
l1440_fin:
; La palanca, no: escapa
l1450:
	defw l1450_fin,1450		;926f   1450
	defb 08bh,0ffh,0a2h,028h,053h,054h,029h,0dah	;9273   IFSTICK(ST)THEN
	defb 082h,049h,0efh,00fh,011h,0d9h,00fh,015h,03ah	;927b   FORI=17TO21:
	defb 0d8h,011h,02ch,049h,03ah	;9284   LOCATE0,I:
	defb 091h,0dfh,00fh,01eh,029h,03ah	;9289   PRINTSPC(30):
	defb 083h,03ah	;928f   NEXT:
	defb 089h,00dh,04ah,091h	;9291   GOTO1380
	defb 03ah,0a1h,00dh,047h,092h	;9295   ELSE1440
	defb 000h	;929a
l1450_fin:

; ===== EL DRAGON =====
; Ataque de 100 a 139 y de 40 a 89 golpes, al azar cada vez
l1460:
	defw l1460_fin,1460		;929b   1460
	defb 041h,050h,0efh,00fh,064h,0f1h,0ffh,088h,028h,012h,029h,0f3h,00fh,028h,03ah	;929f   AP=100+RND(1)*40:
	defb 048h,050h,0efh,00fh,028h,0f1h,0ffh,088h,028h,012h,029h,0f3h,00fh,032h,03ah	;92ae   HP=40+RND(1)*50:
	defb 082h,04ch,0efh,011h,0d9h,00fh,00ah	;92bd   FORL=0TO10
	defb 000h	;92c4
l1460_fin:
; El guerrero se va acercando
l1470:
	defw l1470_fin,1470		;92c5   1470
	defb 082h,04bh,0efh,058h,0d9h,015h,0dch,0f2h,012h,03ah	;92c9   FORK=XTO4STEP-1:
	defb 0b3h,0c7h,013h,02ch,028h,04bh,0f3h,019h,02ch,059h,0f3h,019h,0f2h,012h,029h,02ch,01ah,02ch,00fh,00ch,0f1h,028h,04bh,0fbh	;92d3   PUTSPRITE2,(K*8,Y*8-1),9,12+(KMOD2)*2:
	defb 013h,029h,0f3h,013h,03ah	;92eb
	defb 0b3h,0c7h,012h,02ch,028h,04bh,0f3h,019h,02ch,059h,0f3h,019h,0f2h,012h,029h,02ch,017h,02ch,00fh,00dh,0f1h,028h,04bh,0fbh	;92f0   PUTSPRITE1,(K*8,Y*8-1),6,13+(KMOD2)*2:
	defb 013h,029h,0f3h,013h,03ah	;9308
	defb 082h,049h,0efh,011h,0d9h,01ch,0f4h,001h,03ah	;930d   FORI=0TO500:
	defb 083h	;9316   NEXT
	defb 000h	;9317
l1470_fin:
; Con el ruido de los pasos
l1480:
	defw l1480_fin,1480		;9318   1480
	defb 0c4h,017h,02ch,011h,03ah	;931c   SOUND6,0:
	defb 0c4h,018h,02ch,00fh,038h,03ah	;9321   SOUND7,56:
	defb 0c4h,011h,02ch,011h,03ah	;9327   SOUND0,0:
	defb 0c4h,019h,02ch,00fh,00fh,03ah	;932c   SOUND8,15:
	defb 082h,04ch,0efh,00fh,010h,0d9h,019h,0dch,0f2h,012h,03ah	;9332   FORL=16TO8STEP-1:
	defb 0c4h,012h,02ch,04ch,03ah	;933d   SOUND1,L:
	defb 083h,03ah	;9342   NEXT:
	defb 0c4h,019h,02ch,011h,03ah	;9344   SOUND8,0:
	defb 083h	;9349   NEXT
	defb 000h	;934a
l1480_fin:
; El dragon: dos sprites, uno encima de otro
l1490:
	defw l1490_fin,1490		;934b   1490
	defb 0b3h,0c7h,014h,02ch,028h,00fh,040h,02ch,00fh,024h,029h,02ch,00fh,00ch,02ch,00fh,036h,03ah	;934f   PUTSPRITE3,(64,36),12,54:
	defb 0b3h,0c7h,015h,02ch,028h,00fh,040h,02ch,00fh,044h,029h,02ch,00fh,00ch,02ch,00fh,037h,03ah	;9361   PUTSPRITE4,(64,68),12,55:
	defb 0d8h,011h,02ch,00fh,011h	;9373   LOCATE0,17
	defb 000h	;9378
l1490_fin:
; El aviso, y su musica
l1500:
	defw l1500_fin,1500		;9379   1500
	defb 091h,022h,020h,044h,052h,041h,047h,04fh,04eh,020h,043h,041h,055h,047h,048h,054h,020h,059h,04fh,055h,021h,022h,03ah	;937d   PRINT" DRAGON CAUGHT YOU!":
	defb 091h,03ah	;9394   PRINT:
	defb 091h,022h,020h,020h,020h,020h,054h,048h,045h,020h,04ch,041h,053h,054h,020h,046h,049h,047h,048h,054h,020h,021h,021h	;9396   PRINT"    THE LAST FIGHT !!
	defb 000h	;93ad
l1500_fin:
; El aviso, y su musica
l1510:
	defw l1510_fin,1510		;93ae   1510
	defb 0c1h,022h,072h,074h,031h,034h,030h,06dh,035h,030h,030h,030h,06fh,033h,06ch,031h,032h,073h,063h,034h,06fh,032h,063h,063h	;93b2   PLAY"rt140m5000o3l12sc4o2ccco3c4o2ccco3c4o2ccco3c4o2ccco3c4","t140v13l12ocgo5cog2g4o5cogec2vc4sc4c2","t140v11l12o3gocgf2f4ro3g2rsg4g2":
	defb 063h,06fh,033h,063h,034h,06fh,032h,063h,063h,063h,06fh,033h,063h,034h,06fh,032h,063h,063h,063h,06fh,033h,063h,034h,06fh	;93ca
	defb 032h,063h,063h,063h,06fh,033h,063h,034h,022h,02ch,022h,074h,031h,034h,030h,076h,031h,033h,06ch,031h,032h,06fh,063h,067h	;93e2
	defb 06fh,035h,063h,06fh,067h,032h,067h,034h,06fh,035h,063h,06fh,067h,065h,063h,032h,076h,063h,034h,073h,063h,034h,063h,032h	;93fa
	defb 022h,02ch,022h,074h,031h,034h,030h,076h,031h,031h,06ch,031h,032h,06fh,033h,067h,06fh,063h,067h,066h,032h,066h,034h,072h	;9412
	defb 06fh,033h,067h,032h,072h,073h,067h,034h,067h,032h,022h,03ah	;942a
	defb 082h,054h,0efh,011h,0d9h,01ch,028h,023h,03ah	;9436   FORT=0TO9000:
	defb 083h	;943f   NEXT
	defb 000h	;9440
l1510_fin:
; El ruido de la pelea
l1530:
	defw l1530_fin,1530		;9441   1530
	defb 0c4h,018h,02ch,00fh,0f0h,03ah	;9445   SOUND7,240:
	defb 0c4h,019h,02ch,00fh,010h,03ah	;944b   SOUND8,16:
	defb 0c4h,012h,02ch,015h,03ah	;9451   SOUND1,4:
	defb 0c4h,017h,02ch,011h,03ah	;9456   SOUND6,0:
	defb 0c4h,00fh,00ch,02ch,00fh,00fh,03ah	;945b   SOUND12,15:
	defb 0c4h,00fh,00dh,02ch,00fh,00eh	;9462   SOUND13,14
	defb 000h	;9468
l1530_fin:
; El dragon tiembla y cambia de color
l1540:
	defw l1540_fin,1540		;9469   1540
	defb 082h,04ch,0efh,011h,0d9h,013h,03ah	;946d   FORL=0TO2:
	defb 052h,0efh,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,0f2h,016h,03ah	;9474   R=RND(1)*11-5:
	defb 082h,049h,0efh,013h,0d9h,00fh,00fh,03ah	;9481   FORI=2TO15:
	defb 0b3h,0c7h,014h,02ch,028h,00fh,040h,0f1h,052h,02ch,028h,04ch,0fbh,013h,029h,0f3h,015h,0f1h,00fh,024h,029h,02ch,049h,02ch	;9489   PUTSPRITE3,(64+R,(LMOD2)*4+36),I,54:
	defb 00fh,036h,03ah	;94a1
	defb 0b3h,0c7h,015h,02ch,028h,00fh,040h,0f1h,052h,02ch,0f2h,028h,04ch,0fbh,013h,029h,0f3h,015h,0f1h,00fh,044h,029h,02ch,049h	;94a4   PUTSPRITE4,(64+R,-(LMOD2)*4+68),I,55
	defb 02ch,00fh,037h	;94bc
	defb 000h	;94bf
l1540_fin:
; Y el guerrero con el
l1550:
	defw l1550_fin,1550		;94c0   1550
	defb 0b3h,0c7h,013h,02ch,028h,00fh,020h,0f1h,052h,02ch,059h,0f3h,019h,0f2h,012h,029h,02ch,01ah,02ch,053h,028h,028h,053h,0f2h	;94c4   PUTSPRITE2,(32+R,Y*8-1),9,S((S-1)*2)+(LMOD2)*2:
	defb 012h,029h,0f3h,013h,029h,0f1h,028h,04ch,0fbh,013h,029h,0f3h,013h,03ah	;94dc
	defb 0b3h,0c7h,012h,02ch,028h,00fh,020h,0f1h,052h,02ch,059h,0f3h,019h,0f2h,012h,029h,02ch,017h,02ch,053h,028h,028h,053h,0f2h	;94ea   PUTSPRITE1,(32+R,Y*8-1),6,S((S-1)*2)+(LMOD2)*2+1:
	defb 012h,029h,0f3h,013h,029h,0f1h,028h,04ch,0fbh,013h,029h,0f3h,013h,0f1h,012h,03ah	;9502
	defb 083h,03ah	;9512   NEXT:
	defb 083h	;9514   NEXT
	defb 000h	;9515
l1550_fin:
; El dragon, otra vez de su color
l1560:
	defw l1560_fin,1560		;9516   1560
	defb 0b3h,0c7h,014h,02ch,02ch,00fh,00ch,03ah	;951a   PUTSPRITE3,,12:
	defb 0b3h,0c7h,015h,02ch,02ch,00fh,00ch	;9522   PUTSPRITE4,,12
	defb 000h	;9529
l1560_fin:
; La misma cuenta que con los demas
l1570:
	defw l1570_fin,1570		;952a   1570
	defb 041h,0efh,028h,044h,028h,011h,029h,0f1h,044h,028h,014h,029h,029h,0f3h,0ffh,088h,028h,012h,029h,0f1h,044h,028h,016h,029h	;952e   A=(D(0)+D(3))*RND(1)+D(5)-AP*RND(1)
	defb 0f2h,041h,050h,0f3h,0ffh,088h,028h,012h,029h	;9546
	defb 000h	;954f
l1570_fin:
; Cuantos golpes
l1580:
	defw l1580_fin,1580		;9550   1580
	defb 052h,045h,0efh,0ffh,086h,028h,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,0ffh,085h,028h,041h,0f4h,014h,029h,029h,029h	;9554   RE=ABS(INT(RND(1)*INT(A/3)))+1
	defb 0f1h,012h	;956c
	defb 000h	;956e
l1580_fin:
; Lo que le queda al dragon
l1590:
	defw l1590_fin,1590		;956f   1590
	defb 0d8h,011h,02ch,00fh,015h,03ah	;9573   LOCATE0,21:
	defb 091h,022h,044h,04fh,052h,041h,047h,04fh,04eh,027h,053h,020h,020h,020h,041h,050h,03ah,022h,041h,050h,03ah	;9579   PRINT"DORAGON'S   AP:"AP:
	defb 0d8h,00fh,016h,02ch,00fh,015h,03ah	;958e   LOCATE22,21:
	defb 091h,022h,048h,050h,03ah,022h,048h,050h	;9595   PRINT"HP:"HP
	defb 000h	;959d
l1590_fin:
; Si gana el asalto, le quita golpes y algo de ataque. Con el ultimo, escribe H, que no existe: queria poner HP, y sale un 0
l1600:
	defw l1600_fin,1600		;959e   1600
	defb 08bh,041h,0eeh,011h,0dah	;95a2   IFA>0THEN
	defb 048h,050h,0efh,048h,050h,0f2h,052h,045h,03ah	;95a7   HP=HP-RE:
	defb 041h,050h,0efh,041h,050h,0f2h,0ffh,088h,028h,012h,029h,0f3h,014h,03ah	;95b0   AP=AP-RND(1)*3:
	defb 08bh,048h,050h,0f0h,012h,0dah	;95be   IFHP<1THEN
	defb 0d8h,00fh,019h,02ch,00fh,015h,03ah	;95c4   LOCATE25,21:
	defb 091h,048h,03ah	;95cb   PRINTH:
	defb 089h,00eh,09ah,006h	;95ce   GOTO1690
	defb 03ah,0a1h,089h,00eh,004h,006h	;95d2   ELSEGOTO1540
	defb 000h	;95d8
l1600_fin:
; Si lo pierde, los pierde el. Aqui no se puede escapar
l1610:
	defw l1610_fin,1610		;95d9   1610
	defb 044h,028h,012h,029h,0efh,044h,028h,012h,029h,0f1h,028h,052h,045h,0f2h,044h,028h,013h,029h,0f3h,0ffh,088h,028h,012h,029h	;95dd   D(1)=D(1)+(RE-D(2)*RND(1))*(D(2)<RE):
	defb 029h,0f3h,028h,044h,028h,013h,029h,0f0h,052h,045h,029h,03ah	;95f5
	defb 044h,028h,013h,029h,0efh,044h,028h,013h,029h,0f2h,0ffh,088h,028h,012h,029h,0f3h,014h,03ah	;9601   D(2)=D(2)-RND(1)*3:
	defb 08dh,00eh,08eh,003h,03ah	;9613   GOSUB910:
	defb 08bh,044h,028h,012h,029h,0f0h,012h,0dah	;9618   IFD(1)<1THEN
	defb 00eh,05eh,006h	;9620   1630
	defb 03ah,0a1h,089h,00eh,004h,006h	;9623   ELSEGOTO1540
	defb 000h	;9629
l1610_fin:

; ===== SE ACABO =====
; El guerrero da vueltas
l1630:
	defw l1630_fin,1630		;962a   1630
	defb 0c0h,03ah	;962e   BEEP:
	defb 082h,04ah,0efh,011h,0d9h,016h,03ah	;9630   FORJ=0TO5:
	defb 082h,04bh,0efh,011h,0d9h,00fh,00fh,0dch,013h,03ah	;9637   FORK=0TO15STEP2:
	defb 0b3h,0c7h,013h,02ch,02ch,02ch,04bh,03ah	;9641   PUTSPRITE2,,,K:
	defb 0b3h,0c7h,012h,02ch,02ch,02ch,04bh,0f1h,012h,03ah	;9649   PUTSPRITE1,,,K+1:
	defb 082h,04ch,0efh,011h,0d9h,00fh,064h,03ah	;9653   FORL=0TO100:
	defb 083h,03ah	;965b   NEXT:
	defb 083h,03ah	;965d   NEXT:
	defb 083h	;965f   NEXT
	defb 000h	;9660
l1630_fin:
; Y desaparece
l1640:
	defw l1640_fin,1640		;9661   1640
	defb 0b3h,0c7h,012h,02ch,02ch,011h,03ah	;9665   PUTSPRITE1,,0:
	defb 0b3h,0c7h,013h,02ch,02ch,011h	;966c   PUTSPRITE2,,0
	defb 000h	;9672
l1640_fin:
; Limpia el cartel
l1650:
	defw l1650_fin,1650		;9673   1650
	defb 082h,054h,0efh,00fh,011h,0d9h,00fh,016h,03ah	;9677   FORT=17TO22:
	defb 0d8h,011h,02ch,054h,03ah	;9680   LOCATE0,T:
	defb 091h,0dfh,00fh,01dh,029h,03ah	;9685   PRINTSPC(29):
	defb 083h	;968b   NEXT
	defb 000h	;968c
l1650_fin:
; Los letreros
l1660:
	defw l1660_fin,1660		;968d   1660
	defb 0d8h,016h,02ch,00fh,011h,03ah	;9691   LOCATE5,17:
	defb 091h,022h,059h,04fh,055h,020h,048h,041h,056h,045h,020h,042h,045h,045h,04eh,020h,04bh,049h,04ch,04ch,045h,044h,021h,022h	;9697   PRINT"YOU HAVE BEEN KILLED!":
	defb 03ah	;96af
	defb 082h,054h,0efh,011h,0d9h,01ch,0b8h,00bh,03ah	;96b0   FORT=0TO3000:
	defb 083h	;96b9   NEXT
	defb 000h	;96ba
l1660_fin:
; Los letreros
l1670:
	defw l1670_fin,1670		;96bb   1670
	defb 091h,03ah	;96bf   PRINT:
	defb 091h,0dbh,00fh,00ah,029h,022h,047h,041h,04dh,045h,020h,04fh,056h,045h,052h,022h,03ah	;96c1   PRINTTAB(10)"GAME OVER":
	defb 091h,03ah	;96d2   PRINT:
	defb 091h,0dbh,019h,029h,022h,050h,055h,053h,048h,020h,05bh,053h,050h,041h,043h,045h,05dh	;96d4   PRINTTAB(8)"PUSH [SPACE]
	defb 000h	;96e5
l1670_fin:
; La barra, y desde el principio
l1680:
	defw l1680_fin,1680		;96e6   1680
	defb 08bh,0ffh,0a3h,028h,011h,029h,0dah	;96ea   IFSTRIG(0)THEN
	defb 08ah,00eh,064h,000h	;96f1   RUN100
	defb 03ah,0a1h,089h,00eh,090h,006h	;96f5   ELSEGOTO1680
	defb 000h	;96fb
l1680_fin:
; Ha ganado: fuera el dragon
l1690:
	defw l1690_fin,1690		;96fc   1690
	defb 0c0h,03ah	;9700   BEEP:
	defb 0b3h,0c7h,014h,02ch,02ch,011h,03ah	;9702   PUTSPRITE3,,0:
	defb 0b3h,0c7h,015h,02ch,02ch,011h,03ah	;9709   PUTSPRITE4,,0:
	defb 082h,054h,0efh,00fh,011h,0d9h,00fh,016h,03ah	;9710   FORT=17TO22:
	defb 0d8h,011h,02ch,054h,03ah	;9719   LOCATE0,T:
	defb 091h,0dfh,00fh,01dh,029h,03ah	;971e   PRINTSPC(29):
	defb 083h	;9724   NEXT
	defb 000h	;9725
l1690_fin:
; "¡Felicidades! Has derrotado al dragon", y al final
l1710:
	defw l1710_fin,1710		;9726   1710
	defb 0d8h,00fh,00bh,02ch,00fh,011h,03ah	;972a   LOCATE11,17:
	defb 091h,022h,059h,04fh,055h,020h,057h,049h,04eh,021h,022h,03ah	;9731   PRINT"YOU WIN!":
	defb 091h,03ah	;973d   PRINT:
	defb 091h,022h,095h,0f2h,0e3h,0deh,0e4h,093h,021h,020h,091h,0e5h,0e0h,020h,0eah,020h,0c4h,0deh,0d7h,0bah,0deh,0ddh,086h,020h	;973f   PRINT"おめて゛とう! あなた は ト゛ラコ゛ンを たおしました.":
	defb 0e0h,095h,09ch,0efh,09ch,0e0h,02eh,022h,03ah	;9757
	defb 082h,054h,0efh,011h,0d9h,01ch,00fh,027h,03ah	;9760   FORT=0TO9999:
	defb 083h,03ah	;9769   NEXT:
	defb 089h,00eh,040h,01fh	;976b   GOTO8000
	defb 000h	;976f
l1710_fin:

; ===== LA MUSICA DE LA PORTADA =====

musica_de_la_portada:
; Vigila la barra y los dos mandos
l5000:
	defw l5000_fin,5000		;9770   5000
	defb 053h,054h,0efh,011h,03ah	;9774   ST=0:
	defb 095h,0ffh,0a3h,08dh,00eh,0e2h,013h,02ch,00eh,0d8h,013h,02ch,00eh,0ceh,013h,03ah	;9779   ONSTRIGGOSUB5090,5080,5070:
	defb 082h,049h,0efh,011h,0d9h,013h,03ah	;9789   FORI=0TO2:
	defb 0ffh,0a3h,028h,049h,029h,095h,03ah	;9790   STRIG(I)ON:
	defb 083h,03ah	;9797   NEXT:
	defb 0c0h	;9799   BEEP
	defb 000h	;979a
l5000_fin:
; Cinco trozos de bajo
l5010:
	defw l5010_fin,5010		;979b   5010
	defb 04dh,041h,024h,0efh,022h,06fh,033h,064h,066h,02bh,061h,06fh,034h,064h,06fh,033h,061h,066h,02bh,064h,06fh,034h,064h,022h	;979f   MA$="o3df+ao4do3af+do4d":
	defb 03ah	;97b7
	defb 04dh,042h,024h,0efh,022h,06fh,033h,063h,065h,067h,06fh,034h,063h,06fh,033h,067h,065h,063h,06fh,034h,063h,022h,03ah	;97b8   MB$="o3cego4co3geco4c":
	defb 04dh,043h,024h,0efh,022h,06fh,032h,062h,06fh,033h,064h,02bh,066h,02bh,062h,066h,02bh,064h,02bh,06fh,032h,062h,06fh,033h	;97cf   MC$="o2bo3d+f+bf+d+o2bo3b":
	defb 062h,022h,03ah	;97e7
	defb 04dh,044h,024h,0efh,022h,06fh,033h,065h,067h,02bh,062h,06fh,034h,065h,06fh,033h,062h,067h,02bh,065h,06fh,034h,065h,022h	;97ea   MD$="o3eg+bo4eo3bg+eo4e":
	defb 03ah	;9802
	defb 04dh,045h,024h,0efh,022h,06fh,033h,066h,02bh,061h,02bh,06fh,034h,063h,02bh,066h,02bh,063h,02bh,06fh,033h,061h,02bh,066h	;9803   ME$="o3f+a+o4c+f+c+o3a+f+o4f+
	defb 02bh,06fh,034h,066h,02bh	;981b
	defb 000h	;9820
l5010_fin:
; La melodia, a dos voces, y el bajo
l5020:
	defw l5020_fin,5020		;9821   5020
	defb 04dh,031h,024h,0efh,022h,06fh,035h,064h,063h,032h,02eh,072h,038h,063h,038h,06fh,034h,062h,062h,032h,02eh,072h,038h,061h	;9825   M1$="o5dc2.r8c8o4bb2.r8a8":
	defb 038h,022h,03ah	;983d
	defb 04dh,032h,024h,0efh,022h,06fh,034h,066h,02bh,065h,032h,02eh,072h,038h,065h,038h,064h,02bh,064h,02bh,032h,02eh,072h,038h	;9840   M2$="o4f+e2.r8e8d+d+2.r8o3a8o4":
	defb 06fh,033h,061h,038h,06fh,034h,022h,03ah	;9858
	defb 04dh,033h,024h,0efh,022h,06fh,035h,064h,065h,032h,02eh,072h,038h,065h,038h,066h,02bh,066h,02bh,032h,02eh,072h,038h,06fh	;9860   M3$="o5de2.r8e8f+f+2.r8o4c+8":
	defb 034h,063h,02bh,038h,022h,03ah	;9878
	defb 04dh,034h,024h,0efh,022h,06fh,034h,066h,02bh,067h,02bh,032h,02eh,072h,038h,067h,02bh,038h,061h,02bh,061h,02bh,032h,02eh	;987e   M4$="o4f+g+2.r8g+8a+a+2.r8o4a8":
	defb 072h,038h,06fh,034h,061h,038h,022h,03ah	;9896
	defb 04dh,035h,024h,0efh,04dh,041h,024h,0f1h,04dh,042h,024h,0f1h,04dh,043h,024h,0f1h,04dh,043h,024h	;989e   M5$=MA$+MB$+MC$+MC$
	defb 000h	;98b1
l5020_fin:
; Empieza
l5030:
	defw l5030_fin,5030		;98b2   5030
	defb 0c1h,022h,076h,031h,034h,074h,031h,035h,030h,06ch,031h,06fh,034h,061h,031h,036h,022h,02ch,022h,076h,031h,033h,074h,031h	;98b6   PLAY"v14t150l1o4a16","v13t150l1o4c+16","v14t150m8999s9r16L8
	defb 035h,030h,06ch,031h,06fh,034h,063h,02bh,031h,036h,022h,02ch,022h,076h,031h,034h,074h,031h,035h,030h,06dh,038h,039h,039h	;98ce
	defb 039h,073h,039h,072h,031h,036h,04ch,038h	;98e6
	defb 000h	;98ee
l5030_fin:
; Dos veces la primera parte
l5040:
	defw l5040_fin,5040		;98ef   5040
	defb 082h,049h,0efh,012h,0d9h,013h,03ah	;98f3   FORI=1TO2:
	defb 0c1h,04dh,031h,024h,02ch,04dh,032h,024h,02ch,04dh,035h,024h,03ah	;98fa   PLAYM1$,M2$,M5$:
	defb 083h	;9907   NEXT
	defb 000h	;9908
l5040_fin:
; Dos veces la segunda, y otra vez
l5050:
	defw l5050_fin,5050		;9909   5050
	defb 04dh,036h,024h,0efh,04dh,041h,024h,0f1h,04dh,044h,024h,0f1h,04dh,045h,024h,0f1h,04dh,045h,024h,03ah	;990d   M6$=MA$+MD$+ME$+ME$:
	defb 082h,049h,0efh,012h,0d9h,013h,03ah	;9921   FORI=1TO2:
	defb 0c1h,04dh,033h,024h,02ch,04dh,034h,024h,02ch,04dh,036h,024h,03ah	;9928   PLAYM3$,M4$,M6$:
	defb 083h,03ah	;9935   NEXT:
	defb 089h,00eh,0b0h,013h	;9937   GOTO5040
	defb 000h	;993b
l5050_fin:

pulsa_el_mando_2:
; Con el mando 2
l5070:
	defw l5070_fin,5070		;993c   5070
	defb 053h,054h,0efh,012h	;9940   ST=1
	defb 000h	;9944
l5070_fin:

pulsa_el_mando_1:
; Con el mando 1
l5080:
	defw l5080_fin,5080		;9945   5080
	defb 053h,054h,0efh,053h,054h,0f1h,012h	;9949   ST=ST+1
	defb 000h	;9950
l5080_fin:

pulsa_la_barra:
; Con el teclado; y sale por la 210
l5090:
	defw l5090_fin,5090		;9951   5090
	defb 082h,049h,0efh,011h,0d9h,013h,03ah	;9955   FORI=0TO2:
	defb 0ffh,0a3h,028h,049h,029h,0ebh,03ah	;995c   STRIG(I)OFF:
	defb 083h,03ah	;9963   NEXT:
	defb 08eh,00dh,052h,081h	;9965   RETURN210
	defb 000h	;9969
l5090_fin:

; ===== LA CINTA =====

pregunta_si_guarda:
; s, guardar; l, cargar; n, seguir
l6000:
	defw l6000_fin,6000		;996a   6000
	defb 0c0h,03ah	;996e   BEEP:
	defb 082h,054h,0efh,00fh,011h,0d9h,00fh,016h,03ah	;9970   FORT=17TO22:
	defb 0d8h,011h,02ch,054h,03ah	;9979   LOCATE0,T:
	defb 091h,0dfh,00fh,01dh,029h,03ah	;997e   PRINTSPC(29):
	defb 083h,03ah	;9984   NEXT:
	defb 0d8h,018h,02ch,00fh,013h,03ah	;9986   LOCATE7,19:
	defb 091h,022h,050h,055h,053h,048h,020h,05bh,073h,05dh,02ch,05bh,06ch,05dh,02ch,05bh,06eh,05dh	;998c   PRINT"PUSH [s],[l],[n]
	defb 000h	;999e
l6000_fin:
; Los seis numeros, al lado del mapa
l6010:
	defw l6010_fin,6010		;999f   6010
	defb 049h,024h,0efh,0ech,03ah	;99a3   I$=INKEY$:
	defb 08bh,049h,024h,0efh,022h,022h,0dah	;99a8   IFI$=""THEN
	defb 00eh,07ah,017h	;99af   6010
	defb 03ah,0a1h,082h,054h,0efh,011h,0d9h,016h,03ah	;99b2   ELSEFORT=0TO5:
	defb 098h,00ch,031h,0eah,0f1h,054h,02ch,044h,028h,054h,029h,03ah	;99bb   POKE&HEA31+T,D(T):
	defb 083h	;99c7   NEXT
	defb 000h	;99c8
l6010_fin:
; Guarda 311 bytes: que cofres y monstruos quedan, donde esta y los numeros
l6030:
	defw l6030_fin,6030		;99c9   6030
	defb 08bh,049h,024h,0efh,022h,073h,022h,0dah	;99cd   IFI$="s"THEN
	defb 08dh,00eh,064h,019h,03ah	;99d5   GOSUB6500:
	defb 0d0h,022h,043h,041h,053h,03ah,022h,02ch,00ch,000h,0e9h,02ch,00ch,036h,0eah,03ah	;99da   BSAVE"CAS:",&HE900,&HEA36:
	defb 089h,00eh,0c8h,019h	;99ea   GOTO6600
	defb 000h	;99ee
l6030_fin:
; Los carga
l6040:
	defw l6040_fin,6040		;99ef   6040
	defb 08bh,049h,024h,0efh,022h,06ch,022h,0dah	;99f3   IFI$="l"THEN
	defb 08dh,00eh,064h,019h,03ah	;99fb   GOSUB6500:
	defb 0cfh,022h,043h,041h,053h,03ah,022h,03ah	;9a00   BLOAD"CAS:":
	defb 082h,054h,0efh,011h,0d9h,016h,03ah	;9a08   FORT=0TO5:
	defb 044h,028h,054h,029h,0efh,0ffh,097h,028h,00ch,031h,0eah,0f1h,054h,029h,03ah	;9a0f   D(T)=PEEK(&HEA31+T):
	defb 083h,03ah	;9a1e   NEXT:
	defb 089h,00eh,0c8h,019h	;9a20   GOTO6600
	defb 000h	;9a24
l6040_fin:
; O sigue
l6050:
	defw l6050_fin,6050		;9a25   6050
	defb 08bh,049h,024h,0efh,022h,06eh,022h,0dah	;9a29   IFI$="n"THEN
	defb 082h,054h,0efh,00fh,011h,0d9h,00fh,016h,03ah	;9a31   FORT=17TO22:
	defb 0d8h,011h,02ch,054h,03ah	;9a3a   LOCATE0,T:
	defb 091h,0dfh,00fh,01ch,029h,03ah	;9a3f   PRINTSPC(28):
	defb 03ah	;9a45   :
	defb 083h,03ah	;9a46   NEXT:
	defb 08eh	;9a48   RETURN
	defb 03ah,0a1h,089h,00eh,07ah,017h	;9a49   ELSEGOTO6010
	defb 000h	;9a4f
l6050_fin:

prepara_la_cinta:
; "Prepara la cinta y pulsa ESPACIO"
l6500:
	defw l6500_fin,6500		;9a50   6500
	defb 091h,03ah	;9a54   PRINT:
	defb 091h,022h,0b6h,0beh,0afh,0c4h,086h,020h,0f6h,093h,092h,020h,09ch,0e3h,02ch,053h,050h,041h,043h,045h,086h,020h,095h,09ch	;9a56   PRINT"カセットを ようい して,SPACEを おしてくた゛さい.
	defb 0e3h,098h,0e0h,0deh,09bh,092h,02eh	;9a6e
	defb 000h	;9a75
l6500_fin:
; Con n, se arrepiente
l6510:
	defw l6510_fin,6510		;9a76   6510
	defb 08bh,0ech,0efh,022h,06eh,022h,0dah	;9a7a   IFINKEY$="n"THEN
	defb 08eh,00eh,0c8h,019h	;9a81   RETURN6600
	defb 03ah,0a1h,08bh,0ffh,0a3h,028h,011h,029h,0efh,011h,0dah	;9a85   ELSEIFSTRIG(0)=0THEN
	defb 00eh,06eh,019h	;9a90   6510
	defb 03ah,0a1h,08eh	;9a93   ELSERETURN
	defb 000h	;9a96
l6510_fin:
; Pinta otra vez todo
l6600:
	defw l6600_fin,6600		;9a97   6600
	defb 09fh,03ah	;9a9b   CLS:
	defb 041h,0efh,0ddh,015h,028h,011h,029h,03ah	;9a9d   A=USR4(0):
	defb 041h,0efh,0ddh,016h,028h,011h,029h,03ah	;9aa5   A=USR5(0):
	defb 08dh,00eh,08eh,003h,03ah	;9aad   GOSUB910:
	defb 08eh	;9ab2   RETURN
	defb 000h	;9ab3
l6600_fin:
; Un error de la cinta lo dice; los demas, otra vez la misma orden
l7000:
	defw l7000_fin,7000		;9ab4   7000
	defb 08bh,0e2h,0efh,00fh,013h,0dah	;9ab8   IFERR=19THEN
	defb 091h,022h,0c3h,02dh,0cch,0dfh,0d8h,02dh,0c4h,0deh,0b4h,0d7h,02dh,022h,03bh,03ah	;9abe   PRINT"テ-フ゜リ-ト゛エラ-";:
	defb 082h,054h,0efh,011h,0d9h,01ch,0b8h,00bh,03ah	;9ace   FORT=0TO3000:
	defb 083h,03ah	;9ad7   NEXT:
	defb 082h,054h,0efh,00fh,011h,0d9h,00fh,015h,03ah	;9ad9   FORT=17TO21:
	defb 0d8h,011h,02ch,054h,03ah	;9ae2   LOCATE0,T:
	defb 091h,0dfh,00fh,01dh,029h,03ah	;9ae7   PRINTSPC(29):
	defb 083h,03ah	;9aed   NEXT:
	defb 0a7h,00eh,070h,017h	;9aef   RESUME6000
	defb 03ah,0a1h,0a7h,00eh,000h,000h	;9af3   ELSERESUME0
	defb 000h	;9af9
l7000_fin:

; ===== EL FINAL =====
; El dibujo del final: ternas de bytes con una X, una Y y si se levanta el lapiz
l8000:
	defw l8000_fin,8000		;9afa   8000
	defb 0c5h,013h,03ah	;9afe   SCREEN2:
	defb 0bdh,00fh,00fh,02ch,00fh,00fh,02ch,017h,03ah	;9b01   COLOR15,15,6:
	defb 09fh,03ah	;9b0a   CLS:
	defb 082h,054h,0efh,00ch,040h,0b9h,0d9h,00ch,0a4h,0beh,0dch,014h,03ah	;9b0c   FORT=&HB940TO&HBEA4STEP3:
	defb 058h,0efh,0ffh,097h,028h,054h,029h,03ah	;9b19   X=PEEK(T):
	defb 05ah,0efh,0ffh,094h,028h,022h,026h,062h,022h,0f1h,0ffh,082h,028h,0ffh,09dh,028h,058h,029h,02ch,013h,029h,029h,0f3h,01ch	;9b21   Z=VAL("&b"+RIGHT$(BIN$(X),2))*256+PEEK(T+1):
	defb 000h,001h,0f1h,0ffh,097h,028h,054h,0f1h,012h,029h,03ah	;9b39
	defb 059h,0efh,0ffh,097h,028h,054h,0f1h,013h,029h,03ah	;9b44   Y=PEEK(T+2):
	defb 08bh,058h,0eeh,00fh,03fh,0dah	;9b4e   IFX>63THEN
	defb 0afh,0f2h,028h,05ah,0f4h,01dh,041h,025h,000h,000h,02ch,059h,029h,02ch,012h,03ah	;9b54   LINE-(Z/2.5,Y),1:
	defb 083h	;9b64   NEXT
	defb 03ah,0a1h,0c2h,028h,05ah,0f4h,01dh,041h,025h,000h,000h,02ch,059h,029h,02ch,012h,03ah	;9b65   ELSEPSET(Z/2.5,Y),1:
	defb 083h	;9b76   NEXT
	defb 000h	;9b77
l8000_fin:
; Lo rellena y escribe THANK YOU y GAME OVER
l8010:
	defw l8010_fin,8010		;9b78   8010
	defb 0bfh,028h,011h,02ch,011h,029h,02ch,012h,02ch,012h,03ah	;9b7c   PAINT(0,0),1,1:
	defb 0b0h,022h,047h,052h,050h,03ah,022h,041h,053h,023h,012h,03ah	;9b87   OPEN"GRP:"AS#1:
	defb 0c2h,028h,00fh,058h,02ch,00fh,020h,029h,02ch,00fh,00fh,03ah	;9b93   PSET(88,32),15:
	defb 091h,023h,012h,02ch,022h,0a2h,054h,048h,041h,04eh,04bh,020h,059h,04fh,055h,081h,0a3h,022h,03ah	;9b9f   PRINT#1,"「THANK YOU♥」":
	defb 0c2h,028h,00fh,070h,02ch,00fh,030h,029h,03ah	;9bb2   PSET(112,48):
	defb 091h,023h,012h,02ch,022h,047h,041h,04dh,045h,020h,04fh,056h,045h,052h,022h,03ah	;9bbb   PRINT#1,"GAME OVER":
	defb 0c2h,028h,00fh,088h,02ch,00fh,040h,029h,03ah	;9bcb   PSET(136,64):
	defb 091h,023h,012h,02ch,022h,050h,055h,053h,048h,020h,05bh,053h,050h,041h,043h,045h,05dh	;9bd4   PRINT#1,"PUSH [SPACE]
	defb 000h	;9be5
l8010_fin:
; La barra, y desde el principio
l9000:
	defw l9000_fin,9000		;9be6   9000
	defb 08bh,0ffh,0a3h,028h,011h,029h,0efh,011h,0dah	;9bea   IFSTRIG(0)=0THEN
	defb 00eh,028h,023h	;9bf3   9000
	defb 03ah,0a1h,08ah,00eh,064h,000h	;9bf6   ELSERUN100
	defb 000h	;9bfc
l9000_fin:

; No hay mas lineas
	defw 00000h		;9bfd

; ----------------------------------------------------------------------
; DATOS un_byte_suelto: 1Ah: un final de fichero. No lo lee nadie
;   0x9bff..0x9c00  (1 bytes)
DATA_un_byte_suelto:
	defb 01ah	; 9bff

; ======================================================================
; CODIGO 0x9c00..0x9c74  (116 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== MONSTRUOS Y EMPEZAR =====
; ----------------------------------------------------------------------
USR2_que_monstruo_hay:		; E9A8h, el monstruo de esta habitacion, si sigue vivo
	ld a,(0e9a9h)		;9c00   ; cuantos monstruos hay
	ld b,a			;9c03
	ld hl,09f00h		;9c04   ; monstruos
	ld de,0e9c0h		;9c07   ; los monstruos que quedan: 1, sigue ahi
mira_un_monstruo:
	ld a,(de)			;9c0a
	cp 001h		;9c0b   ; sigue vivo
	jr nz,monstruo_siguiente		;9c0d
	ld a,(0e9a3h)		;9c0f   ; la columna de la habitacion
	cp (hl)			;9c12   ; su columna
	jr nz,monstruo_siguiente		;9c13
	inc hl			;9c15
	ld a,(0e9a4h)		;9c16   ; la fila de la habitacion
	cp (hl)			;9c19   ; su fila
	jr nz,monstruo_siguiente_p1		;9c1a
	push hl			;9c1c
	ex de,hl			;9c1d
	ld (0e9ach),hl		;9c1e   ; para poder borrarlo luego
	pop hl			;9c21
	inc hl			;9c22
	ld a,(hl)			;9c23   ; cual es
	ld (0e9a8h),a		;9c24   ; que monstruo hay aqui; FFh, ninguno
	ret			;9c27
monstruo_siguiente:
	inc hl			;9c28
monstruo_siguiente_p1:
	inc hl			;9c29
	inc hl			;9c2a
	inc de			;9c2b
	djnz mira_un_monstruo		;9c2c
	ld a,0ffh		;9c2e   ; ninguno
	ld (0e9a8h),a		;9c30   ; que monstruo hay aqui; FFh, ninguno
	ret			;9c33
partida_nueva:		; todos los cofres y monstruos, y la habitacion de salida
	ld a,000h		;9c34   ; a cero
	ld (0e9a1h),a		;9c36   ; cuantas casillas ha corrido la habitacion a lo ancho
	ld (0e9a2h),a		;9c39   ; y a lo alto
	ld a,017h		;9c3c   ; columna 23
	ld (0e9a3h),a		;9c3e   ; la columna de la habitacion
	ld a,00fh		;9c41   ; fila 15
	ld (0e9a4h),a		;9c43   ; la fila de la habitacion
	ld a,0a0h		;9c46   ; ciento sesenta cofres
	ld (0e9a7h),a		;9c48   ; cuantos cofres hay
	ld a,055h		;9c4b   ; ochenta y cinco monstruos
	ld (0e9a9h),a		;9c4d   ; cuantos monstruos hay
	ld a,001h		;9c50   ; todos en su sitio
	ld b,0a0h		;9c52   ; 160 veces
	ld hl,0e900h		;9c54   ; los cofres que quedan: 1, sigue ahi
partida_nueva_p1:
	ld (hl),a			;9c57   ; los cofres que quedan: 1, sigue ahi
	inc hl			;9c58
	djnz partida_nueva_p1		;9c59
	ld b,055h		;9c5b   ; 85 veces
	ld hl,0e9c0h		;9c5d   ; los monstruos que quedan: 1, sigue ahi
partida_nueva_p2:
	ld (hl),a			;9c60   ; los monstruos que quedan: 1, sigue ahi
	inc hl			;9c61
	djnz partida_nueva_p2		;9c62
	ret			;9c64
USR_los_sprites:		; los 56 dibujos, y empieza la partida
	ld hl,0a800h		;9c65
	ld de,03800h		;9c68
	ld bc,00800h		;9c6b
	call 0005ch		;9c6e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	jp partida_nueva		;9c71   ; todos los cofres y monstruos, y la habitacion de salida

; ----------------------------------------------------------------------
; DATOS trozo_de_fuente_1: Parte de la rutina A0A5h, en texto, tal como la
;   escribieron. No lo lee nadie
;   0x9c74..0x9d00  (140 bytes)
DATA_trozo_de_fuente_1:
	defb 020h,020h,020h,04ch,044h,020h,041h,02ch,031h,030h,048h,00dh,020h,020h,020h,020h	; 9c74     LD A,10H.    
	defb 020h,020h,020h,04ch,044h,020h,044h,045h,02ch,056h,052h,041h,04dh,00dh,04ch,04fh	; 9c84     LD DE,VRAM.LO
	defb 04fh,050h,03ah,020h,020h,04ch,044h,020h,042h,043h,02ch,031h,030h,048h,00dh,020h	; 9c94  OP:  LD BC,10H. 
	defb 020h,020h,020h,020h,020h,020h,050h,055h,053h,048h,020h,041h,046h,00dh,020h,020h	; 9ca4        PUSH AF.  
	defb 020h,020h,020h,020h,020h,050h,055h,053h,048h,020h,048h,04ch,00dh,020h,020h,020h	; 9cb4       PUSH HL.   
	defb 020h,020h,020h,020h,050h,055h,053h,048h,020h,044h,045h,00dh,020h,020h,020h,020h	; 9cc4      PUSH DE.    
	defb 020h,020h,020h,043h,041h,04ch,04ch,020h,030h,035h,043h,048h,00dh,03bh,00dh,03bh	; 9cd4     CALL 05CH.;.;
	defb 049h,04eh,043h,020h,048h,04ch,009h,041h,04eh,044h,020h,049h,04eh,043h,020h,044h	; 9ce4  INC HL.AND INC D
	defb 045h,020h,052h,045h,047h,049h,053h,054h,045h,052h,00dh,03bh	; 9cf4  E REGISTER.;

; ----------------------------------------------------------------------
; DATOS cofres: Ciento sesenta: columna, fila y que hay
;   0x9d00..0x9ee0  (480 bytes)
DATA_cofres:
	defb 000h,005h,01bh,000h,00eh,005h,000h,01fh,022h,001h,011h,005h,002h,025h,015h,003h	; 9d00  ........"....%..
	defb 003h,016h,003h,009h,001h,004h,00ch,01ah,004h,022h,007h,006h,002h,001h,006h,016h	; 9d10  ........."......
	defb 005h,007h,005h,00eh,007h,012h,011h,007h,01eh,01dh,008h,027h,00ah,008h,02bh,015h	; 9d20  ...........'..+.
	defb 008h,02eh,012h,00ah,006h,004h,00ah,014h,015h,00ah,020h,014h,00ah,023h,002h,00bh	; 9d30  .......... ..#..
	defb 00eh,014h,00bh,01ah,022h,00bh,029h,003h,00ch,009h,013h,005h,01ch,017h,00dh,02ch	; 9d40  ....".)........,
	defb 006h,00eh,000h,004h,00eh,00ch,01ch,00eh,014h,006h,00eh,01ah,006h,00eh,01fh,00ah	; 9d50  ................
	defb 00fh,017h,010h,010h,002h,01dh,010h,006h,003h,010h,009h,006h,010h,00fh,007h,010h	; 9d60  ................
	defb 025h,015h,010h,02ch,009h,011h,02fh,020h,012h,013h,01dh,012h,018h,002h,012h,028h	; 9d70  %..,../ .......(
	defb 020h,013h,007h,006h,013h,00ah,015h,013h,010h,009h,014h,01eh,018h,014h,02bh,015h	; 9d80   .............+.
	defb 015h,015h,01fh,015h,026h,003h,016h,003h,00fh,016h,009h,00bh,017h,00dh,001h,018h	; 9d90  ....&...........
	defb 000h,01fh,019h,004h,001h,019h,007h,018h,019h,014h,020h,019h,020h,006h,019h,02fh	; 9da0  .......... . ../
	defb 007h,01ah,00eh,009h,018h,01ah,012h,01ah,01dh,018h,01ah,024h,005h,01bh,00ah,021h	; 9db0  ...........$...!
	defb 01dh,008h,01ch,01dh,010h,003h,01dh,01bh,00ah,01dh,022h,01fh,01dh,000h,013h,01dh	; 9dc0  ..........".....
	defb 00ch,012h,01fh,015h,015h,01fh,027h,006h,020h,005h,016h,021h,012h,004h,021h,01dh	; 9dd0  ......'. ..!..!.
	defb 008h,021h,020h,002h,022h,00ah,01eh,023h,00dh,017h,020h,019h,01ah,022h,029h,021h	; 9de0  .! ."..#.. ..")!
	defb 023h,007h,00ah,024h,022h,013h,024h,011h,01eh,025h,001h,00ch,025h,016h,007h,025h	; 9df0  #..$".$..%..%..%
	defb 02eh,018h,026h,00eh,01bh,026h,01ch,016h,026h,027h,004h,027h,004h,012h,02ah,021h	; 9e00  ..&..&..&'.'..*!
	defb 012h,028h,011h,006h,028h,015h,002h,02ah,000h,009h,02ah,008h,012h,02ah,00bh,001h	; 9e10  .(..(..*..*..*..
	defb 02ah,02eh,008h,02bh,003h,008h,02bh,024h,007h,02dh,006h,018h,02eh,00ah,006h,02eh	; 9e20  *..+..+$.-......
	defb 010h,00dh,02eh,014h,005h,02eh,020h,015h,02fh,018h,008h,02fh,026h,014h,000h,019h	; 9e30  ...... ./../&...
	defb 008h,002h,01ch,004h,003h,014h,010h,003h,02ch,005h,004h,01fh,011h,00ah,016h,005h	; 9e40  ........,.......
	defb 000h,001h,00bh,005h,00fh,007h,005h,027h,00dh,006h,008h,004h,007h,022h,00ah,009h	; 9e50  .......'....."..
	defb 009h,007h,009h,00ch,014h,00ah,010h,022h,00bh,02fh,00bh,00ch,018h,00fh,00bh,01dh	; 9e60  ......."./......
	defb 008h,00dh,003h,00ah,00dh,006h,005h,00dh,011h,002h,00eh,023h,00bh,011h,01fh,009h	; 9e70  ...........#....
	defb 011h,01ch,007h,012h,004h,00bh,012h,015h,002h,012h,024h,008h,014h,00dh,004h,020h	; 9e80  ..........$.... 
	defb 022h,00ah,015h,02eh,002h,016h,006h,006h,016h,012h,002h,017h,01dh,018h,016h,021h	; 9e90  "..............!
	defb 007h,015h,018h,01bh,017h,024h,008h,019h,011h,002h,018h,027h,016h,018h,02ch,017h	; 9ea0  .....$.....'..,.
	defb 019h,00ch,012h,01ah,017h,013h,02bh,02bh,005h,01ch,013h,003h,01ch,027h,002h,01dh	; 9eb0  ......++.....'..
	defb 004h,008h,01dh,018h,003h,01eh,01eh,003h,020h,002h,001h,020h,00eh,00dh,020h,02eh	; 9ec0  ........ .. .. .
	defb 01ah,022h,015h,006h,023h,019h,01ah,027h,020h,002h,026h,007h,015h,026h,00ah,019h	; 9ed0  ."..#..' .&..&..

; ----------------------------------------------------------------------
; DATOS trozo_de_fuente_2: Un trozo de otro programa fuente. No lo lee nadie
;   0x9ee0..0x9f00  (32 bytes)
DATA_trozo_de_fuente_2:
	defb 04eh,020h,03dh,020h,032h,034h,020h,064h,06fh,074h,073h,00dh,009h,050h,055h,053h	; 9ee0  N = 24 dots..PUS
	defb 048h,020h,020h,020h,020h,048h,04ch,00dh,009h,000h,002h,014h,001h,020h,013h,001h	; 9ef0  H    HL...... ..

; ----------------------------------------------------------------------
; DATOS monstruos: Ochenta y cinco: columna, fila y cual; el 20 es el dragon
;   0x9f00..0x9fff  (255 bytes)
DATA_monstruos:
	defb 001h,00eh,00ah,001h,020h,013h,001h,02ah,003h,003h,018h,013h,004h,000h,002h,004h	; 9f00  .... ..*........
	defb 007h,00bh,005h,00bh,008h,005h,02bh,011h,006h,01bh,001h,008h,019h,013h,009h,010h	; 9f10  ......+.........
	defb 00ah,009h,025h,002h,00ah,001h,008h,00bh,00bh,00fh,00bh,013h,002h,00ch,022h,00eh	; 9f20  ..%...........".
	defb 00ch,02bh,013h,00dh,009h,006h,00fh,005h,008h,010h,01ah,00eh,011h,00ch,004h,011h	; 9f30  .+..............
	defb 021h,012h,011h,029h,003h,012h,000h,001h,014h,003h,00ah,014h,01fh,006h,014h,022h	; 9f40  !..)..........."
	defb 004h,014h,028h,011h,015h,010h,001h,015h,01ch,010h,017h,00ah,001h,018h,001h,009h	; 9f50  ..(.............
	defb 019h,01bh,00bh,01ah,007h,002h,01ah,012h,00eh,01ah,02eh,00ch,01ch,02ch,004h,01dh	; 9f60  .............,..
	defb 020h,00eh,01eh,02ah,007h,01fh,00ah,010h,01fh,010h,008h,01fh,017h,004h,01fh,025h	; 9f70   ..*...........%
	defb 00ah,022h,01ch,00dh,023h,025h,009h,024h,024h,00dh,024h,02bh,005h,024h,02fh,00ch	; 9f80  ."..#%.$$.$+.$/.
	defb 025h,004h,001h,025h,013h,009h,026h,00dh,00fh,028h,01dh,003h,029h,017h,006h,029h	; 9f90  %..%..&..(..)..)
	defb 026h,003h,029h,02ah,014h,029h,02ch,012h,029h,02ch,012h,02bh,013h,008h,02bh,01eh	; 9fa0  &.)*.),.),.+..+.
	defb 012h,02bh,022h,013h,02dh,007h,005h,02dh,010h,007h,02dh,01ah,00fh,02dh,02ch,002h	; 9fb0  .+".-..-..-..-,.
	defb 001h,02dh,00dh,004h,020h,00bh,004h,026h,010h,007h,014h,003h,00ch,00fh,011h,00dh	; 9fc0  .-.. ..&........
	defb 029h,00ch,012h,008h,00fh,012h,02ch,005h,017h,02ah,00ch,018h,013h,011h,020h,008h	; 9fd0  ).....,..*.... .
	defb 00bh,022h,012h,006h,025h,01ah,009h,027h,01ah,00fh,028h,024h,00ch,029h,019h,00bh	; 9fe0  ."..%..'..($.)..
	defb 02ah,00fh,010h,02bh,00ch,005h,02dh,001h,007h,02dh,01ch,00dh,014h,014h,001h	; 9ff0  *..+..-..-.....

; ----------------------------------------------------------------------
; DATOS otro_byte_suelto: No lo lee nadie
;   0x9fff..0xa000  (1 bytes)
DATA_otro_byte_suelto:
	defb 04eh	; 9fff

; ======================================================================
; CODIGO 0xa000..0xa215  (533 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CORRER EL MAPA =====
; ----------------------------------------------------------------------
USR_un_paso:		; corre la habitacion una casilla; al acabarse, pasa a la de al lado
	ld a,(0e9a0h)		;a000   ; hacia donde va: 1 arriba, 2 derecha, 3 abajo; lo demas, izquierda
	cp 001h		;a003   ; arriba
	jp z,paso_arriba		;a005
	cp 002h		;a008   ; a la derecha
	jp z,paso_a_la_derecha		;a00a
	cp 003h		;a00d   ; abajo
	jp z,paso_abajo		;a00f
	ld a,(0e9a1h)		;a012   ; cuantas casillas ha corrido la habitacion a lo ancho
	dec a			;a015   ; a la izquierda
	cp 0ffh		;a016   ; se sale: la habitacion de al lado
	jp z,habitacion_de_la_izquierda		;a018
	ld (0e9a1h),a		;a01b   ; cuantas casillas ha corrido la habitacion a lo ancho
	jp USR5_ensena_la_habitacion		;a01e   ; las 16 por 16 casillas que se ven
paso_arriba:
	ld a,(0e9a2h)		;a021   ; y a lo alto
	dec a			;a024
	cp 0ffh		;a025
	jp z,habitacion_de_arriba		;a027
	ld (0e9a2h),a		;a02a   ; y a lo alto
	jp USR5_ensena_la_habitacion		;a02d   ; las 16 por 16 casillas que se ven
paso_a_la_derecha:
	ld a,(0e9a3h)		;a030   ; la columna de la habitacion
	cp 02fh		;a033   ; la ultima columna
	ret z			;a035
	ld a,(0e9a1h)		;a036   ; cuantas casillas ha corrido la habitacion a lo ancho
	inc a			;a039
	cp 010h		;a03a   ; dieciseis casillas
	jp z,habitacion_de_la_derecha		;a03c
	ld (0e9a1h),a		;a03f   ; cuantas casillas ha corrido la habitacion a lo ancho
	jp USR5_ensena_la_habitacion		;a042   ; las 16 por 16 casillas que se ven
paso_abajo:
	ld a,(0e9a4h)		;a045   ; la fila de la habitacion
	cp 02fh		;a048   ; la ultima fila
	ret z			;a04a
	ld a,(0e9a2h)		;a04b   ; y a lo alto
	inc a			;a04e
	cp 010h		;a04f   ; dieciseis casillas
	jp z,habitacion_de_abajo		;a051
	ld (0e9a2h),a		;a054   ; y a lo alto
	jp USR5_ensena_la_habitacion		;a057   ; las 16 por 16 casillas que se ven
habitacion_de_arriba:
	ld a,(0e9a4h)		;a05a   ; la fila de la habitacion
	dec a			;a05d
	cp 0ffh		;a05e   ; no hay mas mapa
	ret z			;a060
	ld (0e9a4h),a		;a061   ; la fila de la habitacion
	ld a,00fh		;a064   ; entra por abajo
	ld (0e9a2h),a		;a066   ; y a lo alto
	call USR4_monta_nueve_habitaciones		;a069   ; la del guerrero y las ocho de alrededor
	jp USR5_ensena_la_habitacion		;a06c   ; las 16 por 16 casillas que se ven
habitacion_de_la_derecha:
	ld a,(0e9a3h)		;a06f   ; la columna de la habitacion
	inc a			;a072
	ld (0e9a3h),a		;a073   ; la columna de la habitacion
	ld a,000h		;a076   ; a cero
	ld (0e9a1h),a		;a078   ; cuantas casillas ha corrido la habitacion a lo ancho
	call USR4_monta_nueve_habitaciones		;a07b   ; la del guerrero y las ocho de alrededor
	jp USR5_ensena_la_habitacion		;a07e   ; las 16 por 16 casillas que se ven
habitacion_de_abajo:
	ld a,(0e9a4h)		;a081   ; la fila de la habitacion
	inc a			;a084
	ld (0e9a4h),a		;a085   ; la fila de la habitacion
	ld a,000h		;a088   ; a cero
	ld (0e9a2h),a		;a08a   ; y a lo alto
	call USR4_monta_nueve_habitaciones		;a08d   ; la del guerrero y las ocho de alrededor
	jp USR5_ensena_la_habitacion		;a090   ; las 16 por 16 casillas que se ven
habitacion_de_la_izquierda:
	ld a,(0e9a3h)		;a093   ; la columna de la habitacion
	dec a			;a096
	cp 0ffh		;a097
	ret z			;a099
	ld (0e9a3h),a		;a09a   ; la columna de la habitacion
	ld a,00fh		;a09d   ; entra por la derecha
	ld (0e9a1h),a		;a09f   ; cuantas casillas ha corrido la habitacion a lo ancho
	call USR4_monta_nueve_habitaciones		;a0a2   ; la del guerrero y las ocho de alrededor
USR5_ensena_la_habitacion:		; las 16 por 16 casillas que se ven
	ld hl,0e310h		;a0a5   ; la del centro
	ld a,(0e9a1h)		;a0a8   ; cuantas casillas ha corrido la habitacion a lo ancho
	ld c,a			;a0ab
	ld b,000h		;a0ac
	add hl,bc			;a0ae
	ld a,(0e9a2h)		;a0af   ; y a lo alto
	ld b,a			;a0b2   ; por cuarenta y ocho
	add a,a			;a0b3   ; por 2
	add a,b			;a0b4
	ld c,a			;a0b5
	ld b,000h		;a0b6
	sla c		;a0b8   ; por 2
	rl b		;a0ba
	sla c		;a0bc   ; por 2
	rl b		;a0be
	sla c		;a0c0   ; por 2
	rl b		;a0c2
	sla c		;a0c4   ; por 2
	rl b		;a0c6
	add hl,bc			;a0c8
	ld a,010h		;a0c9   ; dieciseis renglones
	ld de,01800h		;a0cb
un_renglon:
	ld bc,00010h		;a0ce   ; dieciseis casillas
	push af			;a0d1
	push hl			;a0d2
	push de			;a0d3
	call 0005ch		;a0d4   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;a0d7
	ld hl,00020h		;a0d8   ; renglon siguiente de la pantalla
	add hl,de			;a0db
	ex de,hl			;a0dc
	pop hl			;a0dd
	ld bc,00030h		;a0de   ; y del mapa
	add hl,bc			;a0e1
	pop af			;a0e2
	dec a			;a0e3
	jp nz,un_renglon		;a0e4
	ret			;a0e7
USR4_monta_nueve_habitaciones:		; la del guerrero y las ocho de alrededor
	ld a,018h		;a0e8   ; veinticuatro pares de renglones
	ld hl,0e000h		;a0ea   ; nueve habitaciones ya montadas: 48 por 48 casillas
USR4_monta_nueve_habitaciones_p1:
	push af			;a0ed
	ld a,018h		;a0ee
suelo_renglon_par:
	ld (hl),0d2h		;a0f0   ; el suelo, de dos en dos
	inc hl			;a0f2
	ld (hl),0d3h		;a0f3
	inc hl			;a0f5
	dec a			;a0f6
	jp nz,suelo_renglon_par		;a0f7
	ld a,018h		;a0fa
suelo_renglon_impar:
	ld (hl),0d4h		;a0fc
	inc hl			;a0fe
	ld (hl),0d5h		;a0ff
	inc hl			;a101
	dec a			;a102
	jp nz,suelo_renglon_impar		;a103
	pop af			;a106
	dec a			;a107
	jp nz,USR4_monta_nueve_habitaciones_p1		;a108
	call USR2_que_monstruo_hay		;a10b   ; y que monstruo hay
	ld hl,0b000h		;a10e   ; su habitacion, en el mapa
	ld a,(0e9a3h)		;a111   ; la columna de la habitacion
	ld c,a			;a114
	ld b,000h		;a115
	add hl,bc			;a117
	ld a,(0e9a4h)		;a118   ; la fila de la habitacion
	ld b,a			;a11b   ; por cuarenta y ocho
	add a,a			;a11c   ; por 2
	add a,b			;a11d
	ld c,a			;a11e
	ld b,000h		;a11f
	sla c		;a121   ; por 2
	rl b		;a123
	sla c		;a125   ; por 2
	rl b		;a127
	sla c		;a129   ; por 2
	rl b		;a12b
	sla c		;a12d   ; por 2
	rl b		;a12f
	add hl,bc			;a131
	push hl			;a132
	pop ix		;a133
	ld hl,0e000h		;a135   ; nueve habitaciones ya montadas: 48 por 48 casillas
	ld de,00000h		;a138
	call busca_un_cofre		;a13b   ; si hay uno en esa habitacion y sigue cerrado, lo pone
	ld a,(ix+000h)		;a13e   ; cada una, un byte
	call pinta_los_muros		;a141   ; la mitad baja dice que lados; la alta, de que es el muro
	ld hl,0e010h		;a144   ; nueve habitaciones ya montadas: 48 por 48 casillas
	ld de,00100h		;a147
	call busca_un_cofre		;a14a   ; si hay uno en esa habitacion y sigue cerrado, lo pone
	ld a,(ix+001h)		;a14d
	call pinta_los_muros		;a150   ; la mitad baja dice que lados; la alta, de que es el muro
	ld hl,0e020h		;a153   ; nueve habitaciones ya montadas: 48 por 48 casillas
	ld de,00200h		;a156
	call busca_un_cofre		;a159   ; si hay uno en esa habitacion y sigue cerrado, lo pone
	ld a,(ix+002h)		;a15c
	call pinta_los_muros		;a15f   ; la mitad baja dice que lados; la alta, de que es el muro
	ld hl,0e300h		;a162   ; nueve habitaciones ya montadas: 48 por 48 casillas
	ld de,00001h		;a165
	ld e,001h		;a168
	call busca_un_cofre		;a16a   ; si hay uno en esa habitacion y sigue cerrado, lo pone
	ld a,(ix+030h)		;a16d
	call pinta_los_muros		;a170   ; la mitad baja dice que lados; la alta, de que es el muro
	ld hl,0e310h		;a173   ; nueve habitaciones ya montadas: 48 por 48 casillas
	ld de,00101h		;a176
	call busca_un_cofre		;a179   ; si hay uno en esa habitacion y sigue cerrado, lo pone
	ld a,(ix+031h)		;a17c
	call pinta_los_muros		;a17f   ; la mitad baja dice que lados; la alta, de que es el muro
	ld hl,0e320h		;a182   ; nueve habitaciones ya montadas: 48 por 48 casillas
	ld de,00201h		;a185
	call busca_un_cofre		;a188   ; si hay uno en esa habitacion y sigue cerrado, lo pone
	ld a,(ix+032h)		;a18b
	call pinta_los_muros		;a18e   ; la mitad baja dice que lados; la alta, de que es el muro
	ld hl,0e600h		;a191   ; nueve habitaciones ya montadas: 48 por 48 casillas
	ld de,00002h		;a194
	call busca_un_cofre		;a197   ; si hay uno en esa habitacion y sigue cerrado, lo pone
	ld a,(ix+060h)		;a19a
	call pinta_los_muros		;a19d   ; la mitad baja dice que lados; la alta, de que es el muro
	ld hl,0e610h		;a1a0   ; nueve habitaciones ya montadas: 48 por 48 casillas
	ld de,00102h		;a1a3
	call busca_un_cofre		;a1a6   ; si hay uno en esa habitacion y sigue cerrado, lo pone
	ld a,(ix+061h)		;a1a9
	call pinta_los_muros		;a1ac   ; la mitad baja dice que lados; la alta, de que es el muro
	ld hl,0e620h		;a1af   ; nueve habitaciones ya montadas: 48 por 48 casillas
	ld de,00202h		;a1b2
	call busca_un_cofre		;a1b5   ; si hay uno en esa habitacion y sigue cerrado, lo pone
	ld a,(ix+062h)		;a1b8
	call pinta_los_muros		;a1bb   ; la mitad baja dice que lados; la alta, de que es el muro
	ret			;a1be
busca_un_cofre:		; si hay uno en esa habitacion y sigue cerrado, lo pone
	ld (0e9b0h),hl		;a1bf   ; donde se monta la habitacion
	ld hl,09d00h		;a1c2   ; cofres
	ld a,(0e9a3h)		;a1c5   ; la columna de la habitacion
	sub 001h		;a1c8
	ld (0e9aah),a		;a1ca   ; la columna que se busca
	ld a,(0e9a4h)		;a1cd   ; la fila de la habitacion
	sub 001h		;a1d0
	ld (0e9abh),a		;a1d2   ; la fila que se busca
	ld a,(0e9a7h)		;a1d5   ; cuantos cofres hay
	ld b,a			;a1d8
	ld iy,0e900h		;a1d9   ; los cofres que quedan: 1, sigue ahi
mira_un_cofre:
	ld a,(iy+000h)		;a1dd
	cp 001h		;a1e0   ; sigue cerrado
	jr nz,cofre_siguiente		;a1e2
	ld a,(0e9aah)		;a1e4   ; la columna que se busca
	add a,d			;a1e7
	cp (hl)			;a1e8
	jr nz,cofre_siguiente		;a1e9
	inc hl			;a1eb
	ld a,(0e9abh)		;a1ec   ; la fila que se busca
	add a,e			;a1ef
	cp (hl)			;a1f0
	jr nz,cofre_siguiente_p1		;a1f1
	inc hl			;a1f3
	ld a,(hl)			;a1f4   ; que hay dentro
	ld (0e9a6h),a		;a1f5   ; que hay en el cofre
	ld (0e9aeh),iy		;a1f8   ; donde esta apuntado ese cofre
	ld hl,(0e9b0h)		;a1fc   ; donde se monta la habitacion
	ld de,00187h		;a1ff   ; octavo renglon, septima casilla: el centro
	add hl,de			;a202
	ld a,0b0h		;a203   ; el cofre
	ld (hl),a			;a205
	ld hl,(0e9b0h)		;a206   ; donde se monta la habitacion
	ret			;a209
cofre_siguiente:
	inc hl			;a20a
cofre_siguiente_p1:
	inc hl			;a20b
	inc hl			;a20c
	inc iy		;a20d
	djnz mira_un_cofre		;a20f
	ld hl,(0e9b0h)		;a211   ; donde se monta la habitacion
	ret			;a214

; ----------------------------------------------------------------------
; DATOS muros: Dieciseis maneras de cerrar una habitacion: un bit por esquina
;   y por lado
;   0xa215..0xa225  (16 bytes)
DATA_muros:
	defb 0e7h,0bdh,0f7h,0efh,0bfh,0fdh,0b7h,0f5h,0afh,0edh,0adh,0b5h,0e5h,0a7h,0a5h,0ffh	; a215  ................

; ======================================================================
; CODIGO 0xa225..0xa2e7  (194 bytes)
; ======================================================================


pinta_los_muros:		; la mitad baja dice que lados; la alta, de que es el muro
	push hl			;a225
	ld b,a			;a226
	and 00fh		;a227
	ld hl,0a215h		;a229
	ld e,a			;a22c
	ld d,000h		;a22d
	add hl,de			;a22f
	ld c,(hl)			;a230
	ld a,b			;a231
	and 0f0h		;a232
	or a			;a234
	rra			;a235   ; la cifra alta, abajo
	rra			;a236
	rra			;a237
	rra			;a238
	ld b,0a0h		;a239   ; la primera clase de muro
	add a,b			;a23b
	ld (0e9a5h),a		;a23c   ; de que casilla es el muro
	ld a,c			;a23f
	pop hl			;a240
	cp 0ffh		;a241   ; maciza
	jp z,habitacion_maciza		;a243   ; dieciseis renglones de muro
	add a,a			;a246   ; por 2
	push hl			;a247
	call c,esquina_de_arriba_a_la_izquierda		;a248
	add a,a			;a24b   ; por 2
	pop hl			;a24c
	push hl			;a24d
	call c,lado_izquierdo		;a24e
	add a,a			;a251   ; por 2
	pop hl			;a252
	push hl			;a253
	call c,esquina_de_abajo_a_la_izquierda		;a254
	add a,a			;a257   ; por 2
	pop hl			;a258
	push hl			;a259
	call c,lado_de_arriba		;a25a
	add a,a			;a25d   ; por 2
	pop hl			;a25e
	push hl			;a25f
	call c,lado_de_abajo		;a260
	add a,a			;a263   ; por 2
	pop hl			;a264
	push hl			;a265
	call c,esquina_de_arriba_a_la_derecha		;a266
	add a,a			;a269   ; por 2
	pop hl			;a26a
	push hl			;a26b
	call c,lado_derecho		;a26c
	add a,a			;a26f   ; por 2
	pop hl			;a270
	call c,esquina_de_abajo_a_la_derecha		;a271
	ret			;a274
esquina_de_arriba_a_la_izquierda:
	ld c,003h		;a275
	ld b,003h		;a277
	call pinta_un_bloque		;a279   ; C casillas de ancho y B de alto
	ret			;a27c
lado_izquierdo:
	ld c,003h		;a27d
	ld b,00ah		;a27f
	ld de,00090h		;a281
	add hl,de			;a284
	call pinta_un_bloque		;a285   ; C casillas de ancho y B de alto
	ret			;a288
esquina_de_abajo_a_la_izquierda:
	ld c,003h		;a289
	ld b,003h		;a28b
	ld de,00270h		;a28d
	add hl,de			;a290
	call pinta_un_bloque		;a291   ; C casillas de ancho y B de alto
	ret			;a294
lado_de_arriba:
	ld c,00ah		;a295
	ld b,003h		;a297
	ld de,00003h		;a299
	add hl,de			;a29c
	call pinta_un_bloque		;a29d   ; C casillas de ancho y B de alto
	ret			;a2a0
lado_de_abajo:
	ld c,00ah		;a2a1
	ld b,003h		;a2a3
	ld de,00273h		;a2a5
	add hl,de			;a2a8
	call pinta_un_bloque		;a2a9   ; C casillas de ancho y B de alto
	ret			;a2ac
esquina_de_arriba_a_la_derecha:
	ld c,003h		;a2ad
	ld b,003h		;a2af
	ld de,0000dh		;a2b1
	add hl,de			;a2b4
	call pinta_un_bloque		;a2b5   ; C casillas de ancho y B de alto
	ret			;a2b8
lado_derecho:
	ld c,003h		;a2b9
	ld b,00ah		;a2bb
	ld de,0009dh		;a2bd
	add hl,de			;a2c0
	call pinta_un_bloque		;a2c1   ; C casillas de ancho y B de alto
	ret			;a2c4
esquina_de_abajo_a_la_derecha:
	ld c,003h		;a2c5
	ld b,003h		;a2c7   ; 3 veces
	ld de,0027dh		;a2c9
	add hl,de			;a2cc
	call pinta_un_bloque		;a2cd   ; C casillas de ancho y B de alto
	ret			;a2d0
pinta_un_bloque:		; C casillas de ancho y B de alto
	push af			;a2d1
renglon_de_bloque:
	ld a,(0e9a5h)		;a2d2   ; de que casilla es el muro
	push bc			;a2d5
	ld b,c			;a2d6
renglon_de_bloque_p1:
	ld (hl),a			;a2d7
	inc hl			;a2d8
	djnz renglon_de_bloque_p1		;a2d9
	ld a,030h		;a2db   ; el ancho del mapa montado, menos lo escrito
	sub c			;a2dd
	ld e,a			;a2de   ; y a la primera casilla del bloque
	ld d,000h		;a2df
	add hl,de			;a2e1
	pop bc			;a2e2
	djnz renglon_de_bloque		;a2e3
	pop af			;a2e5
	ret			;a2e6

; ----------------------------------------------------------------------
; DATOS trozo_de_fuente_3: No lo lee nadie
;   0xa2e7..0xa300  (25 bytes)
DATA_trozo_de_fuente_3:
	defb 020h,020h,020h,020h,043h,041h,04ch,04ch,020h,051h,055h,045h,053h,055h,042h,00dh	; a2e7      CALL QUESUB.
	defb 020h,020h,020h,020h,020h,020h,020h,04ch,044h	; a2f7         LD

; ======================================================================
; CODIGO 0xa300..0xa3da  (218 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS DIBUJOS =====
; ----------------------------------------------------------------------
USR_los_caracteres:		; pone SCREEN 2 a mano, engorda las letras y carga los muros y el rotulo
	ld hl,01800h		;a300
	ld bc,00300h		;a303
	ld a,000h		;a306
	call 00056h		;a308   ; BIOS FILVRM - Fills VRAM with value
	call 0007eh		;a30b   ; BIOS SETGRP - Switches VDP to SCREEN 2 mode | el chip, en SCREEN 2
	ld de,00000h		;a30e
	ld hl,(00004h)		;a311   ; las letras de la BIOS
	ld c,008h		;a314   ; ocho veces 256: los 256 caracteres
	ld b,000h		;a316   ; 0 veces
engorda_las_letras_1:
	ld a,(hl)			;a318
	srl a		;a319   ; cada punto, y el de al lado: letra gorda
	or (hl)			;a31b
	ex de,hl			;a31c
	call 0004dh		;a31d   ; BIOS WRTVRM - Writes data in VRAM
	ex de,hl			;a320
	inc de			;a321
	inc hl			;a322
	djnz engorda_las_letras_1		;a323
	dec c			;a325
	jp nz,engorda_las_letras_1		;a326
	ld de,00800h		;a329
	ld hl,(00004h)		;a32c   ; las letras de la BIOS
	ld c,008h		;a32f
	ld b,000h		;a331   ; 0 veces
engorda_las_letras_2:
	ld a,(hl)			;a333
	srl a		;a334   ; otra vez, en el segundo tercio
	or (hl)			;a336
	ex de,hl			;a337
	call 0004dh		;a338   ; BIOS WRTVRM - Writes data in VRAM
	ex de,hl			;a33b
	inc de			;a33c
	inc hl			;a33d
	djnz engorda_las_letras_2		;a33e
	dec c			;a340
	jp nz,engorda_las_letras_2		;a341
	ld de,01000h		;a344
	ld hl,(00004h)		;a347   ; las letras de la BIOS
	ld c,008h		;a34a
	ld b,000h		;a34c   ; 0 veces
engorda_las_letras_3:
	ld a,(hl)			;a34e
	srl a		;a34f   ; y en el tercero
	or (hl)			;a351
	ex de,hl			;a352
	call 0004dh		;a353   ; BIOS WRTVRM - Writes data in VRAM
	ex de,hl			;a356
	inc de			;a357
	inc hl			;a358
	djnz engorda_las_letras_3		;a359
	dec c			;a35b
	jp nz,engorda_las_letras_3		;a35c
	ld hl,02000h		;a35f
	ld bc,00800h		;a362
	ld a,0f1h		;a365   ; blanco sobre negro
	call 00056h		;a367   ; BIOS FILVRM - Fills VRAM with value
	ld hl,02800h		;a36a
	ld bc,00800h		;a36d
	ld a,0f1h		;a370
	call 00056h		;a372   ; BIOS FILVRM - Fills VRAM with value
	ld hl,03000h		;a375
	ld bc,00800h		;a378
	ld a,0f3h		;a37b   ; blanco sobre verde
	call 00056h		;a37d   ; BIOS FILVRM - Fills VRAM with value
	ld hl,0a400h		;a380
	ld de,00500h		;a383   ; desde el caracter A0h
	ld bc,001f0h		;a386
	call 0005ch		;a389   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0a400h		;a38c
	ld de,00d00h		;a38f
	ld bc,001f0h		;a392
	call 0005ch		;a395   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0a600h		;a398
	ld de,02500h		;a39b
	ld bc,001f0h		;a39e
	call 0005ch		;a3a1   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0a600h		;a3a4
	ld de,02d00h		;a3a7
	ld bc,001f0h		;a3aa
	call 0005ch		;a3ad   ; BIOS LDIRVM - Block transfers to VRAM from memory
USR1_quita_el_cofre:		; cambia el cofre por suelo, en lo que esta montado
	ld a,0b0h		;a3b0
	ld hl,0e000h		;a3b2   ; nueve habitaciones ya montadas: 48 por 48 casillas
	ld bc,00900h		;a3b5
	cpir		;a3b8   ; mira si esta en la lista
	ret nz			;a3ba
	dec hl			;a3bb
	ld a,0d3h		;a3bc
	ld (hl),a			;a3be
	ret			;a3bf
habitacion_maciza:		; dieciseis renglones de muro
	push af			;a3c0
	ld c,000h		;a3c1
renglon_macizo:
	inc c			;a3c3
	ld a,(0e9a5h)		;a3c4   ; de que casilla es el muro
	ld b,010h		;a3c7   ; 16 veces
direccion_equivocada:		; la linea 100 la pone en USR1, y antes de usarla la cambia por la buena
	ld (hl),a			;a3c9   ; muro en las dieciseis
	inc hl			;a3ca
	djnz direccion_equivocada		;a3cb
	ld e,020h		;a3cd   ; y las otras dos habitaciones de ese renglon
	ld d,000h		;a3cf
	add hl,de			;a3d1
	ld a,c			;a3d2
	cp 010h		;a3d3
	jp nz,renglon_macizo		;a3d5
	pop af			;a3d8
	ret			;a3d9

; ----------------------------------------------------------------------
; DATOS trozo_de_fuente_4: No lo lee nadie
;   0xa3da..0xa400  (38 bytes)
DATA_trozo_de_fuente_4:
	defb 031h,048h,029h,00dh,020h,020h,020h,020h,020h,020h,020h,043h,041h,04ch,04ch,020h	; a3da  1H).       CALL 
	defb 053h,045h,054h,050h,054h,04eh,00dh,020h,020h,020h,020h,020h,020h,020h,04ch,044h	; a3ea  SETPTN.       LD
	defb 020h,048h,04ch,02ch,030h,045h	; a3fa

; ----------------------------------------------------------------------
; DATOS caracteres: Del A0h al DDh: dieciseis clases de muro, el cofre, el
;   rotulo Warrior y el suelo
;   0xa400..0xa5f0  (496 bytes)
DATA_caracteres:
	defb 0c3h,0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,018h,0c3h,0dbh,0dbh,0dbh,0dbh,0dbh,0dbh,018h	; a400  ................
	defb 000h,0feh,0feh,0feh,000h,0f7h,0f7h,0f7h,07fh,07fh,07fh,000h,0efh,0efh,0efh,000h	; a410  ................
	defb 099h,099h,066h,066h,099h,099h,066h,066h,099h,099h,066h,066h,099h,099h,066h,066h	; a420  ..ff..ff..ff..ff
	defb 018h,024h,042h,099h,099h,042h,024h,018h,018h,024h,042h,099h,099h,042h,024h,018h	; a430  .$B..B$..$B..B$.
	defb 089h,04ah,024h,01dh,0b6h,074h,052h,092h,089h,04ah,02ch,01dh,0b6h,074h,052h,092h	; a440  .J$..tR..J,..tR.
	defb 007h,077h,077h,077h,077h,077h,077h,070h,007h,077h,077h,077h,077h,077h,077h,070h	; a450  .wwwwwwp.wwwwwwp
	defb 007h,007h,077h,077h,077h,077h,070h,070h,000h,077h,077h,077h,077h,077h,077h,000h	; a460  ..wwwwpp.wwwwww.
	defb 000h,0c4h,068h,06bh,03eh,07ch,018h,018h,000h,03ch,07eh,05ah,076h,03ch,024h,03ch	; a470  ..hk>|...<~Zv<$<
	defb 03ch,07eh,066h,066h,00ch,018h,000h,018h,03ah,0fch,0feh,0feh,0ffh,0ffh,0ffh,07fh	; a480  <~ff....:.......
	defb 01eh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0feh,000h,000h,01ch,03eh,03eh,03eh,01ch,000h	; a490  .?.........>>>..
	defb 07fh,07fh,03fh,03fh,03fh,01fh,01fh,01fh,081h,081h,081h,081h,099h,0bdh,0ffh,0ffh	; a4a0  ..???...........
	defb 0feh,0feh,0fch,0fch,0fch,0f8h,0f8h,0f8h,007h,01fh,03fh,07fh,07fh,0ffh,0feh,0fch	; a4b0  ..........?.....
	defb 0eeh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh,03eh,03fh,07fh,07fh,03fh,03fh,03fh,03fh,03eh	; a4c0  ......~>?..????>
	defb 0c0h,0f0h,0f8h,0fch,0fch,0feh,0feh,03eh,01ch,03eh,03eh,03eh,03eh,03eh,03eh,03eh	; a4d0  .......>.>>>>>>>
	defb 007h,01fh,03fh,03fh,07fh,07fh,07eh,07ch,0e0h,0f8h,0fch,0fch,0feh,0feh,07fh,03fh	; a4e0  ..??..~|.......?
	defb 01fh,00fh,00fh,00fh,00fh,007h,007h,003h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0c3h	; a4f0  ................
	defb 0f8h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0c0h,0fch,0feh,0ffh,07fh,07fh,03fh,01fh,007h	; a500  .............?..
	defb 03eh,07eh,0feh,0ffh,0ffh,0ffh,0efh,0c7h,01fh,01fh,01fh,03fh,0feh,0feh,0fch,0f0h	; a510  >~.........?....
	defb 03eh,03eh,03fh,01fh,01fh,00fh,007h,003h,03eh,07fh,0ffh,0ffh,0ffh,0f7h,0e3h,0c1h	; a520  >>?.....>.......
	defb 07ch,07eh,0ffh,0ffh,0ffh,0ffh,0dfh,087h,03fh,07fh,0ffh,0feh,0feh,0fdh,0fbh,0e1h	; a530  |~......?.......
	defb 008h,09ch,0fch,0fch,0fch,0f8h,0f0h,0c0h,0cdh,0afh,0f2h,0e9h,0cdh,0afh,0f2h,0ebh	; a540  ................
	defb 0cdh,0ceh,0f2h,067h,0cdh,0ceh,0f2h,06fh,0c9h,0cdh,09fh,000h,0d9h,067h,0dbh,0c2h	; a550  ...g...o.....g..
	defb 0a9h,0a2h,020h,0fah,07ch,0d3h,0c1h,079h,0aah,04fh,0d3h,0c3h,07ch,0d9h,0c9h,0d9h	; a560  .. .|..y.O..|...
	defb 0dbh,0c2h,0a8h,0a3h,028h,0fah,0dbh,0c0h,008h,078h,0abh,047h,01fh,0d3h,0c3h,008h	; a570  ....(....x.G....
	defb 0d9h,0c9h,000h,000h,000h,000h,000h,000h,0a1h,0a1h,0a1h,0a5h,0a4h,0a5h,0a4h,0a5h	; a580  ................
	defb 000h,07fh,07fh,07fh,07fh,07fh,07fh,07fh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a590  ................
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5a0  ................
	defb 000h,0e6h,0f8h,06fh,029h,029h,0fdh,07eh,00ah,0cbh,03fh,0cbh,03fh,0cbh,03fh,0b5h	; a5b0  ...o)).~..?.?.?.
	defb 06fh,0c9h,0cdh,042h,0a4h,0cdh,0c4h,0a4h,0cdh,0d8h,0a8h,0cdh,06dh,0a4h,0cdh,0c8h	; a5c0  o..B........m...
	defb 0a3h,0cdh,0f0h,0a5h,0c9h,0ddh,0e5h,0fdh,0e5h,0ddh,0e1h,0fdh,0e1h,0c9h,0fdh,021h	; a5d0  ...............!
	defb 010h,0e0h,0ddh,021h,040h,0e0h,0c9h,0fdh,021h,040h,0e0h,0ddh,021h,010h,0e0h,0c9h	; a5e0  ...!@...!@..!...

; ----------------------------------------------------------------------
; DATOS resto_de_otra_rutina_1: Codigo de otro programa. No lo lee nadie
;   0xa5f0..0xa600  (16 bytes)
DATA_resto_de_otra_rutina_1:
	defb 0cdh,0deh,0a5h,0fdh,07eh,004h,0feh,000h,028h,02ah,0fdh,06eh,007h,0fdh,066h,006h	; a5f0  ....~...(*.n..f.

; ----------------------------------------------------------------------
; DATOS colores: De esos mismos caracteres
;   0xa600..0xa7f0  (496 bytes)
DATA_colores:
	defb 034h,034h,034h,034h,034h,034h,034h,034h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h	; a600  44444444........
	defb 0a6h,0a6h,0a6h,0a6h,006h,0a6h,0a6h,0a6h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah	; a610  ........jjjjjjjj
	defb 02bh,02bh,02bh,02bh,02bh,02bh,02bh,02bh,07bh,07bh,07bh,07bh,07bh,07bh,07bh,07bh	; a620  ++++++++{{{{{{{{
	defb 07dh,07dh,07dh,07dh,07dh,07dh,07dh,07dh,079h,079h,079h,079h,079h,079h,079h,079h	; a630  }}}}}}}}yyyyyyyy
	defb 07ah,07ah,07ah,07ah,07ah,07ah,07ah,07ah,0ach,0ach,0ach,0ach,0ach,0ach,0ach,0ach	; a640  zzzzzzzz........
	defb 065h,065h,065h,065h,065h,065h,065h,065h,097h,097h,097h,097h,097h,097h,097h,097h	; a650  eeeeeeee........
	defb 047h,047h,047h,047h,047h,047h,047h,047h,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh	; a660  GGGGGGGG^^^^^^^^
	defb 003h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,0c3h,001h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; a670  ................
	defb 06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,091h,091h,091h,091h,091h,091h,091h,091h	; a680  jjjjjjjj........
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a690  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a6a0  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a6b0  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a6c0  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a6d0  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a6e0  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a6f0  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a700  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a710  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a720  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a730  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a740  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a750  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a760  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a770  ................
	defb 091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; a780  ................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; a790  ................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; a7a0  ................
	defb 0e6h,0f8h,0b8h,0f5h,0fdh,07eh,020h,0a7h,020h,015h,0f1h,038h,009h,0fdh,036h,000h	; a7b0  .....~ . ..8..6.
	defb 007h,0fdh,036h,014h,007h,0c9h,0fdh,036h,000h,003h,0fdh,036h,014h,003h,0c9h,0f1h	; a7c0  ..6....6...6....
	defb 030h,009h,0fdh,036h,000h,007h,0fdh,036h,014h,007h,0c9h,0fdh,036h,000h,003h,0fdh	; a7d0  0..6...6....6...
	defb 036h,014h,003h,0c9h,0fdh,07eh,000h,03ch,0feh,007h,038h,002h,03eh,000h,03ch,0fdh	; a7e0  6....~.<..8.>.<.

; ----------------------------------------------------------------------
; DATOS resto_de_otra_rutina_2: Codigo de otro programa. No lo lee nadie
;   0xa7f0..0xa800  (16 bytes)
DATA_resto_de_otra_rutina_2:
	defb 077h,000h,0fdh,077h,014h,0fdh,07eh,01ah,03ch,0e6h,001h,0fdh,077h,01ah,0c9h,0e5h	; a7f0  w..w..~.<...w...

; ----------------------------------------------------------------------
; DATOS sprites: Cincuenta y seis: el guerrero, diecinueve monstruos y el
;   dragon
;   0xa800..0xaf00  (1792 bytes)
DATA_sprites:
	defb 021h,061h,063h,061h,060h,063h,027h,02dh,039h,031h,023h,007h,00eh,00ch,00ch,01ch	; a800  !aca`c'-91#.....
	defb 0c0h,0c0h,0e0h,0e0h,0c0h,0f0h,0f8h,0ech,0e4h,0ech,0ech,060h,070h,038h,018h,038h	; a810  ...........`p8.8
	defb 001h,000h,000h,000h,000h,001h,001h,02ch,009h,001h,021h,000h,000h,00ch,00ch,000h	; a820  .......,..!.....
	defb 0c0h,040h,060h,060h,000h,020h,040h,08ch,044h,0e0h,0e0h,000h,000h,038h,018h,000h	; a830  .@``. @.D....8..
	defb 001h,001h,00bh,019h,018h,019h,019h,01bh,00bh,00eh,00dh,005h,002h,002h,002h,005h	; a840  ................
	defb 0c0h,0c0h,0e0h,0e0h,0c0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0c0h,0c0h,0c0h,0c0h,0c0h	; a850  ................
	defb 001h,000h,000h,000h,000h,000h,001h,002h,00ah,002h,000h,004h,000h,002h,002h,000h	; a860  ................
	defb 0c0h,040h,060h,060h,000h,0c0h,000h,0a0h,060h,080h,080h,0c0h,000h,0c0h,0c0h,000h	; a870  .@``....`.......
	defb 003h,003h,007h,007h,001h,007h,00fh,00fh,01bh,01bh,01bh,00bh,003h,003h,001h,003h	; a880  ................
	defb 0c2h,0c3h,0e3h,0e3h,083h,0e3h,0f2h,0dah,0ceh,0c6h,0e0h,060h,068h,038h,0b8h,090h	; a890  ...........`h8..
	defb 003h,003h,007h,007h,000h,002h,001h,001h,01ah,01bh,003h,000h,000h,003h,001h,000h	; a8a0  ................
	defb 0c0h,0c0h,0e0h,0e0h,000h,040h,092h,098h,042h,0c0h,0c0h,000h,000h,030h,0b0h,000h	; a8b0  .....@..B....0..
	defb 003h,003h,007h,007h,001h,007h,01fh,03fh,073h,063h,003h,006h,016h,01ch,01dh,009h	; a8c0  .......?sc......
	defb 0c0h,0c0h,0e0h,0e4h,086h,0c6h,0e6h,0f6h,0f6h,0dch,0cch,0c4h,0c0h,0c0h,080h,0e0h	; a8d0  ................
	defb 003h,003h,007h,007h,000h,002h,011h,039h,012h,003h,003h,000h,004h,00ch,005h,000h	; a8e0  .......9........
	defb 0c0h,0c0h,0e0h,0e0h,000h,040h,080h,080h,040h,01ch,0c8h,0c4h,000h,0c0h,080h,000h	; a8f0  .....@..@.......
	defb 003h,003h,007h,047h,0c1h,0c3h,0cfh,0cfh,0dbh,07bh,073h,043h,003h,003h,001h,003h	; a900  ...G.....{sC....
	defb 0c0h,0c0h,0e0h,0e0h,080h,0f0h,0f8h,0dch,0c4h,0c0h,0e0h,060h,068h,038h,0b8h,090h	; a910  ...........`h8..
	defb 003h,002h,004h,004h,000h,002h,002h,001h,01ah,00bh,003h,040h,000h,003h,001h,000h	; a920  ...........@....
	defb 0c0h,040h,020h,020h,000h,040h,058h,090h,040h,0c0h,0c0h,000h,000h,010h,0b0h,000h	; a930  .@  .@X.@.......
	defb 043h,0c3h,0c7h,0c7h,0c1h,0c7h,05fh,07fh,073h,063h,047h,006h,016h,01dh,00dh,009h	; a940  C....._.scG.....
	defb 0c0h,0c0h,0e0h,0e0h,080h,0c0h,0e0h,0f0h,0f8h,0d8h,0c8h,0c0h,0c0h,0c0h,080h,0c0h	; a950  ................
	defb 003h,002h,004h,004h,000h,002h,042h,031h,012h,003h,043h,000h,004h,00dh,005h,000h	; a960  ......B1..C.....
	defb 0c0h,040h,020h,020h,000h,040h,040h,090h,058h,0c0h,0c0h,000h,000h,0c0h,080h,000h	; a970  .@  .@@.X.......
	defb 003h,003h,007h,007h,003h,00fh,01fh,037h,027h,037h,037h,006h,00eh,01ch,018h,01ch	; a980  .......7'77.....
	defb 084h,086h,0c6h,086h,006h,0c6h,0e6h,0b4h,09ch,08ch,0c0h,0e0h,070h,030h,030h,038h	; a990  ............p008
	defb 003h,002h,006h,006h,000h,004h,002h,031h,022h,007h,007h,000h,000h,01ch,018h,000h	; a9a0  .......1".......
	defb 080h,000h,000h,000h,000h,080h,080h,034h,090h,080h,084h,000h,000h,030h,030h,000h	; a9b0  .......4.....00.
	defb 003h,003h,007h,007h,003h,007h,007h,007h,007h,007h,007h,003h,003h,003h,003h,003h	; a9c0  ................
	defb 080h,080h,0d0h,098h,018h,098h,098h,0d8h,0d0h,070h,0b0h,0a0h,040h,040h,040h,0a0h	; a9d0  .........p..@@@.
	defb 003h,002h,006h,006h,000h,003h,000h,005h,006h,001h,001h,003h,000h,003h,003h,000h	; a9e0  ................
	defb 080h,000h,000h,000h,000h,000h,080h,040h,050h,040h,000h,020h,000h,040h,040h,000h	; a9f0  .......@P@. .@@.
	defb 000h,000h,002h,023h,01ah,03dh,07eh,07dh,07dh,07dh,049h,002h,001h,000h,000h,000h	; aa00  ...#.=~}}}I.....
	defb 000h,000h,020h,0e2h,0ach,0deh,03fh,0dfh,0dfh,0dfh,0c9h,0a0h,040h,000h,000h,000h	; aa10  .. ...?.....@...
	defb 000h,000h,002h,003h,002h,00dh,00eh,01dh,03dh,03dh,039h,012h,019h,008h,000h,000h	; aa20  ........==9.....
	defb 000h,000h,020h,0e0h,0a0h,0d8h,038h,0dch,0deh,0deh,0ceh,0a4h,04ch,008h,000h,000h	; aa30  .. ...8.....L...
	defb 000h,004h,008h,00ah,025h,013h,00bh,031h,057h,028h,02fh,028h,007h,004h,003h,000h	; aa40  ....%..1W(/(....
	defb 000h,020h,010h,050h,0a4h,0c8h,0d0h,08ch,0eah,014h,0f4h,014h,0e0h,020h,0c0h,000h	; aa50  . .P......... ..
	defb 000h,000h,030h,00ah,005h,033h,04bh,031h,057h,028h,04fh,008h,007h,004h,003h,000h	; aa60  ..0..3K1W(O.....
	defb 000h,000h,00ch,050h,0a0h,0cch,0d2h,08ch,0eah,014h,0f2h,010h,0e0h,020h,0c0h,000h	; aa70  ...P......... ..
	defb 070h,0d8h,0fch,01eh,03fh,06fh,007h,007h,00fh,00eh,00eh,00eh,00fh,007h,003h,000h	; aa80  p...?o..........
	defb 000h,000h,000h,000h,000h,000h,038h,07ch,06ch,06ch,0ech,0ech,0cdh,08fh,006h,000h	; aa90  ......8|ll......
	defb 070h,0d8h,0fch,00eh,0feh,00eh,01eh,03ch,078h,071h,071h,079h,03fh,01fh,00fh,000h	; aaa0  p......<xqqy?...
	defb 000h,000h,000h,000h,000h,000h,000h,060h,0f0h,0fah,0dbh,0d9h,0ddh,08fh,006h,000h	; aab0  .......`........
	defb 003h,00fh,00bh,015h,019h,01fh,01eh,06dh,0eeh,093h,03ch,076h,066h,026h,002h,000h	; aac0  .......m..<vf&..
	defb 0c0h,0f0h,0d0h,0a8h,098h,0f8h,078h,0b6h,077h,0c9h,03ch,06eh,066h,064h,040h,000h	; aad0  ......x.w.<nfd@.
	defb 003h,00fh,00bh,015h,019h,01eh,09dh,0edh,06eh,0d3h,07ch,036h,00eh,01ch,018h,00ch	; aae0  ........n.|6....
	defb 0c0h,0f0h,0d0h,0a8h,098h,078h,0b9h,0b7h,076h,0cbh,03eh,06ch,070h,038h,018h,030h	; aaf0  .....x..v.>lp8.0
	defb 004h,005h,007h,005h,007h,01ah,03dh,07eh,077h,03bh,01dh,00dh,013h,01eh,00ch,03eh	; ab00  ......=~w;.....>
	defb 020h,0a0h,0e0h,0a0h,0e0h,058h,0bch,07eh,0eeh,0dch,0b8h,0b0h,0c8h,078h,030h,07ch	; ab10   ....X.~.....x0|
	defb 034h,075h,067h,075h,077h,03ah,03dh,01eh,01fh,00fh,00fh,03fh,07fh,038h,030h,0f8h	; ab20  4uguw:=....?.80.
	defb 02ch,0aeh,0e6h,0aeh,0eeh,05ch,0bch,078h,0f8h,0f0h,0f0h,0fch,0feh,01ch,00ch,01fh	; ab30  ,....\.x........
	defb 010h,000h,001h,089h,002h,022h,026h,035h,01fh,01fh,01bh,009h,00dh,007h,001h,000h	; ab40  ....."&5........
	defb 000h,048h,062h,0a0h,0a8h,0a0h,0e4h,0e8h,0d8h,0f8h,0b0h,030h,070h,0e0h,080h,000h	; ab50  .Hb........0p...
	defb 010h,002h,008h,04dh,00dh,016h,036h,037h,03fh,01fh,01bh,009h,00dh,007h,001h,000h	; ab60  ...M..67?.......
	defb 004h,040h,0d0h,0b2h,0b0h,0a0h,0e8h,0e4h,0ech,0f8h,0b0h,030h,070h,0e0h,080h,000h	; ab70  .@.........0p...
	defb 003h,00fh,01fh,013h,035h,036h,038h,03fh,03fh,03eh,03dh,03fh,01bh,01bh,00dh,005h	; ab80  ....568??>=?....
	defb 0e0h,0f8h,0fch,0e4h,0d6h,0b6h,08eh,0feh,0feh,03eh,0deh,0feh,06ch,06ch,058h,050h	; ab90  .........>..llXP
	defb 003h,00fh,01fh,013h,035h,036h,038h,03fh,03dh,038h,038h,03fh,03bh,073h,063h,046h	; aba0  ....568?=88?;scF
	defb 0e0h,0f8h,0fch,0e4h,0d6h,0b6h,08eh,0feh,05eh,00eh,08eh,0feh,0eeh,067h,063h,031h	; abb0  ........^....gc1
	defb 000h,000h,003h,002h,000h,000h,000h,000h,000h,045h,0eeh,055h,03bh,05fh,080h,041h	; abc0  .........E.U;_.A
	defb 070h,0fch,0dch,046h,086h,006h,00ch,01ch,038h,0f0h,0f0h,0e8h,0cch,024h,0b0h,010h	; abd0  p..F....8....$..
	defb 000h,000h,001h,00fh,013h,002h,004h,000h,000h,045h,0eeh,055h,03bh,01fh,060h,080h	; abe0  .........E.U;.`.
	defb 000h,000h,0e0h,0f8h,03ch,00ch,00ch,01ch,038h,0f0h,0f0h,0ech,0d6h,018h,0c8h,020h	; abf0  ....<...8...... 
	defb 001h,007h,00dh,008h,00ah,00dh,00fh,007h,016h,01ah,00dh,007h,003h,003h,003h,007h	; ac00  ................
	defb 0c0h,0f0h,0d8h,088h,0a8h,0d8h,078h,0f0h,0b4h,0ach,0d8h,0f0h,0e0h,074h,0bch,098h	; ac10  ......x......t..
	defb 001h,007h,00dh,00ah,008h,00dh,00fh,007h,00dh,004h,001h,00fh,00bh,017h,01eh,00ch	; ac20  ................
	defb 0c0h,0f0h,0d8h,0a8h,088h,0d8h,078h,0f0h,0d8h,090h,0c0h,0f8h,0ech,064h,0e0h,0f0h	; ac30  ......x......d..
	defb 080h,0c0h,0e0h,0f0h,072h,079h,07ah,03bh,015h,00eh,00dh,00bh,005h,00eh,004h,002h	; ac40  ....ryz;........
	defb 001h,003h,007h,00fh,04eh,09eh,05eh,0dch,0a8h,070h,0b0h,0d0h,0a0h,070h,010h,020h	; ac50  ....N.^..p...p. 
	defb 018h,030h,070h,0f0h,0f2h,079h,07ah,03bh,015h,00ah,01bh,013h,005h,00eh,01ch,008h	; ac60  .0p..yz;........
	defb 018h,00ch,00eh,00fh,04fh,09eh,05eh,0dch,0a8h,050h,0d8h,0c8h,0a0h,070h,01ch,008h	; ac70  ....O.^..P...p..
	defb 000h,03eh,021h,02dh,015h,009h,007h,02dh,02bh,069h,048h,009h,02dh,076h,033h,070h	; ac80  .>!-...-+iH.-v3p
	defb 000h,03eh,042h,05ah,054h,048h,0f0h,05ah,06ah,04bh,009h,048h,0dah,0b7h,0e6h,007h	; ac90  .>BZTH.ZjK.H....
	defb 000h,03eh,021h,02dh,015h,009h,046h,071h,027h,02dh,008h,00dh,026h,033h,018h,03ch	; aca0  .>!-..Fq'-..&3.<
	defb 000h,03eh,042h,05ah,054h,048h,031h,0c7h,072h,05ah,008h,058h,0b2h,0e6h,00ch,01eh	; acb0  .>BZTH1.rZ.X....
	defb 000h,009h,027h,01ch,0b3h,067h,0cfh,08fh,08fh,0cfh,067h,0b3h,01ch,027h,009h,000h	; acc0  ..'..g....g..'..
	defb 000h,010h,0e4h,038h,0cdh,026h,013h,091h,0f1h,093h,0e6h,0cdh,038h,0e4h,010h,000h	; acd0  ...8.&......8...
	defb 000h,000h,007h,01ch,030h,060h,0c0h,080h,0a0h,0d0h,06ch,0b3h,01ch,027h,009h,000h	; ace0  ....0`....l..'..
	defb 000h,000h,0e0h,038h,00ch,006h,003h,001h,005h,00bh,036h,0cdh,038h,0e4h,010h,000h	; acf0  ...8......6.8...
	defb 031h,073h,057h,050h,091h,090h,093h,017h,01dh,011h,011h,011h,011h,011h,010h,003h	; ad00  1sWP............
	defb 0f8h,070h,0e0h,0e0h,0e0h,0f0h,0f8h,0fch,0ech,0f4h,0f0h,0f8h,0f0h,0ech,088h,090h	; ad10  .p..............
	defb 001h,01bh,03bh,028h,029h,048h,049h,04bh,00fh,00dh,009h,009h,009h,009h,008h,009h	; ad20  ..;()HIK........
	defb 0f8h,070h,0e0h,0e0h,0e0h,0f8h,0fch,0ech,0f4h,0f0h,0f0h,0f0h,0f8h,0fch,090h,070h	; ad30  .p.............p
	defb 001h,003h,003h,007h,03fh,07fh,079h,038h,01ch,01fh,01fh,01fh,03fh,03fh,01eh,000h	; ad40  ....?.y8....??..
	defb 0c0h,0e0h,0e0h,0f0h,0fch,0feh,0ceh,08eh,09ch,0f8h,0f8h,0fch,0fch,07ch,038h,000h	; ad50  .............|8.
	defb 01ch,03eh,03fh,01fh,01fh,01fh,079h,0f8h,0fch,0ffh,07fh,01fh,00fh,00fh,00fh,007h	; ad60  .>?...y.........
	defb 070h,0f8h,0f8h,0f0h,0feh,0ffh,0cfh,08eh,09ch,0fch,0feh,0ffh,0ffh,09fh,08eh,000h	; ad70  p...............
	defb 066h,099h,034h,03ch,07bh,057h,007h,009h,012h,004h,001h,002h,002h,002h,002h,004h	; ad80  f.4<{W..........
	defb 000h,000h,000h,000h,000h,080h,0b0h,07ch,07ch,07eh,07eh,03eh,05eh,044h,040h,020h	; ad90  .......||~~>^D@ 
	defb 0e7h,018h,034h,03ch,07bh,057h,007h,009h,009h,00ah,002h,000h,000h,000h,000h,000h	; ada0  ..4<{W..........
	defb 000h,000h,000h,000h,000h,080h,0b0h,07ch,07ch,07eh,0beh,09eh,0a4h,050h,028h,044h	; adb0  .......||~...P(D
	defb 000h,000h,000h,000h,000h,001h,003h,005h,003h,004h,00bh,013h,003h,004h,002h,006h	; adc0  ................
	defb 000h,000h,000h,000h,000h,000h,080h,040h,080h,040h,0a0h,0a0h,080h,040h,040h,060h	; add0  .......@.@...@@`
	defb 000h,000h,000h,000h,000h,001h,003h,005h,003h,004h,00bh,00bh,003h,004h,004h,00ch	; ade0  ................
	defb 000h,000h,000h,000h,000h,000h,080h,040h,080h,040h,0a0h,090h,080h,040h,080h,0c0h	; adf0  .......@.@...@..
	defb 008h,014h,002h,00ch,013h,011h,00fh,007h,032h,079h,06eh,067h,017h,007h,00bh,01ch	; ae00  ........2yng....
	defb 010h,028h,040h,030h,0c8h,088h,0f0h,0e0h,04ch,09eh,076h,0e4h,0e8h,0e0h,0d0h,038h	; ae10  .(@0....L.v....8
	defb 004h,00ah,002h,00ch,013h,011h,00fh,036h,072h,0d9h,08eh,087h,007h,037h,01bh,008h	; ae20  .......6r....7..
	defb 020h,050h,040h,030h,0c8h,088h,0f0h,06ch,04eh,09bh,071h,0e1h,0e0h,0ech,0d8h,010h	; ae30   P@0...lN.q.....
	defb 00eh,007h,003h,006h,004h,006h,035h,074h,07ah,045h,066h,027h,00bh,00dh,006h,00eh	; ae40  ......5tzEf'....
	defb 038h,070h,0e0h,030h,090h,030h,0d6h,017h,02fh,0d1h,033h,0f2h,0e8h,0d8h,010h,018h	; ae50  8p.0.0../.3.....
	defb 00eh,007h,003h,006h,034h,076h,077h,045h,06ah,025h,006h,007h,00bh,00dh,004h,00ch	; ae60  ....4vwEj%......
	defb 038h,070h,0e0h,030h,096h,037h,0f7h,0d1h,02bh,0d2h,030h,0f0h,0e8h,0d8h,030h,038h	; ae70  8p.0.7..+.0...08
	defb 003h,007h,005h,007h,004h,003h,01ch,03fh,076h,055h,006h,007h,00fh,00eh,00eh,01eh	; ae80  .......?vU......
	defb 0c0h,0c0h,060h,0e0h,0c0h,080h,020h,070h,0f0h,0c0h,0a0h,020h,0e0h,0f0h,070h,030h	; ae90  ..`... p... ..p0
	defb 003h,007h,005h,007h,004h,003h,00ch,01fh,03fh,076h,055h,006h,007h,006h,007h,00eh	; aea0  ........?vU.....
	defb 0c0h,0c0h,060h,0e0h,0c0h,080h,020h,0f0h,070h,0e0h,0c0h,0a0h,060h,0e0h,070h,0f0h	; aeb0  ..`... .p...`.p.
	defb 040h,06dh,03fh,03dh,059h,07fh,07eh,0feh,095h,00ch,038h,000h,06ch,0bbh,047h,01fh	; aec0  @m?=Y.~...8.l.G.
	defb 080h,080h,06ch,06eh,02eh,04fh,0e3h,0fbh,0f9h,0fdh,07ch,07ch,0f8h,0f8h,0fch,0ech	; aed0  ..ln.O....||....
	defb 03fh,07eh,07ch,0f8h,0f8h,078h,07ch,03eh,01fh,01fh,017h,039h,030h,018h,00ch,018h	; aee0  ?~|..x|>...90...
	defb 098h,030h,050h,000h,01ch,036h,023h,013h,087h,0ffh,0feh,0feh,0d8h,060h,070h,0d0h	; aef0  .0P..6#......`p.

; ----------------------------------------------------------------------
; DATOS trozo_de_fuente_5: Parte de la rutina A2C5h, en texto. Tambien se
;   copia a la pantalla, detras de los sprites
;   0xaf00..0xb000  (256 bytes)
DATA_trozo_de_fuente_5:
	defb 020h,020h,020h,020h,020h,020h,04ch,044h,020h,044h,045h,02ch,030h,039h,044h,048h	; af00        LD DE,09DH
	defb 00dh,020h,020h,020h,020h,020h,020h,020h,041h,044h,044h,020h,048h,04ch,02ch,044h	; af10  .       ADD HL,D
	defb 045h,00dh,020h,020h,020h,020h,020h,020h,020h,043h,041h,04ch,04ch,020h,057h,052h	; af20  E.       CALL WR
	defb 054h,050h,054h,04eh,00dh,020h,020h,020h,020h,020h,020h,020h,052h,045h,054h,00dh	; af30  TPTN.       RET.
	defb 050h,038h,03ah,020h,020h,020h,020h,04ch,044h,020h,043h,02ch,030h,033h,048h,00dh	; af40  P8:    LD C,03H.
	defb 020h,020h,020h,020h,020h,020h,020h,04ch,044h,020h,042h,02ch,030h,033h,048h,00dh	; af50         LD B,03H.
	defb 020h,020h,020h,020h,020h,020h,020h,04ch,044h,020h,044h,045h,02ch,030h,032h,037h	; af60         LD DE,027
	defb 044h,048h,00dh,020h,020h,020h,020h,020h,020h,020h,041h,044h,044h,020h,048h,04ch	; af70  DH.       ADD HL
	defb 02ch,044h,045h,00dh,020h,020h,020h,020h,020h,020h,020h,043h,041h,04ch,04ch,020h	; af80  ,DE.       CALL 
	defb 057h,052h,054h,050h,054h,04eh,00dh,020h,020h,020h,020h,020h,020h,020h,052h,045h	; af90  WRTPTN.       RE
	defb 054h,00dh,03bh,00dh,03bh,057h,052h,049h,054h,045h,020h,050h,041h,054h,054h,045h	; afa0  T.;.;WRITE PATTE
	defb 052h,04eh,020h,052h,04fh,055h,054h,049h,04eh,045h,020h,020h,020h,03bh,052h,045h	; afb0  RN ROUTINE   ;RE
	defb 047h,020h,042h,043h,02ch,044h,045h,02ch,048h,04ch,02ch,041h,00dh,03bh,00dh,057h	; afc0  G BC,DE,HL,A.;.W
	defb 052h,054h,050h,054h,04eh,03ah,050h,055h,053h,048h,020h,041h,046h,00dh,04ch,041h	; afd0  RTPTN:PUSH AF.LA
	defb 032h,03ah,020h,020h,020h,04ch,044h,020h,041h,02ch,028h,04dh,041h,05ah,045h,043h	; afe0  2:   LD A,(MAZEC
	defb 048h,029h,00dh,020h,020h,020h,020h,020h,020h,020h,050h,055h,053h,048h,020h,042h	; aff0  H).       PUSH B

; ----------------------------------------------------------------------
; DATOS mapa: Cuarenta y nueve filas de 48 habitaciones: de que es el muro y
;   que lados cierra
;   0xb000..0xb930  (2352 bytes)
DATA_mapa:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b000  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b010  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b020  ................
	defb 0ffh,007h,011h,001h,011h,001h,011h,001h,011h,001h,011h,001h,011h,001h,011h,001h	; b030  ................
	defb 011h,001h,011h,001h,011h,001h,021h,031h,021h,031h,021h,031h,021h,031h,021h,031h	; b040  ......!1!1!1!1!1
	defb 021h,051h,041h,051h,041h,051h,041h,051h,041h,051h,041h,051h,041h,051h,041h,051h	; b050  !QAQAQAQAQAQAQAQ
	defb 046h,010h,007h,011h,001h,011h,006h,027h,031h,021h,031h,021h,031h,021h,031h,021h	; b060  F......'1!1!1!1!
	defb 031h,021h,031h,026h,035h,02bh,034h,047h,051h,04bh,051h,04bh,051h,04bh,051h,04bh	; b070  1!1&5+4GQKQKQKQK
	defb 051h,041h,051h,041h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e6h	; b080  QAQA............
	defb 060h,000h,010h,007h,011h,006h,010h,03ch,021h,031h,021h,031h,021h,036h,027h,031h	; b090  `......<!1!1!6'1
	defb 02bh,031h,024h,030h,02fh,030h,02fh,050h,04fh,050h,04fh,050h,04fh,050h,04fh,050h	; b0a0  +1$0/0/POPOPOPOP
	defb 045h,056h,047h,051h,041h,051h,046h,0e5h,0ebh,0e1h,0ebh,0e1h,0ebh,0e4h,0e7h,0e8h	; b0b0  EVGQAQF.........
	defb 070h,010h,000h,019h,006h,010h,000h,020h,03fh,02fh,03fh,02fh,03fh,020h,030h,02fh	; b0c0  p...... ?/?/? 0/
	defb 030h,027h,031h,02eh,031h,02eh,034h,04ch,05bh,04eh,056h,040h,05fh,049h,051h,04eh	; b0d0  0'1.1.4L[NV@_IQN
	defb 051h,04dh,05ch,041h,056h,04fh,050h,0efh,0e0h,0efh,0e0h,0efh,0e0h,0efh,0e0h,0efh	; b0e0  QM\AVOP.........
	defb 060h,000h,010h,007h,018h,000h,010h,030h,022h,03fh,027h,031h,021h,038h,020h,03fh	; b0f0  `......0"?'1!8 ?
	defb 020h,020h,03fh,023h,03fh,020h,03fh,050h,040h,050h,040h,05ch,041h,051h,046h,05ch	; b100    ?#? ?P@P@\AQF\
	defb 041h,058h,040h,05fh,040h,0e5h,0eeh,0e1h,0eeh,0e1h,0eeh,0e1h,0eeh,0e1h,0eeh,0e4h	; b110  AX@_@...........
	defb 070h,010h,000h,019h,006h,010h,000h,020h,030h,02fh,030h,027h,036h,027h,03ah,021h	; b120  p...... 0/0'6':!
	defb 03ah,02ah,031h,021h,031h,02ah,031h,04dh,050h,040h,050h,040h,05fh,04fh,050h,04ch	; b130  :*1!1*1MP@P@_OPL
	defb 051h,04bh,05ah,046h,059h,046h,0e3h,0efh,0e0h,0efh,0e0h,0efh,0e0h,0efh,0e0h,0efh	; b140  QKZFYF..........
	defb 060h,000h,010h,007h,018h,000h,010h,030h,020h,03fh,020h,030h,020h,030h,027h,031h	; b150  `......0 ? 0 0'1
	defb 021h,031h,021h,036h,047h,051h,046h,050h,040h,059h,048h,059h,041h,051h,048h,053h	; b160  !1!6GQFP@YHYAQHS
	defb 04fh,050h,04fh,059h,046h,059h,046h,0e5h,0eeh,0e1h,0eeh,0e1h,0eeh,0e1h,0eeh,0e4h	; b170  OPOYFYF.........
	defb 070h,010h,000h,019h,006h,010h,000h,020h,039h,02bh,038h,020h,030h,020h,039h,021h	; b180  p...... 9+8 0 9!
	defb 031h,021h,036h,020h,053h,022h,030h,023h,030h,025h,03bh,021h,031h,024h,057h,041h	; b190  1!6 S"0#0%;!1$WA
	defb 051h,04eh,051h,044h,059h,046h,059h,046h,0e3h,0efh,0e0h,0efh,0e0h,0efh,0e0h,0efh	; b1a0  QNQDYFYF........
	defb 060h,000h,010h,007h,018h,000h,010h,030h,02fh,030h,012h,030h,020h,030h,022h,035h	; b1b0  `......0/0.0 0"5
	defb 021h,031h,028h,03ch,021h,03dh,020h,03fh,020h,03fh,020h,03fh,022h,055h,04ah,051h	; b1c0  !1(<!= ? ? ?"UJQ
	defb 046h,050h,047h,056h,047h,058h,042h,059h,046h,0e5h,0eeh,0e1h,0eeh,0e1h,0eeh,0e4h	; b1d0  FPGVGXBYF.......
	defb 070h,010h,000h,019h,006h,010h,000h,020h,03fh,020h,000h,020h,030h,020h,030h,027h	; b1e0  p...... ? . 0 0'
	defb 031h,02bh,031h,02ah,036h,020h,039h,021h,03eh,021h,03eh,021h,03eh,021h,031h,021h	; b1f0  1+1*6 9!>!>!>!1!
	defb 038h,043h,050h,040h,050h,047h,05ah,044h,059h,046h,0e3h,0efh,0e0h,0efh,0e0h,0efh	; b200  8CP@PGZDYF......
	defb 060h,000h,019h,006h,010h,000h,010h,039h,021h,038h,010h,030h,020h,030h,020h,030h	; b210  `......9!8.0 0 0
	defb 02fh,030h,027h,031h,028h,03ch,024h,03fh,020h,03fh,020h,03fh,023h,057h,041h,051h	; b220  /0'1(<$? ? ?#WAQ
	defb 04bh,051h,048h,059h,048h,05ch,041h,051h,046h,059h,046h,0e5h,0eeh,0e1h,0eeh,0e4h	; b230  KQHYH\AQFYF.....
	defb 070h,019h,001h,018h,000h,010h,00ch,011h,001h,011h,00dh,020h,030h,020h,030h,020h	; b240  p.......... 0 0 
	defb 037h,028h,039h,021h,031h,02dh,037h,021h,03eh,021h,03eh,021h,036h,049h,051h,046h	; b250  7(9!1-7!>!>!6IQF
	defb 050h,047h,051h,04bh,051h,04ah,056h,04fh,050h,04fh,059h,046h,0e0h,0efh,0e0h,0efh	; b260  PGQKQJVOPOYF....
	defb 060h,0a2h,017h,001h,018h,000h,010h,067h,071h,066h,010h,030h,020h,030h,020h,030h	; b270  `......gqf.0 0 0
	defb 020h,037h,02bh,031h,026h,030h,020h,03fh,020h,03fh,020h,03fh,029h,031h,021h,05dh	; b280   7+1&0 ? ? ?)1!]
	defb 040h,059h,044h,050h,04fh,05fh,040h,05fh,040h,05fh,04fh,050h,0e9h,0e1h,0eeh,0e4h	; b290  @YDPO_@_@_OP....
	defb 070h,0b0h,009h,011h,006h,010h,000h,070h,06fh,070h,000h,020h,030h,020h,030h,020h	; b2a0  p......pop. 0 0 
	defb 033h,020h,030h,02fh,030h,020h,030h,025h,03eh,024h,039h,021h,031h,026h,057h,048h	; b2b0  3 0/0 0%>$9!1&WH
	defb 059h,041h,051h,04eh,051h,046h,059h,041h,05eh,041h,051h,04ah,051h,046h,0e0h,0efh	; b2c0  YAQNQFYA^AQJQF..
	defb 060h,0a0h,012h,00fh,010h,000h,010h,060h,077h,068h,010h,030h,023h,030h,020h,030h	; b2d0  `......`wh.0#0 0
	defb 027h,038h,020h,03fh,029h,038h,020h,072h,020h,077h,061h,071h,066h,080h,049h,051h	; b2e0  '8 ?)8 r waqf.IQ
	defb 041h,056h,04fh,053h,045h,05eh,041h,056h,040h,057h,04bh,051h,044h,050h,0ech,0e4h	; b2f0  AVOSE^AV@WKQDP..
	defb 070h,0b0h,009h,011h,008h,010h,000h,070h,060h,07fh,003h,029h,031h,028h,030h,029h	; b300  p......p`..)1(0)
	defb 038h,027h,03ah,02bh,031h,021h,03dh,060h,033h,060h,077h,066h,070h,099h,081h,091h	; b310  8':+1!=`3`wfp...
	defb 086h,049h,051h,046h,05fh,040h,055h,04dh,059h,048h,050h,047h,051h,04dh,0e0h,0efh	; b320  .IQF_@UMYHPGQM..
	defb 060h,0a0h,017h,001h,016h,000h,010h,060h,079h,061h,076h,067h,071h,066h,029h,031h	; b330  `......`yavgqf)1
	defb 021h,038h,072h,033h,077h,064h,020h,07ch,066h,070h,060h,070h,060h,087h,091h,086h	; b340  !8r3wd |fp`p`...
	defb 09ch,081h,096h,059h,046h,059h,046h,053h,042h,05fh,040h,050h,04fh,050h,0e9h,0e4h	; b350  ...YFYFSB_@POP..
	defb 070h,0b0h,000h,01fh,000h,010h,000h,070h,062h,07fh,060h,070h,06fh,079h,061h,071h	; b360  p......pb.`poyaq
	defb 061h,071h,06eh,071h,06dh,07fh,033h,060h,070h,069h,078h,060h,070h,090h,082h,090h	; b370  aqnqm.3`pix`p...
	defb 080h,09fh,089h,096h,059h,046h,059h,041h,05ah,041h,05dh,049h,056h,049h,051h,046h	; b380  ....YFYAZA]IVIQF
	defb 080h,0a0h,010h,00fh,010h,000h,010h,060h,079h,061h,078h,060h,07fh,067h,071h,066h	; b390  .......`yax`.gqf
	defb 07fh,06fh,070h,06fh,070h,06fh,07fh,060h,070h,067h,076h,060h,070h,080h,090h,08ch	; b3a0  .opopo.`pgv`p...
	defb 09ah,081h,096h,089h,096h,059h,041h,056h,047h,056h,04ch,054h,040h,05fh,04fh,050h	; b3b0  .....YAVGVLT@_OP
	defb 090h,0b0h,000h,01fh,000h,010h,000h,079h,061h,071h,061h,07ah,061h,07ah,064h,079h	; b3c0  .......yaqazazdy
	defb 061h,071h,06ah,074h,069h,071h,061h,078h,069h,078h,060h,070h,060h,09ch,088h,090h	; b3d0  aqjtiqaxix`p`...
	defb 087h,096h,089h,096h,089h,091h,086h,040h,050h,040h,053h,047h,058h,097h,081h,09dh	; b3e0  .......@P@SGX...
	defb 080h,0a0h,019h,004h,010h,000h,019h,00bh,011h,001h,011h,001h,011h,00bh,011h,061h	; b3f0  ...............a
	defb 071h,061h,071h,06bh,071h,061h,071h,061h,071h,066h,070h,060h,070h,083h,097h,088h	; b400  qaqkqaqaqfp`p...
	defb 090h,080h,09fh,080h,097h,081h,09dh,059h,048h,059h,041h,058h,04fh,080h,09fh,080h	; b410  .......YHYAXO...
	defb 090h,0bch,0a1h,0b6h,000h,010h,00fh,010h,00fh,01fh,00fh,01fh,00fh,010h,065h,07bh	; b420  ..............e{
	defb 061h,071h,066h,070h,062h,07fh,062h,077h,061h,078h,069h,078h,060h,097h,088h,097h	; b430  aqfpb.bwaxix`...
	defb 088h,099h,081h,098h,080h,092h,080h,097h,081h,091h,081h,091h,086h,090h,08fh,090h	; b440  ................
	defb 080h,0a0h,0b7h,0a8h,010h,009h,011h,00eh,011h,001h,016h,007h,016h,000h,07fh,060h	; b450  ...............`
	defb 07fh,06fh,070h,060h,079h,06bh,078h,060h,07fh,067h,071h,061h,078h,080h,097h,08ah	; b460  .op`ykx`.gqax...
	defb 091h,081h,091h,086h,090h,080h,090h,080h,09fh,08fh,09fh,08fh,090h,080h,097h,088h	; b470  ................
	defb 090h,0b0h,0a0h,01fh,000h,01fh,00fh,010h,00fh,012h,000h,010h,000h,010h,065h,07dh	; b480  ..............e}
	defb 065h,071h,068h,070h,06fh,07ch,061h,078h,06fh,070h,087h,091h,081h,098h,080h,097h	; b490  eqhpo|axop......
	defb 081h,091h,086h,090h,080h,090h,080h,09ch,081h,091h,081h,091h,088h,090h,080h,09fh	; b4a0  ................
	defb 080h,0a0h,0b0h,005h,01eh,001h,014h,00ch,011h,00dh,019h,008h,019h,008h,07fh,060h	; b4b0  ...............`
	defb 077h,061h,071h,06eh,071h,06dh,072h,067h,071h,06dh,099h,081h,091h,081h,098h,080h	; b4c0  waqnqmrgqm......
	defb 097h,081h,098h,080h,090h,089h,09dh,080h,097h,081h,091h,081h,091h,088h,090h,08fh	; b4d0  ................
	defb 090h,0b0h,0a0h,01fh,000h,017h,006h,019h,006h,01ch,001h,011h,061h,071h,061h,07dh	; b4e0  ............aqa}
	defb 069h,071h,066h,070h,067h,078h,060h,070h,06fh,07ch,061h,071h,061h,071h,066h,090h	; b4f0  iqfpgx`po|aqaqf.
	defb 089h,091h,081h,098h,089h,096h,080h,090h,089h,091h,086h,097h,086h,09fh,080h,09fh	; b500  ................
	defb 080h,0a0h,0b0h,007h,018h,000h,019h,001h,018h,000h,012h,00fh,012h,00fh,01fh,060h	; b510  ...............`
	defb 077h,061h,078h,060h,070h,06fh,070h,060h,07fh,060h,0c2h,067h,076h,067h,078h,080h	; b520  wax`pop`.`.gvgx.
	defb 097h,081h,091h,081h,096h,080h,090h,080h,097h,086h,090h,080h,099h,081h,09ah,086h	; b530  ................
	defb 090h,0b0h,0a0h,010h,005h,01ah,001h,011h,006h,01ch,00eh,011h,00eh,011h,061h,07dh	; b540  ..............a}
	defb 069h,071h,066h,070h,069h,071h,068h,070h,067h,078h,0d0h,070h,060h,079h,066h,090h	; b550  iqfpiqhpgx.p`yf.
	defb 080h,097h,081h,094h,080h,090h,083h,090h,080h,099h,088h,099h,081h,091h,086h,090h	; b560  ................
	defb 080h,0a0h,0b0h,000h,017h,001h,011h,001h,018h,000h,019h,006h,010h,00fh,012h,0a0h	; b570  ................
	defb 077h,061h,078h,069h,071h,061h,071h,068h,070h,0c7h,0d8h,060h,070h,067h,078h,080h	; b580  waxiqaqhp..`pgx.
	defb 090h,089h,091h,081h,098h,08ch,091h,08dh,099h,081h,096h,087h,096h,08fh,090h,080h	; b590  ................
	defb 090h,0b0h,0a0h,010h,009h,011h,006h,015h,001h,018h,00fh,010h,009h,011h,008h,0b0h	; b5a0  ................
	defb 060h,072h,067h,071h,061h,071h,061h,071h,068h,0d9h,0c6h,070h,060h,079h,066h,090h	; b5b0  `rgqaqaqh..p`yf.
	defb 089h,091h,081h,091h,081h,098h,08fh,090h,087h,096h,080h,090h,080h,09fh,080h,090h	; b5c0  ................
	defb 080h,0a0h,0b0h,009h,016h,00fh,010h,007h,011h,001h,011h,008h,0b7h,0a1h,0b1h,0a8h	; b5d0  ................
	defb 070h,060h,070h,0c5h,0d1h,0cbh,0d1h,0c1h,0d6h,0cfh,0d0h,060h,079h,061h,078h,080h	; b5e0  p`p........`yax.
	defb 097h,081h,091h,081h,096h,08fh,09fh,080h,090h,089h,098h,080h,099h,081h,098h,080h	; b5f0  ................
	defb 090h,0b3h,0a0h,01fh,009h,011h,008h,013h,0a7h,0b1h,0abh,0b1h,0aah,0b1h,0a1h,0b6h	; b600  ................
	defb 060h,070h,060h,0d7h,0c1h,0deh,0c6h,0dfh,0c9h,0d1h,0cdh,079h,061h,071h,061h,098h	; b610  `p`........yaqa.
	defb 089h,096h,08fh,09fh,089h,091h,081h,098h,089h,091h,086h,099h,081h,091h,084h,090h	; b620  ................
	defb 080h,0a7h,0beh,0a6h,0b7h,0a1h,0b1h,0a6h,0b0h,0afh,0b0h,0a7h,0b1h,0a1h,0b6h,0a0h	; b630  ................
	defb 079h,068h,070h,0c0h,0dfh,0c0h,0d9h,0c1h,0d6h,0c5h,0deh,0c1h,0d1h,0c1h,0d1h,0c1h	; b640  yhp.............
	defb 0d6h,0c0h,0d7h,0c1h,0d6h,087h,091h,081h,091h,081h,098h,087h,096h,087h,091h,088h	; b650  ................
	defb 090h,0b0h,0a0h,0b0h,0a0h,0bfh,0a7h,0bdh,0ach,0b1h,0adh,0b0h,0afh,0bfh,0a0h,0b0h	; b660  ................
	defb 067h,071h,068h,0d0h,0c5h,0dah,0c1h,0d6h,0c9h,0d6h,0c0h,0d7h,0c1h,0d1h,0c1h,0d6h	; b670  gqh.............
	defb 0c0h,0d0h,0c0h,092h,0c3h,090h,085h,091h,081h,091h,081h,098h,080h,099h,081h,096h	; b680  ................
	defb 080h,0a3h,0b0h,0a3h,0b0h,0a7h,0b8h,0a0h,0b9h,0a6h,0b0h,0a9h,0b1h,0a1h,0bdh,0a0h	; b690  ................
	defb 079h,066h,0d7h,0c8h,0d7h,0c1h,0d6h,0c9h,0d6h,0c0h,0d3h,0c0h,0d7h,0c1h,0d6h,0c0h	; b6a0  yf..............
	defb 0d9h,0c8h,0d0h,089h,091h,08ah,091h,081h,091h,081h,091h,081h,09ah,081h,096h,080h	; b6b0  ................
	defb 090h,0b7h,0aeh,0b6h,0a0h,0b0h,0afh,0b9h,0a6h,0b0h,0a9h,0bbh,0a1h,0b6h,0a0h,0b0h	; b6c0  ................
	defb 067h,078h,0c0h,0d7h,0cah,0d1h,0cah,0d6h,0c9h,0deh,0c1h,0ddh,0c0h,0d2h,0c0h,0d9h	; b6d0  gx..............
	defb 0c1h,0d1h,0ceh,0d1h,0c1h,0d6h,087h,091h,081h,091h,081h,091h,081h,091h,088h,090h	; b6e0  ................
	defb 080h,0a0h,0b0h,0a0h,0b0h,0a9h,0b6h,0afh,0b0h,0a9h,0b4h,0a0h,0bfh,0a0h,0b0h,0a0h	; b6f0  ................
	defb 079h,066h,0d0h,0c0h,0dfh,0cfh,0dfh,0c0h,0d7h,0c8h,0dfh,0c0h,0d0h,0c0h,0dch,0c1h	; b700  yf..............
	defb 0d1h,0c6h,0d0h,0c7h,0d6h,0c3h,099h,081h,091h,081h,091h,081h,091h,081h,091h,088h	; b710  ................
	defb 090h,0b3h,0a0h,0b3h,0ach,0b4h,0a0h,0bfh,0ach,0b1h,0a1h,0bah,0a1h,0b8h,0a0h,0b9h	; b720  ................
	defb 0a6h,070h,0c0h,0dch,0c1h,0d1h,0c1h,0ddh,0c0h,0d7h,0c1h,0deh,0c8h,0d0h,0c0h,0d7h	; b730  .p..............
	defb 0c1h,0d8h,0c0h,0d0h,0cch,0d6h,0f7h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f6h	; b740  ................
	defb 080h,0a5h,0bah,0a1h,0bdh,0a7h,0b8h,0afh,0b0h,0a5h,0b1h,0a1h,0b1h,0a1h,0beh,0a6h	; b750  ................
	defb 0b0h,070h,0c0h,0d0h,0c7h,0d1h,0c6h,0d0h,0c0h,0d0h,0cfh,0d0h,0c5h,0ddh,0c0h,0d0h	; b760  .p..............
	defb 0c2h,0c5h,0d8h,0c0h,0d0h,0c0h,0f0h,0f7h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f6h,0f0h	; b770  ................
	defb 090h,0b7h,0a1h,0b6h,0a3h,0b0h,0a2h,0b7h,0a8h,0b7h,0a1h,0b1h,0a1h,0b6h,0a0h,0b0h	; b780  ................
	defb 0a0h,070h,0c0h,0d0h,0c0h,0d2h,0c0h,0d0h,0c0h,0d0h,0cfh,0d9h,0c1h,0ddh,0c0h,0d0h	; b790  .p..............
	defb 0cch,0d6h,0c7h,0ddh,0c0h,0d0h,0f0h,0f0h,0f7h,0f1h,0f1h,0f1h,0f1h,0f6h,0f0h,0f0h	; b7a0  ................
	defb 080h,0a0h,0bfh,0a9h,0b1h,0a8h,0b0h,0a0h,0bfh,0a0h,0bfh,0afh,0bfh,0a0h,0b0h,0a0h	; b7b0  ................
	defb 0b0h,060h,0d0h,0c0h,0d0h,0c0h,0d0h,0c0h,0d0h,0c9h,0d6h,0c7h,0d4h,0c0h,0d9h,0c8h	; b7c0  .`..............
	defb 0d0h,0c0h,0d0h,0c9h,0dah,0c8h,0f0h,0f0h,0f0h,0f7h,0f1h,0f1h,0f6h,0f0h,0f0h,0f0h	; b7d0  ................
	defb 090h,0b9h,0a6h,0bfh,0a7h,0b1h,0adh,0b9h,0a1h,0b8h,0afh,0b7h,0a1h,0bdh,0a0h,0b9h	; b7e0  ................
	defb 0a8h,073h,0c0h,0d0h,0c0h,0d0h,0c0h,0d0h,0c9h,0d6h,0c0h,0d9h,0c1h,0ddh,0c7h,0d6h	; b7f0  .s..............
	defb 0c0h,0d0h,0c9h,0dbh,0f1h,0f6h,0f0h,0f0h,0f0h,0f0h,0f5h,0f6h,0f0h,0f0h,0f0h,0f0h	; b800  ................
	defb 080h,0afh,0b0h,0afh,0b0h,0afh,0b0h,0a7h,0b6h,0a2h,0bfh,0a0h,0bfh,0a0h,0b3h,0a7h	; b810  ................
	defb 0b1h,0a6h,0d0h,0c0h,0d0h,0c9h,0d8h,0c9h,0d1h,0c8h,0d9h,0c6h,0dfh,0c0h,0d0h,0c0h	; b820  ................
	defb 0d0h,0c9h,0d6h,0c0h,0dfh,0f0h,0f0h,0f0h,0f0h,0f9h,0f1h,0f8h,0f0h,0f0h,0f0h,0f0h	; b830  ................
	defb 090h,0b7h,0aah,0bbh,0aah,0b1h,0adh,0b0h,0a0h,0b0h,0afh,0b9h,0a1h,0bah,0a1h,0bdh	; b840  ................
	defb 0afh,0b0h,0c0h,0d0h,0c9h,0d1h,0c6h,0d7h,0c1h,0d1h,0c6h,0d0h,0cfh,0d0h,0c0h,0d0h	; b850  ................
	defb 0c9h,0d6h,0c9h,0dah,0c6h,0f0h,0f0h,0f0h,0f9h,0f1h,0f1h,0f1h,0f8h,0f0h,0f0h,0f0h	; b860  ................
	defb 080h,0a0h,0bfh,0a0h,0b7h,0a6h,0bch,0a8h,0b9h,0a8h,0bfh,0a7h,0b6h,0a7h,0b6h,0a9h	; b870  ................
	defb 0b1h,0adh,0d3h,0c0h,0d7h,0c1h,0d8h,0c0h,0d7h,0c4h,0d9h,0c8h,0d7h,0c8h,0d0h,0c9h	; b880  ................
	defb 0d4h,0c9h,0d1h,0c6h,0d0h,0f0h,0f0h,0f9h,0f1h,0f1h,0f1h,0f1h,0f1h,0f8h,0f0h,0f0h	; b890  ................
	defb 090h,0b9h,0a1h,0b8h,0a0h,0b9h,0a8h,0b7h,0a6h,0b2h,0afh,0b0h,0a0h,0b0h,0a0h,0b7h	; b8a0  ................
	defb 0a1h,0bah,0a1h,0d8h,0c9h,0d1h,0c6h,0d0h,0c9h,0d1h,0c1h,0d1h,0c8h,0d5h,0cah,0d1h	; b8b0  ................
	defb 0c1h,0d1h,0c1h,0d8h,0c0h,0f0h,0f9h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f8h,0f0h	; b8c0  ................
	defb 080h,0a7h,0b1h,0a1h,0b8h,0a7h,0b6h,0a0h,0b0h,0ach,0b6h,0a0h,0b0h,0a0h,0b0h,0a9h	; b8d0  ................
	defb 0b1h,0a1h,0b1h,0c1h,0d1h,0c1h,0d8h,0c9h,0d1h,0c1h,0d1h,0c1h,0d1h,0c1h,0d1h,0c1h	; b8e0  ................
	defb 0d1h,0c1h,0d1h,0c1h,0d8h,0f9h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f8h	; b8f0  ................
	defb 090h,0b9h,0a1h,0b1h,0a1h,0b8h,0a9h,0b8h,0a9h,0b8h,0a9h,0b8h,0a9h,0b8h,0a9h,0b1h	; b900  ................
	defb 0a1h,0b1h,0a1h,051h,041h,051h,041h,051h,041h,051h,041h,051h,041h,051h,041h,051h	; b910  ...QAQAQAQAQAQAQ
	defb 041h,051h,041h,051h,041h,051h,041h,051h,041h,051h,041h,051h,041h,051h,041h,051h	; b920  AQAQAQAQAQAQAQAQ

; ----------------------------------------------------------------------
; DATOS relleno: Lo que quedo en la memoria
;   0xb930..0xb940  (16 bytes)
DATA_relleno:
	defb 088h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b930  ................

; ----------------------------------------------------------------------
; DATOS dibujo_del_final: Ternas: trazo o salto con la parte alta de la X, la
;   X y la Y
;   0xb940..0xbea7  (1383 bytes)
DATA_dibujo_del_final:
	defb 020h,0c9h,074h,040h,0c4h,065h,040h,0bah,05bh,040h,0a8h,04bh,040h,09ch,03ch,040h	; b940   .t@.e@.[@.K@.<@
	defb 08bh,033h,040h,07bh,031h,040h,06fh,031h,040h,062h,031h,040h,051h,034h,040h,03ch	; b950  .3@{1@o1@b1@Q4@<
	defb 03ah,040h,027h,043h,040h,020h,04bh,040h,01fh,053h,040h,024h,058h,040h,02bh,05ah	; b960  :@'C@ K@.S@$X@+Z
	defb 040h,039h,05bh,040h,03bh,062h,040h,037h,06dh,040h,022h,08dh,040h,025h,09ah,040h	; b970  @9[@;b@7m@".@%.@
	defb 02ah,09ah,040h,02ch,0a2h,040h,048h,0a6h,040h,069h,0a8h,040h,085h,0a8h,040h,08eh	; b980  *.@,.@H.@i.@..@.
	defb 0aah,040h,09bh,0a9h,040h,0aeh,0a7h,040h,0c2h,0a9h,040h,0c7h,0abh,040h,0cdh,0abh	; b990  .@..@..@..@..@..
	defb 041h,00fh,0a9h,041h,053h,0a4h,041h,081h,09eh,041h,0a1h,0a1h,041h,0b5h,0a2h,041h	; b9a0  A..AS.A..A..A..A
	defb 0d3h,0a0h,042h,006h,09dh,042h,022h,09eh,042h,041h,0a1h,042h,047h,0a0h,042h,061h	; b9b0  ..B..B".BA.BG.Ba
	defb 096h,042h,061h,093h,042h,053h,093h,042h,023h,094h,042h,01fh,093h,042h,00ch,095h	; b9c0  .Ba.BS.B#.B..B..
	defb 042h,009h,093h,041h,0f8h,093h,041h,0dbh,08fh,041h,0b2h,08eh,041h,0a8h,08fh,041h	; b9d0  B..A..A..A..A..A
	defb 096h,090h,041h,080h,08eh,041h,08ah,08bh,041h,09ch,08ah,041h,0b2h,08ah,041h,0b6h	; b9e0  ..A..A..A..A..A.
	defb 08bh,041h,0d4h,089h,042h,005h,082h,042h,01ah,081h,042h,01dh,07eh,042h,03fh,078h	; b9f0  .A..B..B..B.~B?x
	defb 042h,053h,077h,042h,056h,076h,042h,058h,074h,042h,056h,072h,042h,04ah,070h,042h	; ba00  BSwBVvBXtBVrBJpB
	defb 03ah,06eh,042h,02ah,06eh,042h,000h,076h,041h,0f2h,076h,041h,0dbh,075h,041h,0c5h	; ba10  :nB*nB.vA.vA.uA.
	defb 075h,041h,0b3h,076h,041h,0a4h,076h,041h,09ah,078h,041h,08fh,07bh,041h,089h,07ch	; ba20  uA.vA.vA.xA.{A.|
	defb 041h,081h,07ah,041h,077h,07bh,041h,071h,07bh,041h,061h,07ah,041h,057h,078h,041h	; ba30  A.zAw{Aq{AazAWxA
	defb 04dh,078h,041h,044h,078h,041h,03ah,076h,041h,02fh,076h,041h,02ah,071h,041h,027h	; ba40  MxADxA:vA/vA*qA'
	defb 071h,041h,024h,070h,041h,021h,070h,041h,01fh,06fh,041h,01ah,070h,041h,017h,06fh	; ba50  qA$pA!pA.oA.pA.o
	defb 041h,012h,073h,041h,011h,073h,041h,00ch,077h,040h,0ffh,078h,040h,0deh,07fh,040h	; ba60  A.sA.sA.w@.x@..@
	defb 0dbh,07fh,040h,0d9h,080h,040h,0d1h,07ch,040h,0d1h,07ah,040h,0cah,074h,020h,093h	; ba70  ..@..@.|@.z@.t .
	defb 057h,040h,097h,050h,040h,094h,04ch,040h,090h,04bh,040h,08ch,04eh,040h,099h,069h	; ba80  W@.P@.L@.K@.N@.i
	defb 040h,091h,06ch,040h,089h,06ch,040h,087h,05bh,040h,080h,04eh,020h,07bh,046h,040h	; ba90  @.l@.l@.[@.N {F@
	defb 084h,04eh,040h,06ch,04fh,040h,058h,052h,040h,03eh,058h,040h,049h,05dh,040h,04eh	; baa0  .N@lO@XR@>X@I]@N
	defb 062h,040h,059h,067h,040h,065h,06ah,040h,06ch,06bh,040h,072h,06bh,040h,079h,069h	; bab0  b@Yg@ej@lk@rk@yi
	defb 040h,087h,061h,020h,04ch,061h,040h,04eh,072h,040h,041h,072h,040h,040h,05eh,020h	; bac0  @.a La@Nr@Ar@@^ 
	defb 08dh,05dh,040h,090h,06ch,020h,066h,049h,040h,06bh,04fh,020h,052h,045h,040h,054h	; bad0  .]@.l fI@kO RE@T
	defb 04ah,040h,05dh,051h,020h,041h,04bh,040h,042h,050h,040h,048h,052h,040h,04ch,054h	; bae0  J@]Q AK@BP@HR@LT
	defb 020h,02fh,051h,040h,037h,055h,040h,040h,057h,020h,048h,066h,040h,048h,072h,020h	; baf0   /Q@7U@@W Hf@Hr 
	defb 061h,06ah,040h,05bh,06ch,040h,056h,06bh,040h,04eh,06bh,020h,041h,06dh,040h,03ah	; bb00  aj@[l@Vk@Nk Am@:
	defb 071h,040h,037h,07bh,040h,034h,082h,040h,02ch,090h,040h,029h,09ah,020h,097h,064h	; bb10  q@7{@4.@,.@). .d
	defb 040h,09fh,064h,040h,0b0h,063h,040h,0b6h,065h,040h,0c5h,074h,040h,0c1h,078h,020h	; bb20  @.d@.c@.e@.t@.x 
	defb 068h,054h,040h,06ah,052h,040h,06dh,051h,040h,073h,051h,040h,079h,052h,040h,07bh	; bb30  hT@jR@mQ@sQ@yR@{
	defb 054h,040h,07ah,056h,040h,077h,057h,040h,075h,057h,040h,072h,056h,040h,06fh,054h	; bb40  T@zV@wW@uW@rV@oT
	defb 040h,070h,051h,020h,046h,059h,040h,046h,058h,040h,047h,056h,040h,04ch,056h,040h	; bb50  @pQ FY@FX@GV@LV@
	defb 052h,057h,040h,055h,059h,040h,054h,05ch,040h,04fh,05ch,040h,04ch,05bh,040h,04bh	; bb60  RW@UY@T\@O\@L[@K
	defb 05ah,040h,04ch,058h,040h,04ch,056h,020h,058h,05ah,040h,059h,05ch,040h,058h,05eh	; bb70  Z@LX@LV XZ@Y\@X^
	defb 040h,05dh,05fh,020h,064h,062h,040h,06dh,060h,040h,06bh,063h,040h,069h,064h,040h	; bb80  @]_ db@m`@kc@id@
	defb 065h,063h,040h,062h,062h,020h,065h,06fh,040h,06eh,070h,040h,06eh,070h,040h,079h	; bb90  ec@bb eo@np@np@y
	defb 070h,040h,07ch,071h,020h,060h,085h,040h,059h,082h,040h,053h,088h,040h,052h,090h	; bba0  p@|q `.@Y.@S.@R.
	defb 040h,04eh,096h,020h,03eh,099h,040h,04dh,097h,040h,058h,098h,040h,070h,09dh,040h	; bbb0  @N. >.@M.@X.@p.@
	defb 083h,0a0h,040h,090h,0a0h,040h,0aeh,09eh,040h,0b7h,09fh,040h,0cfh,0a5h,040h,0ceh	; bbc0  ..@..@..@..@..@.
	defb 0a7h,040h,0cdh,0a8h,040h,0cah,0a8h,040h,0c8h,0a9h,040h,0c5h,0aah,020h,09eh,074h	; bbd0  .@..@..@..@.. .t
	defb 040h,0b4h,07eh,040h,0b8h,081h,040h,0b7h,084h,040h,0afh,086h,040h,0a8h,086h,040h	; bbe0  @.~@..@..@..@..@
	defb 09fh,085h,040h,092h,07dh,040h,084h,078h,040h,07dh,078h,040h,07bh,079h,040h,07dh	; bbf0  ..@.}@.x@}x@{y@}
	defb 07bh,040h,083h,07bh,040h,088h,07dh,040h,088h,080h,040h,081h,081h,040h,07fh,083h	; bc00  {@.{@.}@..@..@..
	defb 040h,082h,085h,040h,083h,086h,040h,076h,088h,040h,072h,08bh,040h,07ch,092h,040h	; bc10  @..@..@v.@r.@|.@
	defb 08ah,093h,040h,096h,093h,040h,09fh,091h,040h,0b5h,088h,040h,0bah,087h,040h,0c7h	; bc20  ..@..@..@..@..@.
	defb 085h,040h,0cah,081h,040h,0cbh,07dh,040h,0c8h,07bh,040h,0c5h,079h,040h,0beh,076h	; bc30  .@..@.}@.{@.y@.v
	defb 040h,0b8h,075h,040h,0a9h,074h,040h,0a5h,073h,040h,0a3h,070h,040h,0a1h,06fh,040h	; bc40  @.u@.t@.s@.p@.o@
	defb 09eh,070h,040h,09eh,073h,020h,054h,087h,040h,067h,091h,040h,071h,093h,040h,081h	; bc50  .p@.s T.@g.@q.@.
	defb 095h,040h,090h,095h,040h,094h,095h,040h,097h,093h,020h,07ch,091h,040h,06dh,090h	; bc60  .@..@..@.. |.@m.
	defb 040h,05eh,08ch,020h,073h,093h,040h,079h,099h,040h,082h,09bh,040h,08ah,09ah,040h	; bc70  @^. s.@y.@..@..@
	defb 094h,097h,040h,0a1h,090h,020h,08eh,095h,040h,082h,098h,040h,07dh,097h,040h,075h	; bc80  ..@.. ..@..@}.@u
	defb 094h,020h,084h,09bh,040h,090h,0a0h,020h,075h,097h,040h,063h,097h,040h,05fh,08eh	; bc90  . ..@.. u.@c.@_.
	defb 040h,05eh,097h,040h,05ah,097h,020h,097h,07bh,040h,09ah,07dh,040h,0a3h,080h,040h	; bca0  @^.@Z. .{@.}@..@
	defb 0a8h,082h,040h,0abh,085h,040h,0abh,086h,020h,0aeh,06dh,040h,0b0h,072h,040h,0b4h	; bcb0  ..@..@.. .m@.r@.
	defb 075h,020h,0cah,076h,040h,0c8h,07ah,020h,0ceh,078h,040h,0cbh,07bh,020h,0c8h,084h	; bcc0  u .v@.z .x@.{ ..
	defb 040h,0d4h,089h,020h,0cch,085h,040h,0cfh,084h,040h,0d1h,082h,040h,0d3h,082h,040h	; bcd0  @.. ..@..@..@..@
	defb 0d5h,081h,040h,0d6h,080h,020h,0d6h,080h,040h,0dah,084h,040h,0d4h,082h,020h,0cfh	; bce0  ..@.. ..@..@.. .
	defb 084h,040h,0dch,086h,040h,0e1h,086h,040h,0e1h,083h,040h,0dch,07fh,020h,0dfh,086h	; bcf0  .@..@..@..@.. ..
	defb 040h,0dfh,099h,040h,0d6h,0a3h,040h,0cah,0a3h,020h,0cch,0abh,040h,0d6h,0a4h,040h	; bd00  @..@..@.. ..@..@
	defb 0dch,0a5h,040h,0eah,0a1h,040h,0f9h,09bh,041h,003h,095h,041h,003h,093h,040h,0ffh	; bd10  ..@..@..A..A..@.
	defb 090h,040h,0edh,087h,040h,0e6h,086h,040h,0e2h,086h,020h,0e0h,08ch,040h,0e7h,091h	; bd20  .@..@..@.. ..@..
	defb 040h,0eeh,092h,040h,0f4h,091h,040h,0f4h,091h,040h,0f8h,08eh,040h,0f8h,08dh,020h	; bd30  @..@..@..@..@.. 
	defb 0dfh,09ah,040h,0e9h,098h,040h,0efh,099h,040h,0f3h,09ah,040h,0f7h,09ch,020h,0e2h	; bd40  ..@..@..@..@.. .
	defb 0a4h,041h,005h,0a6h,041h,01bh,0a4h,041h,03bh,09fh,041h,04bh,097h,041h,072h,081h	; bd50  .A..A..A;.AK.Ar.
	defb 041h,07fh,07dh,041h,083h,07dh,041h,088h,07ch,021h,045h,077h,041h,03ah,07ah,041h	; bd60  A.}A.}A.|!EwA:zA
	defb 01dh,083h,041h,00ah,086h,040h,0efh,087h,021h,011h,089h,020h,0f0h,087h,041h,011h	; bd70  ..A..@..!.. ..A.
	defb 089h,041h,023h,086h,041h,040h,07fh,041h,05dh,07ah,021h,071h,07bh,041h,050h,08dh	; bd80  .A#.A@.A]z!q{AP.
	defb 041h,02fh,09ah,041h,015h,0a0h,041h,001h,0a4h,040h,0e0h,0a4h,041h,007h,0a0h,041h	; bd90  A/.A..A..@..A..A
	defb 027h,099h,041h,03fh,090h,041h,05ah,081h,041h,06eh,07bh,041h,058h,07dh,021h,04dh	; bda0  '.A?.AZ.An{AX}!M
	defb 080h,041h,032h,087h,041h,01dh,08ah,021h,02bh,08dh,041h,013h,08bh,040h,0f9h,08ah	; bdb0  .A2.A..!+.A..@..
	defb 040h,0f1h,088h,041h,016h,090h,021h,014h,095h,040h,0eah,0a1h,041h,011h,09bh,041h	; bdc0  @..A..!..@..A..A
	defb 03dh,08bh,021h,058h,090h,041h,072h,08fh,041h,07fh,08eh,021h,08fh,07bh,041h,0aah	; bdd0  =.!X.Ar.A..!.{A.
	defb 079h,041h,0b8h,07ah,041h,0deh,07fh,041h,0f4h,081h,041h,0e2h,085h,041h,0b2h,08ah	; bde0  yA.zA..A..A..A..
	defb 021h,0b2h,08fh,041h,0d7h,091h,041h,0f6h,096h,041h,0d8h,09bh,041h,0c5h,09fh,041h	; bdf0  !..A..A..A..A..A
	defb 0a4h,0a1h,021h,0d1h,0a0h,041h,0edh,09bh,042h,001h,09dh,042h,009h,09bh,042h,01eh	; be00  ..!..A..B..B..B.
	defb 09ch,042h,01fh,09bh,042h,01ah,098h,042h,022h,094h,022h,01ch,07fh,042h,012h,07dh	; be10  .B..B..B"."..B.}
	defb 042h,018h,076h,042h,014h,075h,042h,002h,07ch,042h,000h,079h,041h,0f3h,07ah,041h	; be20  B.vB.uB.|B.yA.zA
	defb 0e6h,07dh,041h,0b0h,076h,020h,0eah,091h,040h,0edh,095h,040h,0ech,098h,020h,0e8h	; be30  .}A.v ..@..@.. .
	defb 08bh,040h,0e6h,08ah,040h,0e3h,089h,040h,0e4h,088h,040h,0e7h,088h,040h,0eah,08ah	; be40  .@..@..@..@..@..
	defb 040h,0e8h,08bh,020h,0e0h,0a0h,040h,0dfh,0a0h,040h,0ddh,0a1h,040h,0deh,0a3h,040h	; be50  @.. ..@..@..@..@
	defb 0e1h,0a3h,040h,0e2h,0a1h,040h,0e0h,0a0h,020h,0dbh,095h,040h,0dah,095h,040h,0d8h	; be60  ..@..@.. ..@..@.
	defb 094h,040h,0d7h,093h,021h,00ch,077h,041h,01bh,077h,041h,022h,076h,041h,024h,075h	; be70  .@..!.wA.wA"vA$u
	defb 041h,028h,076h,041h,02dh,076h,021h,012h,073h,041h,01fh,076h,021h,01ah,070h,041h	; be80  A(vA-v!.sA.v!.pA
	defb 01fh,076h,021h,020h,070h,041h,024h,075h,021h,027h,071h,041h,02ah,076h,020h,0b2h	; be90  .v! pA$u!'qA*v .
	defb 0a4h,040h,0c7h,0a9h,020h,0cbh,0a8h	; bea0

; ----------------------------------------------------------------------
; DATOS relleno_2: Lo que quedo en la memoria
;   0xbea7..0xbee0  (57 bytes)
DATA_relleno_2:
	defb 040h,0b8h,000h,000h,0ech,0c4h,0ech,0c4h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bea7  @...............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; beb7  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bec7  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bed7  .........

; ----------------------------------------------------------------------
; DATOS firma: "ASCII-MSX". No la lee nadie
;   0xbee0..0xbee9  (9 bytes)
DATA_firma:
	defb 041h,053h,043h,049h,049h,02dh,04dh,053h,058h	; bee0  ASCII-MSX

; ----------------------------------------------------------------------
; DATOS relleno_3: Lo que quedo en la memoria
;   0xbee9..0xbf00  (23 bytes)
DATA_relleno_3:
	defb 011h,04dh,010h,000h,014h,000h,030h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bee9  .M....0.........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h	; bef9

; ======================================================================
; CODIGO 0xbf00..0xbf4d  (77 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL SALUDO =====
; ----------------------------------------------------------------------
saludo:		; llena los colores dos veces y deja un emblema pequeno en dos sprites
	ld bc,002ffh		;bf00   ; dos vueltas: primero FFh y luego 0
saludo_p1:
	ld de,00007h		;bf03   ; de la septima linea de cada caracter a la primera
saludo_p2:
	ld hl,00000h		;bf06   ; por toda la tabla de caracteres
saludo_linea:
	push hl			;bf09
	add hl,de			;bf0a
	ld a,c			;bf0b
	call 0004dh		;bf0c   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;bf0f
	push de			;bf10
	ld de,00008h		;bf11   ; la misma del caracter siguiente
	add hl,de			;bf14
	pop de			;bf15
	bit 3,h		;bf16   ; hasta los 256
	jr z,saludo_linea		;bf18
	dec e			;bf1a   ; la linea de encima
	bit 7,e		;bf1b
	jr z,saludo_p2		;bf1d
	dec b			;bf1f   ; las dos vueltas
	ret z			;bf20
	inc c			;bf21
	ld hl,00101h		;bf22   ; fondo y tinta, negros
	ld (0f3eah),hl		;bf25
	exx			;bf28
	call 00062h		;bf29   ; BIOS CHGCLR - Changes the screen colors
	ld bc,0e101h		;bf2c   ; registro 1: sprites pequenos, al doble
	call 00047h		;bf2f   ; BIOS WRTVDP - Writes data in the VDP-register
	ld hl,0bf55h		;bf32
	ld de,03800h		;bf35
	ld bc,00010h		;bf38
	call 0005ch		;bf3b   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0bf4dh		;bf3e
	ld de,01b00h		;bf41
	ld bc,00008h		;bf44
	call 0005ch		;bf47   ; BIOS LDIRVM - Block transfers to VRAM from memory
	exx			;bf4a
	jr saludo_p1		;bf4b

; ----------------------------------------------------------------------
; DATOS sitio_del_saludo: Dos sprites: linea, columna, dibujo y color
;   0xbf4d..0xbf55  (8 bytes)
DATA_sitio_del_saludo:
	defb 050h,070h,000h,00fh,050h,080h,001h,00fh	; bf4d  Pp..P...

; ----------------------------------------------------------------------
; DATOS dibujo_del_saludo: Dos dibujos de ocho por ocho
;   0xbf55..0xbf65  (16 bytes)
DATA_dibujo_del_saludo:
	defb 0ffh,080h,080h,0ffh,08eh,099h,0aeh,0c9h,0dbh,02ah,02ah,0cah,0eah,04ah,04ah,05bh	; bf55  .........**..JJ[

; ----------------------------------------------------------------------
; DATOS relleno_4: Lo que quedo en la memoria
;   0xbf65..0xc000  (155 bytes)
DATA_relleno_4:
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bf65  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bf75  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bf85  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bf95  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bfa5  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bfb5  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bfc5  ................
	defb 000h,0ffh,05eh,006h,02ah,006h,007h,015h,001h,080h,0f8h,010h,083h,00fh,0eeh,00fh	; bfd5  ..^.*...........
	defb 0a4h,040h,0a0h,0edh,008h,017h,0bch,003h,009h,001h,039h,003h,0a2h,01ch,02bh,0e2h	; bfe5  .@........9...+.
	defb 0c7h,0c1h,0ddh,0cah,001h,001h,0fah,041h,000h,000h,000h	; bff5  .......A...
