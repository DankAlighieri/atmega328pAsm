.include "m328pdef.inc"

.org 0x0000
	rjmp main

.org 0x002A	
	rjmp ADC_ISR

.org 0x0024
	rjmp USART_RX_ISR

main:
    ldi r16, high(RAMEND)
	out SPH, r16
	ldi r16, low(RAMEND)
	out SPL, r16

	sbi DDRD, PD2
	cbi PORTD, PD2

	ldi r16, 0b01000101
	sts ADMUX, r16

	ldi r16, 0b11101111
	sts ADCSRA, r16

	ldi r16, 0x00
	sts ADCSRB, r16

	ldi r16, 0x00
	sts UCSR0A, r16

	ldi r16, 0b01101000
	sts UCSR0B, r16

	ldi r16, 0b00100110
	sts UCSR0C, r16

	ldi r16, 103
	sts UBRR0L, r16

	ldi r16, 0x00
	sts UBRR0H, r16

	sei

ADC_ISR:
	// Comparacao do valor lido pelo ADC
	lds r17, ADCL
	lds r18, ADCH
	cpi r17, 0x00

	ldi r19, 0x02
	cpc r18, r19

	brsh ligar_led
	rjmp desligar_led

ligar_led:
	sbi PORTD, PD2
	reti

desligar_led:
	cbi PORTD, PD2
	reti

msg:
.db "Valor lido: ", 0x00