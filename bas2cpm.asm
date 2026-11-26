	DEVICE ZXSPECTRUM48	
	
	org	$8000 - (MoverEnd - Mover)
	
Mover:
	ld	hl, MoverEnd - Mover
	add	hl, bc
	ld	bc, End - Start
	ld	de, Start
	ldir
	jp	Start
MoverEnd:
Start:
	;page CP/M ROM at $E000
	di
	ld	sp, $8000	
	ld	a, HC_CFG_CPM|HC_CFG_PORT_EN
	out	(HC_CFG_PORT), a
		
	;call CPM init BIOS function
	CALL    $E000	
	
	;move boot code to $BD00, since $C000 is now a new memory bank.
	ld	bc, 7248
	ld	hl, 25000
	ld	de, $BD00
	ldir
	
	;Jump to CPM BDOS init
	jp	$D300	
	
	include "hccfg.asm"
End:
	