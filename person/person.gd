extends CharacterBody2D
class_name human

@onready var world_time: Timer = $"world-time"

var person_name = "john"
#age
var age = 24:
	set (value):
		age = clamp(value, 0, 100)

#huner
var hunger :=0:
	set(value):
		hunger =clamp(value, 0, 100)
var hunger_rate = 10

#health 
var health = 100:
	set(value):
		health = clamp(value, 0, 100)

#energy
var energy = 100:
	set(value):
		energy = clamp(value,0,100)
var energy_rate = 10


#sleep
var is_sleep = false
#eat function
func eat():
	hunger -=10
#health damages
func starv():
	health-=hunger_rate
func sleeping():
	energy += energy_rate
	hunger += 0
#age funcioon
func get_older():
	age +=1


#ready
func _ready() -> void:
	world_time.wait_time = 1.0
	world_time.start()
	pass

func _on_worldtime_timeout() -> void:
	#1. hunger(always go up)
	hunger += hunger_rate
	print("Hunger: ", hunger)
	if hunger >= 100:
		print("STARVING")
		starv()
		print("health- starv: ", health)
		if health <= 0:
			print("DEAD!")
	#2. Energy & Sleep (switch)
	if is_sleep == true:
		#he is asleep. Energy goes up.
		energy+= energy_rate
		print("Sleeping..energy: ", energy)
		if energy>=100:
			is_sleep = false
			print("woke up")
	else:
		#he is awake. Energy goes down
		energy -= energy_rate
		print("Energ:", energy )
		if energy<=0:
			is_sleep = true
			print("Tired, sleep true")
	pass


func _physics_process(delta: float) -> void:
	
	pass
	
