extends Marker3D

@export var enemy = "phantom"
@export var numberWave = 0
@export var is_boss = false
@export var frozen = false
@export var random = 0
@export var aura = 0
@export var enemy_scale = 1
@export var enemyTags: String = "player"
const ENEMIES = {
	"dummy": "res://game/enemy/dummy/dummy.tscn",
	"phantom": "res://game/enemy/phantom/phantom.tscn",
	"giant stingray": "res://game/enemy/giantStingray/giantStingray.tscn",
	"stingray": "res://game/enemy/stingray/stingray.tscn",
	"infantryman": "res://game/enemy/infantryman/infantryman.tscn",
	"destroyercik": "res://game/enemy/destroyercik/destroyercik.tscn",
	"spark": "res://game/enemy/cockroach/cockroach.tscn",
	"nextbot": "res://game/enemy/nextbot/nextbot.tscn",
	"shooter": "res://game/enemy/shooter/shooter.tscn",
	"cleaner": "res://game/enemy/cleaner/cleaner.tscn",
	"observer 1": "res://game/enemy/observer1/observer1.tscn",
	"siren head": "res://game/enemy/siren_head/siren_head.tscn",
	"SCP": "res://game/enemy/scp/scp.tscn"
}
const RANDOM_ENEMIES_BY_AURA = {
	0: ["phantom", "stingray"],
	1: ["spark", "infantryman"]
}
const PROPS = {
	"hide cupboard": "res://game/prop/hide_cupboard.tscn",
	"specimen": "res://game/prop/specimen.tscn",
	"weapons rack": "res://game/prop/weapons_rack.tscn",
	"pump": "res://game/prop/pump.tscn",
	"cylinder": "res://game/prop/cylinder.tscn",
	"washer": "res://game/prop/washer.tscn",
	"fridge": "res://game/prop/fridge.tscn",
	"nightstand": "res://game/prop/nightstand.tscn",
	"barrel": "res://game/prop/barrel.tscn",
	"bed": "res://game/prop/bed.tscn",
	"sofa 1": "res://game/prop/sofa.tscn",
	"sofa 2": "res://game/prop/sofa2.tscn",
	"storage box": "res://game/prop/storageBox.tscn",
	"toilet": "res://game/prop/toilet.tscn",
	"sink": "res://game/prop/sink.tscn",
	"shower": "res://game/prop/shower.tscn",
	"balloon": "res://game/prop/balloon.tscn",
	"workbench": "res://game/prop/workbench.tscn",
	"bookshelf": "res://game/prop/bookshelf_big.tscn",
	"terminal workbench": "res://game/prop/terminal_workbench.tscn",
	"spring": "res://game/prop/spring.tscn",
	"tree 1": "res://game/prop/tree.tscn",
	"tree 2": "res://game/prop/tree2.tscn",
	"tree 3": "res://game/prop/tree3.tscn",
	"sanitary fungus 1": "res://game/prop/HpBoost.tscn",
	"sanitary fungus 2": "res://game/prop/HpBoostCitadel.tscn",
	"shirt rack": "res://game/prop/shirt_rack.tscn",
	"arcade": "res://game/prop/arcade_machine.tscn",
	"vending machine": "res://game/prop/vending_machine.tscn",
	"radiation": "res://game/prop/radioactiveMushroom.tscn",
	"poison": "res://game/prop/poisonMushroom.tscn",
	"ERROR": "res://game/prop/error.tscn",
	"watermelon": "res://game/prop/watermelon.tscn",
	"music box": "res://game/prop/column.tscn",
	"bomba": "res://game/prop/bomba.tscn",
	"light ball": "res://game/prop/lightball.tscn",
	"beach ball": "res://game/prop/beachball.tscn",
	"color ball": "res://game/prop/colorball.tscn",
	"feronLL": "res://game/prop/feronLL.tscn",
	"street lamp": "res://game/prop/StreetLamp.tscn",
	"plush": "res://game/prop/plush.tscn"
}
var scene

func _ready() -> void:
	$Sprite3D.queue_free()

func spawn(type, keep_enemy_marker: bool = false) -> Node3D:
	if enemy == "random":
		var available_enemies = get_random_enemies(random)
		enemy = available_enemies[randi() % available_enemies.size()]
	if ENEMIES.has(enemy): 
		scene = load(ENEMIES[enemy])
	if PROPS.has(enemy): 
		scene = load(PROPS[enemy])
	if scene == null:
		scene = load(PROPS["ERROR"])
	var instance = scene.instantiate()
	if ENEMIES.has(enemy):
		instance.watch = frozen
		instance.is_boss = is_boss
		instance.aura = aura
		instance.scale = Vector3(enemy_scale, enemy_scale, enemy_scale)
		instance.enemyTags = enemyTags
	get_tree().root.add_child(instance)
	instance.global_position = global_position
	if type == "key":
		instance.add_to_group("enemy_wave")
	var portal_scene = preload("res://game/wave/WavePortal.tscn")
	var portal_instance = portal_scene.instantiate()
	get_tree().root.add_child(portal_instance)
	portal_instance.global_position = global_position
	if not keep_enemy_marker or not ENEMIES.has(enemy):
		queue_free()
	return instance

func get_random_enemies(aura_level: int) -> Array:
	if RANDOM_ENEMIES_BY_AURA.has(aura_level):
		return RANDOM_ENEMIES_BY_AURA[aura_level]
	var all_enemies = []
	for level in RANDOM_ENEMIES_BY_AURA.values():
		all_enemies.append_array(level)
	return all_enemies.duplicate()
