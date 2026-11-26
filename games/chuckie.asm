	DEVICE ZXSPECTRUM48
	
	ORG $100

CODE_ADDR EQU $4010
VARS_ADDR EQU $5C00
RAM_END   EQU $E000

Start:		
	di
	im 0
	ld  sp, CODE_ADDR
	
	;Move setup code out of ROM area.
	ld  hl, SpectrumStart
	ld  de, CODE_ADDR
	ld  bc, SpectrumEnd - SpectrumStart
	ldir
	
	;System variables are required by this game.
	ld  hl, VarStart
	ld  de, VARS_ADDR
	ld  bc, VarEnd-VarStart
	ldir
		
	;Move game directly into execution area.
	ld  hl, GameStart
	ld  de, 33300
	ld  bc, GameEnd - GameStart
	ldir
	
	jp  CODE_ADDR
		
SpectrumStart:			
	;Map RAM instead of ROM at $E000.
	ld  a, $EE
	out ($C5), a
	
	;Switch config to BASIC.
	ld  a, HC_CFG_BASIC
	out (HC_CFG_PORT), a		
	
	;Game needs some extra setup.
	ld	hl, 24000	
	ld	(23651), hl	;STKBOOT
	ld	(23653), hl	;STKEND
	ld	hl, 1
	ld	(23613), hl
	
	xor	a
	out	($fe), a
	ld	(23624), a
		
	ld  sp, 0
	ei
	jp  42000
SpectrumEnd:
		
	include "../hccfg.asm"

VarStart:
	incbin "sysvars_23552_202.bin"
VarEnd:
	
GameStart:	
	incbin "chuckie_33300_18900.bin"
GameEnd:	
End:	
	
	savebin "chuckie.com", Start, End - Start