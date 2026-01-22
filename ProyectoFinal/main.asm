; Proyecto Final

rcall iniLCD
rcall SERIAL_INIT
rcall bienvenida
rcall menu_loop
;LOOP PRINCIPAL
loop:
	rcall det_Keypad
rjmp loop

det_Keypad:
	;ENVIA VOLTAJE A LA FILA A
	SBI PORTC,2		;Envía voltaje por PC2
	CBI PORTC,3		;Envia tierra por PC3
	rcall ret50mS
	;======================================================
	; boton 1
	;======================================================
	sbic pinD,5		;Si PD5 = 0 brinca una instrucción
	rjmp BOT1
	;======================================================
	; boton 2
	;======================================================
	sbic pinD,6		;si PD6=0 brinca una instrucción
	rjmp BOT2
	;======================================================
	; boton 3
	;======================================================
	sbic pinD,7		;si PD7=0 brinca una instrucción
	rjmp BOT3
rjmp det_Keypad


BOT1:
    ldi r16,'1'      ; 1.ON/OFF 2.EXIT
    rcall enviar_char
	sbic pinD,5 ;si PD5=0 brinca una instruccion
	rjmp BOT1
	rcall clear        ; limpiar pantalla
	
	 ;====== MOSTRAR TEXTO ======
    ldi r16,'1'      ; 1.ON/OFF 2.EXIT
    rcall enviar_char

    ldi r16,'.'
    rcall enviar_char

    ldi r16,'I'
    rcall enviar_char

    ldi r16,'N'
    rcall enviar_char

    ldi r16,'I'
    rcall enviar_char

    ldi r16,' '
    rcall enviar_char

    ldi r16,'R'
    rcall enviar_char

    ldi r16,'X'
    rcall enviar_char

    ldi r16,' '
    rcall enviar_char

    ldi r16,'2'
    rcall enviar_char

    ldi r16,'.'
    rcall enviar_char

    ldi r16,'E'
    rcall enviar_char

    ldi r16,'X'
    rcall enviar_char

    ldi r16,'I'
    rcall enviar_char

    ldi r16,'T'
    rcall enviar_char

	RCALL ACTIVAR_BOTON

	ESPERAR_BOTON_menu1:
		sbic pinD,5 ;si PD5=0 brinca una instruccion
		rjmp  BOTON1_MENU1

		sbic pinD,6 ;si PD5=0 brinca una instruccion
		rjmp  BOTON2_MENU1

	RJMP ESPERAR_BOTON_menu1
	; ============================================================
	;       ENTRADA AL MODO RECEPCIÓN (BOTÓN 1)
	; ============================================================

	BOTON1_MENU1:
		SBIS PIND,5        ; PD5 = 1 → suelto
		rjmp BOTON1_MENU1
		
		rcall clear
		
		rcall ACTIVAR_BOTON
		rjmp INICIO_RECEPCION
	; ============================================================
	;       INICIO RECEPCIÓN DE DATOS
	; ============================================================

	INICIO_RECEPCION:
		ldi r16, 'I'        ; Comando al Arduino para iniciar envío
		rcall TX

		rcall clear         ; limpiar solo UNA VEZ

	ESPERAR_LINEA:
		rcall ACTIVAR_BOTON
		;rcall CHECK_BOTON1      ; permitir salir inmediatamente*/
		rjmp LEER_BYTES

	LEER_BYTES:
	
		ESPERAR_BYTE:
			rcall ACTIVAR_BOTON
			rcall RX
			cpi r20, 1
			brne ESPERAR_BYTE       ; si no llegó byte → sigue
			; llegó un byte en r17
			; salto de línea
			cpi r17, 0x0A
			breq FIN_LINEA

			; ignorar 'C'
			cpi r17, 'C'
			breq LEER_BYTES

			; imprimir carácter normal
			mov r16, r17
			rcall enviar_char

			rjmp LEER_BYTES

		; ============================================================
		;       FIN DE LÍNEA (AGREGAR SOLO LA LETRA C)
		; ============================================================

		FIN_LINEA:
			ldi r16, 'C'
			rcall enviar_char
			
			rcall ACTIVAR_BOTON
			SBIC PIND,6
			rjmp BOTON2_MENU1
			rcall retardo100ms
			
			rcall ACTIVAR_BOTON
			SBIC PIND,6
			rjmp BOTON2_MENU1
			rcall retardo100ms
			
			rcall ACTIVAR_BOTON
			SBIC PIND,6
			rjmp BOTON2_MENU1
			rcall retardo100ms
			
			RCALL CLEAR
			rjmp ESPERAR_LINEA

		; ============================================================
		;       SALIDA POR BOTÓN 2 (MENÚ)
		; ============================================================

		BOTON2_MENU1:
			sbis pinD,6
			rjmp BOTON2_MENU1

			soltar_exit_bot2_menu1:
				sbiC pinD,6
				rjmp soltar_exit_bot2_menu1
					; detener transmisión desde Arduino
				ldi r16, 'S'
				rcall TX
			rcall clear
			rcall menu_loop
		ret

		; ============================================================
		;       SUBRUTINA: ACTIVAR BOTÓN
		; ============================================================

		ACTIVAR_BOTON:
			SBI PORTC,2
			CBI PORTC,3
			RET


BOT2:
    ; Esperar a que el botón DEJE de estar presionado antes de continuar
    sbic pinD,6        ; si PD6 = 1 (suelto) ? brinca
    rjmp BOT2          ; si está presionado ? sigue verificando

    rcall clear        ; limpiar pantalla

    ;====== MOSTRAR TEXTO ======
    ldi r16,'1'      ; 1.ON/OFF 2.EXIT
    rcall enviar_char

    ldi r16,'.'
    rcall enviar_char

    ldi r16,'O'
    rcall enviar_char

    ldi r16,'N'
    rcall enviar_char

    ldi r16,'/'
    rcall enviar_char

    ldi r16,'O'
    rcall enviar_char

    ldi r16,'F'
    rcall enviar_char

    ldi r16,'F'
    rcall enviar_char

    ldi r16,' '
    rcall enviar_char

    ldi r16,'2'
    rcall enviar_char

    ldi r16,'.'
    rcall enviar_char

    ldi r16,'E'
    rcall enviar_char

    ldi r16,'X'
    rcall enviar_char

    ldi r16,'I'
    rcall enviar_char

    ldi r16,'T'
    rcall enviar_char
	
	;ENVIA VOLTAJE A LA FILA A
	SBI PORTC,2		;Envía voltaje por PC2
	CBI PORTC,3		;Envia tierra por PC3
	rcall ret50mS
	
	ESPERAR_BOTON_menu2:
		sbic pinD,5 ;si PD5=0 brinca una instruccion
		rjmp  BOTON1_MENU2

		sbic pinD,6 ;si PD5=0 brinca una instruccion
		rjmp  BOTON2_MENU2

	RJMP ESPERAR_BOTON_menu2

	BOTON1_MENU2:
		; === Enviar sólo UNA VEZ ===
		ldi r16, 'L';ENVIAMOS L PARA CACHARLA EN ARDUINO Y CAMBIE EL ESTADO ACTUAL DEL LED
		rcall TX

		; === Esperar a que suelte el botón ===
		ESPERAR_SUELTE_BOTON1_menu2:
			sbic pinD,5      ; si PD5=1 (suelto), brinca
		rjmp ESPERAR_SUELTE_BOTON1_menu2 ; mientras siga presionado

		; Cuando lo suelta, regresar a esperar un boton
    rjmp ESPERAR_BOTON_menu2
	
	BOTON2_MENU2:
		;==== ESPERAR A QUE SUELTE BOTÓN 2 PARA SALIR ====	
		sbis pinD,6 ;si PD6=0 brinca una instruccion
		rjmp BOTON2_MENU2
		soltar_exit_bot2_menu2:
			sbic pinD,6 ;si PD7=0 brinca una instruccion
			rjmp  soltar_exit_bot2_menu2
	rcall clear
	rcall menu_loop
ret
BOT3:
	//PARA MOSTRAR LAS SIGLAS
	sbic pinD,7 ;si PD7=0 brinca una instruccion
	rjmp BOT3 //SE QUEDA CICLADO EN ESTA ETIQUETA SI SE SIGUE PRESIONANDO EL BOTON
	rcall clear
	//MOSTRAR SIGLAS UNA SOLA VEZ
	ldi r16,'J'
	rcall enviar_char
	ldi r16,'J'
	rcall enviar_char
	ldi r16,'L'
	rcall enviar_char
	ldi r16,'G'
	rcall enviar_char
	ldi r16,' '
	rcall enviar_char
	ldi r16,'S'
	rcall enviar_char
	ldi r16,'A'
	rcall enviar_char
	ldi r16,'V'
	rcall enviar_char
	ldi r16,'P'
	rcall enviar_char
	
    ldi r16,' '
    rcall enviar_char

    ldi r16,'2'
    rcall enviar_char

    ldi r16,'.'
    rcall enviar_char

    ldi r16,'E'
    rcall enviar_char

    ldi r16,'X'
    rcall enviar_char

    ldi r16,'I'
    rcall enviar_char

    ldi r16,'T'
    rcall enviar_char


	SALIR_BOTON2_menu3:
		;ENVIA VOLTAJE A LA FILA A
		SBI PORTC,2		;Envía voltaje por PC2
		CBI PORTC,3		;Envia tierra por PC3
		rcall ret50mS
		sbis pinD,6 ;si PD7=0 brinca una instruccion
		rjmp SALIR_BOTON2_menu3
		soltar_exit_bot2_menu3:
			sbic pinD,6 ;si PD7=0 brinca una instruccion
			rjmp  soltar_exit_bot2_menu3
		rcall clear
		rcall menu_loop
	
ret

;======================================================
; SUBRUTINAS
;======================================================
	
	;======================================================
	; MENSAJE DE BIENVENIDA 
	;======================================================
	bienvenida:
		ldi r16,'B'
		rcall enviar_char
		ldi r16,'I'
		rcall enviar_char    
		ldi r16,'E'
		rcall enviar_char 
		ldi r16,'N'
		rcall enviar_char 
		ldi r16,'V'
		rcall enviar_char 
		ldi r16,'E'
		rcall enviar_char
		ldi r16,'N'
		rcall enviar_char 
		ldi r16,'I'
		rcall enviar_char
		ldi r16,'D'
		rcall enviar_char 
		ldi r16,'O'
		rcall enviar_char   
		ldi r16,' '
		rcall enviar_char
		ldi r16,':'
		rcall enviar_char 
		ldi r16,')'
		rcall enviar_char 
		rcall retardo1s
	
		rcall clear
	ret

	;======================================================
	; LOOP DEL MENÚ
	;======================================================
	menu_loop:
		;======================================================
		; OPCIÓN 1
		;======================================================
		ldi r16,'1'
		rcall enviar_char
		ldi r16,'.'
		rcall enviar_char
		ldi r16,'R'
		rcall enviar_char
		ldi r16,'X'
		rcall enviar_char
		ldi r16,' '
		rcall enviar_char
		;======================================================
		; OPCIÓN 2
		;======================================================
		ldi r16,'2'
		rcall enviar_char
		ldi r16,'.'
		rcall enviar_char
		ldi r16,'L'
		rcall enviar_char
		ldi r16,'E'
		rcall enviar_char
		ldi r16,'D'
		rcall enviar_char
		ldi r16,' '
		rcall enviar_char
		;======================================================
		; OPCIÓN 3
		;======================================================
		ldi r16,'3'
		rcall enviar_char
		ldi r16,'.'
		rcall enviar_char
		ldi r16,'I'
		rcall enviar_char
		ldi r16,'N'
		rcall enviar_char
		ldi r16,'I'
		rcall enviar_char
	ret
	
	;======================================================
	; INICIALIZACION DE PANTALLA LCD
	;======================================================
	iniLCD:
		ldi r16,0b11111111
		out ddrb,r16			;PB0-PB7 -> OUT

		ldi r16,0b00111111;PC0-PC1 -> OUT
		out ddrC,r16	   ;PC2-PC5 -> OUT (para keypad)

		;ENTRA A MODO DE CONFIGURACION
		ldi r16,0b00000000
		out portC,r16			;PC0(E), PC1(RS) -> 0
		;CONFIGURAR CON 8 BITS
		ldi r16,0b00110000
		out portB,r16			;PB4, PB5 -> 1
		;ENTRA A MODO DE RECEPCION
		ldi r16,0b00000001
		out portC,r16			;PC0(E) -> 1
		;RETARDO PARA TERMINAR CONFIGURACION
		rcall ret100us		;retardo de 100 uSeg

		
		;ENTRA A MODO DE CONFIGURACION
		ldi r16,0b00000000
		out portC,r16			;PC0(E) -> 0
		;encender cursor en LCD PARPADEANDO
		ldi r16,0b00001111
		out portB,r16			
		;ENTRA A MODO DE RECEPCION
		ldi r16,0b00000001
		out portC,r16			;PC0(0) -> 1
	    ;RETARDO PARA TERMINAR CONFIGURACION
		rcall ret100us

		;ENTRA A MODO DE CONFIGURACION
		ldi r16,0b00000000
		out portC,r16			;PC0(E) -> 0
		;MUEVE EL CURSOSR AL INICIO
		ldi r16,0b00000010
		out portB,r16			;PB1 -> 1
		;ENTRA A MODO DE RECEPCION
		ldi r16,0b00000001
		out portC,r16
		;RETARDO PARA TERMINAR CONFIGURACION
		rcall ret100us	
	ret


	;------------ CARÁCTER LCD (RS=1) ------------
	enviar_char:
		; r16 = carácter ASCII original
		clr r18              ; r18 será el byte reacomodado
		; D6 ? PB7
		bst r16,6
		bld r18,7
		; D5 ? PB5
		bst r16,5
		bld r18,5
		; D4 ? PB4
		bst r16,4
		bld r18,4
		; D3 ? PB3
		bst r16,3
		bld r18,3
		; D2 ? PB2
		bst r16,2
		bld r18,2
		; D1 ? PB1
		bst r16,1
		bld r18,1
		; D0 ? PB0
		bst r16,0
		bld r18,0
		; PB6 queda sin usar (no la tocamos)
		out PORTB, r18       ; enviar datos al LCD
		; RS=1, E=1
		ldi r17,0b00000011
		out PORTC,r17
		rcall ret100us
		; RS=1, E=0
		ldi r17,0b00000010
		out PORTC,r17
		rcall ret100us
    ret



	;===============================
	; COMUNICACION SERIAL
	;===============================
	SERIAL_INIT:
		ldi r16,103			;103 para 16MHz
		;ldi r16, 51		;51 para 8MHz
		clr r17

		;Carga de registros de Inicializacion
		sts UBRR0H, r17
		sts UBRR0L, r16

		;Habilitacion de pines para recibir y transmitir (PD0 y PD1)
		ldi r16,24			;el valor 24 pone en 1 las posiciones RXEN0 y TXEN0
		;ldi r16, (1<<REXN0)|(1<<TXEN0)	;Equivale a lo anterior (ejemplo del libro)
		sts UCSR0B, r16

		;Configuracion de Puerto: Asíncrono, No Paridad, 8 bits de datos, 1 bits de parada
		ldi r16,0b00000110
		sts UCSR0C, r16
	ret

	RX:
		lds r16, UCSR0A
		sbrs r16, RXC0       ; ¿hay dato recibido?
		ret                  ; NO hay dato ? salir sin modificar r17

		lds r17, UDR0        ; leer dato
		rcall ret100us
		ldi r20,1            ; marcar que SI hubo dato
		
		ret

	TX:
		lds r17, UCSR0A
		sbrs r17, UDRE0
		rjmp TX
		sts UDR0, r16      ; enviar lo que está en r16
	ret


	;------------ COMANDO LCD (RS=0) ------------
	cmd:
		out PORTB, r16
		ldi r17,0b00000001     ; E=1 , RS=0
		out PORTC,r17
		rcall ret100us         ; pulso de E (100 us)
		ldi r17,0b00000000     ; E=0
		out PORTC,r17

		; retardo especial para CLEAR y HOME
		cpi r16,0x01
		breq cmd_clear_wait
		cpi r16,0x02
		breq cmd_clear_wait

		; para comandos normales
		rcall retardo1ms       ; suficiente
		ret

	cmd_clear_wait:
		rcall retardo2ms       ; clear/home tardan 1.52 ms
		ret
	;------------ CLEAR DISPLAY ------------
	clear:
		ldi r16,0b00000001
		rcall cmd
		ret


	;===============================
	; RETARDO REAL DE 2 SEGUNDOS
	;===============================
	retardo2s:
		; 2 segundos = 2000 ms
		ldi r20, 20          ; 20 × 100 ms = 2000 ms
	ret2s_loop:
		rcall ret100us
		dec r20
		brne ret2s_loop
		ret

	;===============================
	; RETARDO REAL DE 1 SEGUNDO
	;===============================
	retardo1s:
		push r24
		ldi r24, 10
	r1s_loop:
		rcall retardo100ms
		dec r24
		brne r1s_loop
		pop r24
		ret

	;===============================
	; RETARDO DE 800 ms
	;===============================
	retardo800ms:
		push r23
		ldi r23, 8
	r800_loop:
		rcall retardo100ms
		dec r23
		brne r800_loop
		pop r23
		ret

	;===============================
	; RETARDO DE 100 ms (retardo del profe)
	;===============================
	ret100uS:
			ldi r20, 2
			ldi r21, 6
		L1: dec r21
			brne L1
			dec r20
			brne L1
			rjmp PC+1
		ret
	;===============================
	; RETARDO DE 100 ms
	;===============================

	retardo100ms:
		ldi r21, 100
	r100_L:
		rcall retardo1ms
		dec r21
		brne r100_L
		ret

	;===============================
	; RETARDO DE 50 ms
	;===============================

	ret50mS:
			ldi r22, 3
			ldi r23, 8
			ldi r24, 117
		L2:	dec r24
			brne L2
			dec r23
			brne L2
			dec r22
			brne L2
			rjmp PC+1
		ret
	;===============================
	; RETARDO DE 2 ms
	;===============================
	retardo2ms:
		rcall retardo1ms
		rcall retardo1ms
		ret
	;===============================
	; RETARDO DE 1 ms
	;===============================
	retardo1ms:
		; 16000 ciclos ? 1 ms a 16 MHz
		ldi r22, 250       ; nivel 1
	ret1ms_L:
		ldi r23, 64        ; nivel 2
	ret1ms_L2:
		dec r23
		brne ret1ms_L2
		dec r22
		brne ret1ms_L
		ret



/*	;ENVIA VOLTAJE A LA FILA B
	CBI PORTC,2		;Envia tierra por PC2
	SBI PORTC,3		;Envia voltaje por PC3
	rcall ret50mS

	;======================================================
	; boton 4
	;======================================================
	sbic pinD,5		;SI PD5=0 brinca una instruccion
	rjmp BOT4*/