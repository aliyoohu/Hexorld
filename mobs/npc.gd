extends CharacterBody2D

@onready var sprite : AnimatedSprite2D = $AnimatedSprite2D
@onready var press_q : Label = $Talk
@onready var player_talk : Area2D = $PlayerTalk
const SPEED = 300.0
const JUMP_VELOCITY = -400.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var dissapear : int

@onready var speech_sound = preload("res://UI/text_box/speech.wav")
const lines_prologue: Array[String] = [
	"Ооо, новенький)",
	"Как тебя зовут?",
	"             ",
	"Ха-ха-ха, пошутил, я итак знаю как тебя зовут!!",
	"Ты грешник!",
	"Ты не заслуживаешь имени, как и все кто сюда попадает.",
	"Давай пошли, нам ещё надо много дел перелопатить.",
	" Ха-ха-ха, понял шутку?",
	"Ты же тоже умер!",
	"             ",
	"Ну. . . Ладно, смотрю ты не очень любишь посмеяться.",
	"Как хорошо, что ты не можешь ничего сказать в ответ.",
	"Ой, забыл напомнить, я не последую за тобой.",
	"Встретимся позже, у меня и без тебя полно дел, надо и других принять."
]

const lines_boss_fight: Array[String] = [
	"А я думал ты не дойдешь.",
	"Не понимаешь зачем ты сюда пришел?",
	"Как же мне не хочется тебе все объяснять…",
	"Просто нажимай E.",
	"Победишь - получишь награду :)",
	"Какую, не скажу, будет тебе мотивацией."
]

const lines_final: Array[String] = [
	"Это было быстрее, чем я думал, ха-ха.",
	"Тебе предстоит длинный путь, Грешник.",
	"Ты смог победить лишь один грех...",
	"Из семи...",
	"Увидимся, новичок! ;)"
]

const lines_restart_lava: Array[String] = [
	"Решил искупаться? ;)",
	"Не советую."
]

const lines_restart: Array[String] = [
	"Новенький, ты чего? :(",
	"Без победы не возвращайся!"
]

func _ready():
	sprite.animation = "idle"

func _physics_process(delta):
	dissapear = DialogManager.get_dialog_count()
	if dissapear == 1:
		sprite.animation = "teleport"
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta
		
	move_and_slide()


func _on_area_2d_body_entered(body):
	if body.name == "Player":
		press_q.queue_free()
		player_talk.queue_free()
		if get_parent().name == "Prologue":
			DialogManager.start_dialog(global_position, lines_prologue, speech_sound)
		elif get_parent().name == "Level1":
			DialogManager.start_dialog(global_position, lines_boss_fight, speech_sound)
		elif get_parent().name == "Restart":
			DialogManager.start_dialog(global_position, lines_restart, speech_sound)
		elif get_parent().name == "Restart_Lava":
			DialogManager.start_dialog(global_position, lines_restart_lava, speech_sound)
		elif get_parent().name == "Final":
			DialogManager.start_dialog(global_position, lines_final, speech_sound)


func _on_animated_sprite_2d_animation_finished():
	if sprite.animation == "teleport":
		queue_free()
	if get_parent().name == "Prologue":
			get_tree().change_scene_to_file("res://levels/level_1.tscn")
	elif get_parent().name == "Level1":
			get_tree().change_scene_to_file("res://levels/boss.tscn")
	elif get_parent().name == "Final":
			get_tree().change_scene_to_file("res://levels/hexheim_logo/hexheim_logo.tscn")
	elif get_parent().name == "Restart":
			get_tree().change_scene_to_file("res://levels/boss.tscn")
	elif get_parent().name == "Restart_Lava":
			get_tree().change_scene_to_file("res://levels/level_1.tscn")

