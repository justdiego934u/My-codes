extends Node
class_name human2
@onready var timer: Timer = $Timer

#states
enum State{IDLE, SLEEPING, WALKING, EATING, DEAD}
var current_state = State.IDLE


#health
var health:=100:
	set(value):
		health = clamp(value, 0,100)

#hunger
var hunger := 0:
	set(value):
		hunger = clamp(value, 0, 100)
var hunger_rate = 10
func starv():
	health -= 10
var lop:int = 100:
	set(value):
		lop = clamp(value, 0, 100)
#stamina
var stamina:= 100:
	set(value):
		stamina = clamp(value, 0, 100)

#energy
var energy:= 100:
	set(value):
		energy=clamp(value,0,100)
var energy_rate = 10
func _ready() -> void:
	timer.start()

func _on_timer_timeout() -> void:
	#dead state logic
	if current_state == State.DEAD:
		return
		
		#hunger logic
	hunger+=hunger_rate
	print("Hunger: ", hunger)
	if hunger >= 100:
		print("STARVING")
		starv()
		print("health: ", health)
		if health <= 0:
			current_state = State.DEAD
			timer.stop()
			print("DEAD")
			return
	
	#Energy&SLeep logic
	if current_state == State.SLEEPING:
		energy += energy_rate
		print("Sleeping..energy: ",energy)
		if energy>=100:
			current_state = State.IDLE
			print("Woken up")
	else:
		energy-=energy_rate
		print("Energy: ", energy)
	
	if energy <= 0:
		current_state = State.SLEEPING
		print("Tired, sleep true")
	pass # Replace with function body.
	
