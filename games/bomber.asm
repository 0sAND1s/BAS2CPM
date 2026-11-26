	DEVICE ZXSPECTRUM48
	
	ORG $100

Start:		
	ld  hl, GameStart
	ld  de, 32768
	ld  bc, GameEnd - GameStart
	ldir
	
	ld  hl, SpectrumStart
	ld  de, 25000
	ld  bc, SpectrumEnd - SpectrumStart
	ldir
	jp  25000
		
SpectrumStart:		
	;Map RAM instead of ROM at $E000.
	ld  a, $EE
	out ($C5), a
	
	;Switch config to BASIC.
	ld  a, HC_CFG_BASIC
	out (HC_CFG_PORT), a				
	
	ld  sp, 32767
	jp  32768	
SpectrumEnd:
		
	include "../hccfg.asm"
	
GameStart:	
	incbin  "bomberman_32768.bin"
GameEnd:	
End:	
	
	savebin "bomber.com", Start, End - Start