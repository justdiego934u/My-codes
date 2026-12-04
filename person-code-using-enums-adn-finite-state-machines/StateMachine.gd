extends Node
enum STATE{IDLE ,UP, DOWN}

var current_state= STATE.IDLE 
const speed:float = 500

var height:int=0:
	set(value):
		height=clamp(value,0,100)
