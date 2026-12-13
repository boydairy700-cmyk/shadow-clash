extends Node3D


var CH: = {
	"soldier": {"name": "SOLDIER", "body": "res://mx/Soldier.glb", "style": "Armoured", "power": 1.1, "speed": 1.0, "reach": 1.05, "def": 1.15, "base": "ely", "dm": 1.0, "sm": 1.0, "sp": "IRON CHARGE", "col": Color(0.65, 0.68, 0.72), "h": 1.82, "r": 0.62, "rt": true, "tn": true}, 
	"michelle": {"name": "MARIA", "body": "res://mx/Maria_J_J_Ong.glb", "style": "Guard", "power": 1.0, "speed": 1.05, "reach": 1.0, "def": 1.1, "base": "erika", "dm": 1.0, "sm": 1.05, "sp": "STEEL WIND", "col": Color(0.8, 0.7, 0.5), "h": 1.72, "r": 0.58, "rt": true, "tn": true}, 

	"king": {"name": "KING", "body": "res://mx/Uriel_A_Plotexia.glb", "style": "King", "power": 1.15, "speed": 0.9, "reach": 1.1, "def": 1.2, "base": "ely", "dm": 1.0, "sm": 1.0, "sp": "CROWN BREAK", "col": Color(0.85, 0.7, 0.3), "h": 1.92, "r": 0.64, "rt": true, "tn": true}, 
	"knight": {"name": "KNIGHT", "body": "res://mx/Paladin_J_Nordstrom.glb", "style": "Knight", "power": 1.1, "speed": 0.95, "reach": 1.05, "def": 1.25, "base": "erika", "dm": 1.0, "sm": 1.0, "sp": "IRON WALL", "col": Color(0.6, 0.64, 0.7), "h": 1.86, "r": 0.62, "rt": true, "tn": true}, 
	"ely": {"name": "ELY", "body": "res://mx/a5_scene.scn", "style": "Boxer", "power": 1.0, "speed": 1.0, "reach": 1.0, "def": 1.0, "base": "ely", "dm": 1.0, "sm": 1.0, "sp": "SHADOW BREAKER", "col": Color(1.0, 0.5, 0.2), "h": 0.0, "r": 0.62}, 
	"gob_knight": {"name": "KNIGHT CAPTAIN", "body": "res://mx/gob_KnightCaptain.glb", "style": "Sword & shield", "power": 1.02, "speed": 1.0, "reach": 1.05, "def": 1.0, "base": "gob", "dm": 1.0, "sm": 1.0, "sp": "OATH BREAKER", "col": Color(0.55, 0.62, 0.85), "h": 1.85, "r": 0.62, "gob": true, "sc": 8.6}, 
	"gob_heavy": {"name": "HEAVY WARRIOR", "body": "res://mx/gob_HeavyWarrior.glb", "style": "Great axe", "power": 1.12, "speed": 0.9, "reach": 1.12, "def": 1.1, "base": "gob", "dm": 1.0, "sm": 1.0, "sp": "GROUND CLEAVE", "col": Color(0.78, 0.55, 0.32), "h": 1.95, "r": 0.7, "gob": true, "sc": 8.6}, 
	"gob_foot": {"name": "FOOTMAN", "body": "res://mx/gob_Footman.glb", "style": "Spear", "power": 0.95, "speed": 1.05, "reach": 1.1, "def": 0.95, "base": "gob", "dm": 1.0, "sm": 1.0, "sp": "PHALANX", "col": Color(0.45, 0.65, 0.5), "h": 1.8, "r": 0.6, "gob": true, "sc": 8.6}, 
	"gob_archer": {"name": "ARCHER", "body": "res://mx/gob_Archer.glb", "style": "Bow & blade", "power": 0.9, "speed": 1.12, "reach": 1.0, "def": 0.9, "base": "gob", "dm": 1.0, "sm": 1.0, "sp": "VOLLEY", "col": Color(0.5, 0.75, 0.45), "h": 1.78, "r": 0.58, "gob": true, "sc": 8.6}, 
	"erika": {"name": "ERIKA", "body": "res://mx/c_erika_scene.scn", "style": "Archer-kicker", "power": 0.9, "speed": 1.12, "reach": 1.05, "def": 0.9, "base": "erika", "dm": 1.0, "sm": 1.0, "sp": "VIPER STORM", "col": Color(0.7, 0.45, 1.0), "h": 0.0, "r": 0.6}, 
	"vanguard": {"name": "VANGUARD", "body": "res://mx/n_vanguard_scene.scn", "style": "Armored tank", "power": 1.15, "speed": 0.85, "reach": 1.0, "def": 1.25, "base": "ely", "dm": 1.2, "sm": 0.85, "sp": "IRON WRATH", "col": Color(1.0, 0.7, 0.25), "h": 1.85, "r": 0.8}, 
	"warrok": {"name": "WARROK", "body": "res://mx/n_warrok_scene.scn", "style": "Brute", "power": 1.35, "speed": 0.78, "reach": 1.15, "def": 1.1, "base": "ely", "dm": 1.45, "sm": 0.78, "sp": "BEAST RAGE", "col": Color(1.0, 0.2, 0.1), "h": 2.25, "r": 1.0}, 
	"mutant": {"name": "MUTANT", "body": "res://mx/n_mutant_scene.scn", "style": "Claw bruiser", "power": 1.2, "speed": 0.95, "reach": 1.1, "def": 1.0, "base": "ely", "dm": 1.25, "sm": 0.95, "sp": "TOXIC CLAWS", "col": Color(0.2, 0.9, 1.0), "h": 2.0, "r": 0.92}, 
	"paladin": {"name": "PALADIN", "body": "res://mx/n_paladin_scene.scn", "style": "Dark knight", "power": 1.1, "speed": 0.82, "reach": 1.05, "def": 1.4, "base": "ely", "dm": 1.15, "sm": 0.82, "sp": "JUDGEMENT", "col": Color(0.9, 0.9, 1.0), "h": 1.9, "r": 0.8}, 
	"vampire": {"name": "LUSTH", "body": "res://mx/n_vampire_scene.scn", "style": "Vampire", "power": 1.0, "speed": 1.15, "reach": 1.1, "def": 0.9, "base": "erika", "dm": 1.1, "sm": 1.1, "sp": "NIGHT FEAST", "col": Color(0.8, 0.1, 0.2), "h": 1.85, "r": 0.7}, 
	"maw": {"name": "MAW", "body": "res://mx/n_maw_scene.scn", "style": "Horned demon", "power": 1.3, "speed": 0.9, "reach": 1.2, "def": 1.1, "base": "ely", "dm": 1.35, "sm": 0.9, "sp": "HELL HORN", "col": Color(1.0, 0.35, 0.0), "h": 2.15, "r": 0.98}, 
	"kachujin": {"name": "KACHUJIN", "body": "res://mx/Kachujin_G_Rosales.glb", "style": "Fire", "power": 1.05, "speed": 1.05, "reach": 1.0, "def": 1.0, "base": "ely", "dm": 1.0, "sm": 1.0, "sp": "EMBER FIST", "col": Color(1.0, 0.45, 0.15), "h": 1.78, "r": 0.6, "rt": true, "tn": true, "el": "FIRE"}, 
	"evej": {"name": "EVE", "body": "res://mx/Eve_By_J.Gonzales.glb", "style": "Water", "power": 0.95, "speed": 1.1, "reach": 1.0, "def": 0.95, "base": "erika", "dm": 1.0, "sm": 1.1, "sp": "TIDE CUT", "col": Color(0.3, 0.65, 1.0), "h": 1.72, "r": 0.58, "rt": true, "tn": true, "el": "WATER"}, 
	"brute": {"name": "BRUTE", "body": "res://mx/Brute.glb", "style": "Earth", "power": 1.25, "speed": 0.85, "reach": 1.1, "def": 1.2, "base": "ely", "dm": 1.2, "sm": 0.85, "sp": "BEDROCK", "col": Color(0.8, 0.55, 0.28), "h": 2.05, "r": 0.85, "rt": true, "tn": true, "el": "EARTH"}, 
	"kate": {"name": "KATE", "body": "res://mx/Kate.glb", "style": "Air", "power": 0.9, "speed": 1.18, "reach": 1.0, "def": 0.9, "base": "erika", "dm": 0.95, "sm": 1.15, "sp": "GALE STEP", "col": Color(0.72, 0.95, 0.92), "h": 1.75, "r": 0.58, "rt": true, "tn": true, "el": "AIR"}, 
	"eve": {"name": "EVE", "body": "res://mx/n_eve_scene.scn", "style": "Street fighter", "power": 0.9, "speed": 1.18, "reach": 1.0, "def": 0.9, "base": "erika", "dm": 1.0, "sm": 1.15, "sp": "SILENT STORM", "col": Color(0.4, 1.0, 0.7), "h": 1.75, "r": 0.62}, 
}
const ARENAS: = [
	{"name": "DUNGEON", "sky": "moonless_golf", "light": Color(1.0, 0.6, 0.3)}, 
	{"name": "CRYPT", "sky": "dikhololo_night", "light": Color(0.45, 0.6, 1.0)}, 
	{"name": "PIT", "sky": "moonless_golf", "light": Color(1.0, 0.45, 0.2)}, 
	{"name": "STREETS", "sky": "dikhololo_night", "light": Color(1.0, 0.75, 0.4)}, 
	{"name": "FOREST", "sky": "kloppenheim_02_puresky", "light": Color(1.0, 0.85, 0.6)}, 
	{"name": "VOLCANO", "sky": "kloppenheim_02_puresky", "light": Color(1.0, 0.4, 0.1)}, 
	{"name": "CASTLE", "sky": "kloppenheim_02_puresky", "light": Color(1.0, 0.7, 0.4)}, 
	{"name": "BLOOD MOON", "sky": "dikhololo_night", "light": Color(0.9, 0.25, 0.2)}, 
	{"name": "HAUNTED GROVE", "sky": "dikhololo_night", "light": Color(0.4, 0.55, 1.0)}, 
	{"name": "RING", "sky": "dikhololo_night", "light": Color(1.0, 0.98, 0.92)}, 
	{"name": "THRONE", "sky": "moonless_golf", "light": Color(1.0, 0.5, 0.18)}, 
	{"name": "STONE PIT", "sky": "dikhololo_night", "light": Color(1.0, 0.6, 0.3)}, 
]
const MOVES: = {
	"punch": {"clip": "punch", "sp": 1.7, "contact": 1.27, "end": 1.75, "dmg": 8.0, "reach": 1.5, "react": "hit", "en": 9.0, "stun": 0.55, "snd": "punch"}, 
	"kick": {"clip": "kick", "sp": 1.6, "contact": 1.03, "end": 1.25, "dmg": 11.0, "reach": 1.7, "react": "stag", "en": 13.0, "stun": 0.7, "snd": "kick"}, 
	"hook": {"clip": "n_hook", "sp": 1.6, "contact": 1.14, "end": 1.6, "dmg": 9.0, "reach": 1.5, "react": "hit", "en": 10.0, "stun": 0.6, "snd": "punch"}, 
	"cross": {"clip": "n_cross", "sp": 1.6, "contact": 1.15, "end": 1.5, "dmg": 8.0, "reach": 1.6, "react": "hit", "en": 9.0, "stun": 0.55, "snd": "punch"}, 
	"rh": {"clip": "n_rh", "sp": 1.6, "contact": 1.0, "end": 1.8, "dmg": 12.0, "reach": 1.8, "react": "stag", "en": 13.0, "stun": 0.75, "snd": "kick"}, 
	"mma": {"clip": "n_mma", "sp": 1.5, "contact": 0.7, "end": 1.3, "dmg": 11.0, "reach": 1.7, "react": "stag", "en": 13.0, "stun": 0.7, "snd": "kick"}, 
	"special": {"clip": "punch", "sp": 1.0, "contact": 1.167, "end": 2.0, "dmg": 35.0, "reach": 1.9, "react": "die", "en": 0.0, "stun": 1.9, "snd": "heavy"}, 
	"el_charge": {"clip": "punch", "sp": 1.0, "contact": 1.0, "end": 1.0, "dmg": 0.0, "reach": 0.0, "react": "hit", "en": 25.0, "stun": 0.25, "snd": "whoosh"}, 
	"el_proj": {"clip": "punch", "sp": 1.2, "contact": 1.0, "end": 1.6, "dmg": 12.0, "reach": 7.0, "react": "hit", "en": 6.0, "stun": 0.8, "snd": "heavy"}, 
	"el_def": {"clip": "punch", "sp": 1.0, "contact": 1.0, "end": 1.0, "dmg": 0.0, "reach": 0.0, "react": "hit", "en": 3.0, "stun": 0.3, "snd": "block"}, 
	"el_hold": {"clip": "n_hook", "sp": 1.4, "contact": 1.0, "end": 1.5, "dmg": 6.0, "reach": 2.1, "react": "hit", "en": 6.0, "stun": 1.6, "snd": "punch"}, 
}

class F:
	var air_clip: = false
	var rs: = 1.0
	var air: = 0.0
	var sk: Skeleton3D
	var feet: = []
	var head_b: = -1
	var arm_l: = -1
	var arm_r: = -1
	var talk_until: = 0.0
	var talk_seed: = 0.0
	var root: Node3D
	var ap: AnimationPlayer
	var id: = ""
	var nm: = ""
	var hp: = 100.0
	var low_said: = false
	var en: = 35.0
	var x: = 0.0
	var z: = -2.0
	var kbv: = Vector2.ZERO
	var face: = 1
	var st: = "idle"
	var wd_st: = ""
	var wd_t: = 0.0
	var cur: = ""
	var move: = ""
	var hit_done: = false
	var stun: = 0.0
	var down_t: = 0.0
	var kb: = 0.0
	var yaw: = 0.0
	var blocking: = false
	var power: = 1.0
	var spd: = 1.0
	var reach: = 1.0
	var def: = 1.0
	var ai: = false
	var ai_t: = 0.0
	var netc: = false
	var lsp: = 1.0
	var hprev: = 100.0
	var intent: = {"mv": Vector2.ZERO, "atk": "", "block": false}
	var wins: = 0
	var posed: = false
	var strike_b: = []
	var contact_pt: = Vector3.ZERO
	var gap_min: = 99.0

var camz_flag: bool = false
var gen_flag: bool = false
var gen_coast: bool = false
var gate_pos: = Vector3.ZERO
var env: Environment
var cam: Camera3D
var world: Node3D
var ui: CanvasLayer
var scr: = {}
var mode: = "menu"
var pick_char: = "ely"
var pick_opp: = ""
const RELAY: = "https://shadowclash-relay.boydairy700.workers.dev"
const RELAY_WS: = "wss://shadowclash-relay.boydairy700.workers.dev"
var net: = {"token": "", "u": "", "fid": "", "ws": null, "room": "", "host": false, "on": false, "started": false, "rem": false, "ach": "", "bch": ""}
var http: HTTPRequest
var http_cb: = Callable()
var le_user: LineEdit
var le_pass: LineEdit
var net_status: Label
var lb_me: Label
var lb_rooms_v: VBoxContainer
var lb_status: Label
var rm_title: Label
var rm_rows: Array = []
var rm_ready_btn: Button
var rm_start_btn: Button
var rm_info: Label
var rm_map_btn: Button
var room_map: = -1
var rdy_me: = false
var rdy_op: = false
var op_name: = ""
var op_ch: = ""
var me_av: = 0
var op_av: = 0
var le_rname: LineEdit
var le_rpw: LineEdit
var bot_diff: = 1
var fight_paused: = false
var pause_ui: Control
var pause_qbtns: = []
var cards_opp: = {}
var diff_btns: = []
var force_opp: = ""
var pick_arena: = 4
var rolled: = ""
var rand_cycle_t: = 0.0
var fa: F
var fb: F
var freeze: = 0.0
var vol_music: = 0.8
var vol_sfx: = 0.9
var vol_voice: = 0.5
var quality: = 1
var _ts_t: = 0.0
var shake: = 0.0
var kick: = Vector3.ZERO
var cam_back_add: = 0.0
var cap_clean: = false
var fov_kick: = 0.0
var round_n: = 1
var tally_a: = 0
var pose_row: HBoxContainer
var pose_pick: = -1

const POSES: = ["vic_flex", "vic_roar", "vic_cheer", "vic_victory", "vic_boxtaunt"]
func apply_win_pose():
	if fa == null or not is_instance_valid(fa) or fa.ap == null: return
	var k: = pose_pick
	if k < 0: k = randi() % POSES.size()
	var nm: String = POSES[k]
	if not fa.ap.has_animation(nm): nm = "n_upper"
	fa.ap.speed_scale = 1.0
	play(fa, nm, 1.0, 0.25)
	fa.posed = true
	spark(Vector3(fa.x, 1.5, fa.z), false)
var sess_me: = 0
var sess_him: = 0
func score_txt() -> String:
	return ("ME %d   HIM %d" % [sess_me, sess_him]) if lang == "en" else ("أنا %d   هو %d" % [sess_me, sess_him])
func score_round(w: F):
	var me_is_a: bool = not (net.on and not net.host)
	if (w == fa) == me_is_a: sess_me += 1
	else: sess_him += 1
	sub_text.text = score_txt()
	save_game()
var tally_b: = 0
var phase: = "intro"
var phase_t: = 0.0
var round_time: = 60.0
var coins: = 300
var hud: = {}
var touch_rects: = {}
var touch_down: = {}
var touch_held: = {}
var touch_prev: = {}
var big_text: Label
var sub_text: Label
var toast: Label
var show_touch: = false
var menu_t: = 0.0
var clk: = 0.0
var pp_queued: = false
var shotq: = []
var cards_char: = {}
var cards_arena: = []
var arena_view: TextureRect
var arena_name: Label
var swipe_x: = -9999.0
var sel_labels: = {}
var arena_r: = 8.0
var stick_idx: = -1
var stick_org: = Vector2.ZERO
var stick_vec: = Vector2.ZERO
var stick_base: Panel
var stick_knob: Panel
var cam_dir: = Vector2(1, 0)


func story_film() -> void :
	_setup_keys()
	var args: = OS.get_cmdline_user_args()
	film_mode = true

	gen_flag = true
	castle_flag = true
	no_cape_flag = true
	body_override = "res://nc/armored_king.glb"
	hero_yaw_offset = PI
	pick_arena = -1
	pick_char = "ely"
	for a5 in args:
		if a5 == "--gencoast":
			gen_flag = true
			gen_coast = true
		if a5 == "--gen":
			gen_flag = true
		if a5 == "--camz":
			camz_flag = true
		if a5.begins_with("--char="):
			body_override = a5.substr(7)
			print("CHAROVERRIDE ", body_override)
		if a5 == "--castle":
			castle_flag = true
			print("CASTLE flag on")
		if a5 == "--film":
			film_mode = true
			print("FILM mode on")
		if a5 == "--nocape":
			no_cape_flag = true
			print("NOCAPE flag on")
		if a5.begins_with("--char=") and a5.contains("armored_king"):
			hero_yaw_offset = PI
			print("YAWOFF armored_king faces +z, offset PI")
		if a5.begins_with("--still="):
			still_path = a5.substr(8)
			print("STILLMODE ", still_path)
	pick_opp = "erika"
	ui.visible = false
	big_text.text = ""
	start_fight(false)
	phase = "fight"
	fa.ai = false
	fb.ai = false
	cap_clean = true
	if hud != null: hud.visible = false

	var kept: int = 0
	var hidden: int = 0
	for c in world.get_children():
		if not (c is Node3D): continue
		if fa != null and fa.sk != null and (c == fa.sk or c.is_ancestor_of(fa.sk)):
			kept += 1

			for d in c.find_children("*", "", true, false):
				if d is Sprite3D or d is GPUParticles3D or d is CPUParticles3D:
					(d as Node3D).visible = false
				elif d is MultiMeshInstance3D:
					(d as Node3D).visible = false
				elif d is MeshInstance3D and (d as MeshInstance3D).skin == null:

					(d as Node3D).visible = false
			continue
		(c as Node3D).visible = false
		hidden += 1
	print("PLAZA hid=", hidden, " kept=", kept)
	var keep3: Node3D = null
	for c in world.get_children():
		if c is Node3D and fa != null and fa.sk != null and (c == fa.sk or c.is_ancestor_of(fa.sk)):
			keep3 = c as Node3D
			break
	var ev3: Node3D = null
	if gen_flag:
		ev3 = build_terrain()
	else:
		ev3 = (load("res://env/story2/scene.gltf") as PackedScene).instantiate()
	world.add_child(ev3)
	var spot0: Vector3 = Vector3(0, 0, 0)
	var vs3: float = 90.0
	if not gen_flag:
		var vb3: = AABB()
		var vf3: = true
		for m in ev3.find_children("*", "MeshInstance3D", true, false):
			if String((m as Node).name).to_lower().contains("skybox"):
				(m as Node3D).visible = false
				continue
			var av3: AABB = (m as Node3D).global_transform * (m as MeshInstance3D).get_aabb()
			vb3 = av3 if vf3 else vb3.merge(av3)
			vf3 = false
		var big3: float = maxf(vb3.size.x, maxf(vb3.size.y, vb3.size.z))
		var k4: float = 90.0 / maxf(0.001, big3)
		ev3.scale = Vector3(k4, k4, k4)

		var mn3: = Vector3(-38021.0, -10859.5, -29582.6)
		var anorm: = Vector3(5.0, 34.0, 15.0)
		ev3.position = - (anorm + mn3 * k4)
		spot0 = scan_pick_spot(ev3, 0.0, 0.0, 7.0, 0.5)
		if "--plazaspot" in args:
			spot0 = Vector3(39.0, 0.0, 41.0)
			ev3.position.y += 8.7
			print("PLAZASPOT hardcoded, scan raised 8.7")
		if "--village" in args:
			var dsp: Vector3 = scan_dense_spot(ev3, 90.0, 1.5)
			if dsp.y > -100000000.0: spot0 = dsp
			print("VILLAGESPOT ", dsp, " using ", spot0)
		print("GROUNDSPOT found=", spot0)
		vs3 = big3 * k4
	print("PLAZA env centre=0 span=", vs3)
	fa.x = 3.8
	fa.z = 1.2
	if spot0.y > -100000000.0:
		fa.x = spot0.x
		fa.z = spot0.z
		print("GROUNDSPOT using ", fa.x, " ", fa.z, " surf=", spot0.y)
	if gen_flag:
		fa.x = 3.8
		fa.z = 0.0
	if film_mode:

		arena_r = 100000.0
		fa.x = -14.0
		fa.z = 1.4 * sin(fa.x * 0.075)
		print("FILM start ", fa.x, " ", fa.z)
	fa.st = "idle"
	fb.x = fa.x + 400.0
	fb.z = fa.z + 400.0
	story_mode = true
	story_t = 0.0
	story_ground = 0.0
	story_span = vs3
	var we5: = WorldEnvironment.new()
	var en5: = Environment.new()
	en5.background_mode = Environment.BG_SKY
	var sk5: = Sky.new()
	var p5: = ProceduralSkyMaterial.new()
	p5.sky_top_color = Color(0.16, 0.31, 0.56)
	p5.sky_horizon_color = Color(0.88, 0.68, 0.48)
	p5.ground_horizon_color = Color(0.34, 0.42, 0.5)
	p5.sun_angle_max = 30.0
	sk5.sky_material = p5
	en5.sky = sk5
	en5.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	en5.ambient_light_color = Color(0.55, 0.66, 0.85)
	en5.ambient_light_energy = 0.45
	en5.tonemap_exposure = 0.92
	en5.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	en5.fog_enabled = true
	en5.fog_light_color = Color(0.8, 0.66, 0.5) if gen_flag else Color(0.58, 0.68, 0.8)
	en5.fog_density = 0.0018 if gen_flag else 0.0022
	we5.environment = en5
	add_child(we5)

	for wen in get_tree().root.find_children("*", "WorldEnvironment", true, false):
		if wen != we5:
			(wen as WorldEnvironment).environment = null
			print("PLAZA dropped env ", wen.get_path())

	var sea5: = MeshInstance3D.new()
	var pm5: = PlaneMesh.new()
	pm5.size = Vector2(6000, 6000)
	sea5.mesh = pm5
	var smat5: = StandardMaterial3D.new()
	smat5.albedo_color = Color(0.045, 0.115, 0.215)
	smat5.roughness = 0.12
	smat5.metallic = 0.35
	sea5.material_override = smat5
	sea5.position = Vector3(0, -8.4, 0) if gen_flag else Vector3(0, -18.0, 0)
	world.add_child(sea5)
	var sun5: = DirectionalLight3D.new()
	sun5.light_energy = 1.75 if gen_flag else 2.8
	sun5.light_color = Color(1.0, 0.6, 0.32)
	sun5.rotation = Vector3(-0.085, 1.3, 0)
	sun5.shadow_enabled = true
	sun5.shadow_bias = 0.12
	sun5.shadow_normal_bias = 2.5
	sun5.light_angular_distance = 1.5
	world.add_child(sun5)
	for lt in get_tree().root.find_children("*", "DirectionalLight3D", true, false):
		if lt != sun5:
			(lt as DirectionalLight3D).visible = false
			print("PLAZA dropped light ", lt.get_path())
	var cap5: = Label.new()
	var cf5: FontFile = load("res://ui/cairo.ttf")
	cap5.add_theme_font_override("font", cf5)
	cap5.add_theme_font_size_override("font_size", 42)
	cap5.add_theme_color_override("font_color", Color(0.97, 0.95, 0.9, 1.0))
	cap5.add_theme_color_override("font_outline_color", Color(0.04, 0.03, 0.05, 0.95))
	cap5.add_theme_constant_override("outline_size", 10)
	cap5.text = "في الظل، تبدأ كل حكاية."
	cap5.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cap5.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	cap5.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	cap5.offset_top = -118
	cap5.offset_bottom = -26
	cap5.offset_left = 60
	cap5.offset_right = -60
	var cl5: = CanvasLayer.new()
	cl5.layer = 12
	add_child(cl5)
	var cr5: = Control.new()
	cr5.set_anchors_preset(Control.PRESET_FULL_RECT)
	cr5.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cl5.add_child(cr5)
	cr5.add_child(cap5)
	cap_node = cap5
	print("PLAZA scene up")
	var pose_name: = ""
	print("ANIMLIBS ", fa.ap.get_animation_library_list() if fa.ap != null else [])
	var walk_name: String = anim_pick(fa.ap, "walk")
	var walk_ok: bool = walk_name != ""
	var idle_name: String = anim_pick(fa.ap, "idle")
	var clip_len: float = 14.0 if film_mode else (8.0 if ("--walk" in args) else 5.0)
	var probed: bool = false
	var walk_from: Vector3 = Vector3(fa.x, 0, fa.z)
	print("CLIP walk_anim=", walk_ok, " walk_name=", walk_name, " idle_name=", idle_name, " list=", fa.ap.get_animation_list() if fa.ap != null else [], " len=", clip_len)
	var T8: = 0.0
	var step8: float = 1.0 / 12.0 if film_mode else 1.0 / 30.0
	while T8 < clip_len:
		await get_tree().create_timer(1.0 / 30.0, true, false, true).timeout
		T8 += step8
		story_t = T8
		cap5.modulate.a = 1.0
		if not probed and T8 > 0.7:
			probed = true
			var gro: Node3D = ev3.get_node_or_null("GenTerrain")
			var gr: Node3D = null
			for c9 in ev3.get_children():
				if c9 is Node3D and (c9 as Node3D).get_child_count() > 0 and String(c9.name).begins_with("@"):
					pass
			for c9 in ev3.get_children():
				if c9 is Node3D:
					for m9 in (c9 as Node3D).find_children("*", "MeshInstance3D", true, false):
						var mm9: = m9 as MeshInstance3D
						var ab9: AABB = mm9.global_transform * mm9.get_aabb()
						if ab9.size.y > 5.0:
							print("BIGMESH ", mm9.get_path(), " size=", ab9.size, " centre=", ab9.get_center(), " vis=", mm9.is_visible_in_tree())
							gr = c9 as Node3D
							break
				if gr != null: break
			print("GATEPOS ", gate_pos, " cam=", cam.global_transform.origin)
			if fa.sk != null:
				for bn in ["mixamorig_LeftFoot", "mixamorig_RightFoot"]:
					var bi: int = fa.sk.find_bone(bn)
					if bi < 0:
						print("SURF no bone ", bn)
						continue
					var fp: Vector3 = fa.sk.global_transform * fa.sk.get_bone_global_pose(bi).origin
					var best_y: float = -1000000000.0
					var best_tex: bool = false
					var hits: int = 0
					for m in ev3.find_children("*", "MeshInstance3D", true, false):
						var mm: = m as MeshInstance3D
						if mm.mesh == null or not mm.visible: continue
						var gt: Transform3D = mm.global_transform
						for si in mm.mesh.get_surface_count():
							var arr: Array = mm.mesh.surface_get_arrays(si)
							var vs: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
							var idx: PackedInt32Array = arr[Mesh.ARRAY_INDEX]
							if vs.size() < 3: continue
							var mat: = mm.get_active_material(si) as StandardMaterial3D
							var texd: bool = mat != null and mat.albedo_texture != null
							var cnt: int = idx.size()
							var t: int = 0
							while t + 2 < cnt:
								var a: Vector3 = gt * vs[idx[t]]
								var b: Vector3 = gt * vs[idx[t + 1]]
								var c: Vector3 = gt * vs[idx[t + 2]]
								if absf((a.x + b.x + c.x) / 3.0 - fp.x) < 0.3 and absf((a.z + b.z + c.z) / 3.0 - fp.z) < 0.3:
									hits += 1
									var cy: float = (a.y + b.y + c.y) / 3.0
									if cy > best_y:
										best_y = cy
										best_tex = texd
								t += 36
					print("SURF ", bn, " foot_y=", fp.y, " surf_y=", best_y, " gap=", fp.y - best_y, " textured=", best_tex, " tris=", hits)
		Engine.time_scale = 1.0
		big_text.text = ""
		if hud != null: hud.visible = false
		for c in world.get_children():
			if not (c is Node3D): continue
			if c == keep3 or c == ev3 or c == sun5 or c == sea5: continue
			if (c as Node3D).visible: (c as Node3D).visible = false
		if fa.ap != null:
			if pose_name == "":
				if idle_name != "": pose_name = idle_name
				for cand in ["talk_b", "talk_a"]:
					if fa.ap.has_animation(cand):
						pose_name = cand
						break
				print("PLAZA pose=", pose_name)

				if body_override != "" and fa.ap.has_animation("idle"):
					pose_name = "idle"
					print("POSE override -> shared idle")
			var want_a: String = pose_name
			if "--walk" in args and walk_ok:
				var walking: bool = T8 >= 0.8 and T8 < 5.4
				want_a = walk_name if walking else pose_name
				if walking and not film_mode:
					var step: float = 1.4 * step8
					var sl: float = 1.4 * 0.075 * cos(fa.x * 0.075)
					var inv: float = 1.0 / sqrt(1.0 + sl * sl)
					fa.x -= step * inv
					fa.z -= sl * step * inv
					if fa.root != null:
						var gy3: float = terrain_h(fa.x, fa.z)
						fa.root.position = Vector3(fa.x, gy3, fa.z)
						fa.root.rotation.y = atan2(-1.0, - sl) + hero_yaw_offset
					story_ground = terrain_h(fa.x, fa.z)
			if want_a != "":
				if fa.ap.current_animation != want_a: fa.ap.play(want_a, 0.25)
				fa.ap.speed_scale = 0.9 if want_a == walk_name else 0.85
		if film_mode:
			film_t = T8
			if not cut_logged and T8 >= 8.0:
				cut_logged = true
				var hv: bool = fa.root.visible if fa.root != null else false
				var hp: Vector3 = fa.root.global_position if fa.root != null else Vector3.ZERO
				var gp: Vector3 = Vector3.ZERO
				var gv: bool = false
				if guard_nodes.size() > 0:
					gp = (guard_nodes[0] as Node3D).global_position
					gv = (guard_nodes[0] as Node3D).is_visible_in_tree()
				print("CUT hero=", hp, " vis=", hv, " in_tree=", fa.root.is_visible_in_tree() if fa.root != null else false, " guard0=", gp, " guardvis=", gv, " cam=", cam.global_position)
			var wa3: float = clampf((T8 - 0.8) / 4.6, 0.0, 1.0)
			var we3: float = wa3 * wa3 * (3.0 - 2.0 * wa3)
			fa.x = lerpf(-14.0, -20.0, we3)
			fa.z = 1.4 * sin(fa.x * 0.075)
			if fa.root != null:
				fa.root.position = Vector3(fa.x, terrain_h(fa.x, fa.z), fa.z)
				var sl3: float = 1.4 * 0.075 * cos(fa.x * 0.075)
				fa.root.rotation.y = atan2(-1.0, - sl3) + hero_yaw_offset
			story_ground = terrain_h(fa.x, fa.z)

			if T8 > 5.4 and guard_nodes.size() > 0:
				var gp: float = clampf((T8 - 5.4) / 1.8, 0.0, 1.0)
				var ge: float = gp * gp * (3.0 - 2.0 * gp)
				for gi in guard_nodes.size():
					var gn3: Node3D = guard_nodes[gi]
					var gb3: Vector3 = guard_base[gi]
					gn3.position = Vector3(gb3.x + 1.7 * ge, gb3.y, gb3.z)

			var sub3: String = ""
			if T8 >= 8.0 and T8 < 10.2:
				sub3 = "حارس: توقف. لا أحد يدخل بعد المغيب."
			elif T8 >= 10.2 and T8 < 12.3:
				sub3 = "إيلي: لا أبحث عن مأوى. أبحث عن الذي أخذ عائلتي."
			elif T8 >= 12.3:
				sub3 = "حارس (يهمس): إذن أنت ميت يمشي على قدمين. اذهب إلى الزعيم…"
			if cap_node != null:
				cap_node.text = sub3
				cap_node.visible = sub3 != ""
		if still_path != "" and not still_done and T8 > 2.0:
			still_done = true
			await RenderingServer.frame_post_draw
			var si2: Image = get_viewport().get_texture().get_image()
			si2.save_png(still_path)
			print("STILL saved ", still_path, " size=", si2.get_width(), "x", si2.get_height())
	print("WALK from=", walk_from, " to=", Vector3(fa.x, 0.0, fa.z), " dist=", Vector2(fa.x - walk_from.x, fa.z - walk_from.z).length())
	print("PLAZA done")
	story_to_fight()

func _ready():
	var args: = OS.get_cmdline_user_args()
	print("ARGS ", args)
	show_touch = DisplayServer.is_touchscreen_available() or OS.has_feature("android") or ("--touch" in args)
	if "--topdown" in args:
		var evT: Node3D = (load("res://env/story2/scene.gltf") as PackedScene).instantiate()
		add_child(evT)
		var vbT: = AABB()
		var vfT: = true
		for m in evT.find_children("*", "MeshInstance3D", true, false):
			if String((m as Node).name).to_lower().contains("skybox"):
				(m as Node3D).visible = false
				continue
			var avT: AABB = (m as Node3D).global_transform * (m as MeshInstance3D).get_aabb()
			vbT = avT if vfT else vbT.merge(avT)
			vfT = false
		var bigT: float = maxf(vbT.size.x, maxf(vbT.size.y, vbT.size.z))
		var kT: float = 90.0 / maxf(0.001, bigT)
		evT.scale = Vector3(kT, kT, kT)
		var mnT: = Vector3(-38021.0, -10859.5, -29582.6)
		evT.position = - ((Vector3(5.0, 34.0, 15.0)) + mnT * kT)
		var weT: = WorldEnvironment.new()
		var enT: = Environment.new()
		enT.background_mode = Environment.BG_COLOR
		enT.background_color = Color(0.05, 0.05, 0.06)
		enT.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		enT.ambient_light_color = Color(0.75, 0.78, 0.85)
		enT.ambient_light_energy = 1.0
		weT.environment = enT
		add_child(weT)
		var camT: = Camera3D.new()
		camT.projection = Camera3D.PROJECTION_ORTHOGONAL
		camT.size = 90.0
		camT.position = Vector3(0, 200, 0)
		camT.rotation_degrees = Vector3(-90, 0, 0)
		camT.current = true
		add_child(camT)
		print("TOPDOWN span=", camT.size, " centre=(0,0) covers x/z -45..45")
		var tT: = 0.0
		while tT < 1.0:
			await get_tree().create_timer(1.0 / 20.0, true, false, true).timeout
			tT += 1.0 / 20.0
		print("TOPDOWN done")
		get_tree().quit()
		return
	if "--lineup" in args:
		var ids: = ["soldier", "erika", "ely", "eve"]
		var paths2: Array = []
		if "--newchars" in args:
			ids = []
			paths2 = ["res://nc/old_king.glb", "res://nc/knight_cape.glb", "res://nc/armored_king.glb", "res://nc/assassin.glb"]
		var weL: = WorldEnvironment.new()
		var enL: = Environment.new()
		enL.background_mode = Environment.BG_COLOR
		enL.background_color = Color(0.09, 0.1, 0.12)
		enL.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		enL.ambient_light_color = Color(0.55, 0.6, 0.7)
		enL.ambient_light_energy = 0.75
		enL.tonemap_mode = Environment.TONE_MAPPER_FILMIC
		enL.tonemap_exposure = 1.0
		weL.environment = enL
		add_child(weL)

		var keyL: = DirectionalLight3D.new()
		keyL.light_energy = 2.6
		keyL.light_color = Color(1.0, 0.95, 0.88)
		keyL.rotation = Vector3(-0.55, 0.55, 0)
		keyL.shadow_enabled = true
		add_child(keyL)
		var fillL: = DirectionalLight3D.new()
		fillL.light_energy = 0.9
		fillL.light_color = Color(0.62, 0.74, 1.0)
		fillL.rotation = Vector3(-0.35, -1.05, 0)
		add_child(fillL)
		for wen2 in get_tree().root.find_children("*", "WorldEnvironment", true, false):
			if wen2 != weL:
				(wen2 as WorldEnvironment).environment = null
		for lt2 in get_tree().root.find_children("*", "DirectionalLight3D", true, false):
			if lt2 == keyL or lt2 == fillL: continue
			(lt2 as DirectionalLight3D).visible = false
		var floorL: = MeshInstance3D.new()
		var pmL: = PlaneMesh.new()
		pmL.size = Vector2(40, 12)
		floorL.mesh = pmL
		var fmatL: = StandardMaterial3D.new()
		fmatL.albedo_color = Color(0.16, 0.17, 0.19)
		fmatL.roughness = 0.9
		floorL.material_override = fmatL
		add_child(floorL)
		var camL: = Camera3D.new()
		camL.projection = Camera3D.PROJECTION_ORTHOGONAL
		camL.size = 4.4
		camL.position = Vector3(2.4, 1.05, 12.0)
		camL.look_at(Vector3(2.4, 1.05, 0.0))
		camL.current = true
		add_child(camL)
		var labels: Array = []
		for i in range(maxi(ids.size(), paths2.size())):
			var cid2: String = String(ids[i]) if i < ids.size() else ""
			var src3: String = String(CH[cid2].body) if cid2 != "" else String(paths2[i])
			var n3: Node3D = (load(src3) as PackedScene).instantiate()
			add_child(n3)
			var ab3: = AABB()
			var f3: = true
			for m3 in n3.find_children("*", "MeshInstance3D", true, false):
				var mi3: = m3 as MeshInstance3D
				if mi3.mesh == null: continue
				var a3: AABB = mi3.global_transform * mi3.get_aabb()
				ab3 = a3 if f3 else ab3.merge(a3)
				f3 = false
			var bh3: float = body_height(n3)
			var hgt: float = ab3.size.y
			if hgt < 0.3 or hgt > 6.0: hgt = bh3 if bh3 > 0.3 else 1.8
			var sc3: float = clampf(1.8 / hgt, 0.2, 6.0)
			n3.scale = Vector3(sc3, sc3, sc3)
			var x3: float = float(i) * 1.6
			n3.position = Vector3(x3 - ab3.get_center().x * sc3, 0.0, 0.0)
			var yaw3: float = 0.0
			if String(src3).contains("old_king"): yaw3 = - PI * 0.55
			if String(src3).contains("armored_king"): yaw3 = PI
			n3.rotation.y = yaw3
			labels.append([cid2, src3, x3])
			print("LINEUP ", src3, " h=", hgt, " sc=", sc3)
		var tL: = 0.0
		while tL < 1.4:
			await get_tree().create_timer(1.0 / 30.0, true, false, true).timeout
			tL += 1.0 / 30.0
		print("LINEUP done")
		get_tree().quit()
		return
	if "--dumpworld" in args:
		start_fight(false)
		await get_tree().process_frame
		await get_tree().process_frame
		for mi in world.find_children("*", "MeshInstance3D", true, false):
			var m: MeshInstance3D = mi
			var mat: Material = m.get_active_material(0) if m.mesh != null and m.mesh.get_surface_count() > 0 else null
			var col: = Color(1, 1, 1)
			var tr: = 0
			if mat is StandardMaterial3D:
				col = (mat as StandardMaterial3D).albedo_color
				tr = (mat as StandardMaterial3D).transparency
			var ab: AABB = m.global_transform * m.get_aabb()
			if ab.size.y > 1.2 or tr > 0:
				print("WORLDMESH ", m.name, " col=", col, " transp=", tr, " pos=", ab.position, " size=", ab.size)
		get_tree().quit()
		return
	if "--rosterclips" in args:
		await get_tree().process_frame
		var ids: Array = CH.keys()
		ids.sort()
		var t_all: int = Time.get_ticks_msec()
		for rid in ids:
			var t0: int = Time.get_ticks_msec()
			var fr: F = make_fighter(String(rid), Vector3(0, 0, -2), 0.0)
			var ms: int = Time.get_ticks_msec() - t0
			var cl: Array = fr.ap.get_animation_list() if fr.ap != null else []
			print("ROSTERCLIP ", rid, " clips=", cl.size(), " ms=", ms, " list=", cl)
			fr.root.queue_free()
		print("ROSTERCLIP total_ms=", Time.get_ticks_msec() - t_all, " fighters=", ids.size())
		get_tree().quit()
		return
	if "--animreport" in args:
		for extra in ["res://mx/hunyuan_paladin.glb"]:
			if not ResourceLoader.exists(extra):
				print("ANIMEXTRA ", extra, " MISSING")
				continue
			var nx: Node = (load(extra) as PackedScene).instantiate()
			var apx: = find_anim(nx)
			var skx: = find_skel(nx)
			var clx: Array = apx.get_animation_list() if apx != null else []
			print("ANIMEXTRA ", extra, " | clips=", clx.size(), " | skel=", skx != null, " | all=", ", ".join(clx))
			nx.free()
		for cid in CH.keys():
			var C2: Dictionary = CH[cid]
			var path2: String = String(C2.body)
			if not ResourceLoader.exists(path2):
				print("ANIM ", cid, " | ", C2.name, " | MISSING ", path2)
				continue
			var n2: Node = (load(path2) as PackedScene).instantiate()
			var ap2: = find_anim(n2)
			var sk2: = find_skel(n2)
			var clips: Array = []
			if ap2 != null: clips = ap2.get_animation_list()
			var low: Array = []
			for cl in clips: low.append(String(cl).to_lower())
			var has: = func(k: String) -> bool:
				for l2 in low:
					if String(l2) == k: return true
				return false
			var lens: Array = []
			if ap2 != null:
				for cl2 in clips:
					var an2: Animation = ap2.get_animation(String(cl2))
					lens.append(String(cl2) + ":" + str(snappedf(an2.length, 0.01)) + "s")
			print("ANIM ", cid, " | ", C2.name, " | clips=", clips.size(), " | skel=", sk2 != null, " | idle=", has.call("idle"), " walk=", has.call("walk"), " run=", has.call("run"), " sit=", has.call("sit"), " talk=", has.call("talk"), " | lens=", ", ".join(lens))
			n2.free()
		get_tree().quit()
		return
	load_save()
	for qa in OS.get_cmdline_user_args():
		if qa.begins_with("--q="): quality = int(qa.substr(4))
		if qa.begins_with("--diff="): bot_diff = int(qa.substr(7))
		if qa.begins_with("--shot="):
			for part in qa.substr(7).split(";"):
				var pp: = part.split("@")
				if pp.size() == 2: shotq.append([float(pp[0]), pp[1], -1])
	setup_inputs()
	get_viewport().msaa_3d = Viewport.MSAA_DISABLED
	if "--q" in args: pass
	if OS.has_feature("android"):
		get_viewport().scaling_3d_scale = 0.75
		Engine.max_fps = 60
	cam = Camera3D.new()
	cam.fov = 48
	add_child(cam)
	var we: = WorldEnvironment.new()
	env = Environment.new()
	env.background_mode = Environment.BG_SKY
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.4, 0.42, 0.55)
	env.ambient_light_energy = 0.8
	we.environment = env
	add_child(we)
	var sun: = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-50, -30, 0)
	sun.light_energy = 0.7
	add_child(sun)
	if "--ar" in args: lang = "ar"
	if "--eng" in args: lang = "en"
	ui = CanvasLayer.new()
	add_child(ui)
	build_ui()
	var th: = Theme.new()
	var ff: Font = load("res://ui/cinzel.ttf")
	th.default_font = ff
	for k in scr:
		if scr[k] is Control: scr[k].theme = th
	toast.theme = th
	refresh_lang()
	get_viewport().size_changed.connect(layout_touch)
	get_viewport().size_changed.connect(fit_all)
	if "--p3" in args:
		await make_3p()
		get_tree().quit()
		return
	if "--boyshot" in args:
		await make_boyshot()
		get_tree().quit()
		return
	if "--shots" in args:
		await make_shots()
		get_tree().quit()
		return
	for sa in args:
		if sa.begins_with("--shot="):
			shotq.append([float(sa.substr(7)), "/home/sandbox/cap/shot_%d.png" % int(float(sa.substr(7))), -1, 2])
	if "--newchar" in args:
		game_mode = "powered"
		set_lang("ar")
		pick_char = "wiz"
		force_opp = "ely"
		show_menu()
		title_dismiss()
		start_fight(true)
		await get_tree().create_timer(4.0, true, false, true).timeout
		print("DBGPOS fa=", fa.x, ",", fa.z, " scale=", fa.root.scale, " fb=", fb.x, ",", fb.z, " cam=", cam.position)
		return
	var _fxwant: = ""
	for qa2 in args:
		if String(qa2).begins_with("--fxclip="): _fxwant = String(qa2).substr(9)
	if _fxwant != "":
		var want: = _fxwant
		game_mode = "powered"
		set_lang("ar")
		pick_char = "ely"
		force_opp = "erika"
		show_menu()
		title_dismiss()
		start_fight(false)
		for c in ui.get_children():
			if c is Control and c != scr["hud"] and c != scr["touch"] and c != toast:
				c.visible = false
		el_pick = 3 if want == "air" else (2 if want == "earth" else (1 if want == "fire" else 0))
		await get_tree().create_timer(2.2, true, false, true).timeout
		start_attack(fa, "el_proj")
		await get_tree().create_timer(2.2, true, false, true).timeout
		get_tree().quit()
		return
	if "--elduo" in args:
		game_mode = "powered"
		set_lang("ar")
		pick_char = "kachujin"
		force_opp = "brute"
		show_menu()
		title_dismiss()
		start_fight(false)
		for c in ui.get_children():
			if c is Control and c != scr["hud"] and c != scr["touch"] and c != toast:
				c.visible = false
		await get_tree().create_timer(2.2, true, false, true).timeout
		start_attack(fa, "el_proj")
		await get_tree().create_timer(1.5, true, false, true).timeout
		start_attack(fb, "el_proj")
		await get_tree().create_timer(1.5, true, false, true).timeout
		get_tree().quit()
		return
	if "--fxset" in args:
		game_mode = "powered"
		set_lang("ar")
		pick_char = "ely"
		force_opp = "erika"
		show_menu()
		title_dismiss()
		start_fight(false)
		for c in ui.get_children():
			if c is Control and c != scr["hud"] and c != scr["touch"] and c != toast:
				c.visible = false
		await get_tree().create_timer(2.0, true, false, true).timeout
		for wi in [3, 2, 1, 0]:
			el_pick = wi
			fa.st = "idle"
			fa.move = ""
			fa.hit_done = false
			fa.en = 100.0
			await get_tree().process_frame
			start_attack(fa, "el_proj")
			await get_tree().create_timer(2.2, true, false, true).timeout
		get_tree().quit()
		return
	if "--elsheet" in args:
		game_mode = "powered"
		set_lang("en")
		clear_world()
		build_arena(cur_arena())
		var eids: Array = ["kachujin", "evej", "brute", "kate"]
		var exs: Array = [-2.55, -0.85, 0.85, 2.55]
		for ei in eids.size():
			var ef: F = make_fighter(String(eids[ei]), Vector3(float(exs[ei]), 0, -2.0), 0.0)
			print("ELSHOT ", eids[ei], " x=", ef.x, " z=", ef.z, " root=", ef.root.position, " kids=", ef.root.get_child_count(), " meshes=", ef.root.find_children("*", "MeshInstance3D", true, false).size())
			if ef.ap.has_animation("idle"):
				ef.ap.play("idle")
		set_hud_visible(false)
		for c in ui.get_children():
			if c is Control:
				c.visible = false
		await get_tree().create_timer(1.4, true, false, true).timeout
		cam.current = true
		cam.position = Vector3(0, 1.45, 5.6)
		cam.look_at(Vector3(0, 1.0, -2.0), Vector3.UP)
		print("ELCAM before=", cam.position)
		await get_tree().create_timer(0.4, true, false, true).timeout
		cam.position = Vector3(0, 1.45, 5.6)
		cam.look_at(Vector3(0, 1.0, -2.0), Vector3.UP)
		print("ELCAM after=", cam.position)
		get_tree().quit()
		return
	if "--castlen" in args:
		game_mode = "powered"
		set_lang("en")
		clear_world()
		build_arena(cur_arena())
		for sid in ["soldier", "michelle", "king", "knight", "ely", "erika"]:
			clear_world()
			build_arena(cur_arena())
			var cf: F = make_fighter(String(sid), Vector3(0, 0, 0), 0.0)
			var line: String = String(sid) + ":"
			for cn in ["cast_air", "cast_earth", "cast_fire", "cast_water"]:
				if cf.ap.has_animation(cn):
					line += " %s=%.3f" % [cn, cf.ap.get_animation(cn).length]
				else:
					line += " %s=MISSING" % cn
			print("CASTLEN ", line)
			cf.queue_free()
		get_tree().quit()
		return
	if "--sheet" in args:
		game_mode = "powered"
		set_lang("ar")
		clear_world()
		build_arena(cur_arena())
		var sids: Array = ["soldier", "michelle", "king", "knight", "ely", "erika"]
		var xs: Array = [-2.7, -1.62, -0.54, 0.54, 1.62, 2.7]
		for si in sids.size():
			var sf: F = make_fighter(String(sids[si]), Vector3(float(xs[si]), 0, -2.0), 0.0)
			if sf.ap.has_animation("idle"):
				sf.ap.play("idle")
		set_hud_visible(false)
		for c in ui.get_children():
			if c is Control:
				c.visible = false
		await get_tree().create_timer(1.2, true, false, true).timeout
		cam.current = true
		cam.position = Vector3(0, 1.36, 2.95)
		cam.look_at(Vector3(0, 1.02, -2.0), Vector3.UP)
		await get_tree().create_timer(0.2, true, false, true).timeout
		cam.position = Vector3(0, 1.36, 2.95)
		cam.look_at(Vector3(0, 1.02, -2.0), Vector3.UP)
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/sheet5.png")
		print("SHEET5 done")
		get_tree().quit()
		return
	if "--pufftest" in args:
		game_mode = "powered"
		set_lang("ar")
		pick_char = "ely"
		force_opp = "erika"
		start_fight(false)
		set_hud_visible(false)
		for c in ui.get_children():
			if c is Control:
				c.visible = false
		await get_tree().create_timer(0.8, true, false, true).timeout
		var tp: Vector3 = Vector3(0.9, 1.1, -2.0)
		_puff(tp, 1.0, 2.6, Color(0.66, 0.57, 0.44, 0.9), 6.0, _tex_puff())
		var mi2: = MeshInstance3D.new()
		var q2: = QuadMesh.new()
		q2.size = Vector2(1, 1)
		mi2.mesh = q2
		mi2.material_override = _alpha_mat(_tex_puff(), Color(1, 0, 1, 1))
		mi2.position = tp + Vector3(1.6, 0, 0)
		mi2.scale = Vector3.ONE * 1.6
		world.add_child(mi2)
		print("PUFFTEST tex=", _tex_puff(), " mat=", mi2.material_override)
		await get_tree().create_timer(1.2, true, false, true).timeout
		cam.current = true
		cam.position = tp + Vector3(0, 0.2, 3.4)
		cam.look_at(tp, Vector3.UP)
		await get_tree().create_timer(0.2, true, false, true).timeout
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/pufftest.png")
		print("PUFFTEST done")
		get_tree().quit()
		return
	if "--ports" in args:
		game_mode = "powered"
		set_lang("ar")
		var ids: Array = ["soldier", "michelle", "king", "knight"]
		for id2 in ids:
			clear_world()
			build_arena(cur_arena())
			var pf: F = make_fighter(String(id2), Vector3(0, 0, 0), 0.0)
			if pf.ap.has_animation("idle"):
				pf.ap.play("idle")
			set_hud_visible(false)
			for c in ui.get_children():
				if c is Control:
					c.visible = false
			await get_tree().create_timer(1.0, true, false, true).timeout
			cam.current = true
			var hb: int = pf.sk.find_bone("Head")
			if hb < 0:
				hb = pf.sk.find_bone("mixamorig_Head")
			var hx: Vector3 = pf.sk.global_transform * pf.sk.get_bone_global_pose(hb).origin
			cam.position = hx + Vector3(0, 0.06, 0.92)
			cam.look_at(hx + Vector3(0, -0.02, 0), Vector3.UP)
			await get_tree().create_timer(0.15, true, false, true).timeout
			cam.position = hx + Vector3(0, 0.06, 0.92)
			cam.look_at(hx + Vector3(0, -0.02, 0), Vector3.UP)
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/port_%s.png" % id2)
			print("PORT ", id2, " head=", hx)
		get_tree().quit()
		return
	if "--tri" in args:
		game_mode = "powered"
		set_lang("ar")
		pick_char = "soldier"
		force_opp = "michelle"
		start_fight(false)
		var f3: F = make_fighter("ely", Vector3(0, 0, 0), 0.0)
		if f3.ap.has_animation("idle"):
			f3.ap.play("idle")
		fa.root.position = Vector3(-1.55, 0, 0.15)
		fb.root.position = Vector3(1.55, 0, 0.15)
		f3.root.position = Vector3(0, 0, 0.0)
		set_hud_visible(false)
		for c in ui.get_children():
			if c is Control:
				c.visible = false
		await get_tree().create_timer(1.0, true, false, true).timeout
		cam.current = true
		cam.position = Vector3(0, 1.75, 3.3)
		cam.look_at(Vector3(0, 0.95, 0), Vector3.UP)
		await get_tree().create_timer(0.25, true, false, true).timeout
		cam.position = Vector3(0, 1.75, 3.3)
		cam.look_at(Vector3(0, 0.95, 0), Vector3.UP)
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/tri.png")
		print("TRISHOT done")
		get_tree().quit()
		return
	if "--mixsheet" in args:
		game_mode = "powered"
		set_lang("ar")
		var shots: = [["soldier", "michelle", "/home/sandbox/cap/mix_0.png"], ["soldier", "ely", "/home/sandbox/cap/mix_1.png"], ["michelle", "ely", "/home/sandbox/cap/mix_2.png"]]
		for sh in shots:
			pick_char = String(sh[0])
			force_opp = String(sh[1])
			start_fight(false)
			for c in ui.get_children():
				if c is Control and c != scr["hud"] and c != scr["touch"] and c != toast:
					c.visible = false
			await get_tree().create_timer(1.1, true, false, true).timeout
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png(String(sh[2]))
			print("MIXSHOT ", sh[2])
		get_tree().quit()
		return
	if "--casttest" in args:
		game_mode = "powered"
		set_lang("ar")
		pick_char = "eve"
		force_opp = "erika"
		show_menu()
		title_dismiss()
		start_fight(false)
		await get_tree().create_timer(2.6, true, false, true).timeout
		print("LIB ", fa.ap.get_animation_list())
		for i in el_names.size():
			el_pick = i
			start_attack(fa, "el_proj")
			print("PLAY i=", i, " cur=", fa.cur, " move=", fa.move, " anim=", fa.ap.current_animation, " len=", fa.ap.current_animation_length)
			await get_tree().create_timer(0.58, true, false, true).timeout
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/cast_%d.png" % i)
			await get_tree().create_timer(1.3, true, false, true).timeout
		get_tree().quit()
		return
	if "--modes" in args:
		show_menu()
		title_dismiss()
		show_modes()
		return
	if "--storytest" in args:
		show_menu()
		title_dismiss()
		story_begin()
		return
	if "--onlineshot" in args:
		show_menu()
		online_entry()
		return
	if "--net" in args:
		var nu: = ""
		var np: = ""
		var nr: = "dojo"
		var npw: = "dark"
		var nch: = "ely"
		for a in args:
			if a.begins_with("--netu="): nu = a.substr(7)
			if a.begins_with("--netp="): np = a.substr(7)
			if a.begins_with("--netroom="): nr = a.substr(10)
			if a.begins_with("--netpw="): npw = a.substr(8)
			if a.begins_with("--ch="): nch = a.substr(5).split(",")[0]
		pick_char = nch
		show_menu()
		title_dismiss()
		net_req("/api/login", HTTPClient.METHOD_POST, {"u": nu, "p": np}, func(code, d):
			if bool(d.get("ok", false)):
				net.token = String(d.token)
				net.u = String(d.u)
				net.fid = String(d.id)
				if "--netlobby" in args:
					show_lobby()
				else:
					net_join(nr, npw))
		return
	if "--roomtest" in args:
		net.u = "WessamDemo"
		net.room = "DemoRoom"
		net.host = true
		pick_char = "ely"
		show_menu()
		title_dismiss()
		op_name = ""
		show_room()
		await get_tree().create_timer(2.0, true, false, true).timeout
		op_name = "FriendDemo"
		op_ch = "warrok"
		op_av = 3
		rdy_me = true
		room_map = 6
		refresh_room()
		await get_tree().create_timer(1.5, true, false, true).timeout
		get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/room_map.png")
		get_tree().quit()
		return
	if "--onlinedemo" in args:
		await online_demo(args)
		return
	if "--credits" in args:
		show_menu()
		show_screen("credits")
		return
	if "--settings" in args:
		show_menu()
		show_screen("settings")
		return
	if "--ldonly" in args:
		fight_with_loading()
		return
	if "--endtest" in args:
		pick_char = "ely"
		pick_opp = "erika"
		for a in args:
			if a.begins_with("--c1="): pick_char = a.substr(5)
			if a.begins_with("--c2="): pick_opp = a.substr(5)
		start_fight(false)
		await get_tree().create_timer(3.0, true, false, true).timeout
		fa.wins = 1
		sess_me = 1
		end_round(fa, fb)
		await get_tree().create_timer(1.5, true, false, true).timeout
		fa.wins = 2
		after_round()
		for a in args:
			if a.begins_with("--pose="): pose_pick = int(a.substr(7));apply_win_pose()
		if "--poseall" in args:
			for k in POSES.size():
				pose_pick = k
				apply_win_pose()
				await get_tree().create_timer(2.2, true, false, true).timeout
				await RenderingServer.frame_post_draw
				get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/pose_%d.png" % (k + 1))
			get_tree().quit()
		return
	if "--reel" in args:
		await reel_run(args)
		return
	if "--ragtest" in args:
		pick_char = "ely"
		pick_opp = "warrok"
		start_fight(false)
		await get_tree().create_timer(2.0, true, false, true).timeout
		cam_lock = true
		end_round(fa, fb)
		for k in 8:
			await get_tree().create_timer(0.5, true, false, true).timeout
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/rag_%d.png" % k)
		cam_lock = false
		fa.wins = 0
		fb.wins = 0
		begin_round()
		await get_tree().create_timer(1.5, true, false, true).timeout
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/rag_after.png")
		get_tree().quit()
		return
	if "--t3dtest" in args:
		pick_arena = 11
		pick_char = "ely"
		pick_opp = "warrok"
		start_fight(false)
		await get_tree().create_timer(2.5, true, false, true).timeout
		fa.en = 100.0
		fb.en = 100.0
		for k in 4:
			await get_tree().create_timer(0.7, true, false, true).timeout
			spark(Vector3((fa.x + fb.x) / 2.0, 1.4, fa.z), false)
			await get_tree().create_timer(0.25, true, false, true).timeout
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/t3d_%d.png" % k)
		get_tree().quit()
		return
	if "--cliptest" in args:
		pick_arena = 11
		pick_char = args[args.find("--cliptest") + 1]
		pick_opp = args[args.find("--cliptest") + 2]
		start_fight(false)
		await get_tree().create_timer(4.5, true, false, true).timeout
		cam_lock = true
		phase = "fight"
		round_time = 99.0
		fb.en = 100.0
		fa.en = 100.0
		for k in 50:
			if k == 15 or k == 25:
				fx_efk("res://fx/tktk/ToonHit.efkefc", Vector3(fb.x - 0.4, 1.2, fb.z + 0.3), 0.22)
				fx_efk("res://fx/hanmado/Effect/hit_hanmado_0409.efkefc", Vector3(fb.x + 0.4, 1.2, fb.z + 0.3), 2.5)
			if k == 30:
				end_round(fa, fb)
			await get_tree().create_timer(0.12, true, false, true).timeout
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/clip_%02d.png" % k)
		get_tree().quit()
		return
	if "--skytest" in args:
		pick_arena = int(args[args.find("--skytest") + 1])
		pick_char = "ely"
		pick_opp = "erika"
		start_fight(false)
		await get_tree().create_timer(4.5, true, false, true).timeout
		phase = "fight"
		round_time = 99.0
		fb.en = 100.0
		fa.en = 100.0
		var fl: = FileAccess.open("/home/sandbox/cap/sky.csv", FileAccess.WRITE)
		for k in 160:
			if k == 3 and "--rage" in args: fa.hp = 20.0
			if k in [6, 20, 34, 48]:
				start_attack(fa, "punch" if k < 40 else "kick")
			if k == 70:
				fa.x = fb.x - 1.0
				start_attack(fa, "special")
			await get_tree().create_timer(0.06, true, false, true).timeout
			await RenderingServer.frame_post_draw
			var im: = get_viewport().get_texture().get_image()
			var w: = im.get_width()
			var c: = im.get_region(Rect2i(w / 4, 0, w / 2, 40)).get_pixel(w / 8, 20)
			var c2: = im.get_pixel(w / 2, 90)
			fl.store_line("%d,%.2f,%.2f,%.2f,%.2f,%.2f,%.2f,%d" % [k, c.r, c.g, c.b, c2.r, c2.g, c2.b, int(Engine.get_frames_per_second())])
			if k % 4 == 0 or k in [7, 8, 9, 71, 72, 73, 74, 75, 76]:
				im.save_png("/home/sandbox/cap/sk_%03d.png" % k)
		fl.store_line("DC %d PRIM %d OBJ %d NODES %d MEM %d" % [Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME), Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME), Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME), Performance.get_monitor(Performance.OBJECT_NODE_COUNT), Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED) / 1048576])
		fl.close()
		get_tree().quit()
		return
	if "--contacttest" in args:
		pick_arena = 9
		pick_char = args[args.find("--contacttest") + 1]
		pick_opp = args[args.find("--contacttest") + 2]
		start_fight(false)
		await get_tree().create_timer(4.5, true, false, true).timeout
		phase = "fight"
		round_time = 99.0
		fa.ai = false
		fb.ai = false
		var out: = FileAccess.open("/home/sandbox/cap/contact.txt", FileAccess.WRITE)
		var hands: = []
		for hn in ["Hand.R", "mixamorig_RightHand", "Hand.L", "mixamorig_LeftHand", "Foot.R", "mixamorig_RightFoot", "Foot.L", "mixamorig_LeftFoot"]:
			var hi: = fa.sk.find_bone(hn)
			if hi >= 0: hands.append([hn, hi])
		for mvn in ["punch", "cross", "hook", "kick", "rh", "mma", "fk1", "fk2", "fk3"]:
			if not (MOVES_X.has(mvn) or MOVES_ELY.has(mvn)): continue
			fb.hp = 100.0
			fb.st = "idle"
			fb.stun = 0.0
			fa.st = "idle"
			await get_tree().create_timer(1.2, true, false, true).timeout
			fa.x = fb.x - 1.3
			fa.z = fb.z
			var m: Dictionary = mv_of(fa, mvn)
			fa.reach = 0.01
			Engine.time_scale = 0.12
			start_attack(fa, mvn)
			var best: = {}
			var tc: = -1.0
			for k in 700:
				await get_tree().process_frame
				if fa.st != "attack": break
				var pos: = fa.ap.current_animation_position
				var hp: Vector3 = fb.sk.global_transform * fb.sk.get_bone_global_pose(fb.head_b).origin
				for h in hands:
					var hpos: Vector3 = fa.sk.global_transform * fa.sk.get_bone_global_pose(h[1]).origin
					var d: = hpos.distance_to(hp)
					if not best.has(h[0]) or d < best[h[0]][0]: best[h[0]] = [d, pos]
				if fa.hit_done and tc < 0.0: tc = pos
				if tc >= 0.0 and pos > m.end: break
			Engine.time_scale = 1.0
			out.store_line("%s contact_cfg=%.2f hit_at=%.2f best=%s" % [mvn, m.contact, tc, str(best)])
		out.close()
		get_tree().quit()
		return
	if "--map" in args:
		pick_arena = -1
		pick_char = "ely"
		pick_opp = "erika"
		start_fight(false)
		await get_tree().create_timer(1.6, true, false, true).timeout
		phase = "fight"
		fa.ai = false
		fb.ai = false
		cap_clean = true
		ui.visible = false
		if hud != null: hud.visible = false
		big_text.text = ""
		for c in world.get_children():
			if c is Node3D: (c as Node3D).visible = false
		var ev4: Node3D = (load("res://env/story2/scene.gltf") as PackedScene).instantiate()
		world.add_child(ev4)
		var vb4: = AABB()
		var vf4: = true
		for m in ev4.find_children("*", "MeshInstance3D", true, false):
			if String((m as Node).name).to_lower().contains("skybox"): continue
			var av4: AABB = (m as Node3D).global_transform * (m as MeshInstance3D).get_aabb()
			vb4 = av4 if vf4 else vb4.merge(av4)
			vf4 = false
		var big4: float = maxf(vb4.size.x, maxf(vb4.size.y, vb4.size.z))
		var k5: float = 90.0 / maxf(0.001, big4)
		ev4.scale = Vector3(k5, k5, k5)
		ev4.position.y = - vb4.position.y * k5
		var vc4: = vb4.get_center() * k5
		var span4: float = maxf(vb4.size.x, vb4.size.z) * k5
		print("MAP centre=", vc4, " span=", span4)
		var we6: = WorldEnvironment.new()
		var en6: = Environment.new()
		en6.background_mode = Environment.BG_COLOR
		en6.background_color = Color(0.05, 0.06, 0.08)
		en6.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		en6.ambient_light_color = Color(1, 1, 1)
		en6.ambient_light_energy = 2.2
		we6.environment = en6
		add_child(we6)
		cam_port = true
		cam.projection = Camera3D.PROJECTION_ORTHOGONAL
		cam.size = span4 * 1.06
		var T9: = 0.0
		while T9 < 1.6:
			await get_tree().create_timer(1.0 / 30.0, true, false, true).timeout
			T9 += 1.0 / 30.0
			cam.position = Vector3(vc4.x, 120.0, vc4.z)
			cam.look_at(Vector3(vc4.x, 0.0, vc4.z), Vector3(0, 0, -1))
			cam.fov = 60.0
			if hud != null: hud.visible = false
			big_text.text = ""
		print("MAP done")
		get_tree().quit()
		return
	if "--plaza" in args:
		await story_film()
		return
	if "--survey2" in args:
		pick_arena = -1
		pick_char = "ely"
		pick_opp = "erika"
		start_fight(false)
		await get_tree().create_timer(1.6, true, false, true).timeout
		phase = "fight"
		fa.ai = false
		fb.ai = false
		cap_clean = true
		ui.visible = false
		if hud != null: hud.visible = false
		big_text.text = ""
		var ev2: Node3D = (load("res://env/story2/scene.gltf") as PackedScene).instantiate()
		world.add_child(ev2)
		var vb2: = AABB()
		var vf2: = true
		for m in ev2.find_children("*", "MeshInstance3D", true, false):
			if String((m as Node).name).to_lower().contains("skybox"): continue
			var av2: AABB = (m as Node3D).global_transform * (m as MeshInstance3D).get_aabb()
			vb2 = av2 if vf2 else vb2.merge(av2)
			vf2 = false
		print("SURVEY2 aabb pos=", vb2.position, " size=", vb2.size)

		var big2: float = maxf(vb2.size.x, maxf(vb2.size.y, vb2.size.z))
		var k2: float = 90.0 / maxf(0.001, big2)
		ev2.scale = Vector3(k2, k2, k2)
		ev2.position.y = - vb2.position.y * k2
		vb2 = AABB(vb2.position * k2, vb2.size * k2)
		var vc2: = vb2.get_center()
		var vs2: float = maxf(vb2.size.x, vb2.size.z)
		var we4: = WorldEnvironment.new()
		var en4: = Environment.new()
		en4.background_mode = Environment.BG_SKY
		var sk4: = Sky.new()
		var p4: = ProceduralSkyMaterial.new()
		p4.sky_top_color = Color(0.2, 0.26, 0.4)
		p4.sky_horizon_color = Color(0.85, 0.62, 0.42)
		sk4.sky_material = p4
		en4.sky = sk4
		en4.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
		en4.ambient_light_energy = 1.1
		en4.tonemap_mode = Environment.TONE_MAPPER_FILMIC
		en4.fog_enabled = true
		en4.fog_light_color = Color(0.72, 0.62, 0.52)
		en4.fog_density = 0.004
		we4.environment = en4
		add_child(we4)
		var sun4: = DirectionalLight3D.new()
		sun4.light_energy = 1.6
		sun4.light_color = Color(1.0, 0.86, 0.7)
		sun4.rotation = Vector3(-0.55, 1.1, 0)
		world.add_child(sun4)
		story_mode = true
		story_t = 0.0
		story_ground = 0.0
		story_span = - vs2
		var T7: = 0.0
		while T7 < 4.8:
			await get_tree().create_timer(1.0 / 30.0, true, false, true).timeout
			T7 += 1.0 / 30.0
			Engine.time_scale = 1.0
			var idx: int = int(T7 / 1.2)
			var angs: = [-0.6, 0.9, 2.4, 4.0]
			var rads: = [0.55, 0.42, 0.3, 0.2]
			var hts: = [0.32, 0.22, 0.12, 0.06]
			var k3: int = clampi(idx, 0, 3)
			cam.position = Vector3(vc2.x + sin(angs[k3]) * vs2 * rads[k3], vb2.size.y * hts[k3], vc2.z + cos(angs[k3]) * vs2 * rads[k3])
			cam.look_at(Vector3(vc2.x, vb2.size.y * 0.1, vc2.z))
			cam.fov = 65.0
			if hud != null: hud.visible = false
			big_text.text = ""
		print("SURVEY2 done")
		get_tree().quit()
		return
	if "--survey" in args:
		pick_arena = -1
		pick_char = "ely"
		pick_opp = "erika"
		start_fight(false)
		await get_tree().create_timer(1.6, true, false, true).timeout
		phase = "fight"
		fa.ai = false
		fb.ai = false
		cap_clean = true
		ui.visible = false
		if hud != null: hud.visible = false
		big_text.text = ""
		var ev: Node3D = (load("res://env/story1/scene.gltf") as PackedScene).instantiate()
		world.add_child(ev)
		var vb: = AABB()
		var vf: = true
		for m in ev.find_children("*", "MeshInstance3D", true, false):
			var av: AABB = (m as Node3D).global_transform * (m as MeshInstance3D).get_aabb()
			vb = av if vf else vb.merge(av)
			vf = false
		ev.position.y -= vb.position.y
		var vc: = vb.get_center()
		var vs: float = maxf(vb.size.x, vb.size.z)
		print("SURVEY center=", vc, " span=", vs)
		var we3: = WorldEnvironment.new()
		var en3: = Environment.new()
		en3.background_mode = Environment.BG_SKY
		var sk3: = Sky.new()
		var p3: = ProceduralSkyMaterial.new()
		p3.sky_top_color = Color(0.16, 0.2, 0.3)
		p3.sky_horizon_color = Color(0.55, 0.48, 0.45)
		sk3.sky_material = p3
		en3.sky = sk3
		en3.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
		en3.ambient_light_energy = 1.6
		en3.tonemap_mode = Environment.TONE_MAPPER_FILMIC
		we3.environment = en3
		add_child(we3)
		var sun2: = DirectionalLight3D.new()
		sun2.light_energy = 1.4
		sun2.rotation = Vector3(-0.9, 0.7, 0)
		world.add_child(sun2)
		story_mode = true
		story_t = 0.0
		story_ground = 0.0
		story_span = - vs
		var T6: = 0.0
		while T6 < 5.0:
			await get_tree().create_timer(1.0 / 30.0, true, false, true).timeout
			T6 += 1.0 / 30.0
			Engine.time_scale = 1.0
			var ang2: float = -0.7 + T6 * 0.28
			var rad: float = vs * 0.62
			cam.position = Vector3(vc.x + sin(ang2) * rad, vs * 0.34, vc.z + cos(ang2) * rad)
			cam.look_at(Vector3(vc.x, 0.0, vc.z))
			cam.fov = 55.0
			if hud != null: hud.visible = false
			big_text.text = ""
		print("SURVEY done")
		get_tree().quit()
		return
	if "--storyworld" in args:
		pick_arena = -1
		pick_char = "ely"
		pick_opp = "erika"
		game_mode = "powered"
		start_fight(false)
		await get_tree().create_timer(2.2, true, false, true).timeout
		phase = "fight"
		round_time = 99.0
		fa.ai = false
		fb.ai = false
		cap_clean = true
		ui.visible = false
		if hud != null: hud.visible = false
		big_text.text = ""
		var envp: Node3D = null
		if ResourceLoader.exists("res://env/story1/scene.gltf"):
			envp = (load("res://env/story1/scene.gltf") as PackedScene).instantiate()
			world.add_child(envp)
		var ebb: = AABB()
		var efirst: = true
		if envp != null:
			for m in envp.find_children("*", "MeshInstance3D", true, false):
				var a2: AABB = (m as Node3D).global_transform * (m as MeshInstance3D).get_aabb()
				ebb = a2 if efirst else ebb.merge(a2)
				efirst = false
		print("STORYWORLD env aabb pos=", ebb.position, " size=", ebb.size)

		if envp != null:
			envp.position.y -= ebb.position.y
		var ec: = ebb.get_center()
		var gy: = 0.0
		var span: float = maxf(1.0, maxf(ebb.size.x, ebb.size.z))

		fa.x = ec.x + span * 0.3
		fa.z = ec.z + span * 0.16
		fa.st = "idle"
		fb.x = fa.x + 400.0
		fb.z = fa.z + 400.0
		story_mode = true
		story_t = 0.0
		story_ground = gy
		story_span = span

		var we2: = WorldEnvironment.new()
		var en2: = Environment.new()
		en2.background_mode = Environment.BG_SKY
		var sk2: = Sky.new()
		var psm: = ProceduralSkyMaterial.new()
		psm.sky_top_color = Color(0.1, 0.12, 0.2)
		psm.sky_horizon_color = Color(0.34, 0.3, 0.32)
		psm.ground_bottom_color = Color(0.05, 0.05, 0.06)
		psm.ground_horizon_color = Color(0.3, 0.26, 0.26)
		psm.sun_angle_max = 20.0
		sk2.sky_material = psm
		en2.sky = sk2
		en2.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
		en2.ambient_light_energy = 0.9
		en2.fog_enabled = true
		en2.fog_light_color = Color(0.42, 0.4, 0.46)
		en2.fog_density = 0.006
		en2.tonemap_mode = Environment.TONE_MAPPER_FILMIC
		we2.environment = en2
		add_child(we2)

		var kd: = Vector3(0.6, 0, -0.8).normalized()
		var rl2: = SpotLight3D.new()
		rl2.position = Vector3(fa.x, gy + 3.2, fa.z) + kd * 2.2
		rl2.light_color = Color(1.0, 0.74, 0.46)
		rl2.light_energy = 12.0
		rl2.spot_range = 12.0
		rl2.spot_angle = 40.0
		rl2.shadow_enabled = false
		world.add_child(rl2)
		rl2.look_at(Vector3(fa.x, gy + 1.25, fa.z))

		var cap2: = Label.new()
		var cf2: FontFile = load("res://ui/cairo.ttf")
		cap2.add_theme_font_override("font", cf2)
		cap2.add_theme_font_size_override("font_size", 40)
		cap2.add_theme_color_override("font_color", Color(0.97, 0.95, 0.9, 1.0))
		cap2.add_theme_color_override("font_outline_color", Color(0.04, 0.03, 0.05, 0.95))
		cap2.add_theme_constant_override("outline_size", 10)
		cap2.text = "في الظل، تبدأ كل حكاية."
		cap2.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		cap2.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		cap2.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
		cap2.offset_top = -150
		cap2.offset_bottom = -70
		cap2.offset_left = 60
		cap2.offset_right = -60
		var cl2: = CanvasLayer.new()
		cl2.layer = 12
		add_child(cl2)
		var cr2: = Control.new()
		cr2.set_anchors_preset(Control.PRESET_FULL_RECT)
		cr2.mouse_filter = Control.MOUSE_FILTER_IGNORE
		cl2.add_child(cr2)
		cr2.add_child(cap2)
		print("STORYWORLD scene up")
		var T5: = 0.0
		while T5 < 6.0:
			await get_tree().create_timer(1.0 / 30.0, true, false, true).timeout
			T5 += 1.0 / 30.0
			Engine.time_scale = 1.0
			big_text.text = ""
			if hud != null: hud.visible = false
			if fa.ap != null and fa.ap.has_animation("talk_b"):
				if fa.ap.current_animation != "talk_b": fa.ap.play("talk_b", 0.2)
				fa.ap.speed_scale = 0.0
				fa.ap.seek(0.55, true)
		print("STORYWORLD done")
		get_tree().quit()
		return
	if "--story" in args:
		pick_arena = 9
		pick_char = "ely"
		pick_opp = "erika"
		game_mode = "powered"
		start_fight(false)
		await get_tree().create_timer(2.2, true, false, true).timeout
		phase = "fight"
		round_time = 99.0
		fa.ai = false
		fb.ai = false
		cap_clean = true
		ui.visible = false
		story_mode = true
		story_t = 0.0
		var bdd: = - face_dir(fa, fb)
		var b3: = Vector3(bdd.x, 0, bdd.y)
		var rl: = SpotLight3D.new()
		rl.position = Vector3(fa.x, 0, fa.z) + b3 * 1.7 + Vector3(0, 2.7, 0)
		rl.light_color = Color(1.0, 0.76, 0.5)
		rl.light_energy = 9.5
		rl.spot_range = 7.0
		rl.spot_angle = 38.0
		rl.shadow_enabled = false
		world.add_child(rl)
		rl.look_at(Vector3(fa.x, 1.3, fa.z))
		var fl: = OmniLight3D.new()
		fl.position = Vector3(fa.x, 0.6, fa.z) + b3 * 0.9 + Vector3(0.9, 0, 0)
		fl.light_color = Color(0.55, 0.68, 1.0)
		fl.light_energy = 1.6
		fl.omni_range = 4.0
		world.add_child(fl)
		fa.st = "idle"
		fb.x = fb.x + 6.0
		if fa.ap != null and fa.ap.has_animation("talk_b"):
			fa.ap.play("talk_b", 0.25)
			fa.ap.speed_scale = 0.0
			fa.ap.seek(0.55, true)
			print("STORY pose talk_b held")
		var cap: = Label.new()
		var cf: FontFile = load("res://ui/cairo.ttf")
		cap.add_theme_font_override("font", cf)
		cap.add_theme_font_size_override("font_size", 40)
		cap.add_theme_color_override("font_color", Color(0.97, 0.95, 0.9, 1.0))
		cap.add_theme_color_override("font_outline_color", Color(0.05, 0.04, 0.06, 0.95))
		cap.add_theme_constant_override("outline_size", 10)
		cap.text = "في الظل، تبدأ كل حكاية."
		cap.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		cap.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		cap.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
		cap.offset_top = -150
		cap.offset_bottom = -70
		cap.offset_left = 60
		cap.offset_right = -60
		cap.add_theme_constant_override("shadow_offset_x", 0)
		cap.add_theme_constant_override("shadow_offset_y", 2)
		cap.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.7))
		var cl: = CanvasLayer.new()
		cl.layer = 12
		add_child(cl)
		var croot: = Control.new()
		croot.set_anchors_preset(Control.PRESET_FULL_RECT)
		croot.mouse_filter = Control.MOUSE_FILTER_IGNORE
		cl.add_child(croot)
		croot.add_child(cap)
		print("STORY scene up")
		var T4: = 0.0
		while T4 < 9.0:
			await get_tree().create_timer(1.0 / 30.0, true, false, true).timeout
			T4 += 1.0 / 30.0
			Engine.time_scale = 1.0
			big_text.text = ""
			if hud != null: hud.visible = false
			if fa.ap != null and fa.ap.has_animation("talk_b"):
				if fa.ap.current_animation != "talk_b": fa.ap.play("talk_b", 0.2)
				fa.ap.speed_scale = 0.0
				fa.ap.seek(0.55, true)
		print("STORY done")
		get_tree().quit()
		return
	if "--elfour" in args:
		pick_arena = 9
		pick_char = "ely"
		pick_opp = "erika"
		game_mode = "powered"
		start_fight(false)
		await get_tree().create_timer(2.2, true, false, true).timeout
		phase = "fight"
		round_time = 99.0
		fa.ai = false
		fb.ai = false
		cap_clean = true
		ui.visible = false
		var ci: = 0
		var T3: = 0.0
		var next_cast: = 0.6
		while T3 < 9.2:
			await get_tree().create_timer(1.0 / 30.0, true, false, true).timeout
			T3 += 1.0 / 30.0
			if T3 >= next_cast and ci < 4:
				el_pick = ci
				fa.st = "idle"
				fa.hp = 100.0
				fa.x = fb.x - 1.45
				fa.z = fb.z
				fb.hp = 100.0
				fb.st = "idle"
				fb.stun = 0.0
				start_attack(fa, "el_proj")
				print("ELFOUR cast ", el_names[ci], " at ", T3)
				ci += 1
				next_cast += 2.15
			Engine.time_scale = 1.0
			big_text.text = ""
			if hud != null:
				hud.score.visible = false
				if hud.has("pause"): hud["pause"].visible = false
		print("ELFOUR done casts=", ci)
		get_tree().quit()
		return
	if "--impact" in args:
		pick_arena = 9
		pick_char = "ely"
		pick_opp = "erika"
		var _ia: = args.find("--impact")
		if _ia >= 0 and _ia + 2 < args.size() and not args[_ia + 2].begins_with("--"):
			pick_char = String(args[_ia + 2])
			if _ia + 3 < args.size() and not args[_ia + 3].begins_with("--"): pick_opp = String(args[_ia + 3])
		no_debris = false
		start_fight(false)
		await get_tree().create_timer(2.2, true, false, true).timeout
		phase = "fight"
		round_time = 99.0
		fa.ai = true
		fb.ai = true
		ui.visible = true
		cap_clean = true
		big_text.text = ""
		phase_t = 0.0
		if hud != null:
			hud.score.visible = false
			hud.timer.visible = false
		DirAccess.make_dir_recursive_absolute("/home/sandbox/cap/im")
		for q in DirAccess.get_files_at("/home/sandbox/cap/im"):
			DirAccess.remove_absolute("/home/sandbox/cap/im/" + q)
		var _dur: = 12.0
		var _ai: = args.find("--impact")
		if _ai >= 0 and _ai + 1 < args.size() and args[_ai + 1].is_valid_float(): _dur = float(args[_ai + 1])
		if pick_char.begins_with("gob") or pick_opp.begins_with("gob"): cam_back_add = 2.0
		var _mov: = "--movrec" in args
		var nf2: = 0
		var T2: = 0.0
		while T2 < _dur:
			await get_tree().create_timer(1.0 / 30.0, true, false, true).timeout
			T2 += 1.0 / 30.0
			if T2 < 1.0: continue
			Engine.time_scale = 1.0
			big_text.text = ""
			if hud != null:
				hud.score.visible = false
				hud.timer.visible = false
				if hud.has("pause"): hud["pause"].visible = false
			if not _mov:
				await RenderingServer.frame_post_draw
				get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/im/f_%04d.png" % nf2)
			nf2 += 1
		print("IMPACT frames ", nf2)
		get_tree().quit()
		return
	if "--showcase" in args:
		pick_arena = 9
		pick_char = "ely"
		pick_opp = "erika"
		no_debris = true
		start_fight(false)
		await get_tree().create_timer(2.0, true, false, true).timeout
		phase = "fight"
		round_time = 99.0
		fa.ai = false
		fb.ai = false
		ui.visible = false
		cam_port = true
		var sl: = CanvasLayer.new()
		sl.layer = 50
		add_child(sl)
		var lb: = mk_label("", 54, Color(1.0, 0.85, 0.45))
		lb.set_anchors_preset(Control.PRESET_CENTER_TOP)
		lb.size = Vector2(1000, 90)
		lb.position = Vector2(-500, 30)
		lb.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		sl.add_child(lb)
		fa.x = -1.6
		fb.x = 1.6
		fa.z = 0.0
		fb.z = 0.0
		var script: = [[1.0, "ELY  -  BOXER"], [3.0, ""], [3.5, "JAB"], [6.5, "CROSS"], [9.5, "HOOK"], [12.5, "HIGH KICK"], [15.5, "KNEE / MMA"], [18.5, "ROUNDHOUSE"], [21.5, "SHADOW BREAKER"]]
		var atk: = {3.6: "punch", 6.6: "cross", 9.6: "hook", 12.6: "kick", 15.6: "mma", 18.6: "rh", 21.6: "special"}
		var done_ev: = {}
		var T: = 0.0
		var nf: = 0
		DirAccess.make_dir_recursive_absolute("/home/sandbox/cap/sc")
		while T < 27.0:
			await get_tree().process_frame
			var dtg: = 1.0 / 30.0
			T += dtg
			for sc in script:
				if T >= sc[0] and not done_ev.has("l%s" % sc[0]):
					done_ev["l%s" % sc[0]] = true
					lb.text = sc[1]
			for ak in atk:
				if T >= ak and not done_ev.has(ak):
					done_ev[ak] = true
					fb.hp = 100.0
					fb.st = "idle"
					fb.stun = 0.0
					fa.st = "idle"
					fa.x = fb.x - 1.55
					fa.en = 100.0
					start_attack(fa, atk[ak])

			Engine.time_scale = 1.0
			if fa.st == "attack" and fa.hit_done and fa.ap.current_animation_position < mv_of(fa, fa.move).contact + 0.25:
				Engine.time_scale = 0.3

			var mid: = Vector3((fa.x + fb.x) / 2.0, 1.15, (fa.z + fb.z) / 2.0)
			var ang: = -0.55 + 1.1 * (0.5 + 0.5 * sin(T * 0.35))
			var rad: = 3.6
			if fa.st == "attack" or fb.st == "hit": rad = 2.7
			cam.fov = 42
			cam.position = mid + Vector3(sin(ang) * rad, 0.5, cos(ang) * rad)
			cam.look_at(mid + Vector3(0, 0.1, 0))
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/sc/f_%04d.png" % nf)
			nf += 1
		get_tree().quit()
		return
	if "--anitest" in args:
		pick_arena = 11
		pick_char = args[args.find("--anitest") + 1]
		pick_opp = args[args.find("--anitest") + 2]
		start_fight(false)
		await get_tree().create_timer(4.5, true, false, true).timeout
		cam_lock = true
		phase = "fight"
		round_time = 99.0
		fb.en = 100.0
		fa.en = 100.0
		var x0: = fa.x
		for k in 90:
			if k == 2:
				play(fa, "run", 0.85, 0.15)
				fa.st = "run"
				create_tween().tween_property(fa, "x", x0 + 1.0, 1.2)
			if k == 14:
				play(fa, "idle", 1.0, 0.1)
				fa.st = "idle"
			if k == 18:
				play(fa, "kick", 1.2, 0.1)
				launch(fa, 1.1)
			if k == 32:
				play(fa, "run", 1.2, 0.1)
				fa.st = "run"
				var rt: = create_tween()
				rt.tween_property(fa.root, "rotation:x", TAU, 0.6)
				rt.tween_callback( func(): fa.root.rotation.x = 0.0)
			if k == 40:
				play(fa, "idle", 1.0, 0.1)
				fa.st = "idle"
			if k == 48:
				start_attack(fa, "special")
			await get_tree().create_timer(0.12, true, false, true).timeout
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/ani_%02d.png" % k)
		get_tree().quit()
		return
	if "--newch" in args:
		pick_arena = 3
		var ids2: Array = ["ely", "erika", "warrok", "vanguard"]
		pick_char = ids2[0]
		pick_opp = ids2[1] if not "--n2" in args else ids2[2]
		if "--n3" in args: pick_opp = ids2[3]
		start_fight(false)
		await get_tree().create_timer(4.5, true, false, true).timeout
		pass
		for k in 10:
			await get_tree().create_timer(0.4, true, false, true).timeout
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/nc_%d.png" % k)
			if k == 3:
				for bn in ["mixamorig_Hips", "mixamorig_LeftFoot", "mixamorig_LeftToeBase", "mixamorig_Head"]:
					var bi: int = fb.sk.find_bone(bn)
					if bi >= 0: print("DBG2 ", bn, " y=", (fb.sk.global_transform * fb.sk.get_bone_global_pose(bi).origin).y, " rooty=", fb.root.global_position.y)
		get_tree().quit()
		return
	if "--portrait" in args:
		pick_arena = 3
		var pl: Array = [args[args.find("--portrait") + 1]]
		for pid in pl:
			pick_char = "ely"
			pick_opp = pid
			start_fight(false)
			await get_tree().create_timer(6.0, true, false, true).timeout
			for cl in find_children("*", "CanvasLayer", true, false): (cl as CanvasLayer).visible = false
			cam_port = true
			fb.root.rotation.y = PI
			fb.root.position = Vector3(0, 0, 0)
			fb.ap.play("idle")
			fb.ap.seek(0.6, true)
			fb.ap.pause()
			set_process(false)
			set_physics_process(false)
			fb.sk.force_update_all_bone_transforms()
			for ob in [fa]:
				ob.root.position = Vector3(30, 0, 30)
			var hp: Vector3 = fb.sk.to_global(fb.sk.get_bone_global_pose(fb.head_b).origin)
			cam.fov = 30.0
			cam.global_position = hp + Vector3(-0.1, 0.1, -2.4)
			cam.look_at(hp + Vector3(0, 0.06, 0), Vector3.UP)
			for k in 4:
				await get_tree().process_frame
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/port_%s.png" % pid)
		get_tree().quit()
		return
	if "--fxtest" in args:
		pick_arena = 11
		pick_char = "ely"
		pick_opp = "warrok"
		start_fight(false)
		arena_fx_on = false
		await get_tree().create_timer(4.5, true, false, true).timeout
		cam_lock = true
		phase = "fight"
		round_time = 99.0
		fb.en = 100.0
		fa.en = 0.0
		arena_fx_on = true
		for k in 3:
			await get_tree().create_timer(0.8, true, false, true).timeout
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/fxa_%d.png" % k)
		fb.en = 0.0
		await get_tree().create_timer(0.5, true, false, true).timeout
		fx_efk("res://fx/tktk/ToonHit.efkefc", Vector3(fb.x - 0.4, 1.2, fb.z + 0.3), 0.22)
		fx_efk("res://fx/hanmado/Effect/hit_hanmado_0409.efkefc", Vector3(fb.x + 0.4, 1.2, fb.z + 0.3), 2.5)
		for k in 3:
			await get_tree().create_timer(0.25, true, false, true).timeout
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/fxh_%d.png" % k)
		get_tree().quit()
		return
	if "--menuonly" in args:
		show_menu()
		title_dismiss()
		return
	if "--sel" in args:
		pick_arena = -1 if "--a10" in args else 5
		show_select()
		if "--selall" in args:
			var ids: = ["ely", "erika", "vanguard", "warrok", "mutant", "paladin", "vampire", "maw", "eve"]
			await get_tree().create_timer(1.0, true, false, true).timeout
			for id in ids:
				pick_char = id
				refresh_select()
				await get_tree().create_timer(1.5, true, false, true).timeout
				print("SELSHOT ", id)
		if "--go" in args:
			pick_arena = 4
			await get_tree().create_timer(2.0, true, false, true).timeout
			fight_with_loading()
		return
	if "--p1" in args:
		for a in args:
			if a.begins_with("--ch="):
				var p1: = a.substr(5).split(",")
				pick_char = p1[0]
				force_opp = p1[1] if p1.size() > 1 else ""
		pick_arena = int(args[args.find("--p1") + 1]) if args.size() > args.find("--p1") + 1 else 0
		start_fight(false)
		await get_tree().create_timer(2.0, true, false, true).timeout
		cam_lock = true
		phase = "fight"
		round_time = 99.0
		return
	if "--auto" in args:
		for a in args:
			if a.begins_with("--ch="):
				var p: = a.substr(5).split(",")
				pick_char = p[0]
				force_opp = p[1] if p.size() > 1 else ""
		pick_arena = int(args[args.find("--auto") + 1]) if args.size() > args.find("--auto") + 1 else 0
		start_fight(true)
		if "--stuck" in args:
			for k in 3:
				await get_tree().create_timer(3.0 + 1.0 * k, true, false, true).timeout
				match k:
					0:
						fa.st = "hit"
						fa.stun = 999.0
					1:
						fa.st = "attack"
						fa.hit_done = true
						fa.ap.speed_scale = 0.0
					2:
						fa.st = "down"
						fa.down_t = 0.0
						fa.cur = "xx"
		return
	var _t0: = Time.get_ticks_msec()
	preload_start()
	show_menu()
	if not ("--select" in args) and not ("--noload" in args):
		await show_loading()
	if not ("--select" in args):
		intro_flow()
	if "--vid2" in args:
		game_mode = "powered"
		set_lang("ar")
		pick_char = "king"
		force_opp = "ely"
		show_menu()
		title_dismiss()
		start_fight(true)
		for c in ui.get_children():
			if c is Control and c != scr["hud"] and c != scr["touch"] and c != toast:
				c.visible = false
		return
	if "--vid" in args:
		game_mode = "powered"
		set_lang("ar")
		pick_char = "eve"
		force_opp = "erika"
		show_menu()
		title_dismiss()
		start_fight(true)
		for c in ui.get_children():
			if c is Control and c != scr["hud"] and c != scr["touch"] and c != toast:
				c.visible = false
		return
	if "--select" in args:
		show_select()

func load_save():
	var cf: = ConfigFile.new()
	if cf.load("user://save.cfg") == OK:
		coins = int(cf.get_value("p", "coins", 300))
		sess_me = int(cf.get_value("p", "sess_me", 0))
		sess_him = int(cf.get_value("p", "sess_him", 0))
		pick_char = String(cf.get_value("p", "char", "ely"))
		pick_opp = String(cf.get_value("p", "opp", ""))
		bot_diff = int(cf.get_value("p", "botdiff", 1))
		net.token = String(cf.get_value("p", "token", ""))
		net.u = String(cf.get_value("p", "netu", ""))
		net.fid = String(cf.get_value("p", "netfid", ""))
		pick_arena = int(cf.get_value("p", "arena", 4))
		if not (pick_arena in [-1, 4, 5, 6, 7, 8, 9, 10]): pick_arena = 4
		lang = String(cf.get_value("p", "lang", "en"))
		vol_music = float(cf.get_value("p", "vol_music", 0.8))
		vol_sfx = float(cf.get_value("p", "vol_sfx", 0.9))
		vol_voice = float(cf.get_value("p", "vol_voice", 0.5))
		quality = int(cf.get_value("p", "quality", 1))

var lang: = "en"
const AR: = {
	"SHADOW CLASH": "صراع الظلال", 
	"BLOOD  ·  HONOR  ·  ONE LAST ROUND": "دم  ·  شرف  ·  جولة أخيرة", 
	"PLAY OFFLINE": "العب بدون إنترنت", 
	"PLAY ONLINE": "العب أونلاين", 
	"HOW TO PLAY": "طريقة اللعب", 
	"CREDITS": "شكر وتقدير", "SKIP": "تخطي", "SETTINGS": "الإعدادات", "MUSIC": "الموسيقى", "HIT SOUNDS": "أصوات الضرب", "VOICES": "أصوات الشخصيات", "GRAPHICS": "الرسومات", "LOW": "منخفضة", "MEDIUM": "متوسطة", "HIGH": "عالية", 
	"Online needs a game server. Not in this build yet.": "الأونلاين يحتاج سيرفر. غير متاح في هذه النسخة.", 
	"SELECT FIGHTER": "اختر المقاتل", 
	"SELECT ARENA": "اختر الساحة", 
	"BACK": "رجوع", "ROOM": "الغرفة", "READY": "جاهز", "NOT READY": "غير جاهز", "START": "ابدأ", "LEAVE": "خروج", "HOST": "المضيف", "WAITING FOR PLAYER": "بانتظار لاعب", "YOU": "أنت", "TOGGLE READY": "غيّر الاستعداد", "Both players must be ready": "يجب أن يكون الاثنان جاهزين", 
	"START FIGHT": "ابدأ القتال", 
	"ELY": "إيلي", "ERIKA": "إريكا", "VANGUARD": "الطليعة", "WARROK": "وارّوك", "MUTANT": "المتحوّر", "PALADIN": "الفارس", "MEDEA": "ميديا", "LUSTH": "لاست", "MAW": "ماو", "EVE": "إيف", 
	"Boxer": "ملاكم", "Archer-kicker": "رامية راكلة", 
	"DUNGEON": "الزنزانة", "CRYPT": "القبو", "PIT": "الحفرة", "STREETS": "الشوارع", "FOREST": "الغابة", "VOLCANO": "البركان", "CASTLE": "القلعة", "RING": "الحلبة", "THRONE": "قاعة العرش", 
	"Touch:  on-screen buttons": "اللمس:  أزرار على الشاشة", 
	"Keyboard:  A / D move   J punch   K kick   L block   SPACE special": "الكيبورد:  A / D حركة   J لكمة   K ركلة   L صد   SPACE خاصة", 
	"Gamepad:  D-pad / stick move   X punch   A kick   R1 block   Y special": "اليد:  أسهم / عصا حركة   X لكمة   A ركلة   R1 صد   Y خاصة", 
	"Hits and kicks fill the energy bar. When it is full, SPECIAL takes\na big chunk of health but never kills. Best of 3 rounds.": "الضربات تملأ شريط الطاقة. عندما يمتلئ تأخذ الضربة الخاصة\nجزءا كبيرا من الصحة لكنها لا تقتل. أفضل من 3 جولات.", 
	"WATCH INTRO": "شاهد المقدمة", "SHADOW BREAKER": "كاسر الظلال", "IRON WRATH": "غضب الحديد", "BEAST RAGE": "غضب الوحش", "TOXIC CLAWS": "مخالب السم", "JUDGEMENT": "الحكم", "BLOOD MOON": "قمر الدم", "NIGHT FEAST": "وليمة الليل", "HELL HORN": "قرن الجحيم", "SILENT STORM": "العاصفة الصامتة", "VIPER STORM": "عاصفة الأفعى", 
	"FIGHT!": "قاتل!", "K.O.": "ضربة قاضية", "TIME": "انتهى الوقت", 
	"VICTORY": "انتصار", "DEFEATED": "هزيمة", 
	"REMATCH": "إعادة", "MENU": "القائمة", "CONTINUE": "متابعة", "WIN POSE": "وضعية الفوز", "CANCEL": "إلغاء", "New fighter every match": "مقاتل جديد كل مباراة", "SPECIAL READY": "الضربة الخاصة جاهزة", 
	"PAUSED": "إيقاف مؤقت", "RESUME": "استئناف", "QUIT TO MENU": "خروج للقائمة", "VOLUME": "الصوت", "QUALITY": "الجودة", 
	"OPPONENT": "الخصم", "RANDOM": "عشوائي", "MAP": "الساحة", "BOT LEVEL": "مستوى الخصم", "EASY": "سهل", "NORMAL": "عادي", "HARD": "صعب", 
	"SHADOW CLASH ONLINE": "صراع الظلال أونلاين", "USERNAME": "اسم المستخدم", "PASSWORD": "كلمة السر", "LOGIN": "دخول", "SIGN UP": "حساب جديد", 
	"ONLINE LOBBY": "الردهة أونلاين", "ROOMS": "الغرف", "REFRESH": "تحديث", "ROOM NAME": "اسم الغرفة", "PASSWORD (optional)": "كلمة السر (اختياري)", 
	"CREATE ROOM": "أنشئ غرفة", "JOIN": "انضم", "Waiting for opponent...": "بانتظار الخصم...", "Connecting...": "جار الاتصال...", 
	"Opponent left": "غادر الخصم", "WAITING...": "انتظار...", "Opponent wants a rematch": "الخصم يريد إعادة", 
	"Username 3+ chars, password 4+ chars": "اسم المستخدم 3+ أحرف وكلمة السر 4+", 
	"LANGUAGE: ENGLISH": "اللغة: العربية", 
}
func L(t: String) -> String:
	return AR.get(t, t) if lang == "ar" else t

func refresh_lang():
	var st: = [ui]
	while not st.is_empty():
		var n: Node = st.pop_back()
		for c in n.get_children(): st.append(c)
		if n is Label or n is Button:
			if not n.has_meta("src"): n.set_meta("src", n.text)
			var src: String = n.get_meta("src")
			if AR.has(src): n.text = L(src)
	if arena_name: refresh_select()
	var ff: Font = load("res://ui/cinzel.ttf") if lang == "en" else load("res://ui/cairo.ttf")
	for k in scr:
		if scr[k] is Control and scr[k].theme: scr[k].theme.default_font = ff
	if toast.theme: toast.theme.default_font = ff

func set_lang(l: String):
	lang = l
	var cf: = ConfigFile.new()
	cf.load("user://save.cfg")
	cf.set_value("p", "lang", l)
	cf.save("user://save.cfg")
	refresh_lang()

func save_game():
	var cf: = ConfigFile.new()
	cf.set_value("p", "coins", coins)
	cf.set_value("p", "char", pick_char)
	cf.set_value("p", "opp", pick_opp)
	cf.set_value("p", "botdiff", bot_diff)
	cf.set_value("p", "token", net.token)
	cf.set_value("p", "netu", net.u)
	cf.set_value("p", "netfid", net.fid)
	cf.set_value("p", "arena", pick_arena)
	cf.set_value("p", "sess_me", sess_me)
	cf.set_value("p", "sess_him", sess_him)
	cf.set_value("p", "lang", lang)
	cf.set_value("p", "vol_music", vol_music)
	cf.set_value("p", "vol_sfx", vol_sfx)
	cf.set_value("p", "vol_voice", vol_voice)
	cf.set_value("p", "quality", quality)
	cf.save("user://save.cfg")

func setup_inputs():
	var defs: = {
		"left": [KEY_A, KEY_LEFT], "right": [KEY_D, KEY_RIGHT], "up": [KEY_W, KEY_UP], "down": [KEY_S, KEY_DOWN], 
		"punch": [KEY_J, KEY_Z], "kick": [KEY_K, KEY_X], 
		"block": [KEY_L, KEY_C], "special": [KEY_SPACE, KEY_ENTER], "back": [KEY_ESCAPE], 
		"skill1": [KEY_1], "skill2": [KEY_2], "skill3": [KEY_3], "skill4": [KEY_4], "elnext": [KEY_E], 
	}
	for a in defs:
		if not InputMap.has_action(a): InputMap.add_action(a)
		for k in defs[a]:
			var e: = InputEventKey.new()
			e.physical_keycode = k
			InputMap.action_add_event(a, e)
	var jb: = {"left": JOY_BUTTON_DPAD_LEFT, "right": JOY_BUTTON_DPAD_RIGHT, "up": JOY_BUTTON_DPAD_UP, "down": JOY_BUTTON_DPAD_DOWN, "punch": JOY_BUTTON_X, "kick": JOY_BUTTON_A, "block": JOY_BUTTON_RIGHT_SHOULDER, "special": JOY_BUTTON_Y, "back": JOY_BUTTON_START}
	for a in jb:
		var e: = InputEventJoypadButton.new()
		e.button_index = jb[a]
		InputMap.action_add_event(a, e)
	for s in [[-1.0, "up", 1], [1.0, "down", 1]]:
		var m: = InputEventJoypadMotion.new()
		m.axis = JOY_AXIS_LEFT_Y
		m.axis_value = s[0]
		InputMap.action_add_event(s[1], m)
	for s in [[-1.0, "left"], [1.0, "right"]]:
		var m: = InputEventJoypadMotion.new()
		m.axis = JOY_AXIS_LEFT_X
		m.axis_value = s[0]
		InputMap.action_add_event(s[1], m)


func sbox(col: Color, border: = Color(0.78, 0.63, 0.31), bw: = 2) -> StyleBoxFlat:
	var s: = StyleBoxFlat.new()
	s.bg_color = col
	s.border_color = border
	s.set_border_width_all(bw)
	s.set_corner_radius_all(3)
	s.content_margin_left = 14
	s.content_margin_right = 14
	return s

func rbox(col: Color, border: Color, bw: int) -> StyleBoxFlat:
	var b: = StyleBoxFlat.new()
	b.bg_color = col
	b.border_color = border
	b.set_border_width_all(bw)
	b.set_corner_radius_all(256)
	b.shadow_color = Color(0, 0, 0, 0.5)
	b.shadow_size = 8
	return b

func mk_label(t: String, sz: int, col: = Color(0.92, 0.86, 0.72)) -> Label:
	var l: = Label.new()
	l.text = t
	l.add_theme_font_size_override("font_size", sz)
	l.add_theme_color_override("font_color", col)
	l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
	l.add_theme_constant_override("outline_size", max(2, sz / 9))
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	return l

func mk_btn(t: String, sz: int, minsz: Vector2, cb: Callable, hot: = false) -> Button:
	var b: = Button.new()
	b.text = t
	b.custom_minimum_size = minsz
	b.add_theme_font_size_override("font_size", sz)
	b.add_theme_color_override("font_color", Color(0.93, 0.87, 0.72))
	b.add_theme_stylebox_override("normal", sbox(Color(0.47, 0.08, 0.08, 0.92) if hot else Color(0.09, 0.07, 0.08, 0.88)))
	b.add_theme_stylebox_override("hover", sbox(Color(0.55, 0.1, 0.1, 0.95)))
	b.add_theme_stylebox_override("pressed", sbox(Color(0.7, 0.15, 0.1, 1.0)))
	b.add_theme_stylebox_override("focus", sbox(Color(0, 0, 0, 0), Color(1, 0.85, 0.4), 3))
	b.pressed.connect(cb)
	return b

func full(parent: Node) -> Control:
	var c: = Control.new()
	c.set_anchors_preset(Control.PRESET_FULL_RECT)
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(c)
	return c

func center_box(parent: Node, sep: = 14) -> VBoxContainer:
	var cc: = Control.new()
	cc.set_anchors_preset(Control.PRESET_FULL_RECT)
	cc.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(cc)
	var v: = VBoxContainer.new()
	v.add_theme_constant_override("separation", sep)
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	cc.add_child(v)
	fit_list.append(v)
	return v

var fit_list: Array = []
var menu_v: VBoxContainer
var arena_sc: ScrollContainer

func fit_all():
	var vs: = get_viewport().get_visible_rect().size
	for v in fit_list:
		if not is_instance_valid(v) or not v.is_visible_in_tree(): continue
		var cc: = v.get_parent() as Control
		var av: = Vector2(cc.size.x, vs.y)
		var ms: Vector2 = v.get_combined_minimum_size()
		var k: = 1.0
		if ms.y > av.y - 16.0: k = minf(k, (av.y - 16.0) / ms.y)
		if ms.x > av.x - 16.0: k = minf(k, (av.x - 16.0) / ms.x)
		v.size = ms
		v.pivot_offset = Vector2.ZERO
		v.scale = Vector2(k, k)
		v.position = Vector2((av.x - ms.x * k) * 0.5, (av.y - ms.y * k) * 0.5)
	if is_instance_valid(menu_v) and menu_v.is_visible_in_tree():
		var need: = menu_v.get_combined_minimum_size().y
		var avl: = vs.y - 60.0
		var k2: = minf(1.0, avl / maxf(need, 1.0))
		menu_v.scale = Vector2(k2, k2)
		menu_v.pivot_offset = Vector2.ZERO

func build_ui():

	var m: = full(ui)
	scr["menu"] = m
	var dim: = ColorRect.new()
	dim.color = Color(0, 0, 0, 0.0)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.add_child(dim)
	var vg: = TextureRect.new()
	var vgt: = GradientTexture2D.new()
	vgt.fill = GradientTexture2D.FILL_RADIAL
	vgt.fill_from = Vector2(0.5, 0.5)
	vgt.fill_to = Vector2(1.0, 1.0)
	var vgg: = Gradient.new()
	vgg.offsets = PackedFloat32Array([0.0, 0.55, 1.0])
	vgg.colors = PackedColorArray([Color(0, 0, 0, 0.0), Color(0, 0, 0, 0.15), Color(0, 0, 0, 0.88)])
	vgt.gradient = vgg
	vgt.width = 256
	vgt.height = 256
	vg.texture = vgt
	vg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	vg.set_anchors_preset(Control.PRESET_FULL_RECT)
	vg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.add_child(vg)
	var bar_t: = ColorRect.new()
	bar_t.color = Color(0, 0, 0, 0.0)
	bar_t.set_anchors_preset(Control.PRESET_TOP_WIDE)
	bar_t.offset_bottom = 70
	bar_t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.add_child(bar_t)
	var bar_b: = ColorRect.new()
	bar_b.color = Color(0, 0, 0, 0.0)
	bar_b.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	bar_b.offset_top = -70
	bar_b.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.add_child(bar_b)
	var lc: = MarginContainer.new()
	lc.set_anchors_preset(Control.PRESET_LEFT_WIDE)
	lc.offset_right = 640
	lc.add_theme_constant_override("margin_left", 70)
	lc.add_theme_constant_override("margin_top", 30)
	lc.add_theme_constant_override("margin_bottom", 30)
	lc.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.add_child(lc)
	menu_lc = lc
	title_ov = Control.new()
	title_ov.set_anchors_preset(Control.PRESET_FULL_RECT)
	title_ov.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.add_child(title_ov)
	var tdim: = ColorRect.new()
	tdim.color = Color(0, 0, 0, 0.0)
	tdim.set_anchors_preset(Control.PRESET_FULL_RECT)
	tdim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	title_ov.add_child(tdim)
	var tb: = center_box(title_ov, 4)
	var tt1: = mk_label("SHADOW", 120, Color(0.95, 0.9, 0.8))
	var tt2: = mk_label("CLASH", 120, Color(0.85, 0.12, 0.1))
	var ttv: = VBoxContainer.new()
	ttv.add_theme_constant_override("separation", -52)
	ttv.add_child(tt1)
	ttv.add_child(tt2)
	tb.add_child(ttv)
	var tsp: = Control.new()
	tsp.custom_minimum_size = Vector2(0, 90)
	tb.add_child(tsp)
	title_prompt = mk_label("PRESS ANY BUTTON", 38, Color(1, 0.97, 0.9))
	tb.add_child(title_prompt)
	var v: = VBoxContainer.new()
	v.add_theme_constant_override("separation", 14)
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	lc.add_child(v)
	menu_v = v
	var t: = mk_label("SHADOW", 70, Color(0.95, 0.9, 0.8))
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	t.add_theme_constant_override("outline_size", 10)
	t.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
	var t2: = mk_label("CLASH", 70, Color(0.85, 0.12, 0.1))
	t2.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	t2.add_theme_constant_override("outline_size", 10)
	t2.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
	var tv: = VBoxContainer.new()
	tv.add_theme_constant_override("separation", -34)
	tv.add_child(t)
	tv.add_child(t2)
	v.add_child(tv)
	var tl: = mk_label("BLOOD  ·  HONOR  ·  ONE LAST ROUND", 22, Color(0.75, 0.7, 0.62))
	tl.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	v.add_child(tl)
	var sp: = Control.new()
	sp.custom_minimum_size = Vector2(0, 24)
	v.add_child(sp)
	var mb: = func(txt: String, cb: Callable, hot: = false) -> Button:
		var b: = Button.new()
		b.text = txt
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.custom_minimum_size = Vector2(420, 52)
		b.add_theme_font_size_override("font_size", 28)
		b.add_theme_color_override("font_color", Color(0.96, 0.93, 0.86))
		for st in ["normal", "hover", "pressed", "focus"]:
			var sb: = StyleBoxFlat.new()
			sb.bg_color = Color(0.7, 0.08, 0.08, 0.9) if hot else Color(0.05, 0.05, 0.06, 0.62)
			if st == "pressed": sb.bg_color = Color(0.85, 0.15, 0.1, 0.95)
			sb.border_color = Color(0.9, 0.15, 0.1) if hot else Color(0.85, 0.7, 0.35)
			sb.border_width_left = 8
			sb.content_margin_left = 28
			sb.skew = Vector2(0.18, 0)
			b.add_theme_stylebox_override(st, sb)
		b.pressed.connect(cb)
		return b
	v.add_child(mb.call("PLAY OFFLINE", func(): show_modes(), true))
	v.add_child(mb.call("PLAY ONLINE", func(): online_entry()))
	v.add_child(mb.call("HOW TO PLAY", func(): show_help()))
	v.add_child(mb.call("SETTINGS", func(): show_screen("settings")))
	v.add_child(mb.call("CREDITS", func(): show_screen("credits")))
	var lbtn: Button = mb.call("LANGUAGE: ENGLISH", func(): set_lang("ar" if lang == "en" else "en"))
	lbtn.add_theme_font_size_override("font_size", 24)
	v.add_child(lbtn)
	scr["coins"] = mk_label("", 30, Color(0.85, 0.7, 0.35))
	scr["coins"].position = Vector2(30, 20)
	m.add_child(scr["coins"])
	toast = mk_label("", 28, Color(1, 0.8, 0.5))
	toast.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	toast.position = Vector2(-300, -80)
	ui.add_child(toast)

	var s: = full(ui)
	scr["select"] = s
	var d2: = ColorRect.new()
	d2.color = Color(0.02, 0.02, 0.03, 0.82)
	d2.set_anchors_preset(Control.PRESET_FULL_RECT)
	d2.anchor_left = 0.36
	d2.offset_left = 0
	s.add_child(d2)
	var sv: = center_box(s, 10)
	sv.get_parent().anchor_left = 0.36
	sv.get_parent().offset_left = 0
	sv.add_child(mk_label("SELECT FIGHTER", 44))
	var row: = HBoxContainer.new()
	row.add_theme_constant_override("separation", 22)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	var sc: = ScrollContainer.new()
	sel_sc = sc
	sc.custom_minimum_size = Vector2(620, 300)
	sc.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	sc.add_child(row)
	var hb: = HBoxContainer.new()
	hb.alignment = BoxContainer.ALIGNMENT_CENTER
	hb.add_child(mk_btn("<", 40, Vector2(70, 200), func(): sel_scroll(-520)))
	hb.add_child(sc)
	hb.add_child(mk_btn(">", 40, Vector2(70, 200), func(): sel_scroll(520)))
	sv.add_child(hb)
	row.add_child(make_random_card())
	for id in CH:
		row.add_child(make_char_card(id))
	sv.add_child(mk_label("OPPONENT", 32))
	var orow: = HBoxContainer.new()
	orow.add_theme_constant_override("separation", 12)
	orow.alignment = BoxContainer.ALIGNMENT_CENTER
	var osc: = ScrollContainer.new()
	osc.custom_minimum_size = Vector2(620, 66)
	osc.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	osc.add_child(orow)
	sv.add_child(osc)
	make_opp_btn(orow, "", "RANDOM")
	for id2 in CH:
		make_opp_btn(orow, id2, CH[id2].name)
	sv.add_child(mk_label("BOT LEVEL", 28))
	var drow: = HBoxContainer.new()
	drow.add_theme_constant_override("separation", 14)
	drow.alignment = BoxContainer.ALIGNMENT_CENTER
	sv.add_child(drow)
	for di in 3:
		var db: = mk_btn(["EASY", "NORMAL", "HARD"][di], 26, Vector2(190, 54), func(): pass)
		diff_btns.append(db)
		drow.add_child(db)
	for di2 in 3:
		var didx: = di2
		diff_btns[didx].pressed.connect( func():
			bot_diff = didx
			refresh_select())
	sv.add_child(mk_label("SELECT ARENA", 32))
	var arow: = HBoxContainer.new()
	arow.add_theme_constant_override("separation", 14)
	arow.alignment = BoxContainer.ALIGNMENT_CENTER
	var asc: = ScrollContainer.new()
	arena_sc = asc
	asc.custom_minimum_size = Vector2(620, 150)
	asc.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	asc.add_child(arow)
	sv.add_child(asc)
	arow.add_child(make_random_arena_card())
	for ai in ALLOWED:
		arow.add_child(make_arena_card(ai))
	var row3: = HBoxContainer.new()
	row3.add_theme_constant_override("separation", 20)
	row3.alignment = BoxContainer.ALIGNMENT_CENTER
	sv.add_child(row3)
	row3.add_child(mk_btn("BACK", 32, Vector2(220, 62), func(): show_menu()))
	row3.add_child(mk_btn("START FIGHT", 34, Vector2(360, 62), func(): fight_with_loading(), true))

	var h: = full(ui)
	scr["help"] = h
	var d3: = ColorRect.new()
	d3.color = Color(0.02, 0.02, 0.03, 0.9)
	d3.set_anchors_preset(Control.PRESET_FULL_RECT)
	h.add_child(d3)
	var hv: = center_box(h, 10)
	hv.add_child(mk_label("HOW TO PLAY", 56))
	hv.add_child(mk_label("Keyboard:  A / D move   J punch   K kick   L block   SPACE special", 28))
	hv.add_child(mk_label("Gamepad:  D-pad / stick move   X punch   A kick   R1 block   Y special", 28))
	hv.add_child(mk_label("Touch:  on-screen buttons", 28))
	hv.add_child(mk_label("Hits and kicks fill the energy bar. When it is full, SPECIAL takes\na big chunk of health but never kills. Best of 3 rounds.", 26, Color(0.8, 0.75, 0.65)))
	hv.add_child(mk_btn("BACK", 32, Vector2(260, 62), func(): show_menu(), true))

	var cr: = full(ui)
	scr["credits"] = cr
	var crd: = ColorRect.new()
	crd.color = Color(0.02, 0.02, 0.03, 0.92)
	crd.set_anchors_preset(Control.PRESET_FULL_RECT)
	cr.add_child(crd)
	var crv: = center_box(cr, 12)
	crv.add_child(mk_label("CREDITS", 50))
	crv.add_child(mk_label("Characters and animations: Mixamo (Adobe), free licence\n3D props: Poly Haven, CC0 (polyhaven.com)\nSound effects: Mixkit Sound Effects Free License (mixkit.co); OpenGameArt.org CC0 packs\nMusic: OpenGameArt.org CC0 tracks; \"The Final Exchange\" supplied by the game owner\nIcons: game-icons.net, CC BY 3.0 (Lorc, Delapouite and contributors)\nFonts: Cinzel and Cairo, SIL Open Font License", 24, Color(0.85, 0.8, 0.7)))
	crv.add_child(mk_btn("BACK", 32, Vector2(260, 62), func(): show_menu(), true))

	var se: = full(ui)
	scr["settings"] = se
	var zz_d4: = ColorRect.new()
	zz_d4.color = Color(0.02, 0.02, 0.03, 0.92)
	zz_d4.set_anchors_preset(Control.PRESET_FULL_RECT)
	se.add_child(zz_d4)
	var sev: = center_box(se, 10)
	sev.add_child(mk_label("SETTINGS", 50))
	for zz_it in [["MUSIC", "vol_music"], ["HIT SOUNDS", "vol_sfx"], ["VOICES", "vol_voice"]]:
		var srow: = HBoxContainer.new()
		srow.add_theme_constant_override("separation", 16)
		srow.alignment = BoxContainer.ALIGNMENT_CENTER
		var zz_lb: = mk_label(zz_it[0], 28)
		zz_lb.custom_minimum_size = Vector2(260, 40)
		srow.add_child(zz_lb)
		var zz_sl: = HSlider.new()
		zz_sl.min_value = 0.0
		zz_sl.max_value = 1.0
		zz_sl.step = 0.05
		zz_sl.custom_minimum_size = Vector2(520, 56)
		zz_sl.value = get(zz_it[1])
		var zz_key: String = zz_it[1]
		zz_sl.value_changed.connect( func(v: float):
			set(zz_key, v)
			if zz_key == "vol_music" and _music: _music.volume_db = _music_base + vdb(v)
			if zz_key == "vol_sfx": sfx("punch", -4)
			save_game())
		srow.add_child(zz_sl)
		sev.add_child(srow)
	var lb2: Button = mk_btn("LANGUAGE: ENGLISH", 26, Vector2(420, 56), func(): set_lang("ar" if lang == "en" else "en"))
	sev.add_child(lb2)
	sev.add_child(mk_btn("WATCH INTRO", 26, Vector2(420, 56), func():
		DirAccess.remove_absolute("user://cinskip")
		cin_start()))
	sev.add_child(mk_label("GRAPHICS", 34, Color(0.85, 0.7, 0.35)))
	var qsrow: = HBoxContainer.new()
	qsrow.add_theme_constant_override("separation", 14)
	qsrow.alignment = BoxContainer.ALIGNMENT_CENTER
	var zz_qbtns: = []
	for zz_qi in 3:
		var zz_qb: = mk_btn(["LOW", "MEDIUM", "HIGH"][zz_qi], 28, Vector2(190, 58), func(): pass)
		zz_qbtns.append(zz_qb)
		qsrow.add_child(zz_qb)
	var zz_qref: = func():
		for i in 3:
			zz_qbtns[i].add_theme_stylebox_override("normal", sbox(Color(0.47, 0.08, 0.08, 0.95) if quality == i else Color(0.09, 0.07, 0.08, 0.88)))
	for zz_qi in 3:
		var zz_idx: = zz_qi
		zz_qbtns[zz_qi].pressed.connect( func():
			quality = zz_idx
			apply_quality()
			save_game()
			zz_qref.call())
	zz_qref.call()
	sev.add_child(qsrow)
	sev.add_child(mk_btn("BACK", 32, Vector2(260, 62), func(): show_menu(), true))

	var lg: = full(ui)
	scr["login"] = lg
	var lgd: = ColorRect.new()
	lgd.color = Color(0.02, 0.02, 0.03, 0.92)
	lgd.set_anchors_preset(Control.PRESET_FULL_RECT)
	lg.add_child(lgd)
	var lgv: = center_box(lg, 12)
	lgv.add_child(mk_label("SHADOW CLASH ONLINE", 44))
	net_status = mk_label("", 24, Color(1.0, 0.5, 0.4))
	lgv.add_child(net_status)
	le_user = LineEdit.new()
	le_user.placeholder_text = L("USERNAME")
	le_user.custom_minimum_size = Vector2(440, 58)
	le_user.add_theme_font_size_override("font_size", 28)
	le_user.max_length = 16
	le_user.alignment = HORIZONTAL_ALIGNMENT_CENTER
	lgv.add_child(le_user)
	le_pass = LineEdit.new()
	le_pass.placeholder_text = L("PASSWORD")
	le_pass.custom_minimum_size = Vector2(440, 58)
	le_pass.add_theme_font_size_override("font_size", 28)
	le_pass.secret = true
	le_pass.max_length = 64
	le_pass.alignment = HORIZONTAL_ALIGNMENT_CENTER
	lgv.add_child(le_pass)
	lgv.add_child(mk_btn("LOGIN", 32, Vector2(440, 62), func(): net_auth(false), true))
	lgv.add_child(mk_btn("SIGN UP", 30, Vector2(440, 58), func(): net_auth(true)))
	lgv.add_child(mk_btn("BACK", 28, Vector2(240, 56), func(): show_menu()))

	var lbf: = full(ui)
	scr["lobby"] = lbf
	var lbd: = ColorRect.new()
	lbd.color = Color(0.02, 0.02, 0.03, 0.92)
	lbd.set_anchors_preset(Control.PRESET_FULL_RECT)
	lbf.add_child(lbd)
	var lbv: = center_box(lbf, 10)
	lbv.add_child(mk_label("ONLINE LOBBY", 44))
	lb_me = mk_label("", 26, Color(0.85, 0.7, 0.35))
	lbv.add_child(lb_me)
	lbv.add_child(mk_label("ROOMS", 30))
	var lsc: = ScrollContainer.new()
	lsc.custom_minimum_size = Vector2(560, 150)
	lsc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	lb_rooms_v = VBoxContainer.new()
	lb_rooms_v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lsc.add_child(lb_rooms_v)
	lbv.add_child(lsc)
	lbv.add_child(mk_btn("REFRESH", 26, Vector2(240, 50), func(): refresh_rooms()))
	le_rname = LineEdit.new()
	le_rname.placeholder_text = L("ROOM NAME")
	le_rname.custom_minimum_size = Vector2(440, 54)
	le_rname.add_theme_font_size_override("font_size", 26)
	le_rname.max_length = 20
	le_rname.alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbv.add_child(le_rname)
	le_rpw = LineEdit.new()
	le_rpw.placeholder_text = L("PASSWORD (optional)")
	le_rpw.custom_minimum_size = Vector2(440, 54)
	le_rpw.add_theme_font_size_override("font_size", 26)
	le_rpw.max_length = 24
	le_rpw.alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbv.add_child(le_rpw)
	var lrow: = HBoxContainer.new()
	lrow.add_theme_constant_override("separation", 16)
	lrow.alignment = BoxContainer.ALIGNMENT_CENTER
	lrow.add_child(mk_btn("CREATE ROOM", 28, Vector2(280, 58), func(): net_join(le_rname.text.strip_edges(), le_rpw.text), true))
	lrow.add_child(mk_btn("JOIN", 28, Vector2(200, 58), func(): net_join(le_rname.text.strip_edges(), le_rpw.text)))
	lbv.add_child(lrow)
	lb_status = mk_label("", 24, Color(1.0, 0.5, 0.4))
	lbv.add_child(lb_status)
	lbv.add_child(mk_btn("BACK", 28, Vector2(240, 56), func(): show_menu()))

	var r_rmf: = full(ui)
	scr["room"] = r_rmf
	var r_rmd: = ColorRect.new()
	r_rmd.color = Color(0.02, 0.02, 0.03, 0.94)
	r_rmd.set_anchors_preset(Control.PRESET_FULL_RECT)
	r_rmf.add_child(r_rmd)
	var r_rmv: = center_box(r_rmf, 14)
	rm_title = mk_label("ROOM", 44)
	r_rmv.add_child(rm_title)
	for ri in 2:
		var rpnl: = PanelContainer.new()
		rpnl.custom_minimum_size = Vector2(700, 96)
		rpnl.add_theme_stylebox_override("panel", sbox(Color(0.09, 0.07, 0.08, 0.92)))
		var r_hb: = HBoxContainer.new()
		r_hb.add_theme_constant_override("separation", 22)
		var r_por: = TextureRect.new()
		r_por.custom_minimum_size = Vector2(80, 80)
		r_por.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		r_por.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		r_hb.add_child(r_por)
		var r_nm: = mk_label("", 30)
		r_nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		r_hb.add_child(r_nm)
		var r_st: = mk_label("", 30)
		r_hb.add_child(r_st)
		rpnl.add_child(r_hb)
		r_rmv.add_child(rpnl)
		rm_rows.append({"port": r_por, "name": r_nm, "st": r_st})
	rm_info = mk_label("", 24, Color(1.0, 0.7, 0.4))
	r_rmv.add_child(rm_info)
	var r_rbr: = HBoxContainer.new()
	r_rbr.add_theme_constant_override("separation", 16)
	r_rbr.alignment = BoxContainer.ALIGNMENT_CENTER
	rm_map_btn = mk_btn("MAP", 26, Vector2(520, 56), func(): room_map_step())
	r_rmv.add_child(rm_map_btn)
	rm_ready_btn = mk_btn("READY", 32, Vector2(300, 64), func(): room_toggle_ready(), true)
	r_rbr.add_child(rm_ready_btn)
	rm_start_btn = mk_btn("START", 32, Vector2(240, 64), func(): room_start())
	r_rbr.add_child(rm_start_btn)
	r_rbr.add_child(mk_btn("LEAVE", 28, Vector2(200, 64), func(): room_leave()))
	r_rmv.add_child(r_rbr)

	var u: = full(ui)
	scr["hud"] = u
	for side in ["a", "b"]:
		var frame: = ColorRect.new()
		frame.color = Color(0.78, 0.6, 0.25)
		u.add_child(frame)
		var bg: = ColorRect.new()
		bg.color = Color(0.05, 0.04, 0.04, 0.95)
		u.add_child(bg)
		var trail: = ColorRect.new()
		trail.color = Color(0.95, 0.78, 0.2)
		u.add_child(trail)
		var fill: = ColorRect.new()
		fill.color = Color(0.72, 0.12, 0.12)
		u.add_child(fill)
		var sheen: = ColorRect.new()
		sheen.color = Color(1, 1, 1, 0.14)
		u.add_child(sheen)
		var pframe: = ColorRect.new()
		pframe.color = Color(0.78, 0.6, 0.25)
		u.add_child(pframe)
		var port: = TextureRect.new()
		port.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		port.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		u.add_child(port)
		var ebg: = ColorRect.new()
		ebg.color = Color(0.05, 0.04, 0.04, 0.9)
		u.add_child(ebg)
		var ef: = ColorRect.new()
		ef.color = Color(0.85, 0.65, 0.2)
		u.add_child(ef)
		var nl: = mk_label("", 30)
		u.add_child(nl)
		var pips: = mk_label("", 30, Color(0.85, 0.7, 0.35))
		u.add_child(pips)
		hud[side] = {"frame": frame, "trail": trail, "sheen": sheen, "pframe": pframe, "port": port, "tr": 100.0, "bg": bg, "fill": fill, "ebg": ebg, "ef": ef, "nl": nl, "pips": pips}
	hud["timer"] = mk_label("60", 44)
	u.add_child(hud["timer"])
	hud["ready"] = mk_label("SPECIAL READY", 26, Color(1, 0.8, 0.25))
	u.add_child(hud["ready"])
	big_text = mk_label("", 84, Color(0.95, 0.85, 0.6))
	big_text.set_anchors_preset(Control.PRESET_CENTER)
	big_text.size = Vector2(1200, 160)
	big_text.position = Vector2(-600, -250)
	u.add_child(big_text)
	sub_text = mk_label("", 36, Color(0.85, 0.8, 0.7))
	sub_text.set_anchors_preset(Control.PRESET_CENTER)
	sub_text.size = Vector2(1200, 60)
	sub_text.position = Vector2(-600, 0)
	u.add_child(sub_text)
	hud["pause"] = mk_btn("II", 28, Vector2(64, 52), func(): open_pause())
	u.add_child(hud["pause"])
	hud["score"] = mk_label("", 44, Color(0.95, 0.9, 0.75))
	u.add_child(hud["score"])
	hud["end"] = center_box(u, 14)
	hud["end"].get_parent().anchor_left = 0.5
	hud["end"].get_parent().visible = false
	hud["end"].add_child(mk_label("", 96))
	hud["end"].add_child(mk_label("", 34, Color(0.85, 0.7, 0.35)))
	hud["end"].add_child(mk_btn("REMATCH", 36, Vector2(420, 66), func(): rematch_pressed(), true))
	hud["end"].add_child(mk_btn("MENU", 36, Vector2(420, 66), func(): show_menu()))
	var prow: = HBoxContainer.new()
	prow.add_theme_constant_override("separation", 8)
	prow.alignment = BoxContainer.ALIGNMENT_CENTER
	hud["end"].add_child(prow)
	pose_row = prow
	prow.add_child(mk_label("WIN POSE", 24, Color(0.85, 0.7, 0.35)))
	for pi in POSES.size():
		var pidx: = pi
		prow.add_child(mk_btn(str(pi + 1), 26, Vector2(64, 52), func(): pose_pick = pidx;apply_win_pose()))
	prow.add_child(mk_btn("RANDOM", 24, Vector2(140, 52), func(): pose_pick = -1;apply_win_pose()))

	pause_ui = full(ui)
	pause_ui.visible = false
	var pd: = ColorRect.new()
	pd.color = Color(0.02, 0.02, 0.03, 0.88)
	pd.set_anchors_preset(Control.PRESET_FULL_RECT)
	pause_ui.add_child(pd)
	var pv: = center_box(pause_ui, 12)
	pv.add_child(mk_label("PAUSED", 56))
	var vrow: = HBoxContainer.new()
	vrow.add_theme_constant_override("separation", 18)
	vrow.alignment = BoxContainer.ALIGNMENT_CENTER
	var vlb: = mk_label("VOLUME", 30)
	vlb.custom_minimum_size = Vector2(220, 48)
	vrow.add_child(vlb)
	vrow.add_child(mk_btn("-", 44, Vector2(90, 68), func(): vol_nudge(-0.1)))
	vrow.add_child(mk_btn("+", 44, Vector2(90, 68), func(): vol_nudge(0.1)))
	pv.add_child(vrow)
	pv.add_child(mk_label("QUALITY", 28, Color(0.85, 0.7, 0.35)))
	var pq: = HBoxContainer.new()
	pq.add_theme_constant_override("separation", 14)
	pq.alignment = BoxContainer.ALIGNMENT_CENTER
	pause_qbtns = []
	for qi in 3:
		var qb: = mk_btn(["LOW", "MEDIUM", "HIGH"][qi], 26, Vector2(190, 56), func(): pass)
		pause_qbtns.append(qb)
		pq.add_child(qb)
	for qi2 in 3:
		var qidx: = qi2
		pause_qbtns[qidx].pressed.connect( func():
			quality = qidx
			apply_quality()
			save_game()
			pause_qref())
	pv.add_child(pq)
	pv.add_child(mk_btn("RESUME", 34, Vector2(380, 66), func(): close_pause(), true))
	pv.add_child(mk_btn("QUIT TO MENU", 30, Vector2(380, 60), func():
		close_pause()
		show_menu()))

	var tc: = full(ui)
	scr["touch"] = tc
	var icons: = {"punch": "fist", "kick": "high-kick", "block": "shield-reflect", "special": "lightning-helix"}
	for k in icons:
		var p: = Panel.new()
		p.add_theme_stylebox_override("panel", rbox(Color(0.06, 0.05, 0.05, 0.62), Color(0.85, 0.68, 0.3, 0.95), 4))
		p.mouse_filter = Control.MOUSE_FILTER_IGNORE
		p.pivot_offset = Vector2(60, 60)
		tc.add_child(p)
		var ic: = TextureRect.new()
		ic.texture = load("res://ui/%s.png" % icons[k])
		ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		ic.set_anchors_preset(Control.PRESET_FULL_RECT)
		ic.offset_left = 22
		ic.offset_top = 22
		ic.offset_right = -22
		ic.offset_bottom = -22
		ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		ic.modulate = Color(0.95, 0.9, 0.8)
		p.add_child(ic)
		touch_rects[k] = p
	stick_base = Panel.new()
	stick_base.add_theme_stylebox_override("panel", rbox(Color(0.05, 0.05, 0.05, 0.35), Color(0.85, 0.68, 0.3, 0.7), 4))
	stick_base.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tc.add_child(stick_base)
	stick_knob = Panel.new()
	stick_knob.add_theme_stylebox_override("panel", rbox(Color(0.75, 0.55, 0.2, 0.85), Color(1, 0.92, 0.7, 0.95), 3))
	stick_knob.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tc.add_child(stick_knob)
	layout_hud()
	layout_touch()
	for k in scr:
		scr[k].visible = false

func make_char_card(id: String) -> Control:
	var b: = Button.new()
	b.custom_minimum_size = Vector2(210, 262)
	b.toggle_mode = false
	var tr: = TextureRect.new()
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	tr.set_anchors_preset(Control.PRESET_TOP_WIDE)
	tr.offset_left = 8
	tr.offset_right = -8
	tr.offset_top = 8
	tr.offset_bottom = 186
	tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if ResourceLoader.exists("res://ui/port_%s.png" % id):
		tr.texture = load("res://ui/port_%s.png" % id)
	b.add_child(tr)
	var n: = mk_label(CH[id].name, 36)
	n.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	n.offset_top = -78
	n.offset_bottom = -38
	b.add_child(n)
	var st: = mk_label(CH[id].style, 22, Color(0.7, 0.65, 0.55))
	st.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	st.offset_top = -40
	st.offset_bottom = -6
	b.add_child(st)
	b.pressed.connect( func():
		pick_char = id
		refresh_select())
	cards_char[id] = b
	return b

func make_random_card() -> Control:
	var b: = Button.new()
	b.custom_minimum_size = Vector2(210, 262)
	var q: = mk_label("?", 120, Color(0.95, 0.85, 0.5))
	q.set_anchors_preset(Control.PRESET_FULL_RECT)
	q.offset_bottom = -70
	q.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	q.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(q)
	var n: = mk_label("RANDOM", 36)
	n.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	n.offset_top = -78
	n.offset_bottom = -38
	n.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(n)
	var st: = mk_label(L("New fighter every match"), 20, Color(0.7, 0.65, 0.55))
	st.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	st.offset_top = -40
	st.offset_bottom = -6
	st.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(st)
	b.pressed.connect( func():
		pick_char = "random"
		refresh_select())
	cards_char["random"] = b
	return b

func make_opp_btn(orow: HBoxContainer, id: String, label: String):
	var b: = mk_btn(label, 24, Vector2(152, 56), func():
		pick_opp = id
		refresh_select())
	cards_opp[id] = b
	orow.add_child(b)

func make_arena_card(i: int) -> Control:
	var b: = Button.new()
	b.custom_minimum_size = Vector2(230, 138)
	b.set_meta("ai", i)
	var tr: = TextureRect.new()
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	tr.set_anchors_preset(Control.PRESET_FULL_RECT)
	tr.offset_left = 6
	tr.offset_top = 6
	tr.offset_right = -6
	tr.offset_bottom = -6
	tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if ResourceLoader.exists("res://ui/arena_%d.png" % i):
		tr.texture = load("res://ui/arena_%d.png" % i)
	b.add_child(tr)
	var nb: = ColorRect.new()
	nb.color = Color(0, 0, 0, 0.62)
	nb.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	nb.offset_top = -38
	nb.offset_left = 6
	nb.offset_right = -6
	nb.offset_bottom = -6
	nb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(nb)
	var n: = mk_label(L(ARENAS[i].name), 22)
	n.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	n.offset_top = -40
	n.offset_bottom = -4
	n.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(n)
	b.pressed.connect( func():
		pick_arena = i
		refresh_select())
	cards_arena.append(b)
	return b

const ALLOWED: = [4, 5, 6, 7, 8, 9, 10, 11]
var last_arena: = -1
func cur_arena() -> int:
	if pick_arena >= 0:
		last_arena = pick_arena
		return pick_arena
	var opts: Array = ALLOWED.duplicate()
	opts.erase(last_arena)
	last_arena = opts[randi() % opts.size()]
	return last_arena
func make_random_arena_card() -> Control:
	var b: = Button.new()
	b.custom_minimum_size = Vector2(230, 138)
	b.set_meta("ai", -1)
	var q: = mk_label("?", 80, Color(0.95, 0.85, 0.5))
	q.set_anchors_preset(Control.PRESET_FULL_RECT)
	q.offset_bottom = -34
	q.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	q.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(q)
	var n: = mk_label("RANDOM", 24)
	n.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	n.offset_top = -40
	n.offset_bottom = -4
	n.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(n)
	b.pressed.connect( func():
		pick_arena = -1
		refresh_select())
	cards_arena.append(b)
	return b
func step_arena(d: int):
	var k: int = ALLOWED.find(pick_arena)
	if k < 0: k = 0
	pick_arena = ALLOWED[(k + d + ALLOWED.size()) % ALLOWED.size()]
	refresh_select()

func refresh_select():
	if arena_view and pick_arena >= 0:
		var pth: = "res://ui/arena_%d.png" % pick_arena
		if ResourceLoader.exists(pth): arena_view.texture = load(pth)
		arena_name.text = "%s   (%d/%d)" % [L(ARENAS[pick_arena].name), maxi(ALLOWED.find(pick_arena), 0) + 1, ALLOWED.size()]
	for id in cards_char:
		var on: bool = (id == pick_char)
		var b: Button = cards_char[id]
		for s in ["normal", "hover", "pressed", "focus"]:
			b.add_theme_stylebox_override(s, sbox(Color(0.09, 0.07, 0.08, 0.9), Color(0.9, 0.2, 0.15) if on else Color(0.5, 0.42, 0.25), 5 if on else 2))
	for i in cards_arena.size():
		var b2: Button = cards_arena[i]
		var on2: bool = (int(b2.get_meta("ai")) == pick_arena)
		if on2 and arena_sc != null and b2.is_inside_tree():
			arena_sc.call_deferred("ensure_control_visible", b2)
		for s in ["normal", "hover", "pressed", "focus"]:
			b2.add_theme_stylebox_override(s, sbox(Color(0.09, 0.07, 0.08, 0.9), Color(0.9, 0.2, 0.15) if on2 else Color(0.5, 0.42, 0.25), 5 if on2 else 2))
	for oid in cards_opp:
		var on3: bool = (oid == pick_opp)
		var b3: Button = cards_opp[oid]
		for s3 in ["normal", "hover", "pressed", "focus"]:
			b3.add_theme_stylebox_override(s3, sbox(Color(0.09, 0.07, 0.08, 0.9), Color(0.9, 0.2, 0.15) if on3 else Color(0.5, 0.42, 0.25), 5 if on3 else 2))
	for di3 in diff_btns.size():
		var on4: bool = (di3 == bot_diff)
		var b4: Button = diff_btns[di3]
		b4.add_theme_stylebox_override("normal", sbox(Color(0.47, 0.08, 0.08, 0.95) if on4 else Color(0.09, 0.07, 0.08, 0.88)))

func safe_insets() -> Vector4:
	var vs: = get_viewport().get_visible_rect().size
	var ws: = Vector2(DisplayServer.window_get_size())
	var sa: = Rect2(DisplayServer.get_display_safe_area())
	if ws.x < 1.0 or sa.size.x < 1.0: return Vector4(0, 0, 0, 0)
	var k: = vs.x / ws.x
	var top: = maxf(0.0, sa.position.y * k)
	var left: = maxf(0.0, sa.position.x * k)
	var right: = maxf(0.0, (ws.x - sa.end.x) * k)
	var bottom: = maxf(0.0, (ws.y - sa.end.y) * k)
	if OS.has_feature("android"):
		top = maxf(top, 6.0)
		left = maxf(left, 24.0)
		right = maxf(right, 24.0)
	return Vector4(left, top, right, bottom)

var menu_lc: Control
var title_ov: Control
var title_prompt: Label
var title_open: = true
func title_dismiss():
	if not title_open: return
	title_open = false
	title_ov.visible = false
	menu_lc.visible = true
	menu_lc.modulate.a = 1.0

var sel_sc: ScrollContainer
func sel_scroll(d: float):
	var tw: = create_tween()
	tw.tween_property(sel_sc, "scroll_horizontal", int(sel_sc.scroll_horizontal + d), 0.25)

func layout_hud():
	var ins: = safe_insets()
	if scr.has("hud"):
		var u: Control = scr["hud"]
		u.offset_left = ins.x
		u.offset_top = ins.y
		u.offset_right = - ins.z
	var vs: = get_viewport().get_visible_rect().size
	vs.x -= ins.x + ins.z
	var bw: = vs.x * 0.38
	var ps: = 66.0
	for i in 2:
		var side: = "a" if i == 0 else "b"
		var h: Dictionary = hud[side]
		var x0: = 30.0 if i == 0 else vs.x - 30.0 - bw
		var barw: = bw - ps - 8
		var bx: = x0 + ps + 8 if i == 0 else x0
		var px: = x0 if i == 0 else x0 + bw - ps
		h["x0"] = bx
		h["bw"] = barw
		h.pframe.position = Vector2(px - 3, 2)
		h.pframe.size = Vector2(ps + 6, ps + 6)
		h.port.position = Vector2(px, 5)
		h.port.size = Vector2(ps, ps)
		h.frame.position = Vector2(bx - 3, 6)
		h.frame.size = Vector2(barw + 6, 26)
		h.bg.position = Vector2(bx, 9)
		h.bg.size = Vector2(barw, 20)
		h.ebg.position = Vector2(bx, 36)
		h.ebg.size = Vector2(barw * 0.62, 9)
		h.nl.add_theme_font_size_override("font_size", 18)
		h.nl.position = Vector2(bx, 50)
		h.nl.size = Vector2(barw, 24)
		h.nl.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT if i == 0 else HORIZONTAL_ALIGNMENT_RIGHT
		h.pips.position = Vector2(bx + (barw * 0.64 if i == 0 else 0.0), 50)
		h.pips.size = Vector2(barw * 0.36, 24)
		h.pips.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT if i == 0 else HORIZONTAL_ALIGNMENT_RIGHT
		if i == 1:
			h.ebg.position.x = bx + barw - barw * 0.62
	hud.timer.position = Vector2(vs.x / 2 - 60, -6)
	hud.timer.size = Vector2(120, 60)
	hud.score.position = Vector2(vs.x / 2 - 110, 50)
	hud.score.size = Vector2(220, 48)
	hud.score.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hud.ready.position = Vector2(24, 118)
	hud.ready.size = Vector2(400, 36)
	hud.pause.position = Vector2(vs.x / 2 - 23, 104)
	hud.pause.custom_minimum_size = Vector2(46, 38)
	hud.pause.size = Vector2(46, 38)

func layout_touch():
	if touch_rects.is_empty(): return
	var vs: = get_viewport().get_visible_rect().size
	var sz: = clampf(vs.y * 0.155, 88, 132)
	var pad: = 28.0
	var big: = sz * 1.15
	var rx: = vs.x - pad
	var by: = vs.y - pad
	touch_rects.punch.size = Vector2(big, big)
	touch_rects.kick.size = Vector2(sz, sz)
	touch_rects.block.size = Vector2(sz * 0.9, sz * 0.9)
	touch_rects.special.size = Vector2(sz, sz)
	touch_rects.punch.position = Vector2(rx - big, by - big)
	touch_rects.kick.position = Vector2(rx - big - sz - 14, by - sz - 4)
	touch_rects.block.position = Vector2(rx - big - sz * 0.9 - 26, by - sz - sz * 0.9 - 12)
	touch_rects.special.position = Vector2(rx - sz, by - big - sz - 14)
	for k in touch_rects:
		touch_rects[k].pivot_offset = touch_rects[k].size * 0.5
	if stick_base:
		var bs: = sz * 1.5
		stick_base.size = Vector2(bs, bs)
		stick_knob.size = Vector2(bs * 0.45, bs * 0.45)
		if stick_idx < 0:
			stick_org = Vector2(pad + bs * 0.5 + 20, vs.y - bs * 0.5 - pad)
		stick_base.position = stick_org - stick_base.size * 0.5
		stick_knob.position = stick_org + stick_vec * bs * 0.5 - stick_knob.size * 0.5
	layout_hud()

func show_screen(name: String):
	for k in ["menu", "select", "help", "settings", "credits", "hud", "touch", "login", "lobby", "room", "modes", "story"]:
		if scr.has(k): scr[k].visible = false
	if name != "":
		scr[name].visible = true
	call_deferred("fit_all")
	get_tree().create_timer(0.15).timeout.connect(fit_all)

func say(t: String):
	toast.text = t
	toast.modulate.a = 1.0
	var tw: = create_tween()
	tw.tween_interval(2.0)
	tw.tween_property(toast, "modulate:a", 0.0, 0.6)


func clear_world():
	if world:
		world.queue_free()
		world = null
	fa = null
	fb = null
	fight_paused = false
	if pause_ui: pause_ui.visible = false
	Engine.time_scale = 1.0

var _pre: = []
var _lg: = -1
func preload_start(dirs: = ["res://sky/", "res://anim/", "res://mx/"]):
	var seen: = {}
	for d in dirs:
		var da: = DirAccess.open(d)
		if da == null: continue
		for fn in da.get_files():
			var nm: = fn.trim_suffix(".remap").trim_suffix(".import")
			var ext: = nm.get_extension().to_lower()
			if ext not in ["gltf", "glb", "fbx", "hdr", "res", "jpg", "png"]: continue
			if d == "res://mx/" and ext != "fbx": continue
			var p: String = d + nm
			if seen.has(p): continue
			seen[p] = true
			if ResourceLoader.exists(p):
				ResourceLoader.load_threaded_request(p)
				_pre.append(p)

func preload_progress() -> float:
	if _pre.is_empty(): return 1.0
	var done: = 0
	for p in _pre:
		var st: = ResourceLoader.load_threaded_get_status(p)
		if st != ResourceLoader.THREAD_LOAD_IN_PROGRESS: done += 1
	return float(done) / float(_pre.size())

func show_loading(dur: = 3.2):
	var vs: = get_viewport().get_visible_rect().size
	var k: = vs.y / 720.0
	var L: = Control.new()
	L.set_anchors_preset(Control.PRESET_FULL_RECT)
	L.mouse_filter = Control.MOUSE_FILTER_STOP
	ui.add_child(L)
	var blk: = ColorRect.new()
	blk.color = Color.BLACK
	blk.set_anchors_preset(Control.PRESET_FULL_RECT)
	L.add_child(blk)
	var off: = (vs.x - 1280.0 * k) * 0.5
	var bg: = TextureRect.new()
	bg.texture = load("res://ui/load_bg.png")
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_SCALE
	bg.position = Vector2(off, 0)
	bg.size = Vector2(1280.0 * k, 720.0) * 1.0
	bg.size = Vector2(1280.0 * k, vs.y)
	L.add_child(bg)
	var chars: = []
	for spec in [["res://ui/load_ely.png", 70.0], ["res://ui/load_erika.png", 1280.0 - 392.0 - 70.0]]:
		var t: = TextureRect.new()
		t.texture = load(spec[0])
		t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		t.stretch_mode = TextureRect.STRETCH_SCALE
		var sz: Vector2 = t.texture.get_size() * k
		t.size = sz
		t.position = Vector2(off + spec[1] * k, vs.y - sz.y - 0.0)
		t.pivot_offset = Vector2(sz.x * 0.5, sz.y)
		L.add_child(t)
		chars.append(t)
	var bar_bg: = ColorRect.new()
	bar_bg.color = Color(0.1, 0.02, 0.03, 0.9)
	bar_bg.size = Vector2(640 * k, 10 * k)
	bar_bg.position = Vector2((vs.x - 640 * k) * 0.5, vs.y - 54 * k)
	L.add_child(bar_bg)
	var bar: = ColorRect.new()
	bar.color = Color(0.92, 0.12, 0.1)
	bar.size = Vector2(1, 10 * k)
	bar.position = bar_bg.position
	L.add_child(bar)
	var lb: = mk_label("LOADING", int(26 * k), Color(0.9, 0.85, 0.8))
	lb.position = Vector2(bar_bg.position.x, vs.y - 96 * k)
	L.add_child(lb)
	var t0: = Time.get_ticks_msec()
	while true:
		var el: = (Time.get_ticks_msec() - t0) / 1000.0
		var pg: = preload_progress()
		if int(el * 2.0) != _lg:
			_lg = int(el * 2.0)
		if el >= dur and (pg >= 1.0 or el > 12.0): break
		bar.size.x = maxf(1.0, bar_bg.size.x * minf(ease(minf(el / dur, 1.0), -1.6), maxf(pg, 0.05)))
		lb.text = "LOADING" + ".".repeat(int(el * 3.0) % 4)
		chars[0].scale = Vector2(1.0 + 0.008 * sin(el * 2.3), 1.0 + 0.014 * sin(el * 2.3 + 0.4))
		chars[1].scale = Vector2(1.0 + 0.008 * sin(el * 2.0 + 1.6), 1.0 + 0.014 * sin(el * 2.0 + 2.0))
		chars[0].rotation = 0.012 * sin(el * 1.1)
		chars[1].rotation = 0.012 * sin(el * 1.0 + 1.0)
		await get_tree().process_frame
	var tw: = create_tween()
	tw.tween_property(L, "modulate:a", 0.0, 0.5)
	await tw.finished
	L.queue_free()

func show_menu():
	net_close_ws()
	mode = "menu"
	save_game()
	clear_world()
	hud.end.get_parent().visible = false
	build_arena(4)
	spawn_pair("ely", "erika", -1.4, 1.4)
	for f in [fa, fb]:
		play(f, "idle", 1.0, 0.2)
	show_screen("menu")
	menu_lc.visible = not title_open
	title_ov.visible = title_open
	music("menu", -8.0)
	scr.coins.text = ("COINS  %d" % coins) if lang == "en" else ("العملات  %d" % coins)

var show_f: F
func show_select():
	if not ("--nopre" in OS.get_cmdline_user_args()): preload_start(["res://m2d/", "res://m2c/"])
	mode = "select"
	show_screen("select")
	clear_world()
	build_arena(4)
	show_f = null
	refresh_select()

func showcase_update():
	if world == null or _loading: return
	var want: = pick_char
	if want == "random" or not CH.has(want):
		if show_f == null or menu_t > rand_cycle_t:
			rand_cycle_t = menu_t + 1.5
			var ids2: = CH.keys()
			if show_f != null: ids2.erase(show_f.id)
			want = ids2[randi() % ids2.size()]
		else:
			want = show_f.id
	if show_f == null or show_f.id != want:
		if show_f != null and is_instance_valid(show_f.root): show_f.root.queue_free()
		show_f = make_fighter(want, Vector3(0, 0, -2), 0.0)
		show_f.root.visible = false
		var sf: = show_f
		get_tree().process_frame.connect( func():
			if is_instance_valid(sf.root):
				play(sf, "idle", 1.0, 0.0)
				sf.root.visible = true, CONNECT_ONE_SHOT)
	show_f.root.position = Vector3(-0.55, 0, -2)
	show_f.root.rotation.y = menu_t * 0.7
	var h: float = CH[show_f.id].h
	if h < 1.0: h = 1.8
	cam.fov = 36.0
	var fc: = Vector3(-0.55, h * 0.52, -2)
	cam.position = Vector3(-0.55 + 0.22 * h, h * 0.72, -2 + h * 2.5)
	cam.look_at(fc)
	var dd: = cam.position.distance_to(fc)
	var asp: = get_viewport().get_visible_rect().size.x / get_viewport().get_visible_rect().size.y
	var hw: = dd * tan(deg_to_rad(cam.fov * 0.5)) * asp
	cam.look_at(fc + cam.basis.x * hw * 0.42)

func show_help():
	show_screen("help")

const TIPS: = ["Block absorbs most damage but not specials.", "Kicks launch the opponent into the air.", "Fill the energy bar, then unleash your special.", "Keep your distance: big fighters hit hard but move slow.", "Hits and kicks fill your energy bar.", "Watch the opponent's energy: a special can turn a round."]
var _loading: = false
func fight_with_loading():
	if _loading: return
	_loading = true
	var gp: = AudioStreamPlayer.new()
	gp.stream = load("res://voice/go_%s_%s.wav" % ["f" if pick_char in ["erika", "medea", "eve"] else "m", lang])
	gp.volume_db = vdb(vol_voice)
	add_child(gp)
	gp.play()
	gp.finished.connect(gp.queue_free)
	if "--ldshot" in OS.get_cmdline_user_args():
		get_tree().create_timer(1.6, true, false, true).timeout.connect( func():
			get_viewport().get_texture().get_image().save_png("/tmp/ldshot.png")
			get_tree().quit())
	var vs: = get_viewport().get_visible_rect().size
	var k: = vs.y / 720.0
	var ov: = Control.new()
	ov.set_anchors_preset(Control.PRESET_FULL_RECT)
	ov.mouse_filter = Control.MOUSE_FILTER_STOP
	ui.add_child(ov)
	var blk: = ColorRect.new()
	blk.color = Color.BLACK
	blk.set_anchors_preset(Control.PRESET_FULL_RECT)
	ov.add_child(blk)
	var off: = (vs.x - 1280.0 * k) * 0.5
	var bg: = TextureRect.new()
	bg.texture = load("res://ui/load_bg.png")
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_SCALE
	bg.position = Vector2(off, 0)
	bg.size = Vector2(1280.0 * k, vs.y)
	ov.add_child(bg)
	var lchars: = []
	for spec in [["res://ui/load_ely.png", 70.0], ["res://ui/load_erika.png", 1280.0 - 392.0 - 70.0]]:
		var ct: = TextureRect.new()
		ct.texture = load(spec[0])
		ct.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		ct.stretch_mode = TextureRect.STRETCH_SCALE
		var csz: Vector2 = ct.texture.get_size() * k
		ct.size = csz
		ct.position = Vector2(off + spec[1] * k, vs.y - csz.y)
		ct.pivot_offset = Vector2(csz.x * 0.5, csz.y)
		ov.add_child(ct)
		lchars.append(ct)
	var bbg: = ColorRect.new()
	bbg.color = Color(0.1, 0.02, 0.03, 0.9)
	bbg.size = Vector2(640 * k, 10 * k)
	bbg.position = Vector2((vs.x - 640 * k) * 0.5, vs.y - 54 * k)
	ov.add_child(bbg)
	var bar: = ColorRect.new()
	bar.color = Color(0.92, 0.12, 0.1)
	bar.size = Vector2(2, 10 * k)
	bar.position = bbg.position
	ov.add_child(bar)
	var ttl: = mk_label("LOADING", int(26 * k), Color(0.9, 0.85, 0.8))
	ttl.position = Vector2(bbg.position.x, vs.y - 96 * k)
	ov.add_child(ttl)
	var lt0: = Time.get_ticks_msec()
	var lanim: = create_tween().set_ignore_time_scale(true).set_loops()
	lanim.tween_callback( func():
		var el: = (Time.get_ticks_msec() - lt0) / 1000.0
		ttl.text = "LOADING" + ".".repeat(int(el * 3.0) % 4)
		lchars[0].scale = Vector2(1.0 + 0.008 * sin(el * 2.3), 1.0 + 0.014 * sin(el * 2.3 + 0.4))
		lchars[1].scale = Vector2(1.0 + 0.008 * sin(el * 2.0 + 1.6), 1.0 + 0.014 * sin(el * 2.0 + 2.0))
		lchars[0].rotation = 0.012 * sin(el * 1.1)
		lchars[1].rotation = 0.012 * sin(el * 1.0 + 1.0)
	)
	lanim.tween_interval(0.016)
	var t0: = Time.get_ticks_msec()
	var setp: = func(p: float): bar.size.x = maxf(2.0, 640 * k * p)
	setp.call(0.05)
	await get_tree().process_frame
	clear_world()
	show_f = null
	await get_tree().process_frame
	await get_tree().process_frame
	start_fight(false)
	Engine.time_scale = 0.02
	setp.call(0.5)
	await get_tree().process_frame

	var wcol: = Color(1, 1, 1, 0.01)
	for id in ["warrok", "erika", "paladin", "maw", "vampire", "mutant"]:
		var ff: = fa
		var keep: String = ff.id
		ff.id = id
		pass
		ff.id = keep
	shake = 0.0
	setp.call(0.75)
	await get_tree().process_frame
	await get_tree().process_frame
	for n in ["block", "heavy", "kick", "punch", "thud", "whoosh"]:
		pass

	var left: = maxf(0.0, 5.5 - (Time.get_ticks_msec() - t0) / 1000.0)
	var tw: = create_tween().set_ignore_time_scale(true)
	tw.tween_method( func(v: float): setp.call(v), 0.75, 1.0, maxf(0.1, left))
	await tw.finished
	var wt: = 0
	while preload_progress() < 1.0 and wt < 300:
		wt += 1
		await get_tree().process_frame
	Engine.time_scale = 1.0
	var tf: = create_tween().set_ignore_time_scale(true)
	tf.tween_property(ov, "modulate:a", 0.0, 0.35)
	await tf.finished
	lanim.kill()
	ov.queue_free()
	_loading = false

var floor_h: = 0.0
func start_fight(auto: bool):
	floor_h = 0.0
	env.background_mode = Environment.BG_SKY
	save_game()
	clear_world()
	fight_paused = false
	if pause_ui: pause_ui.visible = false
	mode = "fight"
	build_arena(cur_arena())
	fx_tex()
	prewarm_fx()
	var ids: = CH.keys()
	rolled = pick_char
	if rolled == "random" or not CH.has(rolled):
		rolled = ids[randi() % ids.size()]
	ids.erase(rolled)
	var opp: String = force_opp
	if opp == "":
		opp = pick_opp if (pick_opp != "" and pick_opp != rolled and CH.has(pick_opp)) else ids[randi() % ids.size()]
	spawn_pair(rolled, opp, -1.6, 1.6)
	fb.ai = not ("--noai" in OS.get_cmdline_user_args())
	if auto:
		fa.ai = not ("--noai" in OS.get_cmdline_user_args())
	show_screen("hud")
	set_hud_visible(true)
	scr.touch.visible = show_touch
	hud.end.get_parent().visible = false
	round_n = 1
	tally_a = 0
	tally_b = 0
	fa.wins = 0
	fb.wins = 0
	hud.a.port.texture = load("res://ui/port_%s.png" % fa.id)
	hud.b.port.texture = load("res://ui/port_%s.png" % fb.id)
	hud.a.tr = 100.0
	hud.b.tr = 100.0
	hud.a.nl.text = L(fa.nm)
	hud.b.nl.text = L(fb.nm)
	begin_round()

func begin_round():
	vic_f = null
	ragdoll_stop_all()
	cam.fov = 48.0
	music("fight", -12.0)
	for f in [fa, fb]:
		f.hp = 100.0
		f.low_said = false
		f.en = 0.0 if round_n == 1 else f.en * 0.5
		if "--en" in OS.get_cmdline_user_args(): f.en = 100.0
		if "--ko" in OS.get_cmdline_user_args(): f.hp = 4.0
		f.st = "idle"
		f.posed = false
		f.stun = 0.0
		f.kbv = Vector2.ZERO
		f.blocking = false
		f.root.rotation.x = 0.0
	fa.x = -1.6
	fb.x = 1.6
	fa.z = -2.0
	fb.z = -2.0
	fa.yaw = PI / 2.0
	if "--edge" in OS.get_cmdline_user_args():
		fa.x = 5.6
		fb.x = 7.3
	for ar in OS.get_cmdline_user_args():
		if ar == "--slam":
			get_tree().create_timer(2.0).timeout.connect( func():
				fb.st = "hit"
				fb.stun = 0.9
				fb.kbv = Vector2(6.5, 0)
				play(fb, "n_r3", 1.0, 0.0)
				launch(fb, 1.2)
				pain(fb, true))
		if ar == "--seq":
			var tl: = [[1.5, "punch"], [2.7, "punch"], [3.9, "kick"], [5.1, "kick"], [6.3, "punch"], [7.5, "kick"], [9.0, "special"]]
			for e in tl:
				var mvq: String = e[1]
				get_tree().create_timer(e[0]).timeout.connect( func(): if fa.st != "down": start_attack(fa, mvq))
		if ar == "--pausemenu":
			get_tree().create_timer(3.0).timeout.connect(open_pause)
		if ar == "--pausedemo":
			get_tree().create_timer(3.0).timeout.connect( func():
				open_pause()
				vol_nudge(-0.2)
				quality = 0
				apply_quality()
				pause_qref())
		if ar.begins_with("--sep="):
			var sepv: = float(ar.substr(6))
			fa.x = - sepv * 0.5
			fb.x = sepv * 0.5
		if ar.begins_with("--mv="):
			var mvn: = ar.substr(5)
			var mvt: float = 0.5 if "--fast" in OS.get_cmdline_user_args() else 2.2
			get_tree().create_timer(mvt).timeout.connect( func(): start_attack(fa, mvn))
	fb.yaw = - PI / 2.0
	fa.root.rotation.y = fa.yaw
	fb.root.rotation.y = fb.yaw
	cam_dir = Vector2(1, 0)
	fa.root.position = Vector3(fa.x, 0, fa.z)
	fb.root.position = Vector3(fb.x, 0, fb.z)
	for f in [fa, fb]:
		play(f, "idle", 1.0, 0.1)
	round_time = 60.0
	phase = "intro"
	phase_t = 0.0
	Engine.time_scale = 1.0
	big_text.text = ("ROUND %d" % round_n) if lang == "en" else ("الجولة %d" % round_n)
	sub_text.text = ""


func place(path: String, p: Vector3, ry: = 0.0, sc: = 1.0):
	var inst: Node3D = load(path).instantiate()
	inst.position = p
	inst.rotation.y = ry
	inst.scale = Vector3.ONE * sc
	world.add_child(inst)

func add_light(p: Vector3, col: Color, en: = 3.0, rng: = 7.0):
	var ol: = OmniLight3D.new()
	ol.position = p
	ol.light_color = col
	ol.light_energy = en
	ol.omni_range = rng
	world.add_child(ol)

func set_sky(name: String):
	var sm: = PanoramaSkyMaterial.new()
	sm.panorama = load("res://sky/%s.hdr" % name)
	var sky: = Sky.new()
	sky.sky_material = sm
	env.sky = sky

var kd_lift: = 0.0
var fence_segs: = []
func build_fence():
	fence_segs.clear()
	var N: = 28
	var wood: = StandardMaterial3D.new()
	wood.albedo_color = Color(0.3, 0.19, 0.1)
	wood.roughness = 0.95
	var wood2: = StandardMaterial3D.new()
	wood2.albedo_color = Color(0.24, 0.15, 0.08)
	wood2.roughness = 0.95
	for i in N:
		var a: = TAU * i / N
		var r: = arena_r + 0.55
		var seg: = Node3D.new()
		seg.position = Vector3(cos(a) * r, 0, sin(a) * r - 2.0)
		seg.rotation.y = - a + PI / 2.0
		var w: = TAU * r / N
		for k in 3:
			var pl: = MeshInstance3D.new()
			var bm: = BoxMesh.new()
			bm.size = Vector3(w * 1.02, 0.22, 0.07)
			bm.material = wood if k % 2 == 0 else wood2
			pl.mesh = bm
			pl.position = Vector3(0, 0.35 + k * 0.38, 0)
			pl.rotation.z = randf_range(-0.02, 0.02)
			seg.add_child(pl)
		for sx in [-0.5, 0.5]:
			var po: = MeshInstance3D.new()
			var pm: = BoxMesh.new()
			pm.size = Vector3(0.16, 1.35, 0.16)
			pm.material = wood2
			po.mesh = pm
			po.position = Vector3(sx * w, 0.67, 0)
			seg.add_child(po)
		world.add_child(seg)
		fence_segs.append({"n": seg, "a": a, "b": false})

func break_fence(a: float, power: float):
	var hit: = false
	for sg in fence_segs:
		if sg.b: continue
		var da: float = absf(wrapf(sg.a - a, - PI, PI))
		if da < TAU / 28.0 * (1.6 if power > 1.0 else 0.8):
			sg.b = true
			hit = true
			var seg: Node3D = sg.n
			var p: = seg.global_position + Vector3(0, 0.8, 0)
			seg.visible = false
			debris(p, 14, Color(0.34, 0.21, 0.11), 3.0, 4.5)
			debris(p, 6, Color(0.5, 0.36, 0.2), 2.0, 3.0)
	if hit:
		print("FENCE BROKEN ", a)
		sfx("woodbreak", 2)
		shake = maxf(shake, 0.7)

func fence_check(f: F):
	if "--dlog" in OS.get_cmdline_user_args() and f.st != "idle": print("FC ", f.id, " ", f.st, " ", f.kbv.length(), " ", Vector2(f.x, f.z + 2.0).length())
	if fence_segs.is_empty(): return
	if f.st != "hit" and f.st != "down": return
	if f.kbv.length() < 0.8 and f.air < 0.3: return
	var c: = Vector2(f.x, f.z + 2.0)
	if c.length() > arena_r - 0.35:
		break_fence(atan2(c.y, c.x), 1.5 if f.kbv.length() > 3.0 or f.air > 0.3 else 0.9)

func build_arena(n: int):
	_build_arena(n)
	apply_quality()

func apply_quality():
	var vp: = get_viewport()
	var mob: = OS.has_feature("android")
	match quality:
		0:
			vp.scaling_3d_scale = 0.55
			vp.msaa_3d = Viewport.MSAA_DISABLED
			fxq = 0.35
		1:
			vp.scaling_3d_scale = 0.75 if mob else 1.0
			vp.msaa_3d = Viewport.MSAA_DISABLED
			fxq = 1.0
		_:
			vp.scaling_3d_scale = 1.0
			vp.msaa_3d = Viewport.MSAA_2X
			fxq = 1.4
	if env:
		if quality == 0:
			env.glow_enabled = false
		elif quality == 2:
			env.glow_enabled = false
	var st: = [self]
	while not st.is_empty():
		var nd: Node = st.pop_back()
		for c in nd.get_children(): st.append(c)
		if nd is DirectionalLight3D:
			nd.shadow_enabled = true
			nd.directional_shadow_max_distance = 34.0
		if nd is OmniLight3D or nd is SpotLight3D:
			nd.visible = quality > 0 or nd.light_energy < 0.0

var fxq: = 1.0

func _build_arena(n: int):
	world = Node3D.new()
	add_child(world)
	var a: Dictionary = ARENAS[n]
	set_sky(a.sky)
	var D: = "res://m2d/"
	env.fog_enabled = false
	env.glow_enabled = false
	env.background_energy_multiplier = 1.0
	env.ambient_light_color = Color(0.4, 0.42, 0.55)
	env.ambient_light_energy = 0.8
	match n:
		4:
			arena_r = 8.0
			build_forest()
			build_fence()
		5:
			arena_r = 8.0
			build_volcano(a)
			build_fence()
		6:
			arena_r = 8.0
			build_castle(a)
			build_fence()
		7:
			arena_r = 8.0
			build_forest(true)
			build_fence()
		8:
			arena_r = 8.0
			build_forest(true, true)
			build_fence()
		9:
			arena_r = 5.2
			build_ring()
		10:
			arena_r = 6.2
			build_throne(a)
		11:
			arena_r = 8.0
			build_t3d()
		0, 1, 2:
			arena_r = 8.0
			var floor_n: = "floor_tile_large.gltf.glb"
			if n == 2: floor_n = "floor_dirt_large.gltf.glb"
			for x in 10:
				for z in 10:
					place(D + floor_n, Vector3((x - 4.5) * 2, 0, (z - 4.5) * 2 - 2))
			var wall: = "wall.gltf.glb" if n == 0 else "wall_cracked.gltf.glb"
			if n == 2: wall = "barrier.gltf.glb"
			for x in 10:
				place(D + wall, Vector3((x - 4.5) * 2, 0, -11.5))
				place(D + wall, Vector3((x - 4.5) * 2, 0, 7.5), PI)
			for z in 8:
				place(D + ("wall.gltf.glb" if n != 2 else wall), Vector3(-9.5, 0, (z - 3.5) * 2 - 2), PI / 2)
				place(D + ("wall.gltf.glb" if n != 2 else wall), Vector3(9.5, 0, (z - 3.5) * 2 - 2), - PI / 2)
			if n == 2:
				place(D + "crates_stacked.gltf.glb", Vector3(-8.0, 0, -10.0))
				place(D + "barrel_large_decorated.gltf.glb", Vector3(8.0, 0, -10.0))
			for i in 8:
				place(D + "torch_mounted.gltf.glb", Vector3(-7 + i * 2, 1.2, -11.3))
				place(D + "torch_mounted.gltf.glb", Vector3(-7 + i * 2, 1.2, 7.3), PI)
			for sx in [-8.5, 8.5]:
				for sz in [-10.5, 6.5]:
					place(D + "pillar.gltf.glb", Vector3(sx, 0, sz))
			pass
			if n == 1:
				place(D + "column.gltf.glb", Vector3(6.0, 0, -9.0))
			for lx in [-6, -2, 2, 6]:
				add_light(Vector3(lx, 2.2, -9.5), a.light, 3.0, 9.0)
				add_light(Vector3(lx, 2.2, 5.5), a.light, 2.0, 9.0)
		3:
			arena_r = 4.4
			var C: = "res://m2c/"
			for x in 5:
				place(C + "road_straight.gltf", Vector3((x - 2) * 2, 0, -2), PI / 2)
				place(C + "road_straight.gltf", Vector3((x - 2) * 2, 0, 0), PI / 2)
				place(C + "road_straight.gltf", Vector3((x - 2) * 2, 0, -4), PI / 2)
			place(C + "building_A.gltf", Vector3(-5, 0, -7))
			place(C + "building_C.gltf", Vector3(0, 0, -8))
			place(C + "building_E.gltf", Vector3(5, 0, -7))
			place(C + "building_B.gltf", Vector3(-7, 0, -1), PI / 2)
			place(C + "building_D.gltf", Vector3(7, 0, -1), - PI / 2)
			place(C + "streetlight.gltf", Vector3(-3, 0, -4))
			place(C + "streetlight.gltf", Vector3(3, 0, -4))
			place(C + "dumpster.gltf", Vector3(-4.5, 0, -5.2))
			place(C + "car_taxi.gltf", Vector3(4.2, 0, -5.0), 0.3)
			add_light(Vector3(-3, 3.4, -3.5), a.light, 4.0, 8.0)
			add_light(Vector3(3, 3.4, -3.5), a.light, 4.0, 8.0)


func scan(nm: String, pos: Vector3, h: float, ry: float):
	var path: = "res://env/pr/%s/%s.gltf" % [nm, nm]
	var ps: PackedScene = load(path) if ResourceLoader.exists(path) else null
	if ps == null:
		return
	var n: Node3D = ps.instantiate()
	var bb: = AABB()
	var first: = true
	for m in n.find_children("*", "MeshInstance3D", true, false):
		var a: AABB = m.transform * m.get_aabb()
		bb = a if first else bb.merge(a)
		first = false
	var sc: = h / maxf(0.01, bb.size.y)
	n.scale = Vector3.ONE * sc
	n.position = pos - Vector3(0, bb.position.y * sc, 0)
	n.rotation.y = ry
	world.add_child(n)

func ground(tex: String, nor: String, tint: Color, rep: = 12.0):
	var g: = MeshInstance3D.new()
	var pm: = PlaneMesh.new()
	pm.size = Vector2(120, 120)
	g.mesh = pm
	var mat: = StandardMaterial3D.new()
	mat.albedo_texture = load(tex)
	mat.normal_enabled = true
	mat.normal_texture = load(nor)
	mat.uv1_scale = Vector3(rep, rep, 1)
	mat.albedo_color = tint
	g.material_override = mat
	g.position = Vector3(0, 0, -2)
	world.add_child(g)

func cross_mesh(w: float, h: float) -> ArrayMesh:
	var st: = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for q in 3:
		var a: = q * PI / 3.0
		var dx: = Vector3(cos(a), 0, - sin(a)) * w * 0.5
		var p0: = - dx
		var p1: = dx
		var p2: = dx + Vector3(0, h, 0)
		var p3: = - dx + Vector3(0, h, 0)
		for t in [[p0, Vector2(0, 1)], [p1, Vector2(1, 1)], [p2, Vector2(1, 0)], [p0, Vector2(0, 1)], [p2, Vector2(1, 0)], [p3, Vector2(0, 0)]]:
			st.set_normal(Vector3.UP)
			st.set_uv(t[1])
			st.add_vertex(t[0])
	return st.commit()

func build_forest(night: = false, grove: = false):
	var sk: = env.sky
	env.background_energy_multiplier = 1.0
	env.ambient_light_color = Color(0.5, 0.56, 0.58)
	env.ambient_light_energy = 0.7
	env.fog_enabled = true
	env.fog_light_color = Color(0.2, 0.26, 0.25)
	env.fog_density = 0.02
	var tint: = Color(0.75, 0.8, 0.78)
	if night:
		env.ambient_light_color = Color(0.32, 0.12, 0.14)
		env.ambient_light_energy = 0.55
		env.fog_light_color = Color(0.22, 0.04, 0.05)
		env.fog_density = 0.045
		tint = Color(0.38, 0.2, 0.22)
		if grove:
			env.ambient_light_color = Color(0.34, 0.42, 0.62)
			env.ambient_light_energy = 1.2
			env.fog_light_color = Color(0.10, 0.14, 0.22)
			env.fog_density = 0.016
			tint = Color(0.30, 0.38, 0.48)
	ground("res://env/fg_diff.jpg", "res://env/fg_nor_gl.jpg", Color(0.8, 0.8, 0.8) if not night else (Color(0.45, 0.28, 0.28) if not grove else Color(0.62, 0.68, 0.78)), 14.0)
	var rng: = RandomNumberGenerator.new()
	rng.seed = 9
	var H: = [8.83, 7.8, 5.9]
	var mms: = []
	for k in 3:
		var sc: = 2.0
		var mm: = MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.mesh = cross_mesh(H[k] * 1.05 * 512.0 / 768.0, H[k] * 1.05)
		mm.use_colors = true
		mm.instance_count = 110
		var mi: = MultiMeshInstance3D.new()
		mi.multimesh = mm
		var m: = StandardMaterial3D.new()
		var tpath: String = "res://env/imp_%d.png" % k
		if not ResourceLoader.exists(tpath): tpath = "res://env/imp_0.png"
		m.albedo_texture = load(tpath)
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
		m.alpha_scissor_threshold = 0.5
		m.cull_mode = BaseMaterial3D.CULL_DISABLED
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.albedo_color = tint
		m.vertex_color_use_as_albedo = true
		mi.material_override = m
		world.add_child(mi)
		var hid2: Array = []
		for i in 110:
			hid2.append(false)
			mm.set_instance_color(i, Color(1, 1, 1, 1))
		foliage.append({"mm": mm, "hid": hid2})
		for i in 110:
			var a: = rng.randf() * TAU
			var r: = rng.randf_range(11.0, 36.0)
			var sc2: = rng.randf_range(1.5, 2.4)
			var b: = Basis(Vector3.UP, rng.randf() * TAU).scaled(Vector3.ONE * sc2)
			mm.set_instance_transform(i, Transform3D(b, Vector3(cos(a) * r, 0, sin(a) * r - 2.0)))
	for i in 10:
		var a: = rng.randf() * TAU
		var r: = rng.randf_range(4.0, 9.0)
		scan(["rock_07", "rock_09", "boulder_01"][i % 3], Vector3(cos(a) * r, 0, sin(a) * r - 2.0), rng.randf_range(0.5, 1.1), rng.randf() * 6.0)
	if grove:
		var spots: = [[-6.2, -6.5, 0.6], [6.4, -7.0, 2.4], [0.5, -9.4, 4.0], [-7.5, 1.5, 5.5], [7.2, 2.0, 1.0]]
		for k in spots.size():
			var sp: Array = spots[k]
			prop_statue(Vector3(sp[0], 0, sp[1]), 4.2, sp[2])
		for k in 3:
			var a3: = TAU * (k + 0.5) / 3.0 + 0.3
			var fp: = Vector3(cos(a3) * 8.8, 0, sin(a3) * 8.8 - 2.0)
			prop_fire_pit(fp, 0.9, 0.0)
			var ol: = OmniLight3D.new()
			ol.position = fp + Vector3(0, 1.2, 0)
			ol.light_color = Color(1.0, 0.55, 0.2)
			ol.light_energy = 2.2
			ol.omni_range = 7.0
			world.add_child(ol)
		prop_barrel(Vector3(-4.0, 0, -9.3), 0.4)
		prop_barrel(Vector3(-4.7, 0, -9.6), 1.2)
		prop_stump(Vector3(4.6, 0, 6.2), 0.8, 1.0)
	var sun: = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-30, 25, 0)
	sun.light_color = Color(1, 0.82, 0.62) if not night else (Color(0.95, 0.22, 0.18) if not grove else Color(0.45, 0.6, 1.0))
	sun.light_energy = 1.0 if not night else 0.9
	if grove:
		sun.light_energy = 1.9
	world.add_child(sun)
	if grove:
		var moon_fill: = OmniLight3D.new()
		moon_fill.position = Vector3(0, 6.5, -2.0)
		moon_fill.light_color = Color(0.62, 0.72, 1.0)
		moon_fill.light_energy = 2.4
		moon_fill.omni_range = 22.0
		world.add_child(moon_fill)
		var gfill: = OmniLight3D.new()
		gfill.position = Vector3(0, 2.2, -2.0)
		gfill.light_color = Color(0.5, 0.62, 0.85)
		gfill.light_energy = 1.1
		gfill.omni_range = 14.0
		world.add_child(gfill)

func t3d_tex(nm: String, uv: float):
	return null

func build_t3d():
	env.background_energy_multiplier = 0.9
	env.ambient_light_color = Color(0.4, 0.4, 0.5)
	env.ambient_light_energy = 0.7
	env.fog_enabled = true
	env.fog_light_color = Color(0.1, 0.09, 0.11)
	env.fog_density = 0.012
	var pl: = PlaneMesh.new()
	pl.size = Vector2(70, 70)
	var mi: = MeshInstance3D.new()
	mi.mesh = pl
	var mm: = StandardMaterial3D.new()
	mm.albedo_color = Color(0.2, 0.25, 0.17)
	mm.roughness = 1.0
	mi.material_override = mm
	mi.position = Vector3(0, 0, -2)
	world.add_child(mi)
	build_fence()

func build_volcano(a: Dictionary):
	env.background_energy_multiplier = 1.0
	env.ambient_light_color = Color(0.75, 0.5, 0.42)
	env.ambient_light_energy = 1.0
	env.fog_enabled = true
	env.fog_light_color = Color(0.28, 0.1, 0.06)
	env.fog_density = 0.016
	env.glow_enabled = false
	ground("res://env/pr/dark_rock_02_Diffuse.jpg", "res://env/pr/dark_rock_02_nor_gl.jpg", Color(0.62, 0.5, 0.45), 10.0)
	var rng: = RandomNumberGenerator.new()
	rng.seed = 11
	var cl: = ["namaqualand_cliff_01", "namaqualand_cliff_02", "rock_face_01", "rock_face_02"]
	for i in 18:
		var an: = i * TAU / 18.0
		scan(cl[i % 4], Vector3(cos(an) * 14, 0, sin(an) * 14 - 2.0), rng.randf_range(4, 5.5), - an + PI / 2.0 + rng.randf_range(-0.3, 0.3))
	for i in 10:
		var an: = i * TAU / 10.0 + 0.2
		scan("mountainside", Vector3(cos(an) * 21, 0, sin(an) * 21 - 2.0), rng.randf_range(14, 18), - an + PI / 2.0)
	for i in 10:
		var an: = rng.randf() * TAU
		var r: = rng.randf_range(5, 11)
		scan(["rock_07", "rock_09", "boulder_01"][i % 3], Vector3(cos(an) * r, 0, sin(an) * r - 2.0), rng.randf_range(0.6, 1.6), rng.randf() * 6.0)
	for i in 5:
		var an: = i * TAU / 5.0 + 0.5
		var r: = rng.randf_range(8, 11.5)
		var lm: = MeshInstance3D.new()
		var q: = PlaneMesh.new()
		q.size = Vector2(rng.randf_range(2, 4), rng.randf_range(1, 2))
		lm.mesh = q
		var m: = StandardMaterial3D.new()
		m.albedo_color = Color(1, 0.35, 0.05)
		m.emission_enabled = true
		m.emission = Color(1, 0.3, 0.04)
		m.emission_energy_multiplier = 5.0
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		lm.material_override = m
		lm.position = Vector3(cos(an) * r, 0.05, sin(an) * r - 2.0)
		lm.rotation.y = rng.randf() * 6.0
		world.add_child(lm)
		if i < 2:
			add_light(lm.position + Vector3(0, 0.8, 0), Color(1, 0.4, 0.1), 2.5, 7.0)
	var em: = CPUParticles3D.new()
	em.amount = 70
	em.lifetime = 6.0
	em.preprocess = 6.0
	em.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE
	em.emission_sphere_radius = 10.0
	em.position = Vector3(0, 0.5, -2)
	em.direction = Vector3(0, 1, 0)
	em.spread = 25.0
	em.initial_velocity_min = 0.4
	em.initial_velocity_max = 1.2
	em.gravity = Vector3(0.1, 0.2, 0)
	var sm2: = SphereMesh.new()
	sm2.radius = 0.025
	sm2.height = 0.05
	var mm2: = StandardMaterial3D.new()
	mm2.albedo_color = Color(1, 0.55, 0.15)
	mm2.emission_enabled = true
	mm2.emission = Color(1, 0.45, 0.1)
	mm2.emission_energy_multiplier = 4.0
	mm2.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	sm2.material = mm2
	em.mesh = sm2
	world.add_child(em)
	var sun: = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-28, 35, 0)
	sun.light_color = Color(1, 0.62, 0.4)
	sun.light_energy = 1.2
	world.add_child(sun)

func _box(sz: Vector3, pos: Vector3, col: Color, rough: = 0.85, metal: = 0.0, emis: = 0.0) -> MeshInstance3D:
	var m: = MeshInstance3D.new()
	var bm: = BoxMesh.new()
	bm.size = sz
	m.mesh = bm
	var mat: = StandardMaterial3D.new()
	mat.albedo_color = col
	mat.roughness = rough
	mat.metallic = metal
	if emis > 0.0:
		mat.emission_enabled = true
		mat.emission = col
		mat.emission_energy_multiplier = emis
	m.material_override = mat
	m.position = pos
	world.add_child(m)
	return m

func _cyl(r: float, h: float, pos: Vector3, col: Color, rot: = Vector3.ZERO, emis: = 0.0) -> MeshInstance3D:
	var m: = MeshInstance3D.new()
	var cm: = CylinderMesh.new()
	cm.top_radius = r
	cm.bottom_radius = r
	cm.height = h
	cm.radial_segments = 10
	m.mesh = cm
	var mat: = StandardMaterial3D.new()
	mat.albedo_color = col
	mat.roughness = 0.7
	if emis > 0.0:
		mat.emission_enabled = true
		mat.emission = col
		mat.emission_energy_multiplier = emis
	m.material_override = mat
	m.position = pos
	m.rotation = rot
	world.add_child(m)
	return m


func prop_box(sz: Vector3, pos: Vector3, col: Color, ry: = 0.0, rough: = 0.9) -> MeshInstance3D:
	var m: = MeshInstance3D.new()
	var b: = BoxMesh.new()
	b.size = sz
	m.mesh = b
	var mt: = StandardMaterial3D.new()
	mt.albedo_color = col
	mt.roughness = rough
	m.material_override = mt
	m.position = pos
	m.rotation.y = ry
	world.add_child(m)
	return m

func prop_cyl(r: float, h: float, pos: Vector3, col: Color, rot: = Vector3.ZERO, rough: = 0.8) -> MeshInstance3D:
	var m: = MeshInstance3D.new()
	var c: = CylinderMesh.new()
	c.top_radius = r
	c.bottom_radius = r
	c.height = h
	c.radial_segments = 16
	m.mesh = c
	var mt: = StandardMaterial3D.new()
	mt.albedo_color = col
	mt.roughness = rough
	m.material_override = mt
	m.position = pos
	m.rotation = rot
	world.add_child(m)
	return m

func prop_torch(pos: Vector3, ry: = 0.0):
	var iron: = Color(0.16, 0.15, 0.14)
	var fdir: = Vector3(0, 0, 1).rotated(Vector3.UP, ry)
	prop_box(Vector3(0.1, 0.1, 0.34), pos, iron, ry)
	prop_cyl(0.13, 0.2, pos + Vector3(0, 0.05, 0) + fdir * 0.14, iron, Vector3.ZERO, 0.5)
	var fl: = MeshInstance3D.new()
	var sm: = SphereMesh.new()
	sm.radius = 0.11
	sm.height = 0.34
	sm.radial_segments = 10
	sm.rings = 6
	fl.mesh = sm
	var fm: = StandardMaterial3D.new()
	fm.albedo_color = Color(1.0, 0.55, 0.12)
	fm.emission_enabled = true
	fm.emission = Color(1.0, 0.52, 0.12)
	fm.emission_energy_multiplier = 3.2
	fm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	fl.material_override = fm
	fl.position = pos + Vector3(0, 0.22, 0) + fdir * 0.14
	world.add_child(fl)

func prop_crate(pos: Vector3, ry: = 0.0, sc: = 1.0):
	var wood: = Color(0.42, 0.29, 0.17)
	var dark: = Color(0.24, 0.16, 0.09)
	var w: = 0.72 * sc
	var c: = Vector3(pos.x, pos.y + w * 0.5, pos.z)
	prop_box(Vector3(w, w, w), c, wood, ry)
	prop_box(Vector3(w * 1.02, w * 0.12, w * 1.02), c + Vector3(0, w * 0.36, 0), dark, ry)
	prop_box(Vector3(w * 1.02, w * 0.12, w * 1.02), c - Vector3(0, w * 0.36, 0), dark, ry)
	prop_box(Vector3(w * 0.12, w * 1.02, w * 1.02), c, dark, ry)

func prop_barrel(pos: Vector3, ry: = 0.0):
	var wood: = Color(0.36, 0.24, 0.14)
	var iron: = Color(0.2, 0.19, 0.18)
	var h: = 0.92
	prop_cyl(0.33, h, pos + Vector3(0, h * 0.5, 0), wood, Vector3.ZERO, 0.85)
	for yy in [0.2, 0.72]:
		prop_cyl(0.345, 0.06, pos + Vector3(0, yy, 0), iron, Vector3.ZERO, 0.45)

func prop_pillar(pos: Vector3, h: = 4.2):
	var stone: = Color(0.5, 0.47, 0.44)
	prop_box(Vector3(0.9, 0.25, 0.9), pos + Vector3(0, 0.12, 0), stone)
	prop_cyl(0.32, h, pos + Vector3(0, h * 0.5 + 0.25, 0), stone, Vector3.ZERO, 0.9)
	prop_box(Vector3(0.85, 0.25, 0.85), pos + Vector3(0, h + 0.35, 0), stone)


func prop_statue(pos: Vector3, h: = 4.2, ry: = 0.0):
	var stone: = Color(0.34, 0.33, 0.36)
	var dark: = Color(0.24, 0.23, 0.26)
	prop_box(Vector3(1.1, 0.5, 1.1), pos + Vector3(0, 0.25, 0), dark, ry, 0.95)
	prop_box(Vector3(0.85, 0.3, 0.85), pos + Vector3(0, 0.65, 0), stone, ry, 0.95)
	var body_h: = h * 0.62
	var b: = MeshInstance3D.new()
	var cm: = CylinderMesh.new()
	cm.top_radius = 0.26
	cm.bottom_radius = 0.44
	cm.height = body_h
	cm.radial_segments = 8
	b.mesh = cm
	var bmt: = StandardMaterial3D.new()
	bmt.albedo_color = stone
	bmt.roughness = 0.95
	b.material_override = bmt
	b.position = pos + Vector3(0, 0.8 + body_h * 0.5, 0)
	b.rotation.y = ry
	world.add_child(b)
	var sh: = MeshInstance3D.new()
	var sm3: = SphereMesh.new()
	sm3.radius = 0.23
	sm3.height = 0.5
	sm3.radial_segments = 10
	sm3.rings = 6
	sh.mesh = sm3
	sh.material_override = bmt
	sh.position = pos + Vector3(0, 0.8 + body_h + 0.22, 0)
	world.add_child(sh)
	prop_box(Vector3(0.78, 0.18, 0.42), pos + Vector3(0, 0.8 + body_h - 0.06, 0), stone, ry, 0.95)
	prop_box(Vector3(0.5, 0.1, 0.34), pos + Vector3(0, 0.8 + body_h + 0.34, 0), dark, ry, 0.95)

func prop_fire_pit(pos: Vector3, h: = 0.9, ry: = 0.0):
	var stone: = Color(0.3, 0.28, 0.26)
	var bowl: = MeshInstance3D.new()
	var cm2: = CylinderMesh.new()
	cm2.top_radius = 0.72
	cm2.bottom_radius = 0.48
	cm2.height = h * 0.6
	cm2.radial_segments = 14
	bowl.mesh = cm2
	var mt: = StandardMaterial3D.new()
	mt.albedo_color = stone
	mt.roughness = 0.95
	bowl.material_override = mt
	bowl.position = pos + Vector3(0, h * 0.3, 0)
	world.add_child(bowl)
	var coal: = MeshInstance3D.new()
	var dm: = CylinderMesh.new()
	dm.top_radius = 0.62
	dm.bottom_radius = 0.62
	dm.height = 0.06
	dm.radial_segments = 14
	coal.mesh = dm
	var cmat: = StandardMaterial3D.new()
	cmat.albedo_color = Color(1.0, 0.42, 0.1)
	cmat.emission_enabled = true
	cmat.emission = Color(1.0, 0.4, 0.08)
	cmat.emission_energy_multiplier = 2.2
	cmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	coal.material_override = cmat
	coal.position = pos + Vector3(0, h * 0.6 + 0.03, 0)
	world.add_child(coal)
	var fl: = MeshInstance3D.new()
	var sm4: = SphereMesh.new()
	sm4.radius = 0.34
	sm4.height = 1.0
	sm4.radial_segments = 10
	sm4.rings = 6
	fl.mesh = sm4
	var fmat: = StandardMaterial3D.new()
	fmat.albedo_color = Color(1.0, 0.55, 0.12)
	fmat.emission_enabled = true
	fmat.emission = Color(1.0, 0.5, 0.1)
	fmat.emission_energy_multiplier = 3.0
	fmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	fl.material_override = fmat
	fl.position = pos + Vector3(0, h * 0.6 + 0.42, 0)
	world.add_child(fl)

func prop_stump(pos: Vector3, h: = 0.8, ry: = 0.0):
	var bark: = Color(0.28, 0.2, 0.13)
	var cut: = Color(0.5, 0.38, 0.24)
	prop_cyl(0.34, h, pos + Vector3(0, h * 0.5, 0), bark, Vector3.ZERO, 0.95)
	var top: = MeshInstance3D.new()
	var cm3: = CylinderMesh.new()
	cm3.top_radius = 0.33
	cm3.bottom_radius = 0.33
	cm3.height = 0.04
	cm3.radial_segments = 14
	top.mesh = cm3
	var mt2: = StandardMaterial3D.new()
	mt2.albedo_color = cut
	mt2.roughness = 1.0
	top.material_override = mt2
	top.position = pos + Vector3(0, h + 0.02, 0)
	world.add_child(top)

func build_ring_kit():
	var canvas: = Color(0.20, 0.24, 0.44)
	var apron: = Color(0.10, 0.12, 0.28)
	var post_c: = Color(0.22, 0.23, 0.26)
	var steel: = Color(0.55, 0.56, 0.6)
	# platform + canvas
	prop_box(Vector3(10.4, 0.3, 10.4), Vector3(0, -0.03, -2.0), Color(0.09, 0.10, 0.22), 0.0, 0.95)
	prop_box(Vector3(10.2, 0.06, 10.2), Vector3(0, 0.10, -2.0), canvas, 0.0, 1.0)
	# apron skirts
	for i in 4:
		var a2: = i * PI / 2.0
		var off: = Vector3(sin(a2) * 5.2, 0, cos(a2) * 5.2)
		prop_box(Vector3(10.5, 0.34, 0.1), Vector3(0, -0.05, -2.0) + off, Color(0.06, 0.07, 0.18), a2, 0.9)
	# corner posts + pads
	var rope_cols: = [Color(0.85, 0.12, 0.14), Color(0.92, 0.92, 0.92), Color(0.15, 0.25, 0.8)]
	for cx in [-1, 1]:
		for cz in [-1, 1]:
			var pp: = Vector3(cx * 4.95, 0, -2.0 + cz * 4.95)
			prop_cyl(0.1, 1.55, pp + Vector3(0, 0.78, 0), post_c, Vector3.ZERO, 0.45)
			prop_box(Vector3(0.26, 0.62, 0.26), pp + Vector3(0, 0.86, 0), rope_cols[0], 0.0, 0.7)
			prop_cyl(0.16, 0.1, pp + Vector3(0, 1.58, 0), steel, Vector3.ZERO, 0.3)
	# ropes, three heights, four sides
	for k in 3:
		var yy: = 0.42 + k * 0.34
		for sd in 4:
			var a3: = sd * PI / 2.0
			var dir3: = Vector3(sin(a3), 0, cos(a3))
			var cen: = Vector3(0, yy, -2.0) + dir3 * 4.95
			var rot: = Vector3(0, 0, PI / 2.0) if sd % 2 == 0 else Vector3(PI / 2.0, 0, 0)
			prop_cyl(0.035, 9.9, cen, rope_cols[k], rot, 0.6)
	# ring steps
	prop_box(Vector3(2.2, 0.35, 0.7), Vector3(0, -0.055, -2.0 + 5.55), Color(0.11, 0.12, 0.28), 0.0, 0.9)
	prop_box(Vector3(2.6, 0.17, 0.45), Vector3(0, -0.145, -2.0 + 6.05), Color(0.09, 0.10, 0.24), 0.0, 0.9)
	floor_h = 0.12

func build_ring_stands():
	var seat: = Color(0.07, 0.07, 0.09)
	var head_c: = [Color(0.32, 0.26, 0.22), Color(0.24, 0.2, 0.18), Color(0.3, 0.22, 0.2), Color(0.2, 0.2, 0.24)]
	for sd in 4:
		var dirv: = Vector3(0, 0, -1).rotated(Vector3.UP, sd * PI / 2.0)
		var side2: = dirv.cross(Vector3.UP)
		for tier in 3:
			var rr: = 9.4 + tier * 0.9
			var yy: = 0.5 + tier * 0.55
			prop_box(Vector3(12.0, 0.5, 1.1), Vector3(0, yy - 0.25, -2.0) + dirv * rr, seat, atan2(dirv.x, dirv.z), 0.95)
			for k in 10:
				var off2: = -5.0 + k * 1.1
				var bp2: = Vector3(0, yy + 0.05, -2.0) + dirv * rr + side2 * off2
				var bd: = MeshInstance3D.new()
				var bm2: = BoxMesh.new()
				bm2.size = Vector3(0.34, 0.44, 0.28)
				bd.mesh = bm2
				var bmat: = StandardMaterial3D.new()
				bmat.albedo_color = Color(0.045, 0.045, 0.055)
				bmat.roughness = 1.0
				bd.material_override = bmat
				bd.position = bp2 + Vector3(0, 0.22, 0)
				bd.rotation.y = atan2(dirv.x, dirv.z)
				world.add_child(bd)
				var hd: = MeshInstance3D.new()
				var sm2: = SphereMesh.new()
				sm2.radius = 0.115
				sm2.height = 0.24
				sm2.radial_segments = 6
				sm2.rings = 3
				hd.mesh = sm2
				var hm: = StandardMaterial3D.new()
				hm.albedo_color = Color(0.07, 0.065, 0.07)
				hm.roughness = 1.0
				hd.material_override = hm
				hd.position = bp2 + Vector3(0, 0.5, 0)
				world.add_child(hd)

func build_ring():

	_box(Vector3(60, 0.1, 60), Vector3(0, -0.28, -2), Color(0.03, 0.03, 0.05), 1.0)

	build_ring_kit()
	build_ring_stands()

	var logo: = MeshInstance3D.new()
	var lcm: = CylinderMesh.new()
	lcm.top_radius = 1.7
	lcm.bottom_radius = 1.7
	lcm.height = 0.004
	lcm.radial_segments = 48
	logo.mesh = lcm
	var lmt: = StandardMaterial3D.new()
	lmt.albedo_color = Color(0.85, 0.8, 0.8)
	if ResourceLoader.exists("res://ringkit/logo_tex.png"):
		lmt.albedo_texture = load("res://ringkit/logo_tex.png")
		lmt.uv1_scale = Vector3(2.0, 2.0, 1.0)
	lmt.roughness = 0.95
	logo.material_override = lmt
	logo.position = Vector3(0, 0.132, -2.0)
	world.add_child(logo)

	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.02, 0.02, 0.04)
	env.ambient_light_color = Color(0.45, 0.5, 0.65)
	env.ambient_light_energy = 0.55
	for i in 4:
		var tsp: = SpotLight3D.new()
		var tang: = TAU * float(i) / 4.0 + PI / 4.0
		tsp.position = Vector3(cos(tang) * 6.0, 9.0, sin(tang) * 6.0 - 2.0)
		tsp.look_at_from_position(tsp.position, Vector3(0, 0.3, -2.0), Vector3.UP)
		tsp.light_color = Color(1.0, 0.95, 0.85)
		tsp.light_energy = 1.3
		tsp.spot_range = 18.0
		tsp.spot_angle = 30.0
		tsp.spot_attenuation = 0.6
		world.add_child(tsp)

	for sd in 4:
		var dv: = Vector3(0, 0, -1).rotated(Vector3.UP, sd * PI / 2.0)
		add_light(Vector3(0, 5.0, -2.0) + dv * 7.0, Color(1.0, 0.9, 0.75), 1.4, 10.0)
	var ring_cols: = [Color(1.0, 0.15, 0.2), Color(0.15, 1.0, 0.3), Color(0.2, 0.4, 1.0), Color(0.9, 0.2, 1.0)]
	for i in 4:
		var ang2: = TAU * float(i) / 4.0 + PI / 4.0
		add_light(Vector3(cos(ang2) * 7.5, 3.2, sin(ang2) * 7.5 - 2.0), ring_cols[i], 1.2, 8.0)

func brick_mat(rep: = 1.0) -> StandardMaterial3D:
	var m: = StandardMaterial3D.new()
	m.albedo_texture = load("res://env/pr/castle_brick_07_Diffuse.jpg")
	m.normal_enabled = true
	m.normal_texture = load("res://env/pr/castle_brick_07_nor_gl.jpg")
	m.uv1_triplanar = true
	m.uv1_scale = Vector3(rep, rep, rep)
	m.albedo_color = Color(0.8, 0.78, 0.76)
	return m

func build_castle(a: Dictionary):
	env.background_energy_multiplier = 0.9
	env.ambient_light_color = Color(0.6, 0.5, 0.5)
	env.ambient_light_energy = 0.9
	env.fog_enabled = true
	env.fog_light_color = Color(0.3, 0.22, 0.2)
	env.fog_density = 0.006
	ground("res://env/pr/cobblestone_floor_03_Diffuse.jpg", "res://env/pr/cobblestone_floor_03_nor_gl.jpg", Color(0.85, 0.82, 0.8), 30.0)
	var bm: = brick_mat(0.35)
	var H: = 8.0
	var half: = 11.0

	for sd in 4:
		var wm: = MeshInstance3D.new()
		var bx: = BoxMesh.new()
		bx.size = Vector3(half * 2 + 3, H, 1.4)
		wm.mesh = bx
		wm.material_override = bm
		var ang: = sd * PI / 2.0
		wm.position = Vector3(sin(ang) * half, H * 0.5, cos(ang) * half - 2.0)
		wm.rotation.y = ang
		world.add_child(wm)

		for i in 12:
			var cm: = MeshInstance3D.new()
			var cb: = BoxMesh.new()
			cb.size = Vector3(1.2, 1.1, 1.6)
			cm.mesh = cb
			cm.material_override = bm
			var off: = - half + 1.0 + i * (half * 2.0 / 11.0)
			var lp: = Vector3(off, H + 0.55, 0).rotated(Vector3.UP, ang)
			cm.position = Vector3(sin(ang) * half, 0, cos(ang) * half - 2.0) + lp
			cm.rotation.y = ang
			world.add_child(cm)

	for cx in [-1, 1]:
		for cz in [-1, 1]:
			var tw: = MeshInstance3D.new()
			var cy: = CylinderMesh.new()
			cy.top_radius = 2.4
			cy.bottom_radius = 2.6
			cy.height = H + 4.0
			tw.mesh = cy
			tw.material_override = bm
			tw.position = Vector3(cx * half, (H + 4.0) * 0.5, cz * half - 2.0)
			world.add_child(tw)
			var roof: = MeshInstance3D.new()
			var cone: = CylinderMesh.new()
			cone.top_radius = 0.0
			cone.bottom_radius = 3.0
			cone.height = 3.0
			roof.mesh = cone
			var rm: = StandardMaterial3D.new()
			rm.albedo_color = Color(0.25, 0.1, 0.1)
			roof.material_override = rm
			roof.position = tw.position + Vector3(0, (H + 4.0) * 0.5 + 1.5, 0)
			world.add_child(roof)
	var dark_brick: = StandardMaterial3D.new()
	dark_brick.albedo_color = Color(0.33, 0.26, 0.23)
	dark_brick.roughness = 0.95
	for sd2 in 4:
		var ang2: = sd2 * PI / 2.0
		var bm2: = MeshInstance3D.new()
		var bb2: = BoxMesh.new()
		bb2.size = Vector3(half * 2 + 3, 1.1, 1.55)
		bm2.mesh = bb2
		bm2.material_override = dark_brick
		bm2.position = Vector3(sin(ang2) * half, 0.55, cos(ang2) * half - 2.0)
		bm2.rotation.y = ang2
		world.add_child(bm2)
		for pi2 in 3:
			var po: = -7.0 + pi2 * 7.0
			var pil: = MeshInstance3D.new()
			var pb: = BoxMesh.new()
			pb.size = Vector3(0.72, H, 1.62)
			pil.mesh = pb
			pil.material_override = dark_brick
			pil.position = Vector3(sin(ang2) * half, H * 0.5, cos(ang2) * half - 2.0) + Vector3(po, 0, 0).rotated(Vector3.UP, ang2)
			pil.rotation.y = ang2
			world.add_child(pil)
	var D: = "res://m2d/"
	for i in 6:
		var tx: = -8.0 + i * 3.2
		prop_torch(Vector3(tx, 2.05, -2.0 - half + 0.75))
		prop_torch(Vector3(tx, 2.05, -2.0 + half - 0.75), PI)
		add_light(Vector3(tx, 2.6, -2.0 - half + 1.4), a.light, 2.6, 7.0)
		if i % 2 == 0:
			add_light(Vector3(tx, 2.6, -2.0 + half - 1.4), a.light, 2.0, 7.0)
	pass
	pass
	pass
	var rng: = RandomNumberGenerator.new()
	rng.seed = 5
	for i in 6:
		var an: = rng.randf() * TAU
		var r: = rng.randf_range(6.0, 9.0)
		var cp2: = Vector3(cos(an) * r, 0, sin(an) * r - 2.0)
		if i % 2 == 0:
			prop_crate(cp2, rng.randf() * 6.0, 1.0)
			prop_crate(cp2 + Vector3(0.1, 0.72, 0.05), rng.randf() * 6.0, 0.8)
		else:
			prop_barrel(cp2, rng.randf() * 6.0)
	var sun: = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-40, 35, 0)
	sun.light_color = Color(1, 0.85, 0.65)
	sun.light_energy = 1.0
	sun.shadow_enabled = false
	world.add_child(sun)

func build_throne(a: Dictionary):
	env.background_energy_multiplier = 0.5
	env.ambient_light_color = Color(0.25, 0.16, 0.15)
	env.ambient_light_energy = 0.45
	env.fog_enabled = true
	env.fog_light_color = Color(0.25, 0.1, 0.06)
	env.fog_density = 0.012
	ground("res://env/pr/cobblestone_floor_03_Diffuse.jpg", "res://env/pr/cobblestone_floor_03_nor_gl.jpg", Color(0.45, 0.4, 0.4), 30.0)
	var bm: = brick_mat(0.35)
	bm.albedo_color = Color(0.36, 0.33, 0.33)
	var cz0: = -2.0

	var carpet: = MeshInstance3D.new()
	var cmx: = BoxMesh.new()
	cmx.size = Vector3(3.0, 0.03, 16.0)
	carpet.mesh = cmx
	var cmat: = StandardMaterial3D.new()
	cmat.albedo_color = Color(0.5, 0.03, 0.05)
	cmat.roughness = 0.9
	carpet.material_override = cmat
	carpet.position = Vector3(0, 0.02, cz0 - 3.0)
	world.add_child(carpet)

	var H: = 9.0
	for sd in [-1, 1]:
		var w: = MeshInstance3D.new()
		var b: = BoxMesh.new()
		b.size = Vector3(1.4, H, 26.0)
		w.mesh = b
		w.material_override = bm
		w.position = Vector3(sd * 11.0, H * 0.5, cz0 - 4.0)
		world.add_child(w)
	var bw: = MeshInstance3D.new()
	var bb: = BoxMesh.new()
	bb.size = Vector3(23.0, H, 1.4)
	bw.mesh = bb
	bw.material_override = bm
	bw.position = Vector3(0, H * 0.5, cz0 - 13.0)
	world.add_child(bw)
	var fw: = MeshInstance3D.new()
	fw.mesh = bb
	fw.material_override = bm
	fw.position = Vector3(0, H * 0.5, cz0 + 9.0)
	world.add_child(fw)

	var stone: = StandardMaterial3D.new()
	stone.albedo_color = Color(0.1, 0.09, 0.1)
	stone.roughness = 0.8
	for k in 3:
		var st: = MeshInstance3D.new()
		var sb: = BoxMesh.new()
		sb.size = Vector3(7.0 - k * 1.6, 0.3, 3.2 - k * 0.7)
		st.mesh = sb
		st.material_override = stone
		st.position = Vector3(0, 0.15 + k * 0.3, cz0 - 10.6 + k * 0.35)
		world.add_child(st)
	var gold: = StandardMaterial3D.new()
	gold.albedo_color = Color(0.45, 0.3, 0.1)
	gold.metallic = 0.8
	gold.roughness = 0.4
	var seat: = MeshInstance3D.new()
	var sbx: = BoxMesh.new()
	sbx.size = Vector3(1.3, 0.5, 1.1)
	seat.mesh = sbx
	seat.material_override = stone
	seat.position = Vector3(0, 1.15, cz0 - 11.2)
	world.add_child(seat)
	var back: = MeshInstance3D.new()
	var bbx: = BoxMesh.new()
	bbx.size = Vector3(1.5, 3.4, 0.3)
	back.mesh = bbx
	back.material_override = stone
	back.position = Vector3(0, 2.8, cz0 - 11.7)
	world.add_child(back)
	for sx in [-0.65, 0.65]:
		var sp: = MeshInstance3D.new()
		var cs: = CylinderMesh.new()
		cs.top_radius = 0.0
		cs.bottom_radius = 0.18
		cs.height = 1.2
		sp.mesh = cs
		sp.material_override = gold
		sp.position = Vector3(sx, 4.9, cz0 - 11.7)
		world.add_child(sp)
	add_light(Vector3(0, 4.0, cz0 - 9.5), Color(1.0, 0.35, 0.15), 3.5, 8.0)

	var D: = "res://m2d/"
	for i in 4:
		var zz: = cz0 - 11.0 + i * 4.6
		for sx in [-8.5, 8.5]:
			prop_pillar(Vector3(sx, 0, zz))
			pass
			add_light(Vector3(sx * 0.9, 3.0, zz), a.light, 2.4, 8.0)

	var fsh: = Shader.new()
	fsh.code = "shader_type spatial;\nrender_mode blend_add, unshaded, cull_disabled, depth_draw_never;\nuniform float seed = 0.0;\nuniform sampler2D flame_a : source_color, filter_linear;\nuniform sampler2D flame_b : source_color, filter_linear;\nuniform sampler2D fire_t : source_color, filter_linear, repeat_enable;\nfloat h(vec2 p){ return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }\nfloat n(vec2 p){ vec2 i = floor(p); vec2 f = fract(p); f = f*f*(3.0-2.0*f);\n\treturn mix(mix(h(i), h(i+vec2(1,0)), f.x), mix(h(i+vec2(0,1)), h(i+vec2(1,1)), f.x), f.y); }\nfloat fbm(vec2 p){ float v = 0.0; float a = 0.5; for (int k = 0; k < 4; k++){ v += a*n(p); p = p*2.03 + 7.0; a *= 0.5; } return v; }\nvoid vertex(){\n\tvec3 c = vec3(MODEL_MATRIX[3].xyz);\n\tvec3 cam = INV_VIEW_MATRIX[3].xyz;\n\tvec3 to = cam - c; to.y = 0.0; to = normalize(to);\n\tvec3 right = vec3(to.z, 0.0, -to.x);\n\tvec3 sc = vec3(length(MODEL_MATRIX[0].xyz), length(MODEL_MATRIX[1].xyz), 1.0);\n\tvec3 wp = c + right * VERTEX.x * sc.x + vec3(0.0, VERTEX.y * sc.y, 0.0);\n\tVERTEX = (inverse(MODEL_MATRIX) * vec4(wp, 1.0)).xyz;\n}\nvoid fragment(){\n\tvec2 uv = UV;\n\tfloat t = TIME;\n\t// flicker: noise-warped UVs plus gentle height pulsing, textures are Kenney CC0 flame masks\n\tfloat wob = n(vec2(uv.y * 5.0 - t * 2.4 + seed, seed * 1.7 + t * 0.8)) - 0.5;\n\tfloat wob2 = n(vec2(uv.y * 9.0 - t * 4.1 - seed, uv.x * 3.0 + t)) - 0.5;\n\tvec2 fuv = vec2(uv.x + wob * 0.22 * (1.0 - uv.y) + wob2 * 0.06, uv.y + (n(vec2(t * 3.0 + seed, 1.0)) - 0.5) * 0.06);\n\tvec2 cuv = vec2(0.5 + (fuv.x - 0.5) * 0.36, 0.18 + fuv.y * 0.62);\n\tfloat edge = smoothstep(0.0, 0.06, uv.x) * smoothstep(1.0, 0.94, uv.x) * smoothstep(0.0, 0.05, uv.y);\n\tfloat m1 = texture(flame_a, cuv).r * edge;\n\tfloat m2 = texture(flame_b, vec2(cuv.x, cuv.y + 0.01)).r * edge;\n\tvec2 tuv = vec2(uv.x * 0.8 + 0.1, uv.y * 0.8 + 0.1 + t * 0.0);\n\tfloat turb = texture(fire_t, tuv + vec2(wob, -t * 0.35)).r;\n\tfloat m = max(m1, m2 * 0.85);\n\tm = clamp(m * (0.75 + turb * 0.7), 0.0, 1.0);\n\tfloat core = clamp(m * 1.6 - 1.0, 0.0, 1.0) * 0.8;\n\tvec3 col = mix(vec3(0.7, 0.07, 0.0), vec3(1.0, 0.42, 0.03), smoothstep(0.05, 0.5, m));\n\tcol = mix(col, vec3(1.0, 0.92, 0.55), core);\n\tALBEDO = col * 1.45;\n\tALPHA = clamp(m * 1.3, 0.0, 1.0);\n}\n"





































	var N: = 30
	var rr: = arena_r + 0.5
	for i in N:
		var an: = TAU * float(i) / N
		var pos: = Vector3(cos(an) * rr, 0, sin(an) * rr + cz0)
		var rim: = MeshInstance3D.new()
		var rb: = CylinderMesh.new()
		rb.top_radius = 0.4
		rb.bottom_radius = 0.26
		rb.height = 0.34
		rim.mesh = rb
		rim.material_override = stone
		rim.position = pos + Vector3(0, 0.17, 0)
		world.add_child(rim)
		for k in 2:
			var fh: = 1.1 + 0.5 * fposmod(sin(float(i * 3 + k) * 12.9898) * 43758.5, 1.0)
			var q: = MeshInstance3D.new()
			var qm: = QuadMesh.new()
			qm.size = Vector2(fh * 0.62, fh * 1.35)
			q.mesh = qm
			q.extra_cull_margin = 3.0
			var fm: = ShaderMaterial.new()
			fm.shader = fsh
			fm.set_shader_parameter("seed", float(i * 7 + k * 13) * 0.37)
			fm.set_shader_parameter("flame_a", load("res://vfx/flame_05.png") if (i + k) % 2 == 0 else load("res://vfx/flame_06.png"))
			fm.set_shader_parameter("flame_b", load("res://vfx/flame_06.png") if (i + k) % 2 == 0 else load("res://vfx/flame_05.png"))
			fm.set_shader_parameter("fire_t", load("res://vfx/fire_01.png"))
			q.material_override = fm
			q.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			q.position = pos + Vector3((k - 0.5) * 0.15, 0.3 + fh * 0.42, (k - 0.5) * 0.1)
			world.add_child(q)
		if i % 5 == 0:
			add_light(pos + Vector3(0, 1.0, 0), Color(1.0, 0.5, 0.15), 2.2, 6.0)
	var key: = DirectionalLight3D.new()
	key.rotation_degrees = Vector3(-55, 20, 0)
	key.light_color = Color(1.0, 0.7, 0.5)
	key.light_energy = 0.35
	key.shadow_enabled = false
	world.add_child(key)

func find_anim(n: Node) -> AnimationPlayer:
	if n is AnimationPlayer: return n
	for c in n.get_children():
		var r: = find_anim(c)
		if r: return r
	return null


func _retarget_track_paths(lib: AnimationLibrary, f: F, n: Node3D):
	if f.ap == null or f.sk == null:
		return
	var rootn: Node = n
	if String(f.ap.root_node) != "":
		var rn: Node = f.ap.get_node_or_null(f.ap.root_node)
		if rn != null:
			rootn = rn
	var skp: String = String(rootn.get_path_to(f.sk))
	if skp == "" or skp == "Skeleton3D":
		return
	for k in lib.get_animation_list():
		var an: Animation = lib.get_animation(k)
		var drop_list: Array = []
		for ti in an.get_track_count():
			var pth: String = String(an.track_get_path(ti))
			if pth.begins_with("Skeleton3D:"):
				an.track_set_path(ti, NodePath(skp + ":" + pth.substr(11)))
			if an.track_get_type(ti) == Animation.TYPE_POSITION_3D:
				drop_list.append(ti)
		var di: int = drop_list.size() - 1
		while di >= 0:
			an.remove_track(int(drop_list[di]))
			di -= 1
	print("REPATH ", f.id, " -> ", skp)


func load_model_scene(path: String) -> Node3D:
	var ps: PackedScene = load(path) if ResourceLoader.exists(path) else null
	if ps != null:
		return ps.instantiate()
	if not path.to_lower().ends_with(".glb"):
		print("GLTFLOAD no importer and not a glb: ", path)
		return null
	var apath: String = ProjectSettings.globalize_path(path) if path.begins_with("res://") else path
	var doc: = GLTFDocument.new()
	var st: = GLTFState.new()
	var err: int = doc.append_from_file(apath, st)
	if err != OK:
		print("GLTFLOAD fail ", path, " err=", err)
		return null
	var node: Node = doc.generate_scene(st)
	print("GLTFLOAD runtime ", path, " class=", node.get_class())
	return node as Node3D


func add_crown(n: Node3D, sk: Skeleton3D):
	var hb: int = sk.find_bone("Head")
	if hb < 0:
		hb = sk.find_bone("mixamorig_Head")
	if hb < 0:
		return
	var ba: = BoneAttachment3D.new()
	ba.bone_name = sk.get_bone_name(hb)
	sk.add_child(ba)
	var gold: = StandardMaterial3D.new()
	gold.albedo_color = Color(0.95, 0.76, 0.28)
	gold.metallic = 1.0
	gold.roughness = 0.22
	var band: = MeshInstance3D.new()
	var tm: = TorusMesh.new()
	tm.inner_radius = 6.2
	tm.outer_radius = 9.8
	tm.rings = 24
	tm.ring_segments = 10
	band.mesh = tm
	band.material_override = gold
	band.rotation_degrees = Vector3(90, 0, 0)
	band.position = Vector3(0, 12.6, 0.6)
	ba.add_child(band)
	for i in 6:
		var sp: = MeshInstance3D.new()
		var cm: = CylinderMesh.new()
		cm.bottom_radius = 1.4
		cm.top_radius = 0.15
		cm.height = 5.6
		cm.radial_segments = 6
		sp.mesh = cm
		sp.material_override = gold
		var an: float = TAU * float(i) / 6.0
		sp.position = Vector3(cos(an) * 8.0, 15.4, sin(an) * 8.0 + 0.6)
		ba.add_child(sp)
	print("CROWN on ", n.name, " ba_origin=", ba.global_transform.origin, " sk_scale=", sk.global_transform.basis.get_scale())

func find_skel(n: Node) -> Skeleton3D:
	if n is Skeleton3D: return n
	for k in n.get_children():
		var r: = find_skel(k)
		if r: return r
	return null

func body_height(n: Node3D) -> float:
	var sk: = find_skel(n)
	if sk == null: return 0.0
	var hi: = sk.find_bone("mixamorig_Head")
	var fo: = sk.find_bone("mixamorig_LeftFoot")
	if hi < 0 or fo < 0: return 0.0
	var xf: Transform3D = sk.global_transform
	var hy: float = (xf * sk.get_bone_global_rest(hi).origin).y
	var fy: float = (xf * sk.get_bone_global_rest(fo).origin).y
	return (hy - fy) / 0.86

func make_fighter(id: String, pos: Vector3, ry: float) -> F:
	var C: Dictionary = CH[id] if CH.has(id) else CIN_CH[id]
	var f: = F.new()
	f.id = id
	f.nm = C.name
	f.power = C.power
	f.spd = C.speed
	f.reach = C.reach
	f.def = C.def
	f.root = Node3D.new()
	f.root.position = pos
	f.root.rotation.y = ry
	f.yaw = ry
	world.add_child(f.root)
	var bodypath: String = String(C.body)
	if body_override != "" and id == "ely": bodypath = body_override
	var n: Node3D = load_model_scene(bodypath)
	f.root.add_child(n)
	f.ap = find_anim(n)
	f.sk = find_skel(n)
	if f.ap == null and f.sk != null:
		f.ap = AnimationPlayer.new()
		n.add_child(f.ap)
		f.ap.root_node = NodePath("..")
	if f.ap != null:
		print("ANIMLIST ", f.ap.get_path(), " -> ", f.ap.get_animation_list())
		for apn in n.find_children("*", "AnimationPlayer", true, false):
			print("ANIMNODE ", apn.get_path(), " -> ", (apn as AnimationPlayer).get_animation_list())
		var lib0: = f.ap.get_animation_library("")
		if lib0 != null:
			var names: Array = []
			for nm2 in lib0.get_animation_list(): names.append(String(nm2))
			print("ANIMLIB0 ", names)
			for want in ["idle", "walk", "run"]:
				if f.ap.has_animation(want): continue
				for nm2 in names:
					if nm2.to_lower().contains(want):
						var a2: Animation = lib0.get_animation(nm2).duplicate(true)
						a2.loop_mode = Animation.LOOP_LINEAR
						lib0.add_animation(want, a2)
						print("ANIMALIAS ", nm2, " -> ", want)
						break
	if C.has("gob") and f.ap != null:
		var amap: = {"Attack": ["punch", "n_cross", "n_hook", "n_upper", "n_k1", "n_k2", "n_k3", "n_mma", "n_rh", "kick"], "Hit": ["hit"], "Death": ["die"], "Special": ["slam", "n_r3"], "Idle": ["idle"], "Run": ["run"], "Walk": ["walk"]}
		for srck in amap.keys():
			if not f.ap.has_animation(String(srck)): continue
			var base_a: Animation = f.ap.get_animation(String(srck))
			var fac: = 2.0 if (srck == "Attack" or srck == "Hit") else 1.6
			for dstk in amap[srck]:
				if f.ap.has_animation(String(dstk)): continue
				var dup: Animation = base_a.duplicate(true)
				for ti in dup.get_track_count():
					for ki in dup.track_get_key_count(ti):
						dup.track_set_key_time(ti, ki, dup.track_get_key_time(ti, ki) * fac)
				dup.loop_mode = Animation.LOOP_LINEAR if (srck == "Idle" or srck == "Run" or srck == "Walk") else Animation.LOOP_NONE
				var lib: = f.ap.get_animation_library("")
				if lib == null:
					lib = AnimationLibrary.new()
					f.ap.add_animation_library("", lib)
				lib.add_animation(String(dstk), dup)
	if f.sk:
		for bn in ["Foot.L_end", "Foot.R_end", "mixamorig_LeftToe_End", "mixamorig_RightToe_End", "mixamorig_LeftToeBase", "mixamorig_RightToeBase"]:
			var bi: = f.sk.find_bone(bn)
			if bi >= 0: f.feet.append(bi)
		f.head_b = f.sk.find_bone("Head")
		if f.head_b < 0: f.head_b = f.sk.find_bone("mixamorig_Head")
		f.arm_l = f.sk.find_bone("UpperArm.L")
		if f.arm_l < 0: f.arm_l = f.sk.find_bone("mixamorig_LeftArm")
		f.arm_r = f.sk.find_bone("UpperArm.R")
		if f.arm_r < 0: f.arm_r = f.sk.find_bone("mixamorig_RightArm")
		for bn2 in ["Hand.R", "mixamorig_RightHand", "Hand.L", "mixamorig_LeftHand", "Foot.R", "mixamorig_RightFoot", "Foot.L", "mixamorig_LeftFoot", "Foot.R_end", "Foot.L_end", "mixamorig_RightToeBase", "mixamorig_LeftToeBase"]:
			var bi2: = f.sk.find_bone(bn2)
			if bi2 >= 0 and not f.strike_b.has(bi2): f.strike_b.append(bi2)
	var pos_k: = 1.0
	if float(C.h) > 0.0:
		var bh: = body_height(n)
		if bh > 0.01 and bh < 0.5: pos_k = bh / 1.65
		if bh > 0.01: n.scale = Vector3.ONE * (float(C.h) / bh)
	if id == "king":
		add_crown(n, f.sk)
	if id == "ely":
		strip_blades(n)
	if C.has("sc"):
		n.scale = Vector3.ONE * float(C["sc"])
	if C.has("rt"):
		if C.has("tn"):
			RT.TN = {"Body": "mixamorig_Hips", "Abdomen": "mixamorig_Spine", "Torso": "mixamorig_Spine2", "Neck": "mixamorig_Neck", "Head": "mixamorig_Head", "Head_end": "mixamorig_HeadTop_End", "Shoulder.L": "mixamorig_LeftShoulder", "UpperArm.L": "mixamorig_LeftArm", "LowerArm.L": "mixamorig_LeftForeArm", "Fist.L": "mixamorig_LeftHand", "Fist.L_end": "mixamorig_LeftHandMiddle1", "Shoulder.R": "mixamorig_RightShoulder", "UpperArm.R": "mixamorig_RightArm", "LowerArm.R": "mixamorig_RightForeArm", "Fist.R": "mixamorig_RightHand", "Fist.R_end": "mixamorig_RightHandMiddle1", "UpperLeg.L": "mixamorig_LeftUpLeg", "LowerLeg.L": "mixamorig_LeftLeg", "LowerLeg.L_end": "mixamorig_LeftFoot", "UpperLeg.R": "mixamorig_RightUpLeg", "LowerLeg.R": "mixamorig_RightLeg", "LowerLeg.R_end": "mixamorig_RightFoot"}
		else:
			RT.TN = {}
		var sk0: Skeleton3D = RT.find_sk(n)
		var gr: Array = RT.global_rests(sk0, n)
		var hei: int = sk0.find_bone(RT.tn("Head_end"))
		var hfac: = 1.0
		if hei < 0:
			hei = sk0.find_bone(RT.tn("Head"))
			hfac = 0.9
		var hh: float = ((gr[hei] as Transform3D).origin - (gr[sk0.find_bone(RT.tn("LowerLeg.L_end"))] as Transform3D).origin).length()
		print("DBGSCALE ", id, " hh=", hh, " h=", C.get("h", 0.0))
		if hh > 0.0001: n.scale = Vector3.ONE * (float(C.h) * (0.93 * hfac if C.has("tn") else 1.0) / hh)
		if C.has("wd"): n.scale = Vector3(n.scale.x * float(C.wd), n.scale.y, n.scale.z * float(C.wd))
		for mi0 in n.find_children("*", "MeshInstance3D", true, false):
			if String(mi0.name) == "Human_export":
				var ab: AABB = (mi0 as MeshInstance3D).get_aabb()
				print("DBG ", id, " hh=", hh, " aabb=", ab.size, " mi_scale=", (mi0 as Node3D).global_transform.basis.get_scale(), " sk_pos=", sk0.get_bone_global_rest(sk0.find_bone("mixamorig_Hips")).origin)
		if not _rt_cache.has(id):
			var src: Node = load("res://mx/a5_scene.scn").instantiate()
			if C.has("tn") and ResourceLoader.exists("res://anim_mh/%s_idle.res" % id):
				var dd: = {}
				for k0 in ["idle", "run", "punch", "kick", "hit", "stag", "die", "dance", "n_hook", "n_rh", "n_mma", "n_upper", "n_cross", "n_k1", "n_k2", "n_k3", "n_r1", "n_r2", "n_r3", "n_r4", "n_r5", "n_r6", "n_ko1", "n_fb1", "vic_flex", "vic_roar", "vic_cheer", "vic_victory", "vic_boxtaunt", "talk_a", "talk_b", "cast_water", "cast_fire", "cast_earth", "cast_air"]:
					dd[k0] = load("res://anim_mh/%s_%s.res" % [id, k0])
				_rt_cache[id] = dd
			else:
				_rt_cache[id] = RT.build(src, n, ["idle", "run", "punch", "kick", "hit", "stag", "die", "dance", "n_hook", "n_rh", "n_mma", "n_upper", "n_cross", "n_k1", "n_k2", "n_k3", "n_r1", "n_r2", "n_r3", "n_r4", "n_r5", "n_r6", "n_ko1", "n_fb1", "vic_flex", "vic_roar", "vic_cheer", "vic_victory", "vic_boxtaunt", "talk_a", "talk_b", "cast_water", "cast_fire", "cast_earth", "cast_air"])
				if C.has("tn") and "--bakemh" in OS.get_cmdline_user_args():
					DirAccess.make_dir_recursive_absolute("res://anim_mh")
					for k1 in _rt_cache[id]:
						ResourceSaver.save(_rt_cache[id][k1], "res://anim_mh/%s_%s.res" % [id, k1])
			src.free()
		var lib2: = AnimationLibrary.new()
		for k in _rt_cache[id]:
			var an2: Animation = (_rt_cache[id][k] as Animation).duplicate()
			an2.loop_mode = Animation.LOOP_LINEAR if (k == "idle" or k == "run" or k == "dance" or k.begins_with("vic_") or k.begins_with("talk_")) else Animation.LOOP_NONE
			lib2.add_animation(k, an2)
		for ln in f.ap.get_animation_library_list():
			f.ap.remove_animation_library(ln)
		_retarget_track_paths(lib2, f, n)
		f.ap.add_animation_library("", lib2)
		print("RTCLIPS ", id, " n=", f.ap.get_animation_list().size(), " ", f.ap.get_animation_list())
		f.x = pos.x
		f.z = pos.z
		return f
	if f.ap != null and body_override != "" and f.ap.get_animation_list().size() > 0:
		var libk: = f.ap.get_animation_library("")
		if libk != null:
			for nmk in libk.get_animation_list():
				var a3: Animation = libk.get_animation(String(nmk))
				if a3 != null: a3.loop_mode = Animation.LOOP_LINEAR
		var _ab2: = AABB()
		var _f2: = true
		for _mi2 in n.find_children("*", "MeshInstance3D", true, false):
			var _b2: AABB = (_mi2 as MeshInstance3D).global_transform * (_mi2 as MeshInstance3D).get_aabb()
			_ab2 = _b2 if _f2 else _ab2.merge(_b2)
			_f2 = false
		var _vh2: float = _ab2.size.y
		var _t2: float = float(C.get("h", 0.0))
		if _t2 < 0.5: _t2 = 1.8
		if _vh2 > 0.05:
			n.scale = n.scale * (_t2 / _vh2)
			print("DBGSCALE keep ", id, " visual_h=", _vh2, " target=", _t2, " scale=", n.scale)

		if no_cape_flag:
			var hid: int = 0
			for _mi5 in n.find_children("*", "MeshInstance3D", true, false):
				var _m5: = _mi5 as MeshInstance3D
				var _iscloth: bool = false
				if _m5.mesh != null:
					for _si5 in _m5.mesh.get_surface_count():
						var _mat5: = _m5.get_active_material(_si5)
						if _mat5 != null and _mat5.resource_name.to_lower().contains("cloth"):
							_iscloth = true
				if _iscloth:
					_m5.visible = false
					hid += 1
			print("NOCAPE hid meshes=", hid)
		var _ab4: = AABB()
		var _f4: = true
		for _mi4 in n.find_children("*", "MeshInstance3D", true, false):
			var _b4: AABB = (_mi4 as MeshInstance3D).global_transform * (_mi4 as MeshInstance3D).get_aabb()
			_ab4 = _b4 if _f4 else _ab4.merge(_b4)
			_f4 = false
		if _ab4.size.y > 0.05:
			n.position.y -= _ab4.position.y
			print("FEETOFFSET keep ", id, " aabb_min_y=", _ab4.position.y, " node_y=", n.position.y)
		f.x = pos.x
		f.z = pos.z
		print("KEEPCLIPS ", id, " ", f.ap.get_animation_list())
		return f
	var lib: = AnimationLibrary.new()
	for k in ["idle", "punch", "kick", "hit", "stag", "die", "run", "dance", "n_hook", "n_rh", "n_mma", "n_upper", "n_cross", "n_k1", "n_k2", "n_k3", "n_r1", "n_r2", "n_r3", "n_r4", "n_r5", "n_r6", "n_ko1", "n_fb1", "talk_a", "talk_b", "bow_shot", "slam", "cast_water", "cast_fire", "cast_earth", "cast_air", "vic_flex", "vic_roar", "vic_cheer", "vic_victory", "vic_boxtaunt"]:
		var an: Animation = (load("res://anim/%s.res" % k) as Animation).duplicate()
		an.loop_mode = Animation.LOOP_LINEAR if (k == "idle" or k == "run" or k == "dance" or k == "talk_a" or k == "talk_b" or k.begins_with("vic_")) else Animation.LOOP_NONE
		if k.begins_with("vic_"):
			for ti in an.get_track_count():
				if an.track_get_type(ti) == Animation.TYPE_POSITION_3D and String(an.track_get_path(ti)).ends_with("mixamorig_Hips"):
					var v0: Vector3 = an.track_get_key_value(ti, 0)
					for ki in an.track_get_key_count(ti):
						var v: Vector3 = an.track_get_key_value(ti, ki)
						an.track_set_key_value(ti, ki, Vector3(v0.x, v.y, v0.z))
		if k == "run":
			var idl: Animation = load("res://anim/idle.res")
			for ti in an.get_track_count():
				var pth: = String(an.track_get_path(ti))
				if an.track_get_type(ti) == Animation.TYPE_ROTATION_3D and ("Arm" in pth or "Hand" in pth or "Shoulder" in pth):
					var ii: = idl.find_track(an.track_get_path(ti), Animation.TYPE_ROTATION_3D)
					if ii >= 0:
						var q: Quaternion = idl.track_get_key_value(ii, 0)
						for ki in an.track_get_key_count(ti):
							an.track_set_key_value(ti, ki, q)
			for ti in an.get_track_count():
				if an.track_get_type(ti) == Animation.TYPE_POSITION_3D and String(an.track_get_path(ti)).ends_with("mixamorig_Hips"):
					var v0: Vector3 = an.track_get_key_value(ti, 0)
					for ki in an.track_get_key_count(ti):
						var v: Vector3 = an.track_get_key_value(ti, ki)
						an.track_set_key_value(ti, ki, Vector3(v0.x, v.y, v0.z))
		if pos_k != 1.0:
			for ti in an.get_track_count():
				if an.track_get_type(ti) == Animation.TYPE_POSITION_3D:
					for ki in an.track_get_key_count(ti):
						an.track_set_key_value(ti, ki, (an.track_get_key_value(ti, ki) as Vector3) * pos_k)
		lib.add_animation(k, an)
	for ln in f.ap.get_animation_library_list():
		f.ap.remove_animation_library(ln)
	_retarget_track_paths(lib, f, n)
	f.ap.add_animation_library("", lib)
	var _ab: = AABB()
	var _first: = true
	for _mi in n.find_children("*", "MeshInstance3D", true, false):
		var _b: AABB = (_mi as MeshInstance3D).global_transform * (_mi as MeshInstance3D).get_aabb()
		_ab = _b if _first else _ab.merge(_b)
		_first = false
	var _vh: float = _ab.size.y
	var _target: float = float(C.get("h", 0.0))
	if _target < 0.5:
		_target = 1.8
	if _vh > 0.05:
		n.scale = n.scale * (_target / _vh)
		print("DBGSCALE ", id, " visual_h=", _vh, " target=", _target, " scale=", n.scale)
	f.x = pos.x
	f.z = pos.z

	if f.ap != null:
		var have: Array = f.ap.get_animation_list()
		for want in ["idle", "walk", "run"]:
			if f.ap.has_animation(want): continue
			for nm in have:
				if String(nm).to_lower().contains(want):
					var na: Animation = f.ap.get_animation(String(nm)).duplicate()
					na.loop_mode = Animation.LOOP_LINEAR
					f.ap.add_animation(want, na)
					print("ANIMWIRE ", f.id, " ", want, " <- ", nm)
					break
	return f

const RT: = preload("res://retarget.gd")
var _rt_cache: = {}
const CIN_CH: = {
	"ninja": {"name": "NINJA", "body": "res://ninja/Ninja_Male.fbx", "power": 1.0, "speed": 1.0, "reach": 1.0, "def": 1.0, "h": 1.8, "rt": true}, 
}
var _ely_mesh: ArrayMesh

func strip_blades(n: Node):

	var mi: MeshInstance3D = n.find_children("*", "MeshInstance3D", true, false)[0]
	if _ely_mesh == null:
		var mt: = mi.mesh.surface_get_material(0) as StandardMaterial3D
		var img: = mt.emission_texture.get_image()
		if img.is_compressed(): img.decompress()
		var arr: = mi.mesh.surface_get_arrays(0)
		var uv: PackedVector2Array = arr[Mesh.ARRAY_TEX_UV]
		var idx: PackedInt32Array = arr[Mesh.ARRAY_INDEX]
		var out: = PackedInt32Array()
		for t in range(0, idx.size(), 3):
			var all_em: = true
			for k in 3:
				var u: = uv[idx[t + k]]
				var c: = img.get_pixelv(Vector2i(int(fposmod(u.x, 1.0) * (img.get_width() - 1)), int(fposmod(u.y, 1.0) * (img.get_height() - 1))))
				if c.r + c.g + c.b <= 0.5: all_em = false
			if not all_em:
				out.append(idx[t]);out.append(idx[t + 1]);out.append(idx[t + 2])
		arr[Mesh.ARRAY_INDEX] = out
		var nm: = ArrayMesh.new()
		nm.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
		nm.surface_set_material(0, mt)
		_ely_mesh = nm
	mi.mesh = _ely_mesh

func spawn_pair(a: String, b: String, xa: float, xb: float):
	fa = make_fighter(a, Vector3(xa, 0, -2), PI / 2)
	fb = make_fighter(b, Vector3(xb, 0, -2), - PI / 2)
	fb.face = -1

func play(f: F, k: String, sp: = 1.0, blend: = 0.12, from: = 0.0):
	f.cur = k
	f.lsp = sp
	f.ap.speed_scale = sp
	f.ap.play(k, blend)
	if from > 0.0: f.ap.seek(from, true)

var _voice: AudioStreamPlayer
var _voice_last: = -99.0
var _last_clip: = {}
var _pain_last: = {}
var _pain_clip: = {}
func pain(f: F, strong: bool):
	var now: = Time.get_ticks_msec() / 1000.0
	if now - float(_pain_last.get(f.id, -9.0)) < 2.5: return
	if randf() > (0.55 if strong else 0.07): return
	var fem: bool = f.id in ["erika", "medea", "eve"]
	var n: = 7 if fem else 5
	var k: = 1 + randi() % n
	if k == int(_pain_clip.get(f.id, 0)): k = 1 + k % n
	_pain_clip[f.id] = k
	_pain_last[f.id] = now
	var pl: = AudioStreamPlayer.new()
	pl.stream = load("res://snd/pain_%s%d.wav" % ["f" if fem else "m", k])
	var big: bool = float(CH[f.id].h) > 1.95
	pl.pitch_scale = (0.78 if big else randf_range(0.96, 1.04)) if not fem else randf_range(0.97, 1.05)
	pl.volume_db = (-9.0 if strong else -12.0) + vdb(vol_voice)
	add_child(pl)
	pl.play()
	pl.finished.connect(pl.queue_free)

func voice(f: F, ev: String, n: = 3):
	var opts: = []
	for i in range(1, n + 1):
		var pth: = "res://voice/%s_%s_%s_%d.wav" % [f.id, ev, lang, i]
		if ResourceLoader.exists(pth): opts.append(pth)
	if opts.is_empty(): return
	var now: = Time.get_ticks_msec() / 1000.0
	if ev == "hit" or ev == "low":
		if _voice and _voice.playing: return
		if now - _voice_last < 8.0: return
		if ev == "hit" and randf() > 0.35: return
	var lk: = "%s_%s" % [f.id, ev]
	if opts.size() > 1 and _last_clip.get(lk, "") in opts:
		opts.erase(_last_clip[lk])
	var pick: String = opts[randi() % opts.size()]
	_last_clip[lk] = pick
	_voice_last = now
	if _voice: _voice.queue_free()
	_voice = AudioStreamPlayer.new()
	_voice.stream = load(pick)
	_voice.volume_db = vdb(vol_voice)
	add_child(_voice)
	_voice.play()

var _music: AudioStreamPlayer
var _music_base: = -10.0
func vdb(v: float) -> float:
	return -80.0 if v <= 0.01 else linear_to_db(v)
var _music_name: = ""
func music(name: String, db: = -10.0):
	if _music_name == name: return
	_music_name = name
	if _music == null:
		_music = AudioStreamPlayer.new()
		add_child(_music)
	var mn: = name
	if name == "fight" and ResourceLoader.exists("res://mus/final.ogg"): mn = "final"
	elif name == "fight" and randi() % 2 == 0: mn = "fight2"
	var st: AudioStream = load("res://mus/%s.ogg" % mn)
	if st is AudioStreamOggVorbis: st.loop = true
	_music.stream = st
	_music_base = db
	_music.volume_db = db + vdb(vol_music)
	if audlog and mode == "cin": print("AUD %.3f music %s %.1f" % [cin_t, mn, db])
	_music.play()

func sfx(name: String, vol: = 0.0):
	var p: = AudioStreamPlayer.new()
	var nm: = name
	var vc: = 0
	while ResourceLoader.exists("res://snd/%s_%d.wav" % [name, vc + 1]): vc += 1
	if vc > 0: nm = "%s_%d" % [name, 1 + randi() % vc]
	if audlog and mode == "cin": print("AUD %.3f sfx %s %.1f" % [cin_t, nm, vol])
	p.stream = load("res://snd/%s.wav" % nm)
	p.pitch_scale = randf_range(0.93, 1.07)
	p.volume_db = vol + vdb(vol_sfx)
	add_child(p)
	p.play()
	p.finished.connect(p.queue_free)


func _input(e: InputEvent):
	if mode == "menu" and title_open and ((e is InputEventKey and e.pressed) or (e is InputEventScreenTouch and e.pressed) or (e is InputEventMouseButton and e.pressed) or (e is InputEventJoypadButton and e.pressed)):
		title_dismiss()
		get_viewport().set_input_as_handled()
		return
	if sel_sc and scr.has("select") and scr["select"].visible and e is InputEventScreenDrag:
		if sel_sc.get_global_rect().has_point(e.position):
			sel_sc.scroll_horizontal = int(sel_sc.scroll_horizontal - e.relative.x)
	if sel_sc and scr.has("select") and scr["select"].visible and e is InputEventMouseMotion and (e.button_mask & 1) != 0:
		if sel_sc.get_global_rect().has_point(e.position):
			sel_sc.scroll_horizontal = int(sel_sc.scroll_horizontal - e.relative.x)
	if arena_sc and scr.has("select") and scr["select"].visible:
		if e is InputEventScreenDrag and arena_sc.get_global_rect().has_point(e.position):
			arena_sc.scroll_horizontal = int(arena_sc.scroll_horizontal - e.relative.x)
		if e is InputEventMouseMotion and (e.button_mask & 1) != 0 and arena_sc.get_global_rect().has_point(e.position):
			arena_sc.scroll_horizontal = int(arena_sc.scroll_horizontal - e.relative.x)
	if mode != "fight" and mode != "menu":
		return
	if e is InputEventScreenTouch or e is InputEventScreenDrag:
		var idx: int = e.index
		var vs: = get_viewport().get_visible_rect().size
		if e is InputEventScreenTouch and not e.pressed:
			touch_down.erase(idx)
			if idx == stick_idx:
				stick_idx = -1
				stick_vec = Vector2.ZERO
				layout_touch()
		else:
			var act: = ""
			for k in touch_rects:
				if touch_rects[k].get_global_rect().grow(14).has_point(e.position):
					act = k
					break
			if idx == stick_idx or (act == "" and stick_idx < 0 and e.position.x < vs.x * 0.5 and e is InputEventScreenTouch):
				if stick_idx < 0:
					stick_idx = idx
					stick_org = e.position
				var bs: = stick_base.size.x * 0.5
				var dv: Vector2 = (e.position - stick_org)
				stick_vec = (dv / bs).limit_length(1.0)
				if stick_vec.length() < 0.12: stick_vec = Vector2.ZERO
				layout_touch()
				touch_down.erase(idx)
			elif act == "": touch_down.erase(idx)
			else: touch_down[idx] = act
		touch_held.clear()
		for i in touch_down:
			touch_held[touch_down[i]] = true
		for k in touch_rects:
			var on: = touch_held.has(k)
			touch_rects[k].scale = Vector2.ONE * (0.9 if on else 1.0)
			touch_rects[k].modulate = Color(1.5, 1.3, 1.0) if on else Color(1, 1, 1)

func held(a: String) -> bool:
	return Input.is_action_pressed(a) or touch_held.has(a)

func just(a: String) -> bool:
	return Input.is_action_just_pressed(a) or (touch_held.has(a) and not touch_prev.has(a))

func face_dir(f: F, o: F) -> Vector2:
	var d: = Vector2(o.x - f.x, o.z - f.z)
	return d.normalized() if d.length() > 0.01 else Vector2(1, 0)

func face_yaw(f: F, o: F) -> float:
	var d: = face_dir(f, o)
	return atan2(d.x, d.y)

func dist2(f: F, o: F) -> float:
	return Vector2(o.x - f.x, o.z - f.z).length()

func player_intent(f: F):
	var o: = fb if f == fa else fa
	var inp: = Input.get_vector("left", "right", "down", "up")
	if stick_vec != Vector2.ZERO:
		inp = Vector2(stick_vec.x, - stick_vec.y)

	var cf: = Vector2(cam_dir.x, cam_dir.y)
	var cr: = Vector2( - cf.y, cf.x)
	var mvv: = cf * inp.y + cr * inp.x
	var atk: = ""
	if just("elnext"): el_pick = (el_pick + 1) % el_names.size()
	if just("special") and game_mode != "normal": atk = "special"
	elif just("skill1") and game_mode != "normal": atk = "el_charge"
	elif just("skill2") and game_mode != "normal": atk = "el_proj"
	elif just("skill3") and game_mode != "normal": atk = "el_def"
	elif just("skill4") and game_mode != "normal": atk = "el_hold"
	elif just("punch"): atk = "punch"
	elif just("kick"): atk = "kick"
	f.intent = {"mv": mvv.limit_length(1.0), "atk": atk, "block": held("block")}

func ai_intent_base(f: F, o: F, dt: float):
	f.ai_t -= dt
	if f.ai_t > 0.0:
		f.intent.atk = ""
		return
	var diff: int = clampi(bot_diff, 0, 2) if (f == fb and not fa.ai) else 1
	var rt: Array = [1.7, 1.0, 0.6]
	f.ai_t = randf_range(0.18, 0.42) * float(rt[diff])
	var dist: = dist2(f, o)
	var it: = {"mv": Vector2.ZERO, "atk": "", "block": false}
	var tdir: = face_dir(f, o)
	if o.st == "down":

		f.ai_t = randf_range(0.25, 0.5) * float(rt[diff])
		f.intent = it
		return
	var blk: Array = [0.2, 0.4, 0.6]
	var spu: Array = [0.45, 0.7, 0.9]
	if dist > 1.45 * f.reach:
		it.mv = tdir
	else:
		var r: = randf()
		if o.st == "attack" and r < float(blk[diff]):
			it.block = true
		elif f.en >= 100.0 and r < float(spu[diff]):
			it.atk = "special"
		elif diff == 0:

			if r < 0.34:
				it.atk = "punch"
			elif r < 0.46:
				it.atk = "kick"
			elif r < 0.62:
				it.mv = - tdir
			elif r < 0.78:
				it.mv = tdir.rotated(PI / 2.0 * (1.0 if randf() < 0.5 else -1.0)) * 0.8
			else:
				it.block = true
		elif diff == 2:

			if r < 0.52:
				it.atk = "punch"
			elif r < 0.76:
				it.atk = "kick"
			elif r < 0.86:
				it.mv = tdir.rotated(PI / 2.0 * (1.0 if randf() < 0.5 else -1.0)) * 0.8
			elif r < 0.92:
				it.mv = - tdir
			else:
				it.block = true
		else:
			if r < 0.45:
				it.atk = "punch"
			elif r < 0.65:
				it.atk = "kick"
			elif r < 0.72:
				it.mv = - tdir
			elif r < 0.85:
				it.mv = tdir.rotated(PI / 2.0 * (1.0 if randf() < 0.5 else -1.0)) * 0.8
			else:
				it.block = true
	f.intent = it


const MOVES_ERIKA: = {
	"hook": {"clip": "n_hook", "sp": 1.8, "contact": 1.14, "end": 1.6, "dmg": 6.5, "reach": 1.5, "react": "hit", "en": 8.0, "stun": 0.45, "snd": "punch"}, 
	"cross": {"clip": "n_cross", "sp": 1.8, "contact": 1.15, "end": 1.5, "dmg": 6.5, "reach": 1.6, "react": "hit", "en": 8.0, "stun": 0.45, "snd": "punch"}, 
	"rh": {"clip": "n_rh", "sp": 1.6, "contact": 1.0, "end": 1.8, "dmg": 11.0, "reach": 1.8, "react": "stag", "en": 13.0, "stun": 0.7, "snd": "kick"}, 
	"mma": {"clip": "n_mma", "sp": 1.5, "contact": 0.7, "end": 1.3, "dmg": 11.0, "reach": 1.8, "react": "stag", "en": 13.0, "stun": 0.7, "snd": "kick"}, 
	"punch": {"clip": "kick", "sp": 2.1, "contact": 1.03, "end": 1.2, "dmg": 6.5, "reach": 1.55, "react": "hit", "en": 8.0, "stun": 0.45, "snd": "kick"}, 
	"kick": {"clip": "kick", "sp": 1.5, "contact": 1.03, "end": 1.25, "dmg": 11.0, "reach": 1.8, "react": "stag", "en": 13.0, "stun": 0.7, "snd": "kick"}, 
	"special": {"clip": "kick", "sp": 0.85, "contact": 0.7, "end": 1.3, "dmg": 35.0, "reach": 2.1, "react": "die", "en": 0.0, "stun": 1.9, "snd": "heavy"}, 
}
const MOVES_ELY: = {
	"hook": {"clip": "n_hook", "sp": 1.8, "contact": 1.14, "end": 1.6, "dmg": 9.0, "reach": 1.5, "react": "hit", "en": 8.0, "stun": 0.6, "snd": "punch"}, 
	"cross": {"clip": "n_cross", "sp": 1.8, "contact": 1.15, "end": 1.5, "dmg": 9.0, "reach": 1.6, "react": "hit", "en": 8.0, "stun": 0.6, "snd": "punch"}, 
	"rh": {"clip": "n_rh", "sp": 1.6, "contact": 1.0, "end": 1.8, "dmg": 11.0, "reach": 1.8, "react": "stag", "en": 13.0, "stun": 0.7, "snd": "kick"}, 
	"mma": {"clip": "n_mma", "sp": 1.5, "contact": 0.7, "end": 1.3, "dmg": 11.0, "reach": 1.8, "react": "stag", "en": 13.0, "stun": 0.7, "snd": "kick"}, 
	"punch": {"clip": "punch", "sp": 1.5, "contact": 1.27, "end": 1.75, "dmg": 9.0, "reach": 1.5, "react": "hit", "en": 9.0, "stun": 0.6, "snd": "punch"}, 
	"kick": {"clip": "kick", "sp": 1.25, "contact": 1.03, "end": 1.25, "dmg": 14.0, "reach": 1.7, "react": "stag", "en": 13.0, "stun": 0.85, "snd": "kick"}, 
	"special": {"clip": "punch", "sp": 0.8, "contact": 1.167, "end": 2.0, "dmg": 35.0, "reach": 1.9, "react": "die", "en": 0.0, "stun": 1.9, "snd": "heavy"}, 
}
const MOVES_X: = {
	"stomp": {"clip": "n_k2", "sp": 1.7, "contact": 0.8, "end": 1.4, "dmg": 9.0, "reach": 2.3, "react": "hit", "en": 6.0, "stun": 0.3, "snd": "heavy"}, 
	"fk1": {"clip": "n_k1", "sp": 1.5, "contact": 0.9, "end": 1.7, "dmg": 12.0, "reach": 1.8, "react": "stag", "en": 13.0, "stun": 0.75, "snd": "kick"}, 
	"fk2": {"clip": "n_k2", "sp": 1.5, "contact": 0.8, "end": 1.6, "dmg": 12.0, "reach": 1.9, "react": "stag", "en": 13.0, "stun": 0.75, "snd": "kick"}, 
	"fk3": {"clip": "n_k3", "sp": 1.4, "contact": 1.15, "end": 2.4, "dmg": 13.0, "reach": 1.9, "react": "stag", "en": 15.0, "stun": 0.8, "snd": "kick"}, 
}
const SPECX: = {
	"vanguard": {"clip": "n_upper", "contact": 0.55, "end": 1.25}, 
	"warrok": {"clip": "n_k3", "contact": 1.3, "end": 2.4}, 
	"mutant": {"clip": "n_rh", "contact": 1.0, "end": 1.8}, 
	"paladin": {"clip": "n_k2", "contact": 0.8, "end": 1.6}, 
	"medea": {"clip": "n_k1", "contact": 0.9, "end": 1.7}, 
	"vampire": {"clip": "n_mma", "contact": 0.7, "end": 1.3}, 
	"maw": {"clip": "n_cross", "contact": 0.8, "end": 1.5}, 
	"eve": {"clip": "n_hook", "contact": 0.9, "end": 1.6}, 
	"kael": {"clip": "n_upper", "contact": 0.55, "end": 1.25}, 
	"nyra": {"clip": "n_k1", "contact": 0.9, "end": 1.7}, 
	"brute": {"clip": "n_k3", "contact": 1.3, "end": 2.4}, 
}
const KSETS: = [["kick", "rh", "fk1"], ["rh", "mma", "fk2"], ["mma", "fk3", "kick"], ["fk1", "fk2", "rh"], ["fk3", "kick", "mma"], ["fk2", "rh", "fk1"], ["kick", "fk3", "fk2"], ["mma", "fk1", "fk3"], ["rh", "fk2", "kick"], ["fk1", "mma", "fk3"]]
const PSETS: = [["punch", "hook", "cross"], ["hook", "cross", "punch"], ["cross", "punch", "hook"]]
func fidx(f: F) -> int:
	return CH.keys().find(f.id)
func mv_of(f: F, mv: String) -> Dictionary:
	if mv.begins_with("el_"): return MOVES[mv]
	if MOVES_X.has(mv):
		var x: Dictionary = (MOVES_X[mv] as Dictionary).duplicate()
		var c0: Dictionary = CH[f.id]
		if f.id != "ely" and f.id != "erika":
			x.dmg = x.dmg * float(c0.dm)
			x.sp = x.sp * float(c0.sm)
		return x
	var c: Dictionary = CH[f.id]
	var d: Dictionary = ((MOVES_ERIKA if c.base == "erika" else MOVES_ELY)[mv] as Dictionary).duplicate()
	if f.id != "ely" and f.id != "erika":
		d.dmg = d.dmg * float(c.dm)
		d.sp = d.sp * float(c.sm)
		if mv == "special":
			d.dmg = 35.0
			d.clip = "n_upper" if c.has("tn") else "slam"
			d.sp = 1.0
	return d

var vic_f: F
var vic_t: = 0.0
var cine_on: = false
var cine_f: F
var dark: ColorRect
var flash: ColorRect
var banner: Label

func cine_ui():
	if dark: return
	dark = ColorRect.new()
	dark.color = Color(0, 0, 0, 0)
	dark.set_anchors_preset(Control.PRESET_FULL_RECT)
	dark.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui.add_child(dark)
	flash = ColorRect.new()
	flash.color = Color(1, 1, 1, 0)
	flash.set_anchors_preset(Control.PRESET_FULL_RECT)
	flash.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui.add_child(flash)
	banner = mk_label("", 46, Color(1.0, 0.82, 0.45))
	banner.set_anchors_preset(Control.PRESET_CENTER_TOP)
	banner.size = Vector2(1200, 120)
	banner.position = Vector2(-600, 105)
	banner.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui.add_child(banner)

func cine_begin(f: F):
	cine_ui()
	cine_on = true
	cine_f = f
	Engine.time_scale = 1.0
	banner.text = L(CH[f.id].sp)
	banner.modulate.a = 1.0
	banner.scale = Vector2(1.25, 1.25)
	banner.pivot_offset = Vector2(600, 60)
	var tw: = create_tween()
	tw.tween_property(banner, "scale", Vector2.ONE, 0.3).set_ease(Tween.EASE_OUT)
	sfx("whoosh", 0)

func cine_impact(f: F):
	if not cine_on: return
	var col: Color = CH[f.id].col
	var p: = Vector3((fa.x + fb.x) / 2.0, 1.4, (fa.z + fb.z) / 2.0)
	fx_tex()
	pass
	shake = 0.5
	Engine.time_scale = 1.0

func crack(g: Vector3, n: int, length: float, glow: Color, life: = 3.2):
	sfx("rockbreak", 0)
	var holder: = Node3D.new()
	holder.position = Vector3(g.x, 0.04, g.z)
	world.add_child(holder)
	for i in n:
		var a: = TAU * i / n + randf_range(-0.2, 0.2)
		var pos: = Vector3.ZERO
		var dir: = a
		var seg_n: = 7
		for k in seg_n:
			var sl: = length / seg_n * randf_range(0.8, 1.2)
			dir += randf_range(-0.45, 0.45)
			var w: = lerpf(0.55, 0.12, float(k) / seg_n)
			for layer in 2:
				var mi: = MeshInstance3D.new()
				var bm: = BoxMesh.new()
				bm.size = Vector3(w * (1.0 if layer == 0 else 0.45), 0.02, sl * 1.1)
				var mt: = StandardMaterial3D.new()
				if layer == 0:
					mt.albedo_color = Color(0.02, 0.015, 0.012)
				else:
					mt.albedo_color = glow
					mt.emission_enabled = true
					mt.emission = glow
					mt.emission_energy_multiplier = 3.0
				mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
				bm.material = mt
				mi.mesh = bm
				mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
				mi.position = pos + Vector3(sin(dir), 0.002 * layer, cos(dir)) * sl * 0.5
				mi.rotation.y = dir
				mi.scale = Vector3.ZERO
				holder.add_child(mi)
				var tw: = mi.create_tween()
				tw.tween_interval(0.05 * k)
				tw.tween_property(mi, "scale", Vector3.ONE, 0.12)
				if layer == 1:
					tw.tween_property(mt, "albedo_color", Color(glow.r * 0.2, glow.g * 0.1, glow.b * 0.05), life * 0.7)
			pos += Vector3(sin(dir), 0, cos(dir)) * sl
	get_tree().create_timer(life, true, false, true).timeout.connect( func(): holder.queue_free())

func quake(t: float, amp: float):
	var steps: = int(t / 0.05)
	for i in steps:
		get_tree().create_timer(0.05 * i, true, false, true).timeout.connect( func(): shake = maxf(shake, amp * (1.0 - float(i) / steps)))

func sig_fx(f: F, p: Vector3, col: Color):
	var g: = Vector3(p.x, 0.05, p.z)
	match f.id:
		"vanguard":
			for w in 4:
				get_tree().create_timer(0.15 * w, true, false, true).timeout.connect( func(): fx_quad(g + Vector3(0, 0.35, 0), _fx_ring, Color(1.0, 0.8, 0.35, 1.0), 2.0, 16.0, 0.9))
			for i in 24:
				var a2: = TAU * i / 24.0
				fx_quad(g + Vector3(cos(a2) * 1.5, 0.4 + randf() * 1.6, sin(a2) * 1.5), _fx_flash, Color(1.0, 0.85, 0.4, 1.0), 0.4, 1.2, 0.8)
			debris(g + Vector3(0, 0.3, 0), 26, Color(0.5, 0.45, 0.4), 4.0, 6.0)
			debris(g + Vector3(0, 0.3, 0), 14, Color(1.0, 0.7, 0.2), 3.0, 5.0, true)
			crack(g, 8, 5.5, Color(1.0, 0.8, 0.3))
			quake(1.2, 0.9)
			shake = 0.9
		"ely":
			for i in 10:
				get_tree().create_timer(0.05 * i, true, false, true).timeout.connect( func(): fx_quad(g + Vector3(0, 0.3 + i * 0.35, 0), _fx_ring, Color(0.1, 0.05, 0.15, 1.0), 1.0, 4.0, 0.6))
			fx_quad(g + Vector3(0, 1.2, 0), _fx_flash, Color(1.0, 0.5, 0.2, 1.0), 2.0, 6.0, 0.5)
		"eve":
			for i in 30:
				var a3: = TAU * i / 10.0
				var h: = i * 0.1
				get_tree().create_timer(0.02 * i, true, false, true).timeout.connect( func(): fx_quad(g + Vector3(cos(a3) * (0.6 + h * 0.3), h, sin(a3) * (0.6 + h * 0.3)), _fx_flash, Color(0.6, 1.0, 0.85, 1.0), 0.5, 1.5, 0.8))
		"warrok":
			debris(g + Vector3(0, 0.3, 0), 40, Color(0.4, 0.33, 0.28), 5.5, 8.0)
			debris(g + Vector3(0, 0.3, 0), 18, Color(1.0, 0.45, 0.1), 4.0, 6.0, true)

			for i in 14:
				var a: = TAU * i / 14.0
				for k in 5:
					var d: = 0.8 + k * 0.9
					var pos: = g + Vector3(cos(a) * d, 0, sin(a) * d)
					get_tree().create_timer(0.04 * k, true, false, true).timeout.connect( func(): fx_quad(pos, _fx_flash, Color(1.0, 0.6, 0.2, 1.0), 0.8, 2.6, 0.9))
			crack(g, 11, 7.5, Color(1.0, 0.45, 0.1))
			quake(1.6, 1.2)
			fx_quad(g + Vector3(0, 0.3, 0), _fx_ring, Color(0.8, 0.65, 0.45, 0.9), 1.0, 18.0, 1.0)
			shake = 1.2
		"medea":
			for i in 5:
				get_tree().create_timer(0.08 * i, true, false, true).timeout.connect( func(): fx_quad(p + Vector3(randf_range(-0.6, 0.6), 0.6 + i * 0.35, 0.2), _fx_ring, Color(1.0, 0.1, 0.25, 1.0), 1.2, 5.5, 0.55))
			for i in 16:
				fx_quad(p + Vector3(randf_range(-1.2, 1.2), randf_range(0.0, 2.0), randf_range(-0.6, 0.6)), _fx_flash, Color(0.8, 0.0, 0.1, 1.0), 0.5, 1.6, 0.9)
		"erika":

			for i in 24:
				var pos: = p + Vector3(randf_range(-1.6, 1.6), 6.0 + randf() * 3.0, randf_range(-0.8, 0.8))
				var land: = Vector3(pos.x, 0.8 + randf() * 1.2, pos.z)
				get_tree().create_timer(0.03 * i, true, false, true).timeout.connect( func(): fx_quad(land, _fx_flash, Color(1, 0.9, 0.6, 1), 0.5, 1.4, 0.6))
		"paladin":
			for i in 14:
				get_tree().create_timer(0.03 * i, true, false, true).timeout.connect( func(): fx_quad(g + Vector3(0, 0.6 + i * 0.7, 0), _fx_flash, Color(1, 0.95, 0.6, 1.0), 3.4, 4.6, 1.2))
			fx_quad(g + Vector3(0, 0.3, 0), _fx_ring, Color(1, 0.9, 0.5, 1.0), 2.0, 14.0, 0.9)
		"maw":
			debris(g + Vector3(0, 0.3, 0), 24, Color(1.0, 0.35, 0.05), 3.5, 7.0, true)
			for i in 10:
				var pos: = g + Vector3(i * 0.5 - 2.5, 0.6, 0)
				fx_quad(pos, _fx_flash, Color(1, 0.4, 0.05, 1), 1.4, 3.4, 0.9)
		"vampire":
			for i in 20:
				fx_quad(p + Vector3(randf_range(-1.5, 1.5), randf_range(-0.8, 1.5), randf_range(-1, 1)), _fx_flash, Color(0.9, 0.05, 0.1, 1), 0.6, 1.6, 1.0)
		"mutant":
			for i in 8:
				fx_quad(p + Vector3(randf_range(-1, 1), randf_range(-1, 1), 0), _fx_ring, Color(0.3, 1, 0.2, 1), 0.8, 5.0, 0.7)
		_:
			pass

func cine_end():
	if not cine_on: return
	cine_on = false
	Engine.time_scale = 1.0
	if dark:
		create_tween().tween_property(dark, "color:a", 0.0, 0.3)
		banner.text = ""
	cam.fov = 48.0

var var_i: = {}
func strike_gap(f: F, o: F) -> Array:
	if f.sk == null or f.strike_b.size() == 0:
		return [maxf(0.0, dist2(f, o) - float(CH[o.id].get("r", 0.7))), Vector3((f.x + o.x) * 0.5, 1.4, (f.z + o.z) * 0.5)]
	f.sk.force_update_all_bone_transforms()
	var best: = 99.0
	var bp: = Vector3((f.x + o.x) * 0.5, 1.4, (f.z + o.z) * 0.5)
	for bi in f.strike_b:
		var tp: Vector3 = f.sk.to_global((f.sk.get_bone_global_pose(bi) as Transform3D).origin)
		if tp.y < 0.15 or tp.y > 2.2: continue
		var d: float = Vector2(tp.x - o.x, tp.z - o.z).length()
		if d < best:
			best = d
			bp = tp
	return [best, bp]

func start_attack(f: F, mv: String):
	if game_mode == "normal" and (mv == "special" or mv.begins_with("el_")):
		return
	if mv.begins_with("el_"):
		var _own: String = String(CH.get(f.id, {}).get("el", ""))
		if _own != "":
			var _oi: int = el_names.find(_own)
			if _oi >= 0:
				el_pick = _oi
		var _en2: String = el_names[el_pick % el_names.size()]
		if false:
			var ec: Color = el_cols[el_pick % el_cols.size()]
			fx_quad(Vector3(f.x + f.face * 0.55, 1.35, f.z), _fx_flash, ec, 0.35, 1.7, 0.3)
		sfx("whoosh", -4)
		if mv == "el_charge": f.en = minf(100.0, f.en + 25.0)
		if mv == "el_def": f.blocking = true
		var _fo: F = fb if f == fa else fa
		var _p0: = Vector3(f.x, 0.0, f.z)
		var _p1: = Vector3(_fo.x, 0.0, _fo.z)
		var _cn: String = "cast_" + el_names[el_pick % el_names.size()].to_lower()
		var _cl: float = 1.05
		if f.ap.has_animation(_cn):
			_cl = f.ap.get_animation(_cn).length
		fx_t = clampf(_cl / 0.66, 0.7, 2.2)
		if el_names[el_pick % el_names.size()] == "AIR":
			fx_air(_p0, _p1)
		elif el_names[el_pick % el_names.size()] == "EARTH":
			fx_earth(_p0, _p1)
		elif el_names[el_pick % el_names.size()] == "FIRE":
			fx_fire(_p0, _p1)
		elif el_names[el_pick % el_names.size()] == "WATER":
			fx_water(_p0, _p1)
	if (mv == "punch" or mv == "kick") and not ("--mv=" in "".join(OS.get_cmdline_user_args())):
		var opts: Array = PSETS[fidx(f) % 3] if mv == "punch" else KSETS[fidx(f) % 10]
		var key: = f.id + mv
		var vi: int = int(var_i.get(key, randi() % 3)) + 1
		var_i[key] = vi
		mv = opts[vi % 3]
	var m: Dictionary = mv_of(f, mv)
	if mv.begins_with("el_"):
		m = m.duplicate()
		m["clip"] = "cast_" + el_names[el_pick % el_names.size()].to_lower()
	if mv == "special":
		f.en = 0.0
		cine_begin(f)
	f.st = "attack"
	f.move = mv
	f.hit_done = false
	f.blocking = false
	play(f, m.clip, m.sp * (f.spd if mv != "special" else 1.0) * (1.0 if mv == "special" else 0.95), 0.1)
	get_tree().create_timer(maxf(0.05, m.contact / m.sp - 0.25)).timeout.connect( func(): if f.st == "attack": sfx("whoosh", -7))

func resolve_hit(f: F, o: F, cp: = Vector3.ZERO):
	var m: Dictionary = mv_of(f, f.move)
	var dist: = dist2(f, o)
	f.hit_done = true
	if f.move == "stomp":
		if dist > m.reach or o.st != "down" or o.hp <= 0.0: return
		var sd: float = minf(m.dmg * f.power, o.hp)
		o.hp = maxf(0.0, o.hp - sd)
		freeze = 0.2
		shake = 0.6
		spark(Vector3(o.x, 0.5, o.z), false)
		sfx("heavy", -3)
		sfx("impact", -4)
		debris(Vector3(o.x, 0.2, o.z), 6, Color(0.4, 0.33, 0.25), 1.8, 2.5)
		pain(o, true)
		f.en = minf(100.0, f.en + m.en)
		f.ap.speed_scale = 0.0
		if o.hp <= 0.0: end_round(f, o)
		return
	if dist > m.reach * f.reach + 0.15 or o.st == "down":
		return
	var blocked: = o.blocking and f.move != "special"
	var dmg: float = m.dmg * f.power * (0.25 if blocked else 1.0) / (o.def if not blocked else 1.0)
	if f.hp < 30.0 and f.move != "special": dmg *= 1.2
	if f.move == "special":
		dmg = minf(dmg, o.hp - 1.0)
		dmg = maxf(dmg, 0.0)
	freeze = (0.28 if f.move == "special" else (0.2 if m.dmg >= 11.0 else 0.13)) if not blocked else 0.07
	if f.move == "special": cine_impact(f)
	shake = 0.7 if f.move == "special" else ((0.45 if m.dmg >= 11.0 else 0.32) if not blocked else 0.12)
	var _kd: = face_dir(f, o)
	var _kmag: float = (0.34 if m.dmg >= 11.0 else (0.24 if m.dmg >= 7.0 else 0.15)) if not blocked else 0.07
	kick = Vector3(_kd.x, 0.0, _kd.y) * _kmag
	fov_kick = (2.6 if m.dmg >= 11.0 else 1.5) if not blocked else 0.5
	var _hx: = cp if cp != Vector3.ZERO else Vector3((f.x + o.x) / 2.0, 1.45, (f.z + o.z) / 2.0)
	if cp != Vector3.ZERO:
		f.contact_pt = cp
	var _en3: String = el_names[el_pick % el_names.size()]
	if f.move.begins_with("el_"):
		var _ip: = Vector3(f.x * 0.35 + o.x * 0.65, 0.3, f.z * 0.35 + o.z * 0.65)
		if _en3 == "EARTH":
			_puff(_ip, 0.7 * BW, 4.2 * BW, Color(0.86, 0.8, 0.68, 0.9), 0.42, _tex_puff())
			_puff(_ip + Vector3(0.3, 0.1, 0.2), 0.4 * BW, 2.4 * BW, Color(0.72, 0.63, 0.5, 0.8), 0.36, _tex_dirt())
		elif _en3 == "AIR":
			_puff(_hx, 0.6 * BW, 3.2 * BW, Color(1, 1, 1, 0.7), 0.35, _tex_puff())
	else:
		spark(_hx, blocked)
	if blocked:
		sfx("block", -3)
		sfx("guard", -4)
		o.kbv = face_dir(f, o) * 3.0
		f.en = minf(100.0, f.en + 3.0)
		o.en = minf(100.0, o.en + 2.0)
		return
	sfx(m.snd)
	sfx("impact", -3)
	if m.dmg >= 11.0: sfx("heavy", -7)
	o.hp = maxf(0.0, o.hp - dmg)
	if o.hp > 0.0:
		if o.hp < 25.0 and not o.low_said:
			o.low_said = true
			voice(o, "low", 2)
		else:
			voice(o, "hit", 3)
	f.en = minf(100.0, f.en + m.en)
	o.en = minf(100.0, o.en + dmg * 0.6)
	var react: String = m.react
	var knock: = false
	if o.hp > 0.0 and f.move != "special" and (f.move == "fk3" or (f.move in ["kick", "rh", "mma", "fk1", "fk2"] and randf() < 0.12)) and not o.blocking:
		react = "die"
		knock = true
	if o.hp <= 0.0:
		react = "die"
	o.st = "hit"
	o.blocking = false
	o.root.rotation.x = 0.0
	o.stun = m.stun
	o.hit_done = true
	o.kbv = face_dir(f, o) * (5.0 if f.move == "special" else (3.0 if m.dmg >= 11.0 else 2.2))
	if react == "die":
		o.kbv = face_dir(f, o) * 4.5
		sfx("thud", -2)
		o.down_t = 0.0
	pain(o, dmg >= 10.0 or f.move == "special" or react == "die")
	var rclip: = react
	var rsp: = 1.0
	if react == "hit" or react == "stag":
		var pool: Array = ["n_r3", "n_r4", "n_r5", "stag"] if (react == "stag" or dmg >= 10.0) else ["n_r1", "n_r6", "n_r2", "hit"]
		var pick: String = pool[randi() % pool.size()]
		if pick == o.cur: pick = pool[(pool.find(pick) + 1) % pool.size()]
		rclip = pick
		rsp = 1.05 if pick.begins_with("n_r") else 0.9
	o.air_clip = false
	if react == "die" and o.hp > 0.0:
		rclip = "n_ko1" if f.move == "special" else "n_fb1"
		rsp = 2.3 if f.move == "special" else 1.3
		o.air_clip = true
	o.rs = rsp
	play(o, rclip, rsp, 0.04)
	o.cur = rclip
	react = react

	if f.move == "special":

		launch(o, 2.2)
		o.kbv = face_dir(f, o) * 6.0
		var ft: = create_tween()
		ft.tween_property(o.root, "rotation:x", - TAU, 0.75).set_ease(Tween.EASE_IN_OUT)
		ft.tween_callback( func(): o.root.rotation.x = 0.0;shake = 0.7;sfx("thud", -2);debris(Vector3(o.x, 0.2, o.z), 8, Color(0.4, 0.33, 0.25), 2.2, 3.0))

	f.ap.speed_scale = 0.0
	o.ap.speed_scale = 0.0
	if knock:
		launch(o, 0.45)
		shake = maxf(shake, 0.45)
		debris(Vector3(o.x, 0.2, o.z), 8, Color(0.4, 0.33, 0.25), 2.2, 3.0)
	if o.hp <= 0.0 or f.move == "special" or knock:
		o.st = "down"
		o.down_t = 0.0
	if o.hp <= 0.0:
		end_round(f, o)

func prewarm_fx():
	for t in [_fx_flash, _fx_ring]:
		for c in [Color(1, 1, 1, 0.01)]:
			fx_quad(Vector3(0, -50, 0), t, c, 0.1, 0.2, 0.2)
	for n in ["block", "heavy", "kick", "punch", "thud", "whoosh"]:
		pass

var ltws: = {}
func launch(o: F, h: float):
	var old = ltws.get(o.id)
	if old and old.is_valid(): old.kill()
	var k: = sqrt(clampf(h / 1.5, 0.6, 1.6))
	var tup: = 0.32 * k
	var tdn: = 0.38 * k
	var tw: = create_tween()
	ltws[o.id] = tw
	tw.tween_property(o, "air", h, tup).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tw.tween_property(o, "air", 0.0, tdn).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	tw.tween_callback( func():
		if world == null or not is_instance_valid(o) or not is_instance_valid(o.root): return
		o.root.rotation.x = 0.0
		sfx("thud", -2)
		shake = 0.5
		debris(Vector3(o.x, 0.15, o.z), 6, Color(0.4, 0.33, 0.25), 1.8, 2.4)
		fx_tex()
		fx_quad(Vector3(o.x, 0.12, o.z), _fx_ring, Color(0.85, 0.72, 0.5, 0.6), 0.3, 1.7, 0.32))
	spin_air(o, tup + tdn, h)

var spws: = {}
func spin_air(o: F, dur: float, h: float):
	var old = spws.get(o.id)
	if old and old.is_valid(): old.kill()
	var cd: Dictionary = CH.get(o.id, {})
	var heavy: bool = float(cd.get("r", 0.7)) >= 0.78
	var full: = not heavy and h >= 2.2
	var target: = - TAU if full else ( - (0.5 + h * 0.3) if h > 1.0 else -0.25)
	var rd: = dur * 0.92
	var tw: = o.root.create_tween()
	spws[o.id] = tw
	tw.set_parallel(true)
	tw.tween_property(o.root, "rotation:x", target, rd).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.tween_property(o.root, "rotation:z", 0.18 if full else 0.08, rd * 0.45).set_trans(Tween.TRANS_SINE)
	tw.chain().tween_property(o.root, "rotation:z", 0.0, rd * 0.4).set_trans(Tween.TRANS_SINE)

var _fx_flash: GradientTexture2D
var _fx_ring: GradientTexture2D

func fx_tex():
	if _fx_flash: return
	_fx_flash = GradientTexture2D.new()
	_fx_flash.fill = GradientTexture2D.FILL_RADIAL
	_fx_flash.fill_from = Vector2(0.5, 0.5)
	_fx_flash.fill_to = Vector2(1.0, 0.5)
	_fx_flash.width = 128
	_fx_flash.height = 128
	var g: = Gradient.new()
	g.offsets = PackedFloat32Array([0.0, 0.35, 1.0])
	g.colors = PackedColorArray([Color(1, 1, 1, 1), Color(1, 1, 1, 0.45), Color(1, 1, 1, 0)])
	_fx_flash.gradient = g
	_fx_ring = GradientTexture2D.new()
	_fx_ring.fill = GradientTexture2D.FILL_RADIAL
	_fx_ring.fill_from = Vector2(0.5, 0.5)
	_fx_ring.fill_to = Vector2(1.0, 0.5)
	_fx_ring.width = 128
	_fx_ring.height = 128
	var g2: = Gradient.new()
	g2.offsets = PackedFloat32Array([0.0, 0.62, 0.8, 0.9, 1.0])
	g2.colors = PackedColorArray([Color(1, 1, 1, 0), Color(1, 1, 1, 0), Color(1, 1, 1, 1), Color(1, 1, 1, 0.3), Color(1, 1, 1, 0)])
	_fx_ring.gradient = g2

var _fx_quad_mesh: QuadMesh = null
func fx_quad(p: Vector3, tex: Texture2D, col: Color, s0: float, s1: float, t: float):
	var mi: = MeshInstance3D.new()
	if _fx_quad_mesh == null:
		_fx_quad_mesh = QuadMesh.new()
		_fx_quad_mesh.size = Vector2(1, 1)
	var q: = _fx_quad_mesh
	var mt: = StandardMaterial3D.new()
	mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mt.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	mt.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	mt.alpha_scissor_threshold = 0.1
	mt.albedo_texture = tex
	mt.albedo_color = col
	mt.no_depth_test = true
	q.material = mt
	mi.mesh = q
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.position = p
	mi.scale = Vector3.ONE * s0
	world.add_child(mi)
	var tw: = mi.create_tween()
	tw.set_parallel(true)
	tw.tween_property(mi, "scale", Vector3.ONE * s1, t).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tw.tween_property(mt, "albedo_color:a", 0.0, t)
	tw.chain().tween_callback(mi.queue_free)

var _fx_puffs: Array = []
var _fx_fseq: Array = []
var _fx_dirt: Array = []
var _fx_sparks: Array = []
var _fx_flare: Texture2D = null

func fx_png(path: String) -> Texture2D:



	var t2: Variant = load(path)
	if t2 is Texture2D: return t2
	var img: = Image.new()
	if img.load(path) != OK: return null
	return ImageTexture.create_from_image(img)

func fx_tex2():
	if _fx_puffs.size() > 0: return
	for i in range(10): _fx_puffs.append(fx_png("res://vfx/dust/whitePuff%02d.png" % i))
	for i in range(9): _fx_fseq.append(fx_png("res://vfx/impact/flash%02d.png" % i))
	for i in [1, 2, 3]: _fx_dirt.append(fx_png("res://vfx/debris/dirt_%02d.png" % i))
	for i in [1, 2, 3, 4]: _fx_sparks.append(fx_png("res://vfx/energy/spark_%02d.png" % i))
	_fx_flare = fx_png("res://vfx/impact/flare_01.png")

func fx_anim(p: Vector3, frames: Array, col: Color, s0: float, s1: float, t: float, add: = true):
	var fr: Array = []
	for ft in frames:
		if ft != null: fr.append(ft)
	if fr.is_empty(): return
	var mi: = MeshInstance3D.new()
	var q: = QuadMesh.new()
	q.size = Vector2(1, 1)
	var mt: = StandardMaterial3D.new()
	mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mt.blend_mode = BaseMaterial3D.BLEND_MODE_ADD if add else BaseMaterial3D.BLEND_MODE_MIX
	mt.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	mt.alpha_scissor_threshold = 0.1
	mt.albedo_texture = fr[0]
	mt.albedo_color = col
	q.material = mt
	mi.mesh = q
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.position = p
	mi.scale = Vector3.ONE * s0
	world.add_child(mi)
	var tw: = mi.create_tween()
	tw.set_parallel(true)
	tw.tween_property(mi, "scale", Vector3.ONE * s1, t).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tw.tween_property(mt, "albedo_color:a", 0.0, t)
	tw.chain().tween_callback(mi.queue_free)
	var nf: = fr.size()
	for i in range(1, nf):
		var ft2: Texture2D = fr[i]
		get_tree().create_timer(t * i / nf, true, false, true).timeout.connect( func(): if is_instance_valid(mi): mt.albedo_texture = ft2)

func fx_chunk(p: Vector3, vel: Vector3, tex: Texture2D, col: Color, size: float, t: float):
	if tex == null: return
	var mi: = MeshInstance3D.new()
	var q: = QuadMesh.new()
	q.size = Vector2(1, 1)
	var mt: = StandardMaterial3D.new()
	mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	mt.alpha_scissor_threshold = 0.1
	mt.albedo_texture = tex
	mt.albedo_color = col
	q.material = mt
	mi.mesh = q
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.position = p
	mi.rotation = Vector3(randf() * TAU, randf() * TAU, randf() * TAU)
	mi.scale = Vector3.ONE * size
	world.add_child(mi)
	var tw: = mi.create_tween()
	tw.set_parallel(true)
	tw.tween_property(mi, "position", p + vel * t - Vector3(0, 1.1 * t * t, 0), t)
	tw.tween_property(mi, "rotation", mi.rotation + Vector3(randf() * 3.0, randf() * 3.0, randf() * 3.0), t)
	tw.tween_property(mt, "albedo_color:a", 0.0, t * 0.85).set_delay(t * 0.15)
	tw.chain().tween_callback(mi.queue_free)

var _stone_meshes: Array = []
var _debris_mats: = {}
var _stone_centers: Array = []
func debris(p: Vector3, n0: int, col: Color, spread: float, up: float, emit: = false, szk: = 1.0):
	if no_debris: return
	var n: = maxi(2, int(n0 * fxq))
	if _stone_meshes.is_empty():
		for sn in ["stone_1", "stone_2", "stone_3"]:
			var sm: Mesh = load("res://vfx/%s.obj" % sn)
			if sm: _stone_meshes.append(sm)
		if _stone_meshes.is_empty():
			var bm: = BoxMesh.new()
			bm.size = Vector3.ONE
			_stone_meshes.append(bm)
		_stone_centers.clear()
		for sm2 in _stone_meshes:
			_stone_centers.append((sm2 as Mesh).get_aabb().get_center())
	var mk: = str(col.to_html(), emit)
	var mt: StandardMaterial3D = _debris_mats.get(mk)
	if mt == null:
		mt = StandardMaterial3D.new()
		mt.albedo_color = col
		mt.roughness = 0.9
		if emit:
			mt.emission_enabled = true
			mt.emission = col
			mt.emission_energy_multiplier = 2.5
		_debris_mats[mk] = mt
	for i in n:
		var holder: = Node3D.new()
		holder.position = p
		world.add_child(holder)
		var mi: = MeshInstance3D.new()
		var sz: = randf_range(0.12, 0.4) * szk
		mi.scale = Vector3(sz, sz * randf_range(0.6, 1.2), sz * randf_range(0.7, 1.3))
		var si: = randi() % _stone_meshes.size()
		mi.mesh = _stone_meshes[si]
		mi.position = - (_stone_centers[si] as Vector3) * mi.scale
		mi.material_override = mt
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		holder.add_child(mi)
		var v: = Vector3(randf_range( - spread, spread), randf_range(up * 0.6, up), randf_range( - spread, spread))
		var rot: = Vector3(randf_range(-6, 6), randf_range(-6, 6), randf_range(-6, 6))
		var life: = randf_range(0.45, 0.8)
		var tw: = holder.create_tween()
		var stepf: = func(t: float):
			var np: = p + Vector3(v.x * t, v.y * t - 6.0 * t * t, v.z * t)
			np.y = maxf(np.y, 0.05)
			holder.position = np
			mi.rotation = rot * t
		tw.tween_method(stepf, 0.0, life, life)
		tw.tween_callback(holder.queue_free)


var arena_fx_on: = true
var auras: = {}
var foliage: Array = []
var occl_t: = 0.0
func _occl_update(dt: float) -> void :



	occl_t -= dt
	if occl_t > 0.0: return
	occl_t = 0.08
	if foliage.is_empty() or cam == null or phase != "fight": return
	var a: Vector3 = cam.global_position
	var b: Vector3 = (fa.root.global_position + fb.root.global_position) * 0.5
	var ab: Vector3 = b - a
	var abl: float = maxf(ab.length_squared(), 0.001)
	for e in foliage:
		var mm: MultiMesh = e["mm"]
		var hid: Array = e["hid"]
		for i in mm.instance_count:
			var p: Vector3 = mm.get_instance_transform(i).origin
			var t2: float = clampf((p - a).dot(ab) / abl, 0.0, 1.0)
			var q: Vector3 = a + ab * t2
			var off: float = p.distance_to(q)
			var near: bool = a.distance_to(p) < a.distance_to(b) + 1.5
			var hide: bool = off < 7.0 and near
			if hide != bool(hid[i]):
				hid[i] = hide
				mm.set_instance_color(i, Color(1, 1, 1, 0.0) if hide else Color(1, 1, 1, 1.0))


func fx_efk(path: String, p: Vector3, sc: = 1.0, rot: = 0.0):
	return null

func aura_update(f: F):
	var on: bool = f.en >= 100.0 and phase == "fight"
	var e = auras.get(f)
	if on and (e == null or not is_instance_valid(e)):
		var mi: = MeshInstance3D.new()
		var sm: = SphereMesh.new()
		sm.radius = 0.85
		sm.height = 2.0
		sm.radial_segments = 16
		sm.rings = 8
		mi.mesh = sm
		var mm: = StandardMaterial3D.new()
		mm.albedo_color = Color(1.0, 0.78, 0.25, 0.3)
		mm.emission_enabled = true
		mm.emission = Color(1.0, 0.7, 0.2)
		mm.emission_energy_multiplier = 1.6
		mm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
		mm.alpha_scissor_threshold = 0.1
		mm.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
		mm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mm.cull_mode = BaseMaterial3D.CULL_DISABLED
		mi.material_override = mm
		mi.position = Vector3(0, 1.0, 0)
		f.root.add_child(mi)
		auras[f] = mi
	elif not on and e != null and is_instance_valid(e):
		e.queue_free()
		auras.erase(f)
	elif on and e != null and is_instance_valid(e):
		var s2: float = 1.0 + 0.06 * sin(Time.get_ticks_msec() * 0.006)
		e.scale = Vector3(s2, 1.0, s2)

func spark(p: Vector3, blocked: bool):
	fx_tex()
	if not blocked:
		var hot: = Color(1.0, 0.75, 0.35)
		fx_quad(p, _fx_flash, Color(1, 0.95, 0.8, 1), 0.16, 0.42, 0.10)
		var pr: = CPUParticles3D.new()
		pr.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		pr.emitting = true
		pr.one_shot = true
		pr.amount = 14
		pr.lifetime = 0.28
		pr.explosiveness = 1.0
		pr.direction = Vector3(0, 0.2, 0)
		pr.spread = 180.0
		pr.initial_velocity_min = 4.0
		pr.initial_velocity_max = 8.0
		pr.gravity = Vector3(0, -6, 0)
		pr.scale_amount_min = 0.5
		pr.scale_amount_max = 1.0
		var bm: = BoxMesh.new()
		bm.size = Vector3(0.012, 0.012, 0.22)
		var mt: = StandardMaterial3D.new()
		mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mt.albedo_color = Color(1, 0.8, 0.45)
		bm.material = mt
		pr.mesh = bm
		pr.particle_flag_align_y = false
		pr.particle_flag_rotate_y = false
		pr.position = p
		world.add_child(pr)
		get_tree().create_timer(0.8).timeout.connect(pr.queue_free)
	else:
		var cy: = Color(0.55, 0.8, 1.0)
		fx_quad(p, _fx_flash, Color(0.7, 0.88, 1.0, 0.9), 0.3, 1.1, 0.2)
		fx_quad(p, _fx_ring, cy, 0.3, 1.9, 0.32)
		fx_quad(p, _fx_ring, Color(0.9, 0.97, 1.0, 0.9), 0.15, 1.2, 0.2)
		var pr: = CPUParticles3D.new()
		pr.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		pr.emitting = true
		pr.one_shot = true
		pr.amount = 10
		pr.lifetime = 0.35
		pr.explosiveness = 1.0
		pr.spread = 70.0
		pr.direction = Vector3(0, 0.3, 0)
		pr.initial_velocity_min = 2.0
		pr.initial_velocity_max = 4.5
		pr.gravity = Vector3(0, -3, 0)
		var bm: = BoxMesh.new()
		bm.size = Vector3(0.015, 0.015, 0.12)
		var mt: = StandardMaterial3D.new()
		mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mt.albedo_color = cy
		bm.material = mt
		pr.mesh = bm
		pr.position = p
		world.add_child(pr)
		get_tree().create_timer(0.8).timeout.connect(pr.queue_free)


var rag_sims: = {}
var rag_floor: StaticBody3D = null
const RAG_SKIP: = ["Thumb", "Index", "Middle", "Ring", "Pinky", "Toe", "_end", "End", "Top", "Eye", "Jaw", "Finger", "Hand_", "Twist", "Roll", "Bend", "IK", "Pole", "Root", "Armature", "Tail", "Cloth", "Cape"]
func rag_ok(nm: String) -> bool:
	for k in RAG_SKIP:
		if nm.find(k) >= 0: return false
	return true
func ragdoll_start(f: F, dir: Vector2, power: float):
	var sk: Skeleton3D = f.sk
	if CH.has(f.id) and CH[f.id].has("tn"): return
	if sk == null or rag_sims.has(f): return
	if rag_floor == null or not is_instance_valid(rag_floor):
		rag_floor = StaticBody3D.new()
		var cs: = CollisionShape3D.new()
		cs.shape = WorldBoundaryShape3D.new()
		rag_floor.add_child(cs)
		rag_floor.collision_layer = 1
		world.add_child(rag_floor)
	rag_floor.global_position = Vector3(0, floor_h, 0)
	var sim: = PhysicalBoneSimulator3D.new()
	sk.add_child(sim)
	var inc: = {}
	for i in sk.get_bone_count():
		if rag_ok(sk.get_bone_name(i)): inc[i] = true
	var made: = []
	for i in inc:
		var kid: = -1
		for j in sk.get_bone_count():
			if sk.get_bone_parent(j) == i and inc.has(j):
				kid = j
				break
		var gp: Transform3D = sk.get_bone_global_pose(i)
		var ln: = 0.16
		if kid >= 0: ln = maxf(0.08, (sk.get_bone_global_pose(kid).origin - gp.origin).length())
		var pb: = PhysicalBone3D.new()
		pb.bone_name = sk.get_bone_name(i)
		pb.collision_layer = 2
		pb.collision_mask = 1
		pb.mass = 1.0
		pb.linear_damp = 0.4
		pb.angular_damp = 2.0
		pb.joint_type = PhysicalBone3D.JOINT_TYPE_CONE
		pb.body_offset = Transform3D(Basis(), Vector3(0, ln * 0.5, 0))
		var cs2: = CollisionShape3D.new()
		var cap: = CapsuleShape3D.new()
		cap.radius = clampf(ln * 0.28, 0.05, 0.14)
		cap.height = maxf(ln, cap.radius * 2.0 + 0.01)
		cs2.shape = cap
		pb.add_child(cs2)
		sim.add_child(pb)
		pb.global_transform = sk.global_transform * gp
		pb.set("joint_constraints/swing_span", 50.0)
		pb.set("joint_constraints/twist_span", 25.0)
		made.append(pb)
	sim.physical_bones_start_simulation()
	rag_sims[f] = sim
	var imp: = Vector3(dir.x, 0.18, dir.y) * power
	for pb2 in made:
		(pb2 as PhysicalBone3D).apply_central_impulse(imp)

func ragdoll_stop_all():
	for f in rag_sims.keys():
		var sim: PhysicalBoneSimulator3D = rag_sims[f]
		if is_instance_valid(sim):
			sim.physical_bones_stop_simulation()
			sim.queue_free()
	rag_sims.clear()

func end_round(winner: F, loser: F):
	cine_end()
	phase = "ko"
	phase_t = 0.0
	winner.wins += 1
	voice(winner, "win", 2)
	big_text.text = L("K.O.")
	sub_text.text = ""
	score_round(winner)
	if not (net.on and net.started and not net.host): ragdoll_start(loser, face_dir(winner, loser), 2.2)
	Engine.time_scale = 0.6
	get_tree().create_timer(0.9, true, false, true).timeout.connect( func(): Engine.time_scale = 1.0)

func time_up():
	var w: = fa if fa.hp >= fb.hp else fb
	var l: = fb if w == fa else fa
	if fa.hp == fb.hp:
		w = fb
		l = fa
	big_text.text = L("TIME")
	end_round_quiet(w, l)

func end_round_quiet(w: F, l: F):
	phase = "ko"
	phase_t = 0.0
	w.wins += 1
	score_round(w)
	l.st = "down"
	play(l, "die", 1.2, 0.1)

func set_hud_visible(v: bool):
	for side in ["a", "b"]:
		for k in hud[side]:
			if hud[side][k] is CanvasItem: hud[side][k].visible = v
	hud.timer.visible = v
	if cap_clean:
		hud.score.visible = false
		if hud.has("pause"): hud["pause"].visible = false
		big_text.text = ""
	hud.score.visible = v
	hud.ready.visible = v and false
	hud.pause.visible = v
	scr.touch.visible = v and show_touch

func pause_qref():
	for i in 3:
		pause_qbtns[i].add_theme_stylebox_override("normal", sbox(Color(0.47, 0.08, 0.08, 0.95) if quality == i else Color(0.09, 0.07, 0.08, 0.88)))

func vol_nudge(d: float):
	vol_music = clampf(vol_music + d, 0.0, 1.0)
	vol_sfx = clampf(vol_sfx + d, 0.0, 1.0)
	vol_voice = clampf(vol_voice + d, 0.0, 1.0)
	if _music: _music.volume_db = _music_base + vdb(vol_music)
	sfx("punch", -4)
	save_game()

func open_pause():
	if mode != "fight" or fight_paused or phase == "end": return
	fight_paused = true
	scr.touch.visible = false
	pause_ui.visible = true
	pause_qref()

func close_pause():
	fight_paused = false
	pause_ui.visible = false
	if mode == "fight": scr.touch.visible = show_touch

func after_round():
	var w: = fa if fa.wins > fb.wins else fb
	if fa.wins >= 2 or fb.wins >= 2:
		var pw: = fa.wins >= 2
		if pw: tally_a += 1
		else: tally_b += 1
		phase = "end"
		set_hud_visible(false)
		var e: VBoxContainer = hud.end
		e.get_parent().visible = true
		(e.get_child(0) as Label).text = L("VICTORY") if pw else L("DEFEATED")
		var gain: = 60 if pw else 15
		if fa.ai: gain = 0
		coins += gain
		save_game()
		var sc_txt: = "   |   " + score_txt()
		(e.get_child(1) as Label).text = (("+%d coins   total %d" % [gain, coins]) if lang == "en" else ("+%d عملة   المجموع %d" % [gain, coins])) + sc_txt
		(e.get_child(2) as Button).text = L("CONTINUE")
		(e.get_child(3) as Button).text = L("CANCEL") if net.on else L("BACK")
		big_text.text = ""
		sub_text.text = ""
		pose_row.visible = pw
		if pw: apply_win_pose()
		return
	round_n += 1
	begin_round()


func net_req(path: String, method: int, body: Dictionary, cb: Callable):
	if http == null:
		http = HTTPRequest.new()
		add_child(http)
		http.request_completed.connect( func(_r, code, _h, rbody):
			var d: Dictionary = {}
			var j = JSON.parse_string(rbody.get_string_from_utf8())
			if j is Dictionary: d = j
			var c: = http_cb
			http_cb = Callable()
			if c.is_valid(): c.call(code, d))
	if http.get_http_client_status() != HTTPClient.STATUS_DISCONNECTED:
		return
	http_cb = cb
	var headers: = ["Content-Type: application/json"]
	if net.token != "": headers.append("Authorization: Bearer " + net.token)
	http.request(RELAY + path, headers, method, JSON.stringify(body) if method == HTTPClient.METHOD_POST else "")

func online_entry():
	net_close_ws()
	if net.token == "":
		net_status.text = ""
		show_screen("login")
		mode = "login"
		return
	net_status.text = L("Connecting...")
	show_screen("login")
	net_req("/api/me", HTTPClient.METHOD_GET, {}, func(code, d):
		if bool(d.get("ok", false)):
			net.u = String(d.u)
			net.fid = String(d.id)
			show_lobby()
		else:
			net.token = ""
			net_status.text = ""
			show_screen("login"))

func net_auth(signup: bool):
	var un: = le_user.text.strip_edges()
	var pw: = le_pass.text
	if un.length() < 3 or pw.length() < 4:
		net_status.text = L("Username 3+ chars, password 4+ chars")
		return
	net_status.text = L("Connecting...")
	net_req("/api/register" if signup else "/api/login", HTTPClient.METHOD_POST, {"u": un, "p": pw, "av": CH.keys().find(pick_char)}, func(code, d):
		if bool(d.get("ok", false)):
			net.token = String(d.token)
			net.u = String(d.u)
			net.fid = String(d.id)
			save_game()
			show_lobby()
		else:
			net_status.text = "Error: %s (%d)" % [String(d.get("err", "network")), code])

func show_lobby():
	mode = "lobby"
	show_screen("lobby")
	lb_me.text = "%s   ·   %s" % [net.u, net.fid]
	lb_status.text = ""
	refresh_rooms()

func refresh_rooms():
	for c in lb_rooms_v.get_children(): c.queue_free()
	net_req("/api/rooms", HTTPClient.METHOD_GET, {}, func(_code, d):
		if not bool(d.get("ok", false)): return
		for r in d.get("rooms", []):
			var rn: = String(r.get("name", ""))
			var b: = mk_btn("%s   (%d/%d)" % [rn, int(r.get("players", 0)), int(r.get("max", 4))], 24, Vector2(520, 52), func():
				le_rname.text = rn)
			b.custom_minimum_size = Vector2(520, 52)
			lb_rooms_v.add_child(b))

func net_join(room: String, pw: String):
	if room.length() < 2:
		lb_status.text = "?"
		return
	net_close_ws()
	lb_status.text = L("Connecting...")
	var ws: = WebSocketPeer.new()
	var url: = "%s/ws?token=%s&room=%s&pw=%s&mode=1v1" % [RELAY_WS, net.token.uri_encode(), room.uri_encode(), pw.uri_encode()]
	if ws.connect_to_url(url) != OK:
		lb_status.text = "connect failed"
		return
	net.ws = ws
	net.room = room
	net.on = true
	net.started = false
	net.rem = false

func net_close_ws():
	if net.ws != null:
		net.ws.close()
		net.ws = null
	net.on = false
	net.started = false
	net.rem = false

var net_ping_ms: = 0
func net_poll():
	if net.ws == null: return
	net.ws.poll()
	var st: int = net.ws.get_ready_state()
	if st == WebSocketPeer.STATE_OPEN:
		if mode in ["room", "lobby"] and Time.get_ticks_msec() - net_ping_ms > 15000:
			net_ping_ms = Time.get_ticks_msec()
			net_send({"t": "ping"})
		while net.ws != null and net.ws.get_available_packet_count() > 0:
			net_msg(net.ws.get_packet().get_string_from_utf8())
	elif st == WebSocketPeer.STATE_CLOSED:
		var was_started: bool = net.started
		net_close_ws()
		if mode == "lobby" and lb_status: lb_status.text = "closed"
		elif mode == "room": show_lobby()
		elif was_started and mode == "fight":
			say(L("Opponent left"))
			show_menu()

func net_send(d: Dictionary):
	if net.ws != null and net.ws.get_ready_state() == WebSocketPeer.STATE_OPEN:
		net.ws.send_text(JSON.stringify(d))

func net_msg(txt: String):
	var m = JSON.parse_string(txt)
	if not (m is Dictionary): return
	match String(m.get("t", "")):
		"joined":
			net.host = String(m.get("host", "")) == net.fid
			var players: Array = m.get("players", [])
			rdy_me = false
			room_map = -1
			rdy_op = false
			op_name = ""
			op_ch = ""
			var yo = m.get("you", {})
			if yo is Dictionary: me_av = int(yo.get("av", 0))
			for pl in players:
				if pl is Dictionary and String(pl.get("fid", "")) != net.fid:
					op_name = String(pl.get("u", ""))
					op_av = int(pl.get("av", 0))
			net_send({"t": "ch", "ch": pick_char})
			show_room()
		"join":
			var wj = m.get("who", {})
			if wj is Dictionary:
				op_name = String(wj.get("u", "player"))
				op_av = int(wj.get("av", 0))
			rdy_op = false
			net_send({"t": "ch", "ch": pick_char})
			net_send({"t": "rdy", "r": rdy_me})
			if net.host: net_send({"t": "map", "m": room_map})
			refresh_room()
		"map":
			if not net.host:
				room_map = int(m.get("m", -1))
				refresh_room()
		"ch":
			op_ch = String(m.get("ch", ""))
			if op_name == "": op_name = String(m.get("fu", "player"))
			refresh_room()
		"rdy":
			rdy_op = bool(m.get("r", false))
			if op_name == "": op_name = String(m.get("fu", "player"))
			refresh_room()
		"go":
			if not net.host:
				net.ach = String(m.get("a", "ely"))
				net.bch = String(m.get("b", "erika"))
				net.started = true
				start_net_fight(net.ach, net.bch, int(m.get("m", -1)))
		"in":
			if net.host and fb != null and mode == "fight":
				fb.intent = {"mv": Vector2(float(m.get("x", 0.0)), float(m.get("y", 0.0))), "atk": String(m.get("atk", "")), "block": bool(m.get("b", false))}
		"snap":
			if not net.host and mode == "fight":
				nrecv += 1
				net_apply(m)
		"rem":
			if net.host:
				net.rem = true
				if mode == "fight": say(L("Opponent wants a rematch"))
		"leave":
			if net.started and mode == "fight":
				say(L("Opponent left"))
				show_menu()
			elif mode == "room":
				op_name = ""
				op_ch = ""
				rdy_op = false
				if not net.host:
					net.host = true
				refresh_room()

func demo_type(le: LineEdit, txt: String):
	le.text = ""
	for ch in txt:
		le.text += ch
		await get_tree().create_timer(0.09, true, false, true).timeout

func online_demo(args: Array):
	var dname: = "WessamDemo"
	var dpw: = "demo1234"
	var droom: = "DemoRoom"
	for a in args:
		if a.begins_with("--dname="): dname = a.substr(8)
		if a.begins_with("--droom="): droom = a.substr(8)
	net.token = ""
	pick_char = "ely"
	show_menu()
	title_dismiss()
	await get_tree().create_timer(1.0, true, false, true).timeout
	online_entry()
	await get_tree().create_timer(2.5, true, false, true).timeout
	await demo_type(le_user, dname)
	await get_tree().create_timer(0.5, true, false, true).timeout
	await demo_type(le_pass, dpw)
	await get_tree().create_timer(1.5, true, false, true).timeout
	net_auth(true)
	for i in 40:
		await get_tree().create_timer(0.25, true, false, true).timeout
		if mode == "lobby": break
	if mode != "lobby":
		net_auth(false)
		await get_tree().create_timer(3.0, true, false, true).timeout
	await get_tree().create_timer(3.0, true, false, true).timeout
	await demo_type(le_rname, droom)
	await get_tree().create_timer(1.2, true, false, true).timeout
	net_join(droom, "")
	await get_tree().create_timer(2.0, true, false, true).timeout

	var w: = 0.0
	while not rdy_op and w < 90.0:
		await get_tree().create_timer(0.25, true, false, true).timeout
		w += 0.25
	await get_tree().create_timer(2.0, true, false, true).timeout
	room_toggle_ready()
	await get_tree().create_timer(2.5, true, false, true).timeout
	room_start()
	await get_tree().create_timer(12.0, true, false, true).timeout
	get_tree().quit()

func show_room():
	mode = "room"
	show_screen("room")
	refresh_room()

func refresh_room():
	if rm_title == null: return
	rm_title.text = "%s:  %s    %d/2" % [L("ROOM"), net.room, 2 if op_name != "" else 1]
	var me_ch: = pick_char if CH.has(pick_char) else "ely"
	var rows: = [
		{"n": net.u, "ch": me_ch, "av": me_av, "r": rdy_me, "host": net.host, "you": true}, 
		{"n": op_name, "ch": op_ch, "av": op_av, "r": rdy_op, "host": ( not net.host) and op_name != "", "you": false}]
	for i in 2:
		var d: Dictionary = rows[i]
		var row: Dictionary = rm_rows[i]
		var has: bool = String(d.n) != ""
		var tag: = ""
		if has:
			tag = ("  (%s)" % L("YOU")) if bool(d.you) else ""
			if bool(d.host): tag += "  [%s]" % L("HOST")
		var ch: = String(d.ch)
		var cn: String = L(String(CH[ch].name)) if CH.has(ch) else ""
		row.name.text = ((String(d.n) + tag + "\n" + cn) if cn != "" else (String(d.n) + tag)) if has else L("WAITING FOR PLAYER")
		var avk: Array = CH.keys()
		var avid: String = String(avk[clampi(int(d.av), 0, avk.size() - 1)])
		row.port.texture = load("res://ui/port_%s.png" % avid) if has else null
		row.st.text = (L("READY") if bool(d.r) else L("NOT READY")) if has else ""
		row.st.add_theme_color_override("font_color", Color(0.4, 1.0, 0.45) if bool(d.r) else Color(1.0, 0.45, 0.4))
	rm_ready_btn.text = L("NOT READY") if rdy_me else L("READY")
	var both: bool = rdy_me and rdy_op and op_name != ""
	rm_start_btn.visible = net.host
	rm_map_btn.disabled = not net.host
	rm_map_btn.text = "%s: %s" % [L("MAP"), L("RANDOM") if room_map < 0 else L(ARENAS[room_map].name)]
	rm_start_btn.disabled = not both
	rm_info.text = "" if both or not net.host else L("Both players must be ready")

func room_map_step():
	if not net.host: return
	var k: int = ALLOWED.find(room_map)
	room_map = -1 if k == ALLOWED.size() - 1 else ALLOWED[k + 1]
	net_send({"t": "map", "m": room_map})
	refresh_room()

func net_pick_arena() -> int:
	var sv: = pick_arena
	pick_arena = room_map
	var r: = cur_arena()
	pick_arena = sv
	return r

func room_toggle_ready():
	rdy_me = not rdy_me
	net_send({"t": "rdy", "r": rdy_me})
	refresh_room()

func room_start():
	if not (net.host and rdy_me and rdy_op and op_name != ""): return
	var gc: String = op_ch if CH.has(op_ch) else "erika"
	net.ach = pick_char
	net.bch = gc
	net.started = true
	var ar: = net_pick_arena()
	net_send({"t": "go", "a": net.ach, "b": net.bch, "m": ar})
	start_net_fight(net.ach, net.bch, ar)

func room_leave():
	net_close_ws()
	rdy_me = false
	rdy_op = false
	show_lobby()

func start_net_fight(ach: String, bch: String, ar: = -1):
	save_game()
	clear_world()
	mode = "fight"
	build_arena(ar if ar >= 0 else cur_arena())
	fx_tex()
	prewarm_fx()
	spawn_pair(ach, bch, -1.6, 1.6)
	fa.ai = false
	fb.ai = false
	fb.netc = net.host
	show_screen("hud")
	set_hud_visible(true)
	scr.touch.visible = show_touch
	hud.end.get_parent().visible = false
	round_n = 1
	tally_a = 0
	tally_b = 0
	fa.wins = 0
	fb.wins = 0
	hud.a.port.texture = load("res://ui/port_%s.png" % fa.id)
	hud.b.port.texture = load("res://ui/port_%s.png" % fb.id)
	hud.a.tr = 100.0
	hud.b.tr = 100.0
	hud.a.nl.text = L(fa.nm)
	hud.b.nl.text = L(fb.nm)
	begin_round()

func rematch_pressed():
	if net.on and net.started:
		if net.host:
			net.started = true
			net.rem = false
			var ar: = net_pick_arena()
			net_send({"t": "go", "a": net.ach, "b": net.bch, "m": ar})
			start_net_fight(net.ach, net.bch, ar)
		else:
			net_send({"t": "rem"})
			say(L("WAITING..."))
	else:
		fight_with_loading()

func f_snap(f: F) -> Array:
	return [f.x, f.z, f.air, f.yaw, f.hp, f.en, f.st, f.cur, f.wins, f.lsp, f.ap.speed_scale]

var nsent: = 0
var nrecv: = 0
func net_send_snap():
	nsent += 1
	net_send({"t": "snap", "ph": phase, "rt": round_time, "rn": round_n, "bt": big_text.text, "a": f_snap(fa), "b": f_snap(fb)})

func f_apply(f: F, s):
	if not (s is Array) or s.size() < 11: return
	var nhp: = float(s[4])
	if nhp < f.hp - 0.5:
		sfx("impact", -6)
		sfx("punch", -4)
		shake = maxf(shake, 0.3)
		spark(Vector3(f.x, 1.45, f.z), false)
		if nhp < f.hp - 8.0: debris(Vector3(f.x, 0.2, f.z), 5, Color(0.4, 0.33, 0.25), 1.5, 2.0)
	f.hp = nhp
	f.x = float(s[0])
	f.z = float(s[1])
	f.air = float(s[2])
	f.yaw = float(s[3])
	f.en = float(s[5])
	f.st = String(s[6])
	f.blocking = f.st == "idle" and false
	var ncur: = String(s[7])
	f.wins = int(s[8])
	var lsp: = float(s[9])
	if ncur == "getup":
		if f.cur != "getup":
			f.cur = "getup"
			f.ap.speed_scale = 1.0
			f.ap.play("die", 0.0, -1.6, true)
	elif ncur != "" and ncur != f.cur:
		play(f, ncur, maxf(lsp, 0.1), 0.1)

func net_apply(m: Dictionary):
	if fa == null or fb == null: return
	var oph: = phase
	phase = String(m.get("ph", phase))
	if phase == "ko" and oph != "ko":
		var ls: F = fa if fa.hp <= fb.hp else fb
		var ws: F = fb if ls == fa else fa
		ragdoll_start(ls, face_dir(ws, ls), 2.2)
	elif phase != "ko" and phase != "end" and not rag_sims.is_empty():
		ragdoll_stop_all()
	round_time = float(m.get("rt", round_time))
	round_n = int(m.get("rn", round_n))
	if big_text.text != String(m.get("bt", "")): big_text.text = String(m.get("bt", ""))
	f_apply(fa, m.get("a", []))
	f_apply(fb, m.get("b", []))
	if phase == "end" and not hud.end.get_parent().visible:
		set_hud_visible(false)
		var e: VBoxContainer = hud.end
		e.get_parent().visible = true
		(e.get_child(0) as Label).text = L("VICTORY") if fb.wins >= 2 else L("DEFEATED")
		(e.get_child(1) as Label).text = ""

func net_send_in():
	var it: Dictionary = fa.intent
	net_send({"t": "in", "x": it.mv.x, "y": it.mv.y, "atk": it.atk, "b": it.block})


var fr_n: = 0
var cin_fr0: = -1
var fit_t: = 0.0
func _setup_keys():
	var km: = {"left": [KEY_A, KEY_LEFT], "right": [KEY_D, KEY_RIGHT], "up": [KEY_W, KEY_UP], "down": [KEY_S, KEY_DOWN], "punch": [KEY_J], "kick": [KEY_K], "block": [KEY_L], "special": [KEY_U], "elnext": [KEY_I], "skill1": [KEY_O], "skill2": [KEY_P], "skill3": [KEY_1], "skill4": [KEY_2]}
	for a in km.keys():
		if not InputMap.has_action(a):
			InputMap.add_action(a)
		for k in km[a]:
			var e: = InputEventKey.new()
			e.physical_keycode = k
			InputMap.action_add_event(a, e)


func _process(dt: float):
	_occl_update(dt)
	fit_t -= dt
	if fit_t <= 0.0:
		fit_t = 0.4
		fit_all()
	fr_n += 1
	menu_t += dt
	clk += dt
	net_poll()
	if shotq.size() > 0:
		var tnow: float = cin_t if mode == "cin" else menu_t
		for sq in shotq:
			if sq[2] < 0 and tnow >= sq[0]:
				sq[2] = sq[3] if sq.size() > 3 else 8
				print("SHOT armed ", sq[1], " t=", tnow)
			elif sq[2] > 0:
				sq[2] -= 1
				if sq[2] == 0:
					var err: = get_viewport().get_texture().get_image().save_png(sq[1])
					print("SHOT saved ", sq[1], " err=", err)
	if title_open and title_prompt: title_prompt.modulate.a = 1.0
	if mode == "menu":
		var a: = menu_t * 0.15
		cam.position = Vector3(sin(a) * 4.0, 1.45, -2 + cos(a) * 4.0)
		cam.look_at(Vector3(0, 1.1, -2))
		cam.look_at(Vector3(0, 1.1, -2) - cam.basis.x * (3.4 if title_open else 1.7))
		touch_prev = touch_held.duplicate()
		return
	if mode == "cin":
		if audlog and cin_fr0 < 0:
			cin_fr0 = fr_n
			print("AUD cinframe0=%d" % fr_n)
		cin_update(dt)
		queue_post()
		return
	if shotcam_on:
		cam.position = Vector3(0.0, 1.15, 3.6)
		cam.look_at(Vector3(0.0, 0.95, 0.0))
		cam.fov = 38.0
		return
	if mode == "story":
		story_cam(dt)
		return
	if mode == "select":
		showcase_update()
		return
	if mode != "fight" or fa == null:
		return
	if fight_paused:
		touch_prev = touch_held.duplicate()
		return
	if freeze > 0.0:
		freeze -= dt
		if freeze <= 0.0:
			for f in [fa, fb]:
				f.ap.speed_scale = (f.rs if (f.st == "hit" or f.st == "down") else 1.0) if f.st != "attack" else mv_of(f, f.move).sp
	shake = maxf(0.0, shake - dt * 0.9)
	if not cine_on and Engine.time_scale < 0.9 and phase == "fight":
		_ts_t += dt
		if _ts_t > 2.0: Engine.time_scale = 1.0
	else:
		_ts_t = 0.0
	if freeze > 0.4: freeze = 0.0
	if cine_on and (cine_f == null or cine_f.st != "attack"):
		cine_end()
	phase_t += dt
	if arena_fx_on:
		pass
		pass
	match phase:
		"intro":
			if phase_t > 1.2 and big_text.text != L("FIGHT!"):
				big_text.text = L("FIGHT!")
				voice(fa, "start", 2)
				voice(fb, "start", 2)
			if phase_t > 2.0:
				big_text.text = ""
				phase = "fight"
		"fight":
			round_time -= dt
			if round_time <= 0.0:
				round_time = 0.0
				time_up()
		"ko":
			if phase_t > 0.6:
				var w: = fa if fa.hp > 0.0 and (fb.hp <= 0.0 or fa.hp >= fb.hp) else fb
				if w.st != "win":
					w.st = "win"
					vic_f = w
					vic_t = 0.0
					play(w, "n_upper", 1.05, 0.15)
				if w.st == "win" and not w.posed and phase_t > 1.3:
					w.posed = true
					w.ap.speed_scale = 0.0
					spark(Vector3(w.x, 1.5, w.z), false)
					quake(0.25, 0.5)
					sfx("heavy", -2.0)
			if phase_t > 4.6:
				after_round()
		"end":
			if just("special") or just("punch"):
				pass
	if net.on and net.started and not net.host:

		if phase == "fight" and fa != null:
			if "--netsend" in OS.get_cmdline_user_args():
				var ct: = fmod(menu_t, 4.0)
				if ct < 1.5: fa.intent = {"mv": Vector2(1, 0), "atk": "", "block": false}
				elif ct < 2.0: fa.intent = {"mv": Vector2.ZERO, "atk": "punch", "block": false}
				else: fa.intent = {"mv": Vector2(-0.4, 0), "atk": "", "block": false}
			else:
				player_intent(fa)

			if fa.intent.atk != "" or fr_n % 2 == 0: net_send_in()
		for f in [fa, fb]:
			if f == null: continue
			f.root.position = f.root.position.lerp(Vector3(f.x, f.air + floor_h, f.z), minf(1.0, dt * (22.0 if f == fa else 14.0)))
			f.root.rotation.y = lerp_angle(f.root.rotation.y, f.yaw, minf(1.0, dt * 14.0))
		update_hud()
		update_camera(dt)
		queue_post()
		touch_prev = touch_held.duplicate()
		return
	if freeze <= 0.0:
		for f in [fa, fb]:
			if f == null: continue
			var o: = fb if f == fa else fa
			if phase == "fight":
				if f.ai: ai_intent(f, o, dt)
				elif f.netc: pass
				else: player_intent(f)
			else:
				f.intent = {"mv": Vector2.ZERO, "atk": "", "block": false}
			update_fighter(f, o, dt)
			if f.netc: f.intent.atk = ""
	if net.on and net.started and net.host and fr_n % 2 == 0:
		net_send_snap()
	touch_prev = touch_held.duplicate()

	for pass_i in 4:
		var gap: = float(CH[fa.id].get("r", 0.7)) + float(CH[fb.id].get("r", 0.7))
		gap = maxf(gap, 1.4)
		if (fa.st == "attack" and fa.move != "special") or (fb.st == "attack" and fb.move != "special"):
			gap = maxf(gap * 0.84, 1.18)
		if fa.st == "down" or fb.st == "down" or fa.air > 0.2 or fb.air > 0.2 or fa.cur == "getup" or fb.cur == "getup":
			gap = maxf(gap, 1.9)
		var dd: = dist2(fa, fb)
		if dd < gap:
			var nrm: = face_dir(fa, fb)
			if dd < 0.01: nrm = Vector2(1, 0)
			var push: = (gap - dd) * 0.6
			if fa.st == "down" and fb.st != "down":

				fb.x += nrm.x * push * 2.0
				fb.z += nrm.y * push * 2.0
			elif fb.st == "down" and fa.st != "down":
				fa.x -= nrm.x * push * 2.0
				fa.z -= nrm.y * push * 2.0
			else:
				fa.x -= nrm.x * push
				fa.z -= nrm.y * push
				fb.x += nrm.x * push
				fb.z += nrm.y * push
		for f in [fa, fb]:
			var c3: = Vector2(f.x, f.z + 2.0)
			if c3.length() > arena_r:
				c3 = c3.normalized() * arena_r
				f.x = c3.x
				f.z = c3.y - 2.0
	if "--dlog" in OS.get_cmdline_user_args(): print("DD %.3f %.3f %s %s" % [dist2(fa, fb), (float(CH[fa.id].h) + float(CH[fb.id].h)) * 0.3, fa.st, fb.st])
	for f in [fa, fb]:
		var c2: = Vector2(f.x, f.z + 2.0)
		if c2.length() > arena_r:
			c2 = c2.normalized() * arena_r
			f.x = c2.x
			f.z = c2.y - 2.0
		fence_check(f)
		f.root.position = Vector3(f.x, f.air + floor_h, f.z)
		var o2: = fb if f == fa else fa
		f.face = 1 if o2.x >= f.x else -1
		f.root.rotation.y = lerp_angle(f.root.rotation.y, f.yaw, minf(1.0, dt * 14.0))
	update_hud()
	update_camera(dt)
	queue_post()

func queue_post():
	if pp_queued: return
	pp_queued = true
	call_deferred("post_pose")

func post_pose():
	pp_queued = false
	if world == null or not is_instance_valid(fa) or not is_instance_valid(fb): return
	for f in [fa, fb]:
		if not is_instance_valid(f.root) or f.sk == null: continue

		if f.air <= 0.02 and f.feet.size() > 0:
			var miny: = 999.0
			f.sk.force_update_all_bone_transforms()
			for bi in f.feet:
				var gy: float = f.sk.to_global((f.sk.get_bone_global_pose(bi) as Transform3D).origin).y
				if gy < miny: miny = gy
			var want: = maxf(0.0, floor_h + 0.015 - miny)
			var cur: float = float(f.root.get_meta("lift_s", 0.0))

			cur = want if want > cur else maxf(want, cur - 0.9 * get_process_delta_time())
			f.root.set_meta("lift_s", cur)
			f.root.position.y += cur
			if "--footlog" in OS.get_cmdline_user_args() and want > 0.02:
				print("CLAMP ", f.id, " lift=", want)

		if f.talk_until > clk and f.head_b >= 0:
			var ph: float = clk + f.talk_seed
			var amp: = 1.35 if f.id == "maw" else 1.0
			var pitch: = (sin(ph * 12.7) * 0.05 + sin(ph * 5.3) * 0.035) * amp
			var yaw: = sin(ph * 3.9) * 0.04 * amp
			var qh: Quaternion = f.sk.get_bone_pose_rotation(f.head_b)
			f.sk.set_bone_pose_rotation(f.head_b, qh * Quaternion(Vector3(1, 0, 0), pitch) * Quaternion(Vector3(0, 1, 0), yaw))

var cam_lock: = false
var body_override: String = ""
var hero_yaw_offset: float = 0.0
var no_cape_flag: bool = false
var film_mode: bool = false
var film_t: float = 0.0
var guard_nodes: Array = []
var guard_base: Array = []
var cap_node: Label = null
var cut_logged: bool = false
var castle_flag: bool = false
var guard_head_y: float = -1.0
var push_logged: bool = false
var still_path: String = ""
var still_done: bool = false
var story_mode: = false
var story_t: = 0.0
var story_ground: = 0.0
var story_span: = 0.0
var no_debris: = true
var cam_port: = false
func film_camera() -> void :
	if fa == null: return

	if fa.root != null:
		fa.root.position = Vector3(fa.x, terrain_h(fa.x, fa.z), fa.z)
		var slf: float = 1.4 * 0.075 * cos(fa.x * 0.075)
		fa.root.rotation.y = atan2(-1.0, - slf) + hero_yaw_offset
	var g2: float = terrain_h(fa.x, fa.z)
	var hero_pos: = Vector3(fa.x, g2 + 1.15, fa.z)
	var guard_pos: = hero_pos + Vector3(-1.8, 0.0, 0.0)
	if guard_nodes.size() > 0:
		var gn: Node3D = guard_nodes[0]
		if guard_head_y < 0.0:

			guard_head_y = gn.global_position.y + 1.55
			print("GUARDHEADY ", guard_head_y, " guard_y=", gn.global_position.y, " scale=", gn.scale)
		guard_pos = Vector3(gn.global_position.x, guard_head_y, gn.global_position.z)
	var guard_chest: Vector3 = Vector3(guard_pos.x, guard_pos.y - 0.55, guard_pos.z)
	var mid: Vector3 = (hero_pos + guard_chest) * 0.5

	var uw: float = clampf((film_t - 8.0) / 4.2, 0.0, 1.0)
	var ew: float = uw * uw * (3.0 - 2.0 * uw)
	var wide_off: = Vector3(3.1 - 1.3 * ew, -0.1 + 0.2 * ew, 3.9 - 0.6 * ew)
	var far_pos: Vector3 = mid + wide_off
	var fwd_w: Vector3 = (mid - far_pos).normalized()
	var right_w: Vector3 = fwd_w.cross(Vector3.UP).normalized()
	var wide_aim: Vector3 = mid + right_w * 0.8
	if film_t < 12.2:
		cam.position = far_pos
		cam.look_at(wide_aim)
		cam.fov = 36.0
		return
	var pr: float = clampf((film_t - 12.2) / 1.8, 0.0, 1.0)
	var pe: float = pr * pr * pr * (pr * (pr * 6.0 - 15.0) + 10.0)
	var head: Vector3 = guard_pos

	var face_dir: Vector3 = Vector3(1.15, 0.02, -0.55).normalized()
	var near_pos: Vector3 = head + face_dir * 1.75
	var target_pos: Vector3 = far_pos.lerp(near_pos, pe)
	if target_pos.distance_to(head) < 1.2:
		target_pos = head + (target_pos - head).normalized() * 1.2
	cam.position = target_pos
	var fwd_p: Vector3 = (head - target_pos).normalized()
	var right_p: Vector3 = fwd_p.cross(Vector3.UP).normalized()
	cam.look_at(head + right_p * 0.34)
	cam.fov = lerpf(36.0, 30.0, pe)
	if not push_logged and pe > 0.99:
		push_logged = true
		var fwd: Vector3 = - cam.global_transform.basis.z
		print("PUSH cam=", cam.global_position, " fwd=", fwd, " head=", head, " tohead=", (head - cam.global_position).normalized(), " dist=", cam.global_position.distance_to(head), " cam_local=", cam.position, " parent=", cam.get_parent().name if cam.get_parent() != null else "none")

func update_camera(dt: float):
	if cam_port: return
	if story_mode:
		story_t += dt / maxf(Engine.time_scale, 0.1)
		if film_mode:
			film_t = story_t
			if story_t >= 8.0:
				film_camera()
				return
		if story_span > 1.0 and story_span < 200.0:
			var g2: float = story_ground
			if gen_flag:
				var gf: float = clampf((story_t - 1.2) / 5.0, 0.0, 1.0)
				var gd: float = 6.9 - 0.6 * gf
				cam.position = Vector3(fa.x + gd, g2 + 1.92, fa.z + 1.55)
				if gate_pos != Vector3.ZERO:
					var aim: Vector3 = Vector3(fa.x, g2 + 0.95, fa.z).lerp(Vector3(gate_pos.x, g2 + 1.7, gate_pos.z), 0.3)
					cam.look_at(aim)
				else:
					cam.look_at(Vector3(fa.x - 6.0, g2 + 1.05, fa.z - 0.2))
				cam.fov = 40.0
				return
			var e3: float = clampf((story_t - 2.2) / 4.8, 0.0, 1.0)
			var ee: float = e3 * e3 * (3.0 - 2.0 * e3)
			var d3x: float = 7.2 - 3.2 * ee
			if camz_flag:
				cam.position = Vector3(fa.x + 0.8, g2 + 1.3, fa.z + d3x)
				cam.look_at(Vector3(fa.x - 0.6, g2 + 1.15, fa.z - 6.0))
				cam.fov = 46.0 + 3.0 * ee
				return
			cam.position = Vector3(fa.x - d3x, g2 + 1.18 - 0.06 * ee, fa.z + 0.7 - 0.2 * ee)
			cam.look_at(Vector3(fa.x + 6.0, g2 + 1.3 + 0.05 * ee, fa.z - 0.35))
			cam.fov = 46.0 + 3.0 * ee
			return
		var sd: = face_dir(fa, fb)
		var s3: = Vector3(sd.x, 0, sd.y)
		var sside: = s3.cross(Vector3.UP).normalized()
		var sdist: = 2.95 - 0.35 * clampf(story_t / 9.0, 0.0, 1.0)
		var sp: = Vector3(fa.x, 0, fa.z) + s3 * sdist + sside * 0.55 + Vector3(0, 0.64, 0)
		cam.position = sp
		var stg: = Vector3(fa.x, 1.18, fa.z) + sside * 0.3
		cam.look_at(stg)
		cam.fov = 32.0
		return
	if "--cam=arena" in OS.get_cmdline_user_args():
		cam.position = Vector3(0.0, 3.4, 7.6)
		cam.look_at(Vector3(0.0, 0.9, -2.0))
		cam.fov = 58.0
		return
	if "--cam=side" in OS.get_cmdline_user_args():
		var mid2: = Vector3((fa.x + fb.x) * 0.5, 0.0, (fa.z + fb.z) * 0.5)
		var off2: = Vector3(0.0, 1.45, 4.3)
		cam.position = mid2 + off2
		cam.look_at(mid2 + Vector3(0.0, 1.05, 0.0))
		cam.fov = 38.0
		return
	if cam_lock:
		cam.position = Vector3(fb.x - 0.5, 1.3, fb.z + 5.5)
		cam.look_at(Vector3(fb.x, 0.8, fb.z))
		cam.fov = 40
		return
	var guest: bool = net.on and net.started and not net.host
	var cfa: F = fb if guest else fa
	var cfb: F = fa if guest else fb
	var rdt: = dt / maxf(Engine.time_scale, 0.1)
	var dv: = face_dir(cfa, cfb)
	cam_dir = cam_dir.lerp(dv, 1.0 - exp( - rdt * 3.0)).normalized()
	var fwd: = Vector3(cam_dir.x, 0, cam_dir.y)
	var rgt: = fwd.cross(Vector3.UP)
	var pp: = Vector3(cfa.x, 0, cfa.z)
	var opp: = Vector3(cfb.x, 0, cfb.z)
	var hmx: = maxf(float(CH[cfa.id].h), float(CH[cfb.id].h))
	var sz: = clampf(hmx / 1.85, 1.0, 1.9)
	if hmx > 1.95: sz *= 1.2
	var back: = clampf(3.5 + dist2(cfa, cfb) * 0.14, 3.5, 4.7) * sz + cam_back_add
	var kdl: = 1.0 if (cfa.st == "down" or cfb.st == "down") else 0.0
	kd_lift = lerpf(kd_lift, kdl, 0.06)
	var cp: = pp - fwd * back * (1.0 + 0.2 * kd_lift) + rgt * (0.78 + (sz - 1.0) * 4.0 + 0.55 * kd_lift) + Vector3(0, 2.05 + (sz - 1.0) * 2.4 + 0.85 * kd_lift, 0)


	var lim: float = arena_r + 0.9
	if Vector2(cp.x, cp.z + 2.0).length() > lim:
		var hoff: = Vector2(cp.x - pp.x, cp.z - pp.z)
		var lo2: float = 0.0
		var hi2: float = 1.0
		for _i in 14:
			var md: float = (lo2 + hi2) * 0.5
			if Vector2(pp.x + hoff.x * md, pp.z + hoff.y * md + 2.0).length() <= lim: lo2 = md
			else: hi2 = md
		cp.x = pp.x + hoff.x * lo2
		cp.z = pp.z + hoff.y * lo2
		cp.y += (1.0 - lo2) * 1.1

	var flat2: = Vector2(cp.x - pp.x, cp.z - pp.z)
	if flat2.length() < 2.4:
		var d2: Vector2 = flat2.normalized() if flat2.length() > 0.001 else Vector2(0.0, 1.0)
		cp.x = pp.x + d2.x * 2.4
		cp.z = pp.z + d2.y * 2.4
		flat2 = Vector2(cp.x - pp.x, cp.z - pp.z)
	var maxup: float = flat2.length() * 1.15 + 0.4
	if cp.y - pp.y > maxup: cp.y = pp.y + maxup
	var want: = cp
	var rate: = 9.0
	var want_fov: = 46.0 + (sz - 1.0) * 6.0
	var tgt: = pp.lerp(opp, 0.5) + Vector3(0, 1.42 + (sz - 1.0) * 0.45, 0)
	if cine_on and cine_f != null:
		var mid: = (pp + opp) / 2.0
		var sd: = (rgt if cine_f.id == "ely" else - rgt)
		want = mid + sd * 5.5 * sz - fwd * 1.0 + Vector3(0, 2.4, 0)
		rate = 4.0
		want_fov = 50.0
		tgt = mid + Vector3(0, 1.2, 0)
	elif vic_f != null:
		vic_t += rdt
		var lo: = cfb if vic_f == cfa else cfa
		var away: = face_dir(vic_f, lo)
		var hh: float = maxf(float(CH[vic_f.id].h), 1.75)
		var ang: = 1.0 * (1.0 if vic_f.id == "ely" else -1.0) + sin(vic_t * 0.35) * 0.12
		var dir2: = away.rotated(ang)
		var d3: = Vector3(dir2.x, 0, dir2.y)
		want = Vector3(vic_f.x, 0, vic_f.z) + d3 * (hh * 1.85 + 0.9) + Vector3(0, hh * 0.62, 0)
		rate = 4.0
		want_fov = 42.0
		var sidev: = d3.cross(Vector3.UP).normalized()
		tgt = Vector3(vic_f.x, hh * 0.5, vic_f.z) - sidev * (hh * 0.5)
	if cam_base.distance_to(want) > 12.0:
		cam_base = want
		cam_vel = Vector3.ZERO

	var om: = rate * 0.8
	var xx: = om * rdt
	var ex: = 1.0 / (1.0 + xx + 0.48 * xx * xx + 0.235 * xx * xx * xx)
	var ch: = cam_base - want
	var tmp: = (cam_vel + ch * om) * rdt
	cam_vel = (cam_vel - tmp * om) * ex
	cam_base = want + (ch + tmp) * ex
	cam_tgt = cam_tgt.lerp(tgt, 1.0 - exp( - rdt * 10.0))
	cam.fov = lerpf(cam.fov, want_fov, 1.0 - exp( - rdt * 4.0)) - fov_kick
	if fov_kick > 0.001: fov_kick = maxf(0.0, fov_kick - rdt * 13.0)
	if kick.length() > 0.001: kick = kick.move_toward(Vector3.ZERO, rdt * 2.1)
	cam.position = cam_base + Vector3(randf_range( - shake, shake), randf_range( - shake, shake), 0) * 0.12 + kick * 0.9


	var fwv: = cam_tgt - cam.position
	if fwv.length() < 0.05: fwv = Vector3(0.0, 0.0, -1.0)
	fwv = fwv.normalized()
	var rtv: = fwv.cross(Vector3.UP)
	if rtv.length() < 0.02: rtv = Vector3(1.0, 0.0, 0.0)
	rtv = rtv.normalized()
	var upv: = rtv.cross(fwv).normalized()
	cam.basis = Basis(rtv, upv, - fwv)
	if "--camlog" in OS.get_cmdline_user_args(): print("CAM %.3f %.3f %.3f %s" % [cam.position.x, cam.position.y, cam.position.z, str(cine_on)])

var cam_vel: = Vector3.ZERO
var cam_base: = Vector3(0, 3, 6)
var cam_tgt: = Vector3(0, 1.2, 0)

func watchdog(f: F, dt: float):

	if f.st != f.wd_st:
		f.wd_st = f.st
		f.wd_t = 0.0
		return
	f.wd_t += dt
	var lim: = 99.0
	match f.st:
		"attack": lim = 3.0
		"hit": lim = 1.6
		"run": lim = 99.0
		"down": lim = 7.0 if f.hp > 0.0 else 99.0
	if f.wd_t > lim and phase == "fight":
		print("WATCHDOG released ", f.id, " from ", f.st)
		f.st = "idle"
		f.air = 0.0
		f.air_clip = false
		f.kbv = Vector2.ZERO
		f.stun = 0.0
		f.root.rotation.x = 0.0
		f.root.rotation.z = 0.0
		f.ap.speed_scale = 1.0
		f.wd_t = 0.0
		f.wd_st = "idle"
		play(f, "idle", 1.0, 0.1)

func update_fighter(f: F, o: F, dt: float):
	watchdog(f, dt)
	var it: Dictionary = f.intent

	if f.kbv.length() > 0.05:
		f.x += f.kbv.x * dt
		f.z += f.kbv.y * dt
		f.kbv = f.kbv.lerp(Vector2.ZERO, minf(1.0, dt * 6.0))
	if f.air <= 0.001 and f.st != "attack":
		f.root.rotation.x = lerp_angle(f.root.rotation.x, 0.0, minf(1.0, dt * 14.0))
		f.root.rotation.z = 0.0
	if f.air < 0.0: f.air = 0.0
	var toward: = f.face
	match f.st:
		"idle", "run":
			f.blocking = it.block
			if f.blocking:
				f.root.rotation.x = lerp_angle(f.root.rotation.x, -0.18 * f.face * 0.0, 0.2)
			if it.atk != "" and phase == "fight":
				if o.st == "down" and o.hp > 0.0 and o.cur != "getup" and it.atk != "special" and dist2(f, o) < 2.3:
					start_attack(f, "stomp")
					return
				if it.atk != "special" or f.en >= 100.0:
					start_attack(f, it.atk)
					return
			var mvv: Vector2 = it.mv
			if mvv.length() > 0.1 and not f.blocking:
				var fdv: = face_dir(f, o)
				var along: = mvv.normalized().dot(fdv)
				var spd: = 2.9 * f.spd * mvv.length() * (0.72 if along < -0.3 else 1.0)
				f.x += mvv.x * spd * dt
				f.z += mvv.y * spd * dt

				f.yaw = face_yaw(f, o)
				if f.st != "run" or f.cur != "run":
					f.st = "run"
					play(f, "run", 0.85, 0.15)
				f.ap.speed_scale = (-0.7 if along < -0.3 else 0.85)
			else:
				f.yaw = face_yaw(f, o)
				if f.st == "run" or f.cur != "idle":
					f.st = "idle"
					play(f, "idle", 1.0, 0.2)
		"attack":
			f.yaw = face_yaw(f, o)
			var m: Dictionary = mv_of(f, f.move)
			var pos: = f.ap.current_animation_position
			var ranged: bool = f.move.begins_with("el_") or f.move == "stomp"
			var sg: Array = [maxf(0.0, dist2(f, o) - float(CH[o.id].get("r", 0.7))), Vector3((f.x + o.x) * 0.5, 1.4, (f.z + o.z) * 0.5)]
			if not ranged: sg = strike_gap(f, o)
			var gap: float = sg[0]
			var cpt: Vector3 = sg[1]
			var touch: float = float(CH[o.id].get("r", 0.7)) + 0.15
			var wind: float = maxf(0.06, m.contact * 0.35)
			if ranged and not f.hit_done and pos >= m.contact:
				resolve_hit(f, o, cpt)
			elif not ranged and not f.hit_done:
				if pos < m.contact * 0.8 and gap > touch and dist2(f, o) <= m.reach * f.reach + 1.2:
					var fd: = face_dir(f, o)
					var step: = clampf((gap - touch) * 6.0, 0.0, 3.2)
					f.x += fd.x * step * dt
					f.z += fd.y * step * dt
				if pos >= wind and gap <= touch and (o.st != "down" or f.move == "stomp"):
					resolve_hit(f, o, cpt)
				elif pos >= m.end - 0.02:
					f.hit_done = true
			if "--hitlog" in OS.get_cmdline_user_args():
				print("HL %d %s %s %.3f %.3f %.3f %.2f %d" % [fr_n, f.id, f.move, pos, gap, dist2(f, o), float(o.hp), 1 if f.hit_done else 0])
			if f.hit_done and f.move != "special" and f.move != "stomp" and it.atk != "" and it.atk != "special" and pos >= m.contact + maxf(0.16, (m.end - m.contact) * 0.45) and phase == "fight":
				start_attack(f, it.atk)
				return
			if pos >= m.end:
				f.st = "idle"
				play(f, "idle", 1.0, 0.18)
		"hit":
			f.stun -= dt
			f.yaw = face_yaw(f, o)
			if f.stun <= 0.0:
				f.st = "idle"
				play(f, "idle", 1.0, 0.2)
		"down":
			f.down_t += dt
			f.yaw = face_yaw(f, o)
			if f.hp > 0.0 and f.down_t > (1.95 if f.air_clip else MOVES.special.stun - 0.45) and (f.cur == "die" or f.air_clip):
				f.air_clip = false

				f.cur = "getup"
				f.ap.speed_scale = 1.0
				f.ap.play("die", 0.0, -1.6, true)
			if f.hp > 0.0 and f.cur == "getup" and f.ap.current_animation_position <= 0.05:
				f.st = "idle"
				play(f, "idle", 1.0, 0.25)

func update_hud():
	for i in 2:
		var f: = fa if i == 0 else fb
		var h: Dictionary = hud["a" if i == 0 else "b"]
		var bw: float = h.bw
		var frac: = f.hp / 100.0
		h.tr = maxf(frac * 100.0, h.tr - 0.35) if h.tr > frac * 100.0 else frac * 100.0
		var tfrac: float = h.tr / 100.0
		var barw: float = bw
		var bx: float = h.x0
		for pair in [[h.fill, frac], [h.trail, tfrac]]:
			var r: ColorRect = pair[0]
			var fr: float = pair[1]
			r.size = Vector2(barw * fr, 20)
			r.position = Vector2(bx if i == 0 else bx + barw * (1.0 - fr), 9)
		h.sheen.size = Vector2(barw * frac, 8)
		h.sheen.position = Vector2(h.fill.position.x, 10)
		h.fill.color = Color(0.72, 0.12, 0.12) if frac > 0.3 else Color(0.9, 0.22, 0.12)
		var ef: float = f.en / 100.0
		h.ef.size = Vector2(h.ebg.size.x * ef, 9)
		h.ef.position = Vector2(h.ebg.position.x if i == 0 else h.ebg.position.x + h.ebg.size.x * (1.0 - ef), 36)
		var pulse: = 0.65 + 0.35 * sin(Time.get_ticks_msec() * 0.012)
		h.ef.color = Color(1.0, 0.85, 0.3) * pulse if f.en >= 100.0 else Color(0.85, 0.55, 0.15)
		h.ef.color.a = 1.0
		h.pframe.color = Color(1.0, 0.85, 0.3) if f.en >= 100.0 else Color(0.78, 0.6, 0.25)
		if f.hp < 30.0 and f.hp > 0.0: h.pframe.color = Color(0.95, 0.15, 0.1) * (0.7 + 0.3 * sin(Time.get_ticks_msec() * 0.014))
		h.pips.text = "●".repeat(f.wins)
	hud.timer.text = "%d" % ceili(round_time)
	hud.score.text = "ROUND %d" % (fa.wins + fb.wins + 1)
	hud.ready.visible = fa.en >= 100.0 and not fa.ai and phase != "end"


func grab(path: String, crop: = Rect2i()):
	for i in 6:
		await get_tree().process_frame
	var img: = get_viewport().get_texture().get_image()
	if crop.size.x > 0:
		img = img.get_region(crop)
	img.save_png(path)

func make_boyshot():
	mode = "shots"
	show_screen("")
	world = Node3D.new()
	add_child(world)
	get_viewport().transparent_bg = true
	env.background_mode = Environment.BG_CLEAR_COLOR
	env.ambient_light_color = Color(0.5, 0.42, 0.45)
	env.ambient_light_energy = 0.85
	var key: = DirectionalLight3D.new()
	key.rotation_degrees = Vector3(-48, -28, 0)
	key.light_color = Color(1.0, 0.85, 0.7)
	key.light_energy = 1.3
	add_child(key)
	var rim: = DirectionalLight3D.new()
	rim.rotation_degrees = Vector3(-30, 150, 0)
	rim.light_color = Color(1.0, 0.35, 0.2)
	rim.light_energy = 0.9
	add_child(rim)
	fa = make_fighter("ely", Vector3(0, 0, -2), 0.25)
	play(fa, "idle", 0.0, 0.0, 1.2)
	fa.ap.speed_scale = 0.0
	cam.fov = 33
	cam.position = Vector3(0.25, 1.25, 2.35)
	cam.look_at(Vector3(0, 0.92, -2))
	await grab("/home/sandbox/sc/ui/load_boy.png", Rect2i(430, 4, 420, 712))
	cam.fov = 48

func make_shots():
	mode = "shots"
	show_screen("")
	for i in ARENAS.size():
		clear_world()
		build_arena(i)
		spawn_pair("ely", "erika", -1.3, 1.3)
		for f in [fa, fb]:
			play(f, "idle", 1.0, 0.0, 0.5)
		cam.position = Vector3(sin(-0.32) * 5.0, 1.55, -2 + cos(-0.32) * 5.0)
		cam.look_at(Vector3(0, 1.15, -2))
		await grab("/home/sandbox/sc/ui/arena_%d.png" % i)
	for id in CH:
		clear_world()
		build_arena(0)
		fa = make_fighter(id, Vector3(0, 0, -2), 0.25)
		play(fa, "idle", 0.0, 0.0, 1.2)
		fa.ap.speed_scale = 0.0
		cam.fov = 30
		cam.position = Vector3(0.0, 1.55, 1.1)
		cam.look_at(Vector3(0, 1.38, -2))
		await grab("/home/sandbox/sc/ui/port_%s.png" % id, Rect2i(340, 20, 600, 640))
	cam.fov = 48

func make_3p():
	mode = "shots"
	show_screen("")
	for k in [[0, 2.2, 1.6], [1, 1.5, 1.2]]:
		clear_world()
		build_arena(k[0])
		spawn_pair("ely", "erika", -1.0, 1.0)
		fa.root.position = Vector3( - k[1] / 2.0, 0, -2)
		fb.root.position = Vector3(k[1] / 2.0, 0, -2)
		play(fa, "idle", 1.0, 0.0, 0.3)
		play(fb, "idle", 1.0, 0.0, 1.0)
		fa.root.rotation.y = PI / 2
		fb.root.rotation.y = - PI / 2
		var pa: = fa.root.position
		var pb: = fb.root.position
		var dir: = (pb - pa).normalized()
		var right: = dir.cross(Vector3.UP)
		cam.fov = 62
		cam.position = pa - dir * 2.5 + Vector3(0, 1.85, 0) + right * (-0.55)
		cam.look_at(pb + Vector3(0, 1.25, 0) + right * (-0.3))
		await grab("/home/sandbox/sc/ui/p3_%d.png" % k[0])
	cam.fov = 48


var cin_t: = 0.0
var audlog: = false
var cin_fired: = {}
var cin_black: ColorRect
var cin_skip: Button
var cin_ov: Control
var cin_vp: AudioStreamPlayer
var cin_projs: Array = []
var cin_bow: BoneAttachment3D = null
var cin_bow_back: BoneAttachment3D = null
var cin_sword: MeshInstance3D = null
var cin_shake: = 0.0
var cin_pos: = Vector3.ZERO
var cin_look: = Vector3.ZERO
var cin_fov: = 48.0
var cin_rim: OmniLight3D = null
var cin_key: OmniLight3D = null
var cin_skipping: = false
var cin_tt: = {}
var cin_tx_e: = -2.4
var cin_tx_m: = 2.4
var cin_sp_e: = 3.5
var cin_sp_m: = 3.0

func cin_theme() -> Theme:
	var th: = Theme.new()
	var _ff: = load("res://ui/cinzel.ttf")
	var _ar: = load("res://ui/cairo.ttf")
	if _ff is Font and _ar is Font:
		_ff.fallbacks = [_ar]
	th.default_font = _ff
	return th

func intro_flow():
	var args: = OS.get_cmdline_user_args()
	if "--audlog" in args:
		audlog = true
	if "--nointro" in args:
		return
	if (( not FileAccess.file_exists("user://langset")) or "--langpick" in args) and not ("--nolang" in args):
		await cin_lang_pick()
	if FileAccess.file_exists("user://cinskip") and not ("--cin" in args):
		return
	cin_start()

func cin_lang_pick():
	var vs: = get_viewport().get_visible_rect().size
	var k: = vs.y / 720.0
	cin_ov = Control.new()
	cin_ov.set_anchors_preset(Control.PRESET_FULL_RECT)
	cin_ov.theme = cin_theme()
	ui.add_child(cin_ov)
	if title_ov: title_ov.visible = false
	if menu_lc: menu_lc.visible = false
	var bg: = ColorRect.new()
	bg.color = Color(0.02, 0.02, 0.03, 0.62)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	cin_ov.add_child(bg)
	var done: = [false]
	var cx: float = vs.x * 0.5
	var bw: float = 620.0 * k
	var bh: float = 96.0 * k
	var y0: float = vs.y * 0.5 - bh * 1.05
	var t: = Label.new()
	t.text = "SELECT LANGUAGE   ·   اختر اللغة"
	t.add_theme_font_size_override("font_size", int(40 * k))
	t.add_theme_color_override("font_color", Color(0.85, 0.7, 0.4))
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	t.position = Vector2(cx - bw * 0.5, y0 - 92.0 * k)
	t.size = Vector2(bw, 60.0 * k)
	cin_ov.add_child(t)
	for idx in 2:
		var pair: Array = [["ENGLISH", "en"], ["العربية", "ar"]][idx]
		var row_y: float = y0 + idx * (bh + 26.0 * k)
		var panel: = ColorRect.new()
		panel.color = Color(0.145, 0.145, 0.175, 0.95)
		panel.position = Vector2(cx - bw * 0.5, row_y)
		panel.size = Vector2(bw, bh)
		panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
		cin_ov.add_child(panel)
		var lab: = Label.new()
		lab.text = pair[0]
		lab.add_theme_font_size_override("font_size", int(44 * k))
		lab.add_theme_color_override("font_color", Color(0.96, 0.93, 0.86))
		lab.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		lab.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		lab.position = panel.position
		lab.size = panel.size
		lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
		cin_ov.add_child(lab)
		var b: = Button.new()
		b.flat = true
		b.position = panel.position
		b.size = panel.size
		var code: String = pair[1]
		b.pressed.connect( func():
			lang = code
			refresh_lang()
			save_game()
			var f: = FileAccess.open("user://langset", FileAccess.WRITE)
			if f: f.store_string("1")
			if title_ov: title_ov.visible = title_open
			if menu_lc:
				menu_lc.visible = not title_open
				menu_lc.modulate.a = 1.0
			done[0] = true)
		cin_ov.add_child(b)
	while not done[0]:
		await get_tree().process_frame
	cin_ov.queue_free()
	cin_ov = null

func cin_start():
	mode = "cin"
	if audlog: print("AUD cstart")
	cin_t = 0.0
	cin_fired = {}
	cin_tt = {}
	cin_shake = 0.0
	clear_world()
	build_arena(7)
	spawn_pair("ely", "erika", -2.4, 2.4)
	cin_bow_back_show(fb, true)
	for f in [fa, fb]:
		f.ai = false
		play(f, "idle", 1.0, 0.0)
	show_screen("")
	set_hud_visible(false)
	scr.touch.visible = false
	music("menu", -14.0)
	var vs: = get_viewport().get_visible_rect().size
	var k: = vs.y / 720.0
	cin_ov = Control.new()
	cin_ov.set_anchors_preset(Control.PRESET_FULL_RECT)
	cin_ov.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cin_ov.theme = cin_theme()
	ui.add_child(cin_ov)
	cin_black = ColorRect.new()
	cin_black.color = Color.BLACK
	cin_black.set_anchors_preset(Control.PRESET_FULL_RECT)
	cin_black.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cin_ov.add_child(cin_black)
	cin_skip = Button.new()
	cin_skip.text = L("SKIP")
	cin_skip.add_theme_font_size_override("font_size", int(30 * k))
	cin_skip.anchor_left = 0.8
	cin_skip.anchor_right = 0.97
	cin_skip.anchor_top = 0.04
	cin_skip.anchor_bottom = 0.14
	cin_skip.offset_left = 0
	cin_skip.offset_right = 0
	cin_skip.offset_top = 0
	cin_skip.offset_bottom = 0
	cin_skip.pressed.connect(cin_finish)
	var sb: = StyleBoxFlat.new()
	sb.bg_color = Color(0, 0, 0, 0.6)
	sb.border_color = Color(0.85, 0.7, 0.4)
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(6)
	for st in ["normal", "hover", "pressed", "focus"]:
		cin_skip.add_theme_stylebox_override(st, sb)
	cin_skip.add_theme_color_override("font_color", Color(0.95, 0.85, 0.55))
	env.ambient_light_energy = 1.55
	env.ambient_light_color = Color(0.55, 0.47, 0.46)
	env.fog_density = 0.012
	var key: = DirectionalLight3D.new()
	key.rotation_degrees = Vector3(-55, -35, 0)
	key.light_color = Color(1.0, 0.88, 0.74)
	key.light_energy = 1.5
	key.shadow_enabled = false
	world.add_child(key)
	var fill: = OmniLight3D.new()
	fill.position = Vector3(0, 3.4, 0.6)
	fill.light_color = Color(1.0, 0.8, 0.62)
	fill.light_energy = 2.6
	fill.omni_range = 9.0
	world.add_child(fill)
	cin_rim = OmniLight3D.new()
	cin_rim.position = Vector3(2.4, 2.1, -3.4)
	cin_rim.light_color = Color(1.0, 0.12, 0.08)
	cin_rim.light_energy = 3.2
	cin_rim.omni_range = 4.5
	cin_rim.shadow_enabled = false
	world.add_child(cin_rim)
	cin_key = OmniLight3D.new()
	cin_key.position = Vector3(2.0, 2.3, -0.7)
	cin_key.light_color = Color(1.0, 0.86, 0.72)
	cin_key.light_energy = 2.2
	cin_key.omni_range = 3.2
	cin_key.shadow_enabled = false
	world.add_child(cin_key)
	cin_ov.add_child(cin_skip)
	var cinrec: = "--cinrec" in OS.get_cmdline_user_args()
	if cinrec: cin_skip.visible = false
	var dn: = Button.new()
	dn.text = "DON'T SHOW AGAIN · عدم الإظهار مجددًا"
	dn.add_theme_font_size_override("font_size", int(21 * k))
	dn.anchor_left = 0.68
	dn.anchor_right = 0.97
	dn.anchor_top = 0.155
	dn.anchor_bottom = 0.235
	dn.offset_left = 0
	dn.offset_right = 0
	dn.offset_top = 0
	dn.offset_bottom = 0
	if cinrec: dn.visible = false
	dn.pressed.connect( func():
		var dnf: = FileAccess.open("user://cinskip", FileAccess.WRITE)
		if dnf: dnf.store_string("1")
		cin_finish())
	for st2 in ["normal", "hover", "pressed", "focus"]:
		dn.add_theme_stylebox_override(st2, sb)
	dn.add_theme_color_override("font_color", Color(0.95, 0.85, 0.55))
	cin_ov.add_child(dn)
	cin_vp = AudioStreamPlayer.new()
	add_child(cin_vp)
	fa.z = -2.0
	fb.z = -2.0
	for qa in OS.get_cmdline_user_args():
		if qa.begins_with("--cint="):
			var tgt: = float(qa.substr(7))
			cin_skipping = true
			while cin_t < tgt and mode == "cin":
				cin_update(1.0 / 30.0)
			cin_skipping = false

func cin_len(who: String) -> float:
	var st: AudioStream = load("res://cin/%s_%s.ogg" % [who, lang])
	return st.get_length() if st else 3.0

func cin_say(who: String):
	if cin_skipping: return
	var st: AudioStream = load("res://cin/%s_%s.ogg" % [who, lang])
	if st == null: return
	var tf: F = fa if who.begins_with("ninja") else fb
	tf.talk_until = clk + st.get_length()
	tf.talk_seed = randf() * 10.0
	cin_vp.stream = st
	cin_vp.volume_db = vdb(maxf(vol_voice, 0.6)) + 2.0
	if audlog: print("AUD %.3f say %s_%s" % [cin_t, who, lang])
	cin_vp.play()

func cin_ev(t0: float, key: String) -> bool:
	if cin_t >= t0 and not cin_fired.has(key):
		cin_fired[key] = true
		return true
	return false

func cin_hit(att: F, vic: F, clip: String, push: float, snd: String, sh: float):
	sfx(snd)
	sfx("impact", -6)
	spark(Vector3((att.x + vic.x) / 2.0, 1.5, (att.z + vic.z) / 2.0), false)
	cin_shake = sh
	vic.x += push
	play(vic, clip, 1.35 if clip.begins_with("n_r") else 1.0, 0.04)

func cin_finish():
	if audlog: print("AUD %.3f cend" % cin_t)
	if mode != "cin": return
	mode = "menu"
	if cin_vp: cin_vp.stop()
	env.ambient_light_energy = 0.8
	if cin_skip: cin_skip.visible = false
	var ov: = cin_ov
	var bl: = cin_black
	cin_ov = null
	show_menu()
	title_dismiss()
	if bl:
		bl.color = Color.BLACK
		var tw: = create_tween()
		tw.tween_property(bl, "modulate:a", 0.0, 0.6)
		tw.tween_callback( func(): if ov: ov.queue_free())
	elif ov:
		ov.queue_free()

func cin_cam(p: Vector3, look: Vector3, fov: = 46.0):
	cin_pos = p
	cin_look = look
	cin_fov = fov

func cin_sched():
	cin_tt = {}
	var t: = 1.5
	for k in [["ninja_1", "ninja"], ["mon_1", "mon"], ["ninja_2", "ninja_2"], ["mon_2", "mon_2"], ["ninja_3", "ninja_3"]]:
		cin_tt[k[0]] = t
		t += cin_len(k[1]) + (0.6 if k[0] != "mon_2" else 0.4)
	cin_tt["F"] = t + 2.0
	if audlog: print("AUD sched F=%.3f" % cin_tt["F"])

func cin_move(f: F, tx: float, sp: float, dt: float):
	var d: = tx - f.x
	if absf(d) < 0.02:
		if f.ap.current_animation == "run":
			play(f, "talk_b" if f == fa else "talk_a", 1.0, 0.3)
		return
	f.x += clampf(d, - sp * dt, sp * dt)

func cin_bow_show(m: F, on: bool):
	if on:
		if cin_bow == null or not is_instance_valid(cin_bow):
			var sk: = RT.find_sk(m.root)
			if sk == null or sk.find_bone("mixamorig_LeftHand") < 0: return
			cin_bow = BoneAttachment3D.new()
			cin_bow.bone_name = "mixamorig_LeftHand"
			sk.add_child(cin_bow)
			var mi: = MeshInstance3D.new()
			mi.mesh = load("res://vfx/Bow_Evil.obj")
			mi.scale = Vector3.ONE * 0.24
			mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			var bmt: = StandardMaterial3D.new()
			bmt.albedo_color = Color(0.75, 0.62, 0.4)
			bmt.emission_enabled = true
			bmt.emission = Color(0.5, 0.35, 0.15)
			bmt.emission_energy_multiplier = 0.8
			mi.material_override = bmt
			cin_bow.add_child(mi)
		cin_bow.visible = true
	elif cin_bow and is_instance_valid(cin_bow):
		cin_bow.visible = false

func cin_bow_back_show(m: F, on: bool):
	if on:
		if cin_bow_back == null or not is_instance_valid(cin_bow_back):
			var sk: = RT.find_sk(m.root)
			if sk == null: return
			var bn: = "mixamorig_Spine2"
			if sk.find_bone(bn) < 0:
				bn = "Spine2"
				if sk.find_bone(bn) < 0: return
			cin_bow_back = BoneAttachment3D.new()
			cin_bow_back.bone_name = bn
			sk.add_child(cin_bow_back)
			var mi: = MeshInstance3D.new()
			mi.mesh = load("res://vfx/Bow_Evil.obj")
			mi.scale = Vector3.ONE * 0.12
			mi.position = Vector3(0.0, 0.02, -0.28)
			mi.rotation = Vector3(0.0, 0.0, 0.55)
			mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			var bmt: = StandardMaterial3D.new()
			bmt.albedo_color = Color(0.45, 0.36, 0.24)
			bmt.emission_enabled = true
			bmt.emission = Color(0.3, 0.21, 0.09)
			bmt.emission_energy_multiplier = 0.25
			mi.material_override = bmt
			cin_bow_back.add_child(mi)
		cin_bow_back.visible = true
	elif cin_bow_back and is_instance_valid(cin_bow_back):
		cin_bow_back.visible = false

func cin_arrow(p0: Vector3, p1: Vector3, dur: = 0.35):
	var mi: = MeshInstance3D.new()
	mi.mesh = load("res://vfx/Arrow.obj")
	if mi.mesh == null: return
	mi.scale = Vector3.ONE * 0.18
	var mt2: = StandardMaterial3D.new()
	mt2.albedo_color = Color(1.0, 0.95, 0.8)
	mt2.emission_enabled = true
	mt2.emission = Color(1.0, 0.85, 0.5)
	mt2.emission_energy_multiplier = 1.5
	mi.material_override = mt2
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	world.add_child(mi)
	mi.position = p0
	cin_projs.append({"n": mi, "p0": p0, "p1": p1, "t": 0.0, "dur": dur})

func cin_sword_erupt(p: Vector3):
	if cin_sword and is_instance_valid(cin_sword): cin_sword.queue_free()
	var sw: = MeshInstance3D.new()
	sw.mesh = load("res://vfx/Sword_Big.obj")
	if sw.mesh == null: return
	sw.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	world.add_child(sw)
	sw.position = p + Vector3(0, -1.4, 0)
	sw.scale = Vector3.ONE * 0.26
	var tw: = sw.create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(sw, "position", p + Vector3(0, 0.55, 0), 0.45)
	cin_sword = sw

var cin_sword_att: BoneAttachment3D = null
func cin_sword_grab(e: F):
	if cin_sword == null or not is_instance_valid(cin_sword): return
	var mesh: Mesh = cin_sword.mesh
	cin_sword.queue_free()
	cin_sword = null
	var sk: = RT.find_sk(e.root)
	if sk == null or sk.find_bone("mixamorig_RightHand") < 0: return
	cin_sword_att = BoneAttachment3D.new()
	cin_sword_att.bone_name = "mixamorig_RightHand"
	sk.add_child(cin_sword_att)
	var mi: = MeshInstance3D.new()
	mi.mesh = mesh
	mi.scale = Vector3.ONE * 0.26
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	cin_sword_att.add_child(mi)

func cin_projs_update(dt: float):
	var done: = []
	for pr in cin_projs:
		pr.t += dt
		var u: float = clampf(pr.t / pr.dur, 0.0, 1.0)
		var vel: Vector3 = (pr.p1 - pr.p0).normalized()
		var pos: Vector3 = pr.p0.lerp(pr.p1, u)
		pr.n.position = pos
		if vel.length() > 0.001:
			pr.n.look_at(pos + vel, Vector3.UP)
			pr.n.rotate_object_local(Vector3(0, 1, 0), PI)
		fx_tex()
		fx_quad(pos, _fx_flash, Color(1.0, 0.85, 0.5, 0.5), 0.22, 0.04, 0.1)
		if u >= 1.0:
			fx_tex()
			fx_quad(pr.p1, _fx_flash, Color(1.0, 0.9, 0.6, 0.9), 0.2, 0.7, 0.18)
			fx_quad(pr.p1, _fx_ring, Color(1.0, 0.7, 0.3, 0.8), 0.15, 0.8, 0.25)
			pr.n.queue_free()
			done.append(pr)
	for pr in done:
		cin_projs.erase(pr)

func cin_update(dt: float):
	if cin_tt.is_empty():
		cin_sched()
		cin_tx_e = -2.4
		cin_tx_m = 2.4
		cin_sp_e = 3.5
		cin_sp_m = 3.0
	cin_t += dt
	var t: = cin_t
	var e: F = fa
	var m: F = fb
	var zc: = -2.0
	var F0: float = cin_tt["F"]
	var f: = t - F0
	cin_shake = maxf(0.0, cin_shake - dt * 1.2)
	var t_end: = F0 + 29.5
	if t < 1.2:
		cin_black.color.a = 1.0 - t / 1.2
	elif t < t_end - 1.0:
		cin_black.color.a = 0.0
	else:
		cin_black.color.a = clampf((t - (t_end - 1.0)) / 1.0, 0.0, 1.0)

	if cin_ev(cin_tt["ninja_1"], "v1"):
		cin_say("ninja")
		play(e, "run", 0.4, 0.3)
		cin_tx_e = -1.7
		cin_sp_e = 1.2
	if cin_ev(cin_tt["ninja_1"] + cin_len("ninja") * 0.65, "estop1"):
		if e.ap.current_animation == "run": play(e, "talk_b", 1.0, 0.3)
	if cin_ev(cin_tt["mon_1"], "v2"):
		cin_say("mon")
		play(m, "run", 0.4, 0.3)
		cin_tx_m = 1.9
		cin_sp_m = 1.2
	if cin_ev(cin_tt["mon_1"] + cin_len("mon") * 0.65, "mstop0"):
		if m.ap.current_animation == "run": play(m, "talk_a", 1.0, 0.3)
	if cin_ev(cin_tt["ninja_2"], "v3"):
		cin_say("ninja_2")
		play(e, "run", 0.4, 0.3)
		cin_tx_e = -2.9
		cin_sp_e = 1.2
	if cin_ev(cin_tt["ninja_2"] + cin_len("ninja_2") * 0.6, "estop2"):
		if e.ap.current_animation == "run": play(e, "talk_b", 1.0, 0.3)
	if cin_ev(cin_tt["mon_2"], "v4"):
		cin_say("mon_2")
		play(m, "run", 0.4, 0.3)
		cin_tx_m = 1.7
		cin_sp_m = 1.2
	if cin_ev(cin_tt["mon_2"] + cin_len("mon_2") * 0.55, "mstop"):
		if m.ap.current_animation == "run": play(m, "talk_a", 1.0, 0.3)
	if cin_ev(cin_tt["ninja_3"], "v5"):
		cin_say("ninja_3")
		play(e, "run", 0.4, 0.3)
		cin_tx_e = -2.0
		cin_sp_e = 1.2
	if cin_ev(cin_tt["ninja_3"] + cin_len("ninja_3") * 0.6, "estop3"):
		if e.ap.current_animation == "run": play(e, "talk_b", 1.0, 0.3)
	if cin_ev(F0 - 2.5, "prestance"):
		play(e, "idle", 1.0, 0.4)
		play(m, "idle", 1.0, 0.4)

	var a1: float = cin_tt["ninja_1"]
	var a2: float = cin_tt["mon_1"]
	var a3: float = cin_tt["ninja_2"]
	var a4: float = cin_tt["mon_2"]
	var a5: float = cin_tt["ninja_3"]
	var nz: = Vector3(e.x, 1.55, zc)
	var mz: = Vector3(m.x, 1.5, zc)
	var mid0: = (e.x + m.x) * 0.5
	if t < a1:
		cin_cam(Vector3(-7.0 + t * 0.4, 1.5, zc + 1.6), Vector3(0.0, 1.5, zc), 50.0)
	elif t < a2:
		var u: = (t - a1) / (a2 - a1)
		if u < 0.5:

			cin_cam(Vector3(m.x + 0.62, 1.55, zc + 0.52), Vector3(e.x + 0.1, 1.45, zc), 42.0)
		else:

			var w: = (u - 0.5) / 0.5
			cin_cam(Vector3(e.x + lerpf(0.95, 0.78, w), lerpf(1.62, 1.56, w), zc + lerpf(1.5, 1.15, w)), nz, 38.0)
	elif t < a3:
		var u: = (t - a2) / (a3 - a2)
		if u < 0.5:

			cin_cam(Vector3(e.x - 0.55, 1.55, zc + 0.4), Vector3(m.x - 0.1, 1.45, zc), 42.0)
		else:

			var w: = (u - 0.5) / 0.5
			cin_cam(Vector3(m.x - lerpf(1.15, 0.95, w), lerpf(1.58, 1.54, w), zc + lerpf(0.95, 0.8, w)), mz, 36.0)
	elif t < a4:
		var u: = (t - a3) / (a4 - a3)
		if u < 0.3:

			cin_cam(Vector3(mid0 - 0.5, 1.4, zc + 5.2), Vector3(mid0, 1.35, zc), 50.0)
		else:

			cin_cam(Vector3(m.x + 0.5, 1.5, zc + 0.38), Vector3(e.x + 0.1, 1.5, zc), 40.0)
	elif t < a5:
		var u: = (t - a4) / (a5 - a4)

		cin_cam(Vector3(m.x - lerpf(1.1, 0.9, u), lerpf(1.58, 1.52, u), zc + lerpf(0.95, 0.78, u)), mz, 36.0)
	elif t < F0:

		cin_cam(Vector3(mid0 - 0.4, 1.5, zc + 5.6), Vector3(mid0, 1.3, zc), 50.0)
	else:
		var mid: = (e.x + m.x) * 0.5
		if f < 2.0:
			var u: = f / 2.0
			cin_cam(Vector3(lerpf(mid - 0.4, mid - 0.2, u), 1.6, zc + lerpf(6.4, 5.4, u)), Vector3(mid, 1.3, zc), 48.0)
		elif f < 3.4:

			cin_cam(Vector3(mid - 0.3, 1.5, zc + 5.2), Vector3(e.x + 0.6, 1.1, zc), 46.0)
		elif f < 5.2:

			cin_cam(Vector3(e.x + 1.6, 1.4, zc + 2.8), Vector3(e.x + 0.3, 1.2, zc), 40.0)
		elif f < 7.8:
			var u: = (f - 5.2) / 2.6
			cin_cam(Vector3(mid + lerpf(1.2, 0.7, u), lerpf(1.9, 1.6, u), zc + lerpf(4.6, 4.0, u)), Vector3(mid, 1.4, zc), 42.0)
		elif f < 9.0:
			var u: = (f - 7.8) / 1.2
			cin_cam(Vector3(mid - lerpf(0.8, 0.35, u), lerpf(0.7, 0.5, u), zc + lerpf(2.8, 2.3, u)), Vector3(mid + 0.2, 1.4, zc), 46.0)
		elif f < 12.5:
			var u: = (f - 9.0) / 3.5
			var ang: = -0.7 + u * 0.9
			cin_cam(Vector3(m.x + sin(ang) * 5.2, 1.5 + u * 0.6, zc + cos(ang) * 5.2), Vector3(m.x - 0.8, 1.2, zc), 42.0)
		elif f < 15.0:
			var u: = (f - 12.5) / 2.5
			cin_cam(Vector3(e.x + lerpf(1.5, 1.0, u), lerpf(1.6, 1.35, u), zc + lerpf(2.6, 2.1, u)), Vector3(e.x + 0.3, 1.5, zc), lerpf(40.0, 36.0, u))
		elif f < 21.0:
			var u: = (f - 15.0) / 6.0
			var ang: = 0.6 + u * 1.3
			cin_cam(Vector3(e.x + sin(ang) * 3.2, 1.2 + u * 0.4, zc + cos(ang) * 3.2), Vector3(e.x, 1.4, zc), 36.0)
		else:
			var u: = clampf((f - 21.0) / 6.5, 0.0, 1.0)
			cin_cam(Vector3(mid + lerpf(-2.4, -1.2, u), lerpf(0.9, 1.7, u), zc + lerpf(5.0, 7.0, u)), Vector3(mid, 1.1, zc), lerpf(46.0, 38.0, u))

	if f >= 0.0:
		if cin_ev(F0 + 0.0, "mdraw"):
			play(m, "bow_shot", 1.9, 0.2)
			m.root.rotation.y = PI / 2.0
		if cin_ev(F0 + 0.4, "bpull"):
			cin_bow_back_show(m, false)
			cin_bow_show(m, true)
		if cin_ev(F0 + 1.45, "arr"):
			cin_arrow(Vector3(m.x - 0.5, 1.45, zc), Vector3(e.x + 0.15, 1.35, zc), 0.6)
			sfx("whoosh")
		if cin_ev(F0 + 2.05, "arrh"):
			fx_tex2()
			fx_anim(Vector3(e.x + 0.15, 1.35, zc), _fx_fseq, Color(1.0, 0.85, 0.6, 1.0), 0.35, 1.1, 0.35)
			fx_anim(Vector3(e.x + 0.15, 1.3, zc), [_fx_sparks[0]], Color(1.0, 0.9, 0.5, 1.0), 0.25, 0.7, 0.4)
			play(e, "hit", 1.3, 0.08)
			cin_tx_e = e.x - 0.35
			cin_sp_e = 4.0
		if cin_ev(F0 + 2.45, "slm"):
			play(e, "slam", 1.3, 0.12)
			sfx("heavy", -4)
		if cin_ev(F0 + 3.18, "sler"):
			var gx: = e.x + 1.2
			cin_sword_erupt(Vector3(gx, 0.0, zc))
			debris(Vector3(gx, 0.15, zc), 16, Color(0.32, 0.28, 0.24), 2.6, 5.5, false, 0.4)
			debris(Vector3(gx, 0.1, zc), 8, Color(0.22, 0.19, 0.16), 1.6, 3.2, false, 0.3)
			fx_tex()
			fx_tex2()
			fx_quad(Vector3(gx, 0.5, zc), _fx_flash, Color(0.75, 0.62, 0.42, 0.7), 0.25, 1.8, 0.35)
			fx_quad(Vector3(gx, 0.25, zc), _fx_ring, Color(0.55, 0.42, 0.26, 0.55), 0.15, 1.6, 0.4)
			for i in range(4):
				var dp: = Vector3(gx + randf_range(-0.5, 0.5), 0.25, zc + randf_range(-0.4, 0.4))
				get_tree().create_timer(0.05 * i, true, false, true).timeout.connect( func(): fx_anim(dp, _fx_puffs, Color(0.42, 0.35, 0.27, 0.8), 0.5, 2.2, 0.85, false))
			for i in range(8):
				var aa: = randf() * TAU
				var dvl: = Vector3(cos(aa) * randf_range(1.2, 2.8), randf_range(2.0, 3.6), sin(aa) * randf_range(0.8, 1.6))
				fx_chunk(Vector3(gx, 0.2, zc), dvl, _fx_dirt[randi() % _fx_dirt.size()], Color(0.5, 0.42, 0.33, 1.0), randf_range(0.14, 0.26), randf_range(0.5, 0.8))
			fx_anim(Vector3(gx, 0.7, zc), [_fx_flare], Color(1.0, 0.85, 0.55, 0.9), 0.7, 2.4, 0.5)
			for i in range(3):
				var sp2b: = Vector3(gx + randf_range(-0.2, 0.2), 0.4 + i * 0.5, zc)
				get_tree().create_timer(0.04 * i, true, false, true).timeout.connect( func(): fx_anim(sp2b, [_fx_sparks[randi() % _fx_sparks.size()]], Color(1.0, 0.8, 0.4, 1.0), 0.3, 0.9, 0.5))
			cin_shake = 0.55
			sfx("thud", -2)
			play(m, "hit", 1.2, 0.1)
			cin_tx_m = m.x + 0.6
			cin_sp_m = 4.0
		if cin_ev(F0 + 3.7, "mrecover"):
			cin_bow_show(m, false)
			m.root.rotation.y = - PI / 2.0
			play(m, "idle", 1.0, 0.3)
		if cin_ev(F0 + 3.9, "c1"):
			cin_tx_e = e.x + 1.2 - 0.55
			cin_sp_e = 3.5
			play(e, "run", 1.0, 0.2)
		if cin_ev(F0 + 4.35, "grab"):
			fx_tex2()
			fx_anim(Vector3(e.x + 0.3, 1.3, zc), [_fx_sparks[1]], Color(1.0, 0.85, 0.45, 1.0), 0.3, 0.8, 0.45)
			play(e, "n_upper", 1.3, 0.12)
			cin_sword_grab(e)
			sfx("heavy", -6)
		if cin_ev(F0 + 4.9, "charge"):
			cin_tx_e = m.x - 1.3
			cin_sp_e = 4.2
			play(e, "run", 1.2, 0.15)
		if cin_ev(F0 + 5.35, "strike"): play(e, "slam", 1.25, 0.1)
		if cin_ev(F0 + 5.8, "hC"):
			cin_hit(e, m, "n_ko1", 0.0, "heavy", 1.1)
			m.air_clip = true
			launch(m, 2.6)
			cin_tx_m = m.x + 1.6
			cin_sp_m = 4.0
			debris(Vector3(m.x, 0.3, zc), 12, Color(0.3, 0.26, 0.22), 2.8, 4.5, false, 0.4)
			fx_tex()
			fx_quad(Vector3(m.x, 1.2, zc), _fx_flash, Color(0.8, 0.68, 0.45, 0.85), 0.3, 2.2, 0.35)
			sfx("thud", -3)
			cin_shake = 0.5
		if cin_ev(F0 + 6.9, "up3"):
			m.ap.speed_scale = 1.0
			m.ap.play("n_ko1", 0.2, -1.7, true)
		if cin_ev(F0 + 7.6, "v6"): cin_say("mon_3")
		if cin_ev(F0 + 8.4, "m2"):
			cin_tx_m = e.x + 1.5
			cin_sp_m = 3.0
			play(m, "n_rh", 1.6, 0.1)
		if cin_ev(F0 + 9.05, "h5"):
			cin_hit(m, e, "n_r3", 0.0, "kick", 0.6)
			cin_tx_e = e.x - 0.5
			cin_sp_e = 5.0
		if cin_ev(F0 + 9.6, "c3"):
			cin_tx_e = m.x - 1.5
			cin_sp_e = 3.0
			fx_tex()
			fx_quad(Vector3(e.x, 1.3, zc), _fx_ring, Color(1.0, 0.72, 0.25, 0.95), 0.25, 2.4, 0.55)
			fx_quad(Vector3(e.x, 1.3, zc), _fx_flash, Color(1.0, 0.85, 0.5, 0.9), 0.15, 1.2, 0.3)
			sfx("whoosh")
			cin_shake = 0.35
		if cin_ev(F0 + 10.0, "k3"): play(e, "kick", 1.4, 0.1)
		if cin_ev(F0 + 10.95, "h6"):
			cin_hit(e, m, "n_ko1", 0.0, "heavy", 1.0)
			m.air_clip = true
			launch(m, 2.8)
			sfx("thud", -2)
			cin_tx_m = m.x + 1.8
			cin_sp_m = 4.0
			debris(Vector3(m.x, 1.2, zc), 14, Color(0.5, 0.38, 0.25), 3.2, 4.6, true)
			fx_tex()
			fx_quad(Vector3(m.x, 1.5, zc), _fx_flash, Color(1.0, 0.9, 0.55, 1.0), 0.4, 3.4, 0.42)
			fx_quad(Vector3(m.x, 1.2, zc), _fx_ring, Color(1.0, 0.55, 0.2, 0.9), 0.3, 3.0, 0.5)
		if cin_ev(F0 + 12.7, "v7"): cin_say("ninja_4")
		if cin_ev(F0 + 14.8, "up2"):
			m.ap.speed_scale = 1.0
			m.ap.play("n_ko1", 0.2, -1.7, true)
			cin_shake = 0.45
			sfx("heavy", -5)
		if cin_ev(F0 + 16.2, "roar"):
			cin_tx_m = e.x + 1.6
			cin_sp_m = 4.2
			play(m, "run", 1.2, 0.2)
		if cin_ev(F0 + 16.9, "mA"): play(m, "n_mma", 1.6, 0.1)
		if cin_ev(F0 + 17.55, "hA"):
			cin_hit(m, e, "n_r3", 0.0, "heavy", 0.7)
			cin_tx_e = e.x - 0.5
			cin_sp_e = 5.0
		if cin_ev(F0 + 18.2, "mB"): play(m, "n_hook", 1.7, 0.1)
		if cin_ev(F0 + 18.8, "hB"):
			cin_hit(m, e, "n_r4", 0.0, "punch", 0.5)
			cin_tx_e = e.x - 0.45
			cin_sp_e = 5.0
		if cin_ev(F0 + 19.6, "eC"):
			cin_tx_e = m.x - 1.5
			cin_sp_e = 4.4
			play(e, "run", 1.3, 0.15)
		if cin_ev(F0 + 20.3, "eA"): play(e, "n_cross", 2.0, 0.08)
		if cin_ev(F0 + 20.75, "hC2"):
			cin_hit(e, m, "n_r5", 0.0, "punch", 0.55)
			cin_tx_m = m.x + 0.4
			cin_sp_m = 5.0
		if cin_ev(F0 + 21.35, "eB"): play(e, "n_hook", 2.0, 0.08)
		if cin_ev(F0 + 21.8, "hD"):
			cin_hit(e, m, "n_r4", 0.0, "heavy", 0.65)
			cin_tx_m = m.x + 0.4
			cin_sp_m = 5.0
		if cin_ev(F0 + 22.5, "sp2"):
			fx_tex()
			fx_quad(Vector3(e.x, 1.3, zc), _fx_ring, Color(1.0, 0.72, 0.25, 0.95), 0.25, 2.6, 0.6)
			fx_quad(Vector3(e.x, 1.3, zc), _fx_flash, Color(1.0, 0.85, 0.5, 0.9), 0.15, 1.3, 0.35)
			sfx("whoosh")
			cin_shake = 0.4
		if cin_ev(F0 + 23.0, "eU"): play(e, "n_upper", 1.3, 0.08)
		if cin_ev(F0 + 23.6, "hF"):
			cin_hit(e, m, "n_ko1", 0.0, "heavy", 1.1)
			m.air_clip = true
			launch(m, 3.2)
			cin_tx_m = m.x + 2.2
			cin_sp_m = 4.5
			debris(Vector3(m.x, 1.2, zc), 16, Color(0.5, 0.38, 0.25), 3.4, 5.0, true)
			fx_tex()
			fx_quad(Vector3(m.x, 1.5, zc), _fx_flash, Color(1.0, 0.9, 0.55, 1.0), 0.4, 3.8, 0.45)
			fx_quad(Vector3(m.x, 1.2, zc), _fx_ring, Color(1.0, 0.5, 0.2, 0.9), 0.3, 3.4, 0.55)
		if cin_ev(F0 + 26.0, "w1"): play(e, "n_upper", 1.0, 0.15)
		if cin_ev(F0 + 27.5, "w2"): play(e, "dance", 0.75, 0.2)
	if cin_ev(t_end + 0.4, "end"):
		cin_finish()
		return
	cin_move(e, cin_tx_e, cin_sp_e, dt)
	cin_move(m, cin_tx_m, cin_sp_m, dt)
	cin_projs_update(dt)
	for fx in [fa, fb]:
		fx.root.position = Vector3(fx.x, fx.air + floor_h, zc)
	if cin_rim and is_instance_valid(cin_rim) and fb and is_instance_valid(fb.root):
		cin_rim.position = Vector3(fb.x - 0.9, 2.0 + fb.air, zc - 1.4)
	if cin_key and is_instance_valid(cin_key) and fb and is_instance_valid(fb.root):
		cin_key.position = Vector3(fb.x - 0.3, 2.3 + fb.air, zc + 1.3)
	e.root.rotation.y = PI / 2
	m.root.rotation.y = - PI / 2
	cam.fov = lerpf(cam.fov, cin_fov, 1.0 - exp( - dt * 6.0))
	cam.position = cin_pos + Vector3(randf_range( - cin_shake, cin_shake), randf_range( - cin_shake, cin_shake), 0.0) * 0.12
	cam.look_at(cin_look)


const REEL_SHOTS: = [
	[0.0, 1.94, "all", 0.0], [1.94, 3.8, "all", 1.0], [3.8, 5.66, "warrok", 0.0], [5.66, 7.52, "maw", 0.0], 
	[7.52, 9.37, "mutant", 0.0], [9.37, 11.23, "vampire", 0.0], [11.23, 13.09, "warrok", 1.0], [13.09, 15.8, "maw", 2.0]]
func reel_run(args: Array):
	var prev: bool = "--preview" in args
	clear_world()
	mode = "fight"
	build_arena(5)
	var ids: = ["warrok", "mutant", "maw", "vampire"]
	var xs: = [-1.15, -0.4, 0.4, 1.15]
	var fs: = []
	for i in 4:
		var f: = make_fighter(ids[i], Vector3(xs[i], 0, -2), (-0.18 if i < 2 else 0.18) * (1.0 + 0.3 * (i % 2)))
		f.ap.play("idle", 0.0)
		fs.append(f)
	show_screen("hud")
	set_hud_visible(false)
	var ov: = CanvasLayer.new()
	ov.layer = 50
	add_child(ov)
	get_window().content_scale_mode = Window.CONTENT_SCALE_MODE_DISABLED
	var vs: = get_viewport().get_visible_rect().size
	var W: = vs.x
	var H: = vs.y
	print("REEL size ", vs)
	var blk: = ColorRect.new()
	blk.color = Color.BLACK
	blk.size = Vector2(W, H / 3.0)
	ov.add_child(blk)
	var sv: = SubViewport.new()
	sv.size = Vector2i(int(W * 0.89), int(H * 0.26))
	add_child(sv)
	var cam2: = Camera3D.new()
	sv.add_child(cam2)
	var tr: = TextureRect.new()
	tr.texture = sv.get_texture()
	tr.position = Vector2(W * 0.055, H * 0.04)
	tr.size = Vector2(W * 0.89, H * 0.26)
	var sh: = Shader.new()
	sh.code = "shader_type canvas_item;\nvoid fragment(){ vec4 c=texture(TEXTURE,UV); float l=dot(c.rgb,vec3(0.3,0.59,0.11)); l=smoothstep(0.12,0.85,l); vec2 d=UV-0.5; l*=1.0-dot(d,d)*1.3; COLOR=vec4(vec3(l)*vec3(0.88,0.93,1.0),1.0); }"
	var mat: = ShaderMaterial.new()
	mat.shader = sh
	tr.material = mat
	ov.add_child(tr)
	var fl: = ColorRect.new()
	fl.color = Color(1, 1, 1, 0)
	fl.size = Vector2(W, H)
	ov.add_child(fl)
	cam.fov = 52
	var fps: = 24.0
	var total: = 15.8
	var n: = int(total * fps)
	DirAccess.make_dir_recursive_absolute("/home/sandbox/cap/reel")
	for w in 4: await get_tree().process_frame
	for fi in n:
		var t: = fi / fps
		var sd: Array = REEL_SHOTS[0]
		for s2 in REEL_SHOTS:
			if t >= float(s2[0]): sd = s2
		var u: = (t - float(sd[0])) / (float(sd[1]) - float(sd[0]))
		var shake: = Vector3(sin(t * 7.0), sin(t * 9.3 + 1.0), 0.0) * 0.012
		var cp: = Vector3.ZERO
		var tg: = Vector3.ZERO
		var fv: = 52.0
		var who: = String(sd[2])
		if who == "all":
			var v: = float(sd[3])
			cp = Vector3(0.3 - v * 0.6, 0.45 + u * 0.1, 0.7 - u * 0.2)
			tg = Vector3(0.0, 2.1, -2.0)
			fv = 58.0 - v * 6.0
		else:
			var f: F = fs[ids.find(who)]
			var h: float = float(CH[who].h)
			var v: = float(sd[3])
			var hp: Vector3 = f.root.position + Vector3(0, h * 0.9, 0)
			if f.sk != null and f.head_b >= 0: hp = f.sk.global_transform * f.sk.get_bone_global_pose(f.head_b).origin
			var dd: = h * (0.62 - u * 0.06 - v * 0.1)
			if v >= 2.0: dd = h * 0.5
			var low: = 0.0 if v == 0.0 else (-0.22 * h * 0.5 if v == 1.0 else -0.3 * h * 0.5)
			cp = hp + Vector3(0.0, low, dd)
			tg = hp + Vector3(0.0, 0.03, 0.0)
			fv = 40.0 - v * 4.0
		cam.position = cp + shake
		cam.look_at(tg + shake)
		cam.fov = fv
		cam.v_offset = 0.0
		cam2.global_transform = cam.global_transform
		cam2.position += (cam.global_transform.basis * Vector3(0.0, 0.0, -0.25))
		cam2.fov = fv * 0.9
		fl.color.a = 0.6 if (fi > 0 and t - float(sd[0]) < 1.5 / fps) else 0.0
		await get_tree().process_frame
		await RenderingServer.frame_post_draw
		var path: = "/home/sandbox/cap/reel/f%04d.png" % fi
		if prev and fi % 12 == 6: get_viewport().get_texture().get_image().save_png("/home/sandbox/cap/reel/p%02d.png" % (fi / 12))
		elif not prev: get_viewport().get_texture().get_image().save_png(path)
		if prev and fi >= 12 * 7 + 6: break
	get_tree().quit()



var game_mode: = "normal"
var el_pick: = 0
var fx_t: = 1.0
var el_names: = ["WATER", "FIRE", "EARTH", "AIR"]
var el_cols: = [Color(0.25, 0.65, 1.0), Color(1.0, 0.45, 0.15), Color(0.8, 0.55, 0.28), Color(0.72, 0.95, 0.92)]
var story_i: = 0
var story_who: Label
var story_txt: Label
const STORY: = [
	{"who_en": "VILLAGE CHIEF", "who": "الزعيم", "en": "You broke the east fence again, Ely. The village has nothing left to lose.", "ar": "كسرت السور الشرقي مرة أخرى يا إيلي. القرية لم يبق لها ما تخسره."}, 
	{"who_en": "ELY", "who": "إيلي", "en": "It was not me, chief. Something came down from the ridge last night.", "ar": "لم أكن أنا يا زعيم. شيء نزل من التلة الليلة الماضية."}, 
	{"who_en": "VILLAGE CHIEF", "who": "الزعيم", "en": "Then prove it. Beat me and I will believe you. Lose, and you rebuild the fence alone.", "ar": "إذن أثبت ذلك. اهزمني وأصدقك. وإن خسرت، تبني السور بنفسك."}, 
]

func show_modes():
	if not scr.has("modes"):
		_build_modes()
	mode = "modes"
	show_screen("modes")

func _build_modes():
	var mf: = full(ui)
	mf.mouse_filter = Control.MOUSE_FILTER_STOP
	scr["modes"] = mf
	var bg: = ColorRect.new()
	bg.color = Color(0.03, 0.02, 0.03, 0.9)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	mf.add_child(bg)
	var cb: = center_box(mf, 26)
	cb.add_child(mk_label("SELECT MODE  ·  اختر النمط", 44, Color(0.91, 0.79, 0.54)))
	var row: = HBoxContainer.new()
	row.add_theme_constant_override("separation", 20)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	cb.add_child(row)
	var cards: = [
		["NORMAL FIGHT", "قتال عادي", "بدون قوى", "normal", Color(0.87, 0.85, 0.8)], 
		["POWERED FIGHT", "قتال بالقوى", "ماء · أرض · هواء", "powered", Color(0.35, 0.72, 1.0)], 
		["STORY", "القصة", "حوار · مهمة · زعيم", "story", Color(0.93, 0.36, 0.3)], 
	]
	for c in cards:
		var b: = Button.new()
		b.text = "%s\n\n%s\n%s" % [c[0], c[1], c[2]]
		b.custom_minimum_size = Vector2(300, 230)
		b.add_theme_font_size_override("font_size", 26)
		b.add_theme_color_override("font_color", c[4])
		b.add_theme_stylebox_override("normal", sbox(Color(0.06, 0.05, 0.06, 0.92), c[4], 3))
		b.add_theme_stylebox_override("hover", sbox(Color(0.12, 0.1, 0.1, 0.96), Color(0.91, 0.79, 0.54), 4))
		b.add_theme_stylebox_override("pressed", sbox(Color(0.2, 0.08, 0.08, 1.0), Color(0.91, 0.79, 0.54), 4))
		var gm: String = c[3]
		b.pressed.connect( func():
			game_mode = gm
			_mode_pick())
		row.add_child(b)
	cb.add_child(mk_btn("BACK  ·  رجوع", 24, Vector2(240, 50), func(): show_menu()))

func _mode_pick():
	if game_mode == "story":
		story_begin()
	else:
		show_select()

func story_begin():

	game_mode = "story"
	mode = "story"
	story_i = 0
	pick_char = "ely"
	force_opp = "warrok"
	story_film()

func story_to_fight() -> void :
	film_mode = false
	ui.visible = true
	if hud != null:
		hud.visible = true
	clear_world()
	force_opp = "warrok"
	pick_char = "ely"
	game_mode = "story"
	start_fight(false)
	say("المهمة: اهزم الزعيم" if lang == "ar" else "MISSION: defeat the chief")

func _build_story():
	var f: = full(ui)
	f.mouse_filter = Control.MOUSE_FILTER_STOP
	scr["story"] = f
	var tap: = Button.new()
	tap.flat = true
	tap.set_anchors_preset(Control.PRESET_FULL_RECT)
	tap.pressed.connect( func(): _story_next())
	f.add_child(tap)
	var panel: = ColorRect.new()
	panel.color = Color(0.04, 0.035, 0.04, 0.94)
	panel.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	panel.offset_top = -230
	panel.offset_left = 40
	panel.offset_right = -40
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	f.add_child(panel)
	story_who = mk_label("", 26, Color(0.91, 0.79, 0.54))
	story_who.position = Vector2(26, 16)
	story_who.size = Vector2(900, 34)
	panel.add_child(story_who)
	story_txt = mk_label("", 30, Color(0.95, 0.93, 0.88))
	story_txt.position = Vector2(26, 58)
	story_txt.size = Vector2(1080, 140)
	story_txt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	panel.add_child(story_txt)
	var skip: = mk_btn("SKIP  ·  تخطي", 24, Vector2(200, 50), func(): _story_end())
	skip.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	skip.position = Vector2(-220, 24)
	f.add_child(skip)

func _story_show():
	var l: Dictionary = STORY[story_i]
	story_focus = 0 if String(l["who_en"]) == "ELY" else 1
	story_who.text = String(l["who"]) if lang == "ar" else String(l["who_en"])
	story_txt.text = String(l["ar"]) if lang == "ar" else String(l["en"])

func _story_next():
	story_i += 1
	if story_i >= STORY.size():
		_story_end()
	else:
		_story_show()

func _story_end():
	force_opp = "warrok"
	pick_char = "ely"
	game_mode = "story"
	start_fight(false)
	say("المهمة: اهزم الزعيم" if lang == "ar" else "MISSION: defeat the chief")


var _el_cd: = {}
func ai_intent(f: F, o: F, dt: float):
	ai_intent_base(f, o, dt)
	if game_mode != "normal" and f.st == "idle":


		var key: = fidx(f)
		var left: float = float(_el_cd.get(key, 0.0)) - dt
		if left <= 0.0:
			left = 0.0
			if randf() < 0.55:
				left = 2.6
				var sk: = ["el_proj", "el_charge", "el_def", "el_hold"]
				f.intent = {"mv": f.intent.get("mv", Vector2.ZERO), "atk": sk[randi() % 4], "block": false}
		_el_cd[key] = left


var story_focus: = 0
var shotcam_on: = false
func story_cam(dt: float):
	if fa == null or fb == null:
		return
	var spk: F = fa if story_focus == 0 else fb
	var oth: F = fb if story_focus == 0 else fa
	var mid: = Vector3((fa.x + fb.x) * 0.5, 0.0, (fa.z + fb.z) * 0.5)
	var lean: float = (spk.x - mid.x) * 0.35
	var cp: = Vector3(mid.x + lean * 0.6, 1.52, mid.z + 5.1)
	cam.position = cam.position.lerp(cp, 1.0 - exp( - dt * 6.0))
	var look: = Vector3(mid.x + lean * 1.2, 1.62, mid.z)
	cam.look_at(look)
	cam.fov = lerpf(cam.fov, 44.0, 1.0 - exp( - dt * 6.0))



const BW: = 0.55
var _elpufftex: Texture2D
var _eldirttex: Texture2D

func _tex_puff() -> Texture2D:
	if _elpufftex == null:
		_elpufftex = fx_png("res://vfx/dust/whitePuff01.png")
	return _elpufftex

func _tex_dirt() -> Texture2D:
	if _eldirttex == null:
		_eldirttex = fx_png("res://vfx/debris/dirt_02.png")
	return _eldirttex

func _alpha_mat(tex: Texture2D, col: Color) -> StandardMaterial3D:
	var m: = StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	m.alpha_scissor_threshold = 0.1
	m.blend_mode = BaseMaterial3D.BLEND_MODE_MIX
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.albedo_texture = tex
	m.albedo_color = col
	return m

func _puff(pos: Vector3, s0: float, s1: float, col: Color, life: float, tex: Texture2D) -> void :
	var mi: = MeshInstance3D.new()
	var q: = QuadMesh.new()
	q.size = Vector2(1, 1)
	mi.mesh = q
	mi.material_override = _alpha_mat(tex, col)
	mi.position = pos
	mi.scale = Vector3.ONE * s0
	world.add_child(mi)
	var tw: = create_tween()
	tw.set_parallel(true)
	tw.tween_property(mi, "scale", Vector3.ONE * s1, life)
	tw.tween_property(mi, "material_override:albedo_color:a", 0.0, life)
	tw.chain().tween_callback(mi.queue_free)

func fx_air(p0: Vector3, p1: Vector3) -> void :
	var dirx: float = 1.0 if p1.x > p0.x else -1.0
	var d: = CPUParticles3D.new()
	d.amount = 26
	d.lifetime = 0.5
	d.one_shot = true
	d.explosiveness = 0.5
	d.direction = Vector3(dirx, 0.35, 0)
	d.spread = 26.0
	d.initial_velocity_min = 1.2
	d.initial_velocity_max = 3.4
	d.gravity = Vector3(0, 0.8, 0)
	d.scale_amount_min = 0.35
	d.scale_amount_max = 0.85
	var q: = QuadMesh.new()
	q.size = Vector2(1, 1)
	d.mesh = q
	d.material_override = _alpha_mat(_tex_puff(), Color(0.95, 0.96, 0.94, 0.72))
	d.position = p0 + Vector3(0, 1.1, 0)
	world.add_child(d)
	d.emitting = true
	get_tree().create_timer(1.0).timeout.connect( func(): if is_instance_valid(d): d.queue_free())
	for i in 9:
		var k: float = float(i) / 8.0
		var pos: Vector3 = p0.lerp(p1, k) + Vector3(0, 1.3 - 0.3 * k, 0)
		var a: float = 0.85 - 0.35 * k
		var sz: float = (0.34 + 0.22 * k) * BW
		get_tree().create_timer((0.06 + k * 0.26) * fx_t).timeout.connect( func():
			if world == null: return
			_puff(pos, sz, sz * 3.4, Color(1, 1, 1, a), 0.3, _tex_puff()))
	get_tree().create_timer(0.34 * fx_t).timeout.connect( func():
		if world == null: return
		_puff(p1 + Vector3(0, 1.15, 0), 0.9 * BW, 3.8 * BW, Color(1, 1, 1, 0.85), 0.3, _tex_puff())
		for i in 5:
			var ang: float = TAU * float(i) / 5.0
			var off: = Vector3(cos(ang) * 0.75, sin(ang) * 0.55, sin(ang) * 0.35)
			_puff(p1 + Vector3(0, 1.05, 0) + off * BW, 0.55 * BW, 2.4 * BW, Color(1, 1, 1, 0.78), 0.26, _tex_puff())
		sfx("whoosh", -6))

var _wtex: Array = []
func _water_tex() -> Array:
	if _wtex.is_empty():
		_wtex = [fx_png("res://vfx/water_body.png"), fx_png("res://vfx/water_rim.png")]
	return _wtex

func fx_water(p0: Vector3, p1: Vector3) -> void :
	var dirx: float = 1.0 if p1.x > p0.x else -1.0
	var hand: = p0 + Vector3(0.42 * dirx, 1.15, 0)
	var endp: = p1 + Vector3(0.0, 1.05, 0)
	var wt: = _water_tex()
	var sheet: = MeshInstance3D.new()
	var q: = QuadMesh.new()
	q.size = Vector2(4.4 * BW, 2.5 * BW)
	sheet.mesh = q
	var m: = StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	m.alpha_scissor_threshold = 0.1
	m.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.albedo_texture = wt[0]
	m.albedo_color = Color(0.34, 0.7, 1.0, 0.95)
	sheet.material_override = m
	sheet.position = hand
	world.add_child(sheet)
	var core: = MeshInstance3D.new()
	var qc: = QuadMesh.new()
	qc.size = Vector2(3.4 * BW, 1.85 * BW)
	core.mesh = qc
	var mc: = StandardMaterial3D.new()
	mc.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mc.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	mc.alpha_scissor_threshold = 0.1
	mc.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	mc.cull_mode = BaseMaterial3D.CULL_DISABLED
	mc.albedo_texture = wt[0]
	mc.albedo_color = Color(0.62, 0.9, 1.0, 0.85)
	core.material_override = mc
	core.position = Vector3(0, 0, 0.004)
	sheet.add_child(core)
	var rim: = MeshInstance3D.new()
	var q2: = QuadMesh.new()
	q2.size = Vector2(4.4 * BW * 1.03, 2.5 * BW * 1.03)
	rim.mesh = q2
	var m2: = StandardMaterial3D.new()
	m2.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m2.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	m2.alpha_scissor_threshold = 0.1
	m2.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	m2.cull_mode = BaseMaterial3D.CULL_DISABLED
	m2.albedo_texture = wt[1]
	m2.albedo_color = Color(0.85, 0.98, 1.0, 1.0)
	rim.material_override = m2
	rim.position = Vector3(0, 0, 0.002)
	sheet.add_child(rim)
	sheet.scale = Vector3(0.45, 0.45, 1.0)
	var tw: = create_tween()
	tw.set_parallel(true)
	tw.tween_property(sheet, "position", endp, 0.52 * fx_t).set_ease(Tween.EASE_OUT)
	tw.tween_property(sheet, "scale", Vector3.ONE, 0.12)
	tw.chain().tween_property(m, "albedo_color:a", 0.0, 0.3 * fx_t)
	tw.parallel().tween_property(mc, "albedo_color:a", 0.0, 0.3 * fx_t)
	tw.parallel().tween_property(m2, "albedo_color:a", 0.0, 0.3)
	get_tree().create_timer(0.42 * fx_t).timeout.connect( func():
		if world == null: return

		for i in 5:
			var ky: float = float(i) / 4.0
			_puff(endp + Vector3(0.05 * dirx * ky, -0.35 + 0.85 * ky, 0.12 * ky), (1.15 - 0.3 * ky) * BW, (3.9 - 0.9 * ky) * BW, Color(0.92, 0.98, 1.0, 0.95), 0.34 + 0.1 * ky, _tex_puff())
		for i in 6:
			var ang: float = TAU * float(i) / 6.0 + 0.3
			var off: = Vector3(cos(ang) * 1.05, sin(ang) * 0.5, sin(ang) * 0.42)
			_puff(endp + Vector3(0, 0.55, 0) + off * BW, 0.7 * BW, 3.0 * BW, Color(0.9, 0.97, 1.0, 0.88), 0.3, _tex_puff())
		_puff(endp + Vector3(0, -0.95, 0), 1.1 * BW, 4.6 * BW, Color(0.86, 0.94, 1.0, 0.9), 0.4, _tex_puff())
		sfx("whoosh", -3))
	get_tree().create_timer(0.82).timeout.connect( func(): if is_instance_valid(sheet): sheet.queue_free())

var _ftex: Array = []
func _fire_tex() -> Array:
	if _ftex.is_empty():
		_ftex = [fx_png("res://vfx/fire_01_c.png"), fx_png("res://vfx/fire_02_c.png"), fx_png("res://vfx/flame_05_c.png"), fx_png("res://vfx/flame_06_c.png")]
	return _ftex

func _add_quad(pos: Vector3, tex: Texture2D, col: Color, s0: float, s1: float, t: float) -> void :
	var mi: = MeshInstance3D.new()
	var q: = QuadMesh.new()
	q.size = Vector2(1, 1)
	mi.mesh = q
	var m: = StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	m.alpha_scissor_threshold = 0.1
	m.blend_mode = BaseMaterial3D.BLEND_MODE_ADD if col.a < 0.0 else BaseMaterial3D.BLEND_MODE_MIX
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.albedo_texture = tex
	m.albedo_color = col
	mi.material_override = m
	mi.position = pos
	mi.scale = Vector3.ONE * s0
	world.add_child(mi)
	var tw: = create_tween()
	tw.set_parallel(true)
	tw.tween_property(mi, "scale", Vector3.ONE * s1, t)
	tw.tween_property(mi, "material_override:albedo_color:a", 0.0, t)
	tw.chain().tween_callback(mi.queue_free)

func fx_fire(p0: Vector3, p1: Vector3) -> void :
	var dirx: float = 1.0 if p1.x > p0.x else -1.0
	var hand: = p0 + Vector3(0.42 * dirx, 1.15, 0)
	var endp: = p1 + Vector3(0.0, 1.05, 0)
	var body: = Color(1.0, 0.588, 0.18, 1.0)
	var core: = Color(1.0, 0.91, 0.63, 1.0)
	var ft: = _fire_tex()
	_add_quad(hand, ft[2], body, 0.12, 0.62, 0.22)
	_add_quad(hand + Vector3(0, 0.12, 0), ft[0], core, 0.08, 0.34, 0.18)
	for i in 10:
		var k: float = float(i) / 9.0
		var pos: Vector3 = hand.lerp(endp, k) + Vector3(0, sin(k * PI) * 0.22, 0)
		var ii: int = i
		var t0: float = (0.05 + k * 0.26) * fx_t
		get_tree().create_timer(t0).timeout.connect( func():
			if world == null: return
			var tx: Array = _fire_tex()
			_add_quad(pos, tx[ii % 4], body, 0.25, 1.7, 0.26)
			_add_quad(pos + Vector3(0, 0.05, 0), tx[(ii + 1) % 4], core, 0.12, 0.85, 0.22))
	get_tree().create_timer(0.31 * fx_t).timeout.connect( func():
		if world == null: return
		var tx: Array = _fire_tex()
		_add_quad(endp, tx[1], body, 0.8, 2.4, 0.32)
		_add_quad(endp, tx[3], core, 0.45, 1.5, 0.28)
		_add_quad(endp + Vector3(0, 0.38, 0), tx[0], core, 0.26, 0.85, 0.22)
		_add_quad(endp + Vector3(-0.3 * dirx, -0.25, 0), tx[2], body, 0.3, 1.25, 0.26)
		_add_quad(endp, tx[3], Color(1.0, 0.96, 0.86, 1.0), 0.55, 1.5, 0.1)
		var em: = CPUParticles3D.new()
		em.amount = 18
		em.lifetime = 0.55
		em.one_shot = true
		em.explosiveness = 0.9
		em.direction = Vector3(0, 1, 0)
		em.spread = 55.0
		em.initial_velocity_min = 1.2
		em.initial_velocity_max = 3.4
		em.gravity = Vector3(0, -3.2, 0)
		em.scale_amount_min = 0.05
		em.scale_amount_max = 0.13
		em.damping_min = 0.4
		em.damping_max = 1.2
		var eq: = QuadMesh.new()
		eq.size = Vector2(1, 1)
		em.mesh = eq
		var emt: = StandardMaterial3D.new()
		emt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		emt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
		emt.alpha_scissor_threshold = 0.1
		emt.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
		emt.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
		emt.albedo_texture = _fire_tex()[0]
		emt.albedo_color = Color(1.0, 0.72, 0.3, 1.0)
		em.material_override = emt
		em.position = endp
		world.add_child(em)
		em.emitting = true
		get_tree().create_timer(1.0).timeout.connect( func(): if is_instance_valid(em): em.queue_free())
		sfx("whoosh", -5))

func fx_earth(p0: Vector3, p1: Vector3) -> void :
	var dirx: float = 1.0 if p1.x > p0.x else -1.0
	var start: Vector3 = p0 + Vector3(0.72 * dirx, -0.55, 0)
	var rock: Node3D = (load("res://env/pr/boulder_01/boulder_01.gltf") as PackedScene).instantiate()
	var bb: = AABB()
	var first: = true
	for m in rock.find_children("*", "MeshInstance3D", true, false):
		var a: AABB = (m as Node3D).transform * (m as MeshInstance3D).get_aabb()
		bb = a if first else bb.merge(a)
		first = false

	var big: float = maxf(0.001, maxf(bb.size.x, maxf(bb.size.y, bb.size.z)))
	var sc: float = 0.72 / big
	rock.scale = Vector3(sc, sc, sc)
	rock.position = start - Vector3(0, bb.position.y * sc, 0)
	world.add_child(rock)
	var shed: = CPUParticles3D.new()
	shed.amount = 26
	shed.lifetime = 0.34
	shed.one_shot = true
	shed.explosiveness = 0.55
	shed.direction = Vector3(0, -1, 0)
	shed.spread = 50.0
	shed.initial_velocity_min = 0.5
	shed.initial_velocity_max = 1.6
	shed.gravity = Vector3(0, -5.0, 0)
	shed.scale_amount_min = 0.1
	shed.scale_amount_max = 0.26
	var dq: = QuadMesh.new()
	dq.size = Vector2(1, 1)
	shed.mesh = dq
	shed.material_override = _alpha_mat(_tex_dirt(), Color(0.52, 0.44, 0.33, 0.9))
	shed.position = start + Vector3(0, 0.5, 0)
	world.add_child(shed)
	shed.emitting = true
	var a: Vector3 = start + Vector3(0, 1.1, 0)
	var b: Vector3 = p1 - Vector3(0.95 * dirx, 0.0, 0) + Vector3(0, 1.0, 0)
	var ip: = Vector3(b.x, 0.0, b.z)
	var tw: = create_tween()
	tw.tween_interval(0.16 * fx_t)
	tw.tween_property(rock, "position", a, 0.26 * fx_t).set_ease(Tween.EASE_OUT)
	tw.parallel().tween_property(rock, "rotation:z", -0.16, 0.26)
	tw.tween_method( func(t: float):
		if not is_instance_valid(rock): return
		var tt: = clampf(t, 0.0, 1.0)
		rock.position = a.lerp(b, tt) + Vector3(0, sin(tt * PI) * 0.55, 0)
		rock.rotation = Vector3(tt * 7.5, tt * 4.2, -0.16 + tt * 3.0)
	, 0.0, 1.0, 0.26 * fx_t).set_ease(Tween.EASE_IN_OUT)
	tw.tween_callback( func():
		if world == null: return
		_puff(ip + Vector3(0, 0.42, 0), 1.8 * BW, 5.4 * BW, Color(0.88, 0.83, 0.72, 0.9), 0.66, _tex_puff())
		_puff(ip + Vector3(0.85 * dirx, 0.3, 0.35), 1.4 * BW, 4.8 * BW, Color(0.93, 0.89, 0.79, 0.86), 0.62, _tex_puff())
		_puff(ip + Vector3(-0.8 * dirx, 0.28, -0.35), 1.3 * BW, 4.6 * BW, Color(0.79, 0.71, 0.58, 0.85), 0.6, _tex_dirt())
		_puff(ip + Vector3(0.25 * dirx, 0.16, 0.8), 1.1 * BW, 3.8 * BW, Color(0.73, 0.64, 0.51, 0.82), 0.58, _tex_dirt())
		_puff(ip + Vector3(0.15 * dirx, 0.12, -0.8), 1.1 * BW, 3.8 * BW, Color(0.86, 0.8, 0.69, 0.8), 0.56, _tex_puff())
		_puff(ip + Vector3(0.1 * dirx, 0.62, 0.1), 0.9 * BW, 3.2 * BW, Color(0.9, 0.86, 0.76, 0.7), 0.5, _tex_puff())
		sfx("impact", -4)
		debris(ip + Vector3(0, 0.2, 0), 12, Color(0.42, 0.35, 0.27), 1.9, 2.6))
	tw.tween_property(rock, "position", b + Vector3(0.22 * dirx, -0.62, 0), 0.16 * fx_t).set_ease(Tween.EASE_IN)
	tw.parallel().tween_property(rock, "rotation:x", 9.4, 0.16)
	tw.tween_property(rock, "position", b + Vector3(0.22 * dirx, -1.35, 0), 0.13 * fx_t).set_ease(Tween.EASE_IN)
	tw.parallel().tween_property(rock, "scale", Vector3(0.001, 0.001, 0.001), 0.13 * fx_t)
	tw.tween_callback(rock.queue_free)

func scan_surface_y(ev: Node3D, x: float, z: float, rad: float) -> float:
	var best: float = -1000000000.0
	for m in ev.find_children("*", "MeshInstance3D", true, false):
		var mm: = m as MeshInstance3D
		if mm.mesh == null or not mm.visible: continue
		var gt: Transform3D = mm.global_transform
		for si in mm.mesh.get_surface_count():
			var arr: Array = mm.mesh.surface_get_arrays(si)
			var vs: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
			var idx: PackedInt32Array = arr[Mesh.ARRAY_INDEX]
			if vs.size() < 3: continue
			var cnt: int = idx.size()
			var t: int = 0
			while t + 2 < cnt:
				var a: Vector3 = gt * vs[idx[t]]
				var b: Vector3 = gt * vs[idx[t + 1]]
				var c: Vector3 = gt * vs[idx[t + 2]]
				if absf((a.x + b.x + c.x) / 3.0 - x) < rad and absf((a.z + b.z + c.z) / 3.0 - z) < rad:
					var cy: float = (a.y + b.y + c.y) / 3.0
					if cy > best: best = cy
				t += 36
	return best

func scan_pick_spot(ev: Node3D, x0: float, z0: float, radius: float, step: float) -> Vector3:

	var cells: = {}
	for m in ev.find_children("*", "MeshInstance3D", true, false):
		var mm: = m as MeshInstance3D
		if mm.mesh == null or not mm.visible: continue
		var gt: Transform3D = mm.global_transform
		for si in mm.mesh.get_surface_count():
			var arr: Array = mm.mesh.surface_get_arrays(si)
			var vs: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
			var idx: PackedInt32Array = arr[Mesh.ARRAY_INDEX]
			if vs.size() < 3: continue
			var cnt: int = idx.size()
			var t: int = 0
			while t + 2 < cnt:
				var a: Vector3 = gt * vs[idx[t]]
				var b: Vector3 = gt * vs[idx[t + 1]]
				var c: Vector3 = gt * vs[idx[t + 2]]
				var cx: float = (a.x + b.x + c.x) / 3.0
				var cz: float = (a.z + b.z + c.z) / 3.0
				if absf(cx - x0) < radius and absf(cz - z0) < radius:
					var key: = str(int(round(cx / step))) + "_" + str(int(round(cz / step)))
					var cy: float = (a.y + b.y + c.y) / 3.0
					if not cells.has(key) or float(cells[key]) < cy:
						cells[key] = cy
				t += 12
	var best: = Vector3(x0, -1000000000.0, z0)
	var bestd: float = 1000000000.0
	for key in cells.keys():
		var pr: PackedStringArray = String(key).split("_")
		var px: float = float(int(pr[0])) * step
		var pz: float = float(int(pr[1])) * step
		var py: float = float(cells[key])
		if absf(py) > 0.35: continue
		var dd: float = Vector2(px - x0, pz - z0).length()
		if dd < bestd:
			bestd = dd
			best = Vector3(px, py, pz)
	return best

func scan_dense_spot(ev: Node3D, radius: float, step: float) -> Vector3:
	var cnt: = {}
	var ysum: = {}
	for m in ev.find_children("*", "MeshInstance3D", true, false):
		var mm: = m as MeshInstance3D
		if mm.mesh == null or not mm.visible: continue
		var gt: Transform3D = mm.global_transform
		for si in mm.mesh.get_surface_count():
			var arr: Array = mm.mesh.surface_get_arrays(si)
			var vs: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
			var idx: PackedInt32Array = arr[Mesh.ARRAY_INDEX]
			if vs.size() < 3: continue
			var n: int = idx.size()
			var t: int = 0
			while t + 2 < n:
				var a: Vector3 = gt * vs[idx[t]]
				var b: Vector3 = gt * vs[idx[t + 1]]
				var c: Vector3 = gt * vs[idx[t + 2]]
				var cx: float = (a.x + b.x + c.x) / 3.0
				var cz: float = (a.z + b.z + c.z) / 3.0
				var cy: float = (a.y + b.y + c.y) / 3.0
				if absf(cx) < radius and absf(cz) < radius and absf(cy) < 0.6:
					var key: = str(int(round(cx / step))) + "_" + str(int(round(cz / step)))
					cnt[key] = int(cnt.get(key, 0)) + 1
					ysum[key] = float(ysum.get(key, 0.0)) + cy
				t += 12
	var best: = Vector3(0, -1000000000.0, 0)
	var bestscore: float = -1000000000.0
	for key in cnt.keys():
		var n2: int = int(cnt[key])
		if n2 < 15: continue
		var pr: PackedStringArray = String(key).split("_")
		var px: float = float(int(pr[0])) * step
		var pz: float = float(int(pr[1])) * step
		var py: float = float(ysum[key]) / float(n2)
		var flat: bool = true
		var wall: float = 0.0
		for dx in [-1, 0, 1]:
			for dz in [-1, 0, 1]:
				var k2: = str(int(round(px / step)) + dx) + "_" + str(int(round(pz / step)) + dz)
				if not cnt.has(k2) or int(cnt[k2]) < 8:
					flat = false
				else:
					var ny: float = float(ysum[k2]) / float(int(cnt[k2]))
					if ny > py + 1.6:
						wall = maxf(wall, ny - py)
		if not flat: continue
		var score: float = wall * 40.0 + float(n2) * 0.5 - Vector2(px, pz).length() * 1.0
		if score > bestscore:
			bestscore = score
			best = Vector3(px, py, pz)
	return best


func terrain_h(x: float, z: float) -> float:
	var coast: float = clampf((x - 26.0) / 20.0, 0.0, 1.0)
	var h: float = -9.5 * coast * coast
	var d: float = sqrt(x * x + z * z)
	var hills: float = clampf((d - 24.0) / 34.0, 0.0, 1.0)
	h += hills * (4.2 + 3.0 * sin(x * 0.09) + 2.5 * cos(z * 0.11) + 2.0 * sin((x + z) * 0.05))
	var seaward: float = clampf((30.0 - x) / 14.0, 0.0, 1.0)
	h *= seaward
	h -= 12.0 * (1.0 - seaward)
	var far: float = clampf((d - 80.0) / 70.0, 0.0, 1.0)
	h += far * far * (26.0 + 9.0 * sin(x * 0.035) + 7.0 * cos(z * 0.045)) * seaward
	h += 0.28 * sin(x * 0.6) * cos(z * 0.55) * clampf(d / 18.0, 0.0, 1.0)
	h += 0.075 * sin(x * 2.3) * cos(z * 2.1) + 0.045 * sin((x - z) * 3.7)

	return h


func build_terrain() -> Node3D:
	var root: = Node3D.new()
	root.name = "GenTerrain"
	var N: int = 128
	var S: float = 420.0
	var step: float = S / float(N)
	var verts: = PackedVector3Array()
	var cols: = PackedColorArray()
	var idx: = PackedInt32Array()
	for iz in N + 1:
		for ix in N + 1:
			var x: float = - S * 0.5 + float(ix) * step
			var z: float = - S * 0.5 + float(iz) * step
			var y: float = terrain_h(x, z)
			verts.append(Vector3(x, y, z))
			var grass: = Color(0.82, 0.9, 0.68)
			var dirt: = Color(0.95, 0.86, 0.68)
			var rock: = Color(0.8, 0.8, 0.78)
			var sand: = Color(1.0, 0.94, 0.78)
			var e: float = 0.7
			var hx: float = terrain_h(x + e, z) - terrain_h(x - e, z)
			var hz: float = terrain_h(x, z + e) - terrain_h(x, z - e)
			var slope: float = sqrt(hx * hx + hz * hz) / (2.0 * e)
			var c: = grass.lerp(dirt, clampf((y - 0.4) / 5.5, 0.0, 1.0))
			c = c.lerp(rock, clampf((slope - 0.4) / 0.55, 0.0, 1.0))
			if y < -1.0:
				c = c.lerp(sand, clampf((-1.0 - y) / 2.5, 0.0, 1.0))
			var j: float = 0.94 + 0.12 * (0.5 + 0.5 * sin(x * 3.1 + z * 2.7))
			c = Color(c.r * j, c.g * j, c.b * j)
			cols.append(c)
	for iz in N:
		for ix in N:
			var i0: int = iz * (N + 1) + ix
			var i1: int = i0 + 1
			var i2: int = i0 + (N + 1)
			var i3: int = i2 + 1
			idx.append(i0);idx.append(i1);idx.append(i2)
			idx.append(i1);idx.append(i3);idx.append(i2)
	var st: = SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in verts.size():
		st.set_color(cols[i])
		st.set_uv(Vector2(verts[i].x, verts[i].z) / 2.75)
		st.add_vertex(verts[i])
	for i in idx.size():
		st.add_index(idx[i])
	st.generate_normals()
	var mesh: ArrayMesh = st.commit()
	var mat: = make_ground_material()
	var mi: = MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = mat
	root.add_child(mi)
	build_content(root)
	print("GEN terrain tris=", idx.size() / 3)
	return root


func mat_stone(c: Color) -> StandardMaterial3D:
	var m: = StandardMaterial3D.new()
	m.albedo_color = c
	m.roughness = 0.92
	m.specular = 0.12
	return m


func build_content(root: Node3D) -> void :
	var rng: = RandomNumberGenerator.new()
	rng.seed = 11
	var rocks: Array = ["res://env/pr/rock_07/rock_07.gltf", "res://env/pr/rock_09/rock_09.gltf", "res://env/pr/boulder_01/boulder_01.gltf"]
	var trees: Array = ["res://env/pr/dead_tree_trunk/dead_tree_trunk.gltf", "res://env/pr/dead_tree_trunk_02/dead_tree_trunk_02.gltf"]
	var placed: int = 0
	for i in 12:
		var x: float = 5.0 - float(i) * 3.6 + (rng.randf() - 0.5) * 1.6
		var pz: float = 1.4 * sin(x * 0.075)
		var side: float = -1.0 if rng.randf() < 0.5 else 1.0
		var z: float = pz + side * (7.0 + 10.0 * rng.randf() * rng.randf())
		var path: String = String(rocks[rng.randi() % rocks.size()])
		var ps: PackedScene = load(path)
		if ps == null:
			print("PROPMISS ", path)
			continue
		var n2: Node3D = ps.instantiate()
		var sc: float = 0.45 + 0.75 * rng.randf()
		n2.scale = Vector3(sc, sc, sc)
		n2.position = Vector3(x, terrain_h(x, z) - 0.28 * sc, z)
		n2.rotation.y = rng.randf() * 6.28
		root.add_child(n2)
		placed += 1
	for i in 5:
		var x2: float = 2.0 - float(i) * 7.0 + (rng.randf() - 0.5) * 2.0
		var pz2: float = 1.4 * sin(x2 * 0.075)
		var side2: float = -1.0 if i % 2 == 0 else 1.0
		var z2: float = pz2 + side2 * (8.0 + 7.0 * rng.randf())
		var ps2: PackedScene = load(String(trees[rng.randi() % trees.size()]))
		if ps2 == null:
			print("PROPMISS tree")
			continue
		var t2: Node3D = ps2.instantiate()
		var sc2: float = 0.8 + 0.6 * rng.randf()
		t2.scale = Vector3(sc2, sc2, sc2)
		t2.position = Vector3(x2, terrain_h(x2, z2) - 0.15 * sc2, z2)
		t2.rotation.y = rng.randf() * 6.28
		root.add_child(t2)
		placed += 1
	print("GEN props placed=", placed)

	var gx: float = -26.0
	var gz: float = 1.4 * sin(gx * 0.075)
	var gy: float = terrain_h(gx, gz)
	var gs: float = 1.15
	var gate_root: = Node3D.new()
	gate_root.position = Vector3(gx, gy, gz)
	root.add_child(gate_root)
	var gate_parts: Array = [] if castle_flag else [
		["wall_arched", 0.0], 
		["pillar", -2.6], ["pillar", 2.6], 
		["wall", -5.0], ["wall", 5.0]
	]
	var boxes: Array = []
	for part in gate_parts:
		var nm3: String = String(part[0])
		var gps: PackedScene = load("res://m2d/%s.gltf.glb" % nm3)
		if gps == null:
			print("GATEMISS ", nm3)
			continue
		var gn2: Node3D = gps.instantiate()
		gn2.scale = Vector3(gs, gs, gs)
		gn2.rotation.y = PI * 0.5
		gn2.position = Vector3(0.0, 0.0, float(part[1]))
		gate_root.add_child(gn2)
		var tx: Texture2D = load("res://m2d/%s_dungeon_texture.png" % nm3)
		print("GATETEX ", nm3, " tex=", tx != null)
		for m4 in gn2.find_children("*", "MeshInstance3D", true, false):
			var mm4: = m4 as MeshInstance3D
			if tx != null:
				var sm4: = StandardMaterial3D.new()
				sm4.albedo_texture = tx
				sm4.roughness = 0.92
				sm4.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
				sm4.uv1_triplanar = false
				sm4.albedo_color = Color(0.52, 0.46, 0.39)
				if mm4.mesh != null and mm4.mesh.get_surface_count() > 0:
					var arr9: Array = mm4.mesh.surface_get_arrays(0)
					var uv9 = arr9[Mesh.ARRAY_TEX_UV]
					var uvct: int = -1
					if uv9 != null:
						uvct = (uv9 as PackedVector2Array).size()
					print("GATEUV ", nm3, " uvs=", uvct)
				mm4.material_override = sm4
				if mm4.mesh != null and mm4.mesh.get_surface_count() > 0:
					mm4.set_surface_override_material(0, sm4)
			boxes.append(gn2.transform * (mm4.transform * mm4.get_aabb()))
	var gab: = AABB()
	var gf4: = true
	for b4 in boxes:
		gab = b4 if gf4 else gab.merge(b4)
		gf4 = false
	var cx: float = (gab.position.x + gab.end.x) * 0.5
	var cz: float = (gab.position.z + gab.end.z) * 0.5
	var miny: float = gab.position.y
	for ch in gate_root.get_children():
		(ch as Node3D).position -= Vector3(cx, miny, cz)

	for twz in ([] if castle_flag else [-8.2, 8.2]):
		var tcz: float = gz + twz
		var tgy: float = terrain_h(gx, tcz)
		for lvl in 2:
			for side4 in 4:
				var twps: PackedScene = load("res://m2d/wall.gltf.glb")
				if twps == null:
					print("TOWERMISS")
					continue
				var tw: Node3D = twps.instantiate()
				tw.scale = Vector3(gs, gs, gs)
				var rad: float = 2.3 * gs
				var wx4: float = gx
				var wz4: float = tcz
				if side4 == 0:
					tw.rotation.y = PI * 0.5
					wx4 = gx - rad
				elif side4 == 1:
					tw.rotation.y = PI * 0.5
					wx4 = gx + rad
				elif side4 == 2:
					tw.rotation.y = 0.0
					wz4 = tcz - rad
				else:
					tw.rotation.y = 0.0
					wz4 = tcz + rad
				root.add_child(tw)
				var tab: = AABB()
				var tf4: = true
				for m7 in tw.find_children("*", "MeshInstance3D", true, false):
					var mm7: = m7 as MeshInstance3D
					var bb7: AABB = mm7.transform * mm7.get_aabb()
					tab = bb7 if tf4 else tab.merge(bb7)
					tf4 = false
					var tx7: Texture2D = load("res://m2d/wall_dungeon_texture.png")
					if tx7 != null:
						var sm7: = StandardMaterial3D.new()
						sm7.albedo_texture = tx7
						sm7.roughness = 0.92
						sm7.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
						sm7.albedo_color = Color(0.52, 0.46, 0.39)
						mm7.material_override = sm7
				tw.position = Vector3(wx4, tgy - 0.8 + float(lvl) * 4.6 * gs - tab.position.y, wz4)
		print("TOWERS at z=", gz - 8.2, " and ", gz + 8.2)

	for wing in ([] if castle_flag else [-12.6, -17.2, -21.8, 12.6, 17.2, 21.8]):
		var wps: PackedScene = load("res://m2d/wall.gltf.glb")
		if wps == null:
			print("WINGMISS")
			continue
		var wn2: Node3D = wps.instantiate()
		wn2.scale = Vector3(gs, gs, gs)
		wn2.rotation.y = PI * 0.5
		root.add_child(wn2)
		var wab: = AABB()
		var wf2: = true
		for m6 in wn2.find_children("*", "MeshInstance3D", true, false):
			var mm6: = m6 as MeshInstance3D
			var bb6: AABB = mm6.transform * mm6.get_aabb()
			wab = bb6 if wf2 else wab.merge(bb6)
			wf2 = false
			var tx6: Texture2D = load("res://m2d/wall_dungeon_texture.png")
			if tx6 != null:
				var sm6: = StandardMaterial3D.new()
				sm6.albedo_texture = tx6
				sm6.roughness = 0.92
				sm6.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
				sm6.albedo_color = Color(0.52, 0.46, 0.39)
				mm6.material_override = sm6
		var wz2: float = gz + float(wing)
		var wgy: float = terrain_h(gx, wz2) - 0.85
		wn2.position = Vector3(gx, wgy - wab.position.y, wz2)
		print("WING z=", wz2, " ground=", terrain_h(gx, wz2), " base=", wn2.position.y + wab.position.y, " top=", wn2.position.y + wab.end.y)

	var patch: = MeshInstance3D.new()
	var pam: = ArrayMesh.new()
	var pv: = PackedVector3Array()
	var pn: = PackedVector3Array()
	var pc: = PackedColorArray()
	var pidx: = PackedInt32Array()
	var pnx: int = 26
	var pnz: int = 14
	var px0: float = gx + 0.4
	var px1: float = gx + 13.0
	var pz0: float = gz - 4.2
	var pz1: float = gz + 4.2
	for pi in pnx:
		var fx2: float = float(pi) / float(pnx - 1)
		var wx2: float = lerpf(px0, px1, fx2)
		for pj in pnz:
			var fz2: float = float(pj) / float(pnz - 1)
			var wz3: float = lerpf(pz0, pz1, fz2)
			pv.append(Vector3(wx2, terrain_h(wx2, wz3) + 0.14, wz3))
			pn.append(Vector3.UP)
			var dz2: float = absf(wz3 - gz) / 4.2
			var ax2: float = 1.0 - smoothstep(0.35, 1.0, fx2)
			var az2: float = 1.0 - smoothstep(0.4, 1.0, dz2)
			pc.append(Color(1.0, 1.0, 1.0, clampf(ax2 * az2, 0.0, 1.0)))
	for pi in pnx - 1:
		for pj in pnz - 1:
			var v0: int = pi * pnz + pj
			var v1: int = v0 + pnz
			pidx.append_array([v0, v1, v0 + 1, v1, v1 + 1, v0 + 1])
	var parr: Array = []
	parr.resize(Mesh.ARRAY_MAX)
	parr[Mesh.ARRAY_VERTEX] = pv
	parr[Mesh.ARRAY_NORMAL] = pn
	parr[Mesh.ARRAY_COLOR] = pc
	parr[Mesh.ARRAY_INDEX] = pidx
	pam.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, parr)
	patch.mesh = pam
	var psh: = Shader.new()
	psh.code = "\nshader_type spatial;\nrender_mode blend_mix, depth_draw_never, cull_disabled;\nvarying vec4 vc;\nvoid vertex() { vc = COLOR; }\nvoid fragment() {\n\tALBEDO = vec3(0.88, 0.78, 0.62);\n\tALPHA = vc.a;\n\tROUGHNESS = 0.97;\n\tSPECULAR = 0.05;\n}\n"











	var psm: = ShaderMaterial.new()
	psm.shader = psh
	patch.material_override = psm
	patch.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(patch)
	print("WORN patch verts=", pv.size(), " span x=", px0, "..", px1)
	for si3 in 26:
		var sx3: float = gx + 1.2 + 11.0 * rng.randf()
		var sz3: float = gz + (rng.randf() - 0.5) * 5.2
		var sps: PackedScene = load(String(rocks[rng.randi() % rocks.size()]))
		if sps == null: continue
		var sn3: Node3D = sps.instantiate()
		var ssc: float = 0.18 + 0.3 * rng.randf()
		sn3.scale = Vector3(ssc, ssc, ssc)
		sn3.position = Vector3(sx3, terrain_h(sx3, sz3) - 0.02, sz3)
		sn3.rotation.y = rng.randf() * 6.28
		root.add_child(sn3)
	if castle_flag:
		var cst: Node3D = load_model_scene("res://env/fortress.glb")
		if cst != null:
			cst.scale = Vector3.ONE
			root.add_child(cst)
			var cab2: = AABB()
			var cf6: = true
			for m9 in cst.find_children("*", "MeshInstance3D", true, false):
				var b9: AABB = (m9 as MeshInstance3D).transform * (m9 as MeshInstance3D).get_aabb()
				cab2 = b9 if cf6 else cab2.merge(b9)
				cf6 = false
			var cs: float = 1.25
			cst.scale = Vector3(cs, cs, cs)
			cst.rotation.y = PI * 0.5

			var lc: Vector3 = cab2.get_center() * cs
			var rc: = Vector3(lc.z, lc.y, - lc.x)
			var wsz: = Vector3(cab2.size.z * cs, cab2.size.y * cs, cab2.size.x * cs)
			var want: = Vector3(gx + 1.5 - wsz.x * 0.5, terrain_h(gx, gz) - 0.8 + wsz.y * 0.5, gz)
			cst.position = want - rc
			print("CASTLE raw=", cab2.size, " world=", wsz, " pos=", cst.position, " scale=", cs)
	gate_pos = Vector3(gx, gy, gz)
	print("GATEBOX centre=", Vector3(cx, 0.0, cz), " size=", gab.size, " miny=", miny)


	var guard_paths: Array = ["res://nc/old_king.glb", "res://nc/knight_cape.glb"]
	for i in 2:
		var gsp: PackedScene = load(String(guard_paths[i]))
		if gsp == null:
			print("GUARDMISS ", guard_paths[i])
			continue
		var gu: Node3D = gsp.instantiate()
		if i == 0:

			gu.scale = Vector3(0.7, 0.7, 0.7)
		if i == 0:
			for ap9 in gu.find_children("*", "AnimationPlayer", true, false):
				var apn2: = ap9 as AnimationPlayer
				var pick9: String = ""
				for cn9 in apn2.get_animation_list():
					if String(cn9).to_lower().contains("idle"):
						pick9 = String(cn9)
						break
				if pick9 != "":
					var an9: Animation = apn2.get_animation(pick9)
					if an9 != null: an9.loop_mode = Animation.LOOP_LINEAR
					apn2.play(pick9)
					print("GUARDIDLE ", pick9, " clips=", apn2.get_animation_list())
				else:
					print("GUARDIDLE none clips=", apn2.get_animation_list())
		gu.position = Vector3(gx + 2.6, gy + (0.48 if i == 0 else 0.0), gz + (-1.15 if i == 0 else 1.15))
		gu.rotation.y = PI * 0.5 if i == 0 else PI * 0.5 - 0.2
		root.add_child(gu)
		guard_nodes.append(gu)
		guard_base.append(gu.position)
		print("GEN guard ", i, " at ", gu.position, " yaw=", gu.rotation.y)
	print("GEN props placed=", placed)


func anim_pick(ap: AnimationPlayer, want: String) -> String:
	if ap == null: return ""
	for nm in ap.get_animation_list():
		if String(nm).to_lower().contains(want): return String(nm)
	for lk in ap.get_animation_library_list():
		var lb: AnimationLibrary = ap.get_animation_library(lk)
		if lb == null: continue
		for nm in lb.get_animation_list():
			if String(nm).to_lower().contains(want):
				return String(nm) if String(lk) == "" else String(lk) + "/" + String(nm)
	return ""


func _img(path: String) -> Texture2D:
	var t3: Variant = load(path)
	if t3 is Texture2D: return t3
	var im: = Image.new()
	if im.load(path) != OK:
		print("TEXMISS ", path)
		return null
	return ImageTexture.create_from_image(im)


func make_ground_material() -> ShaderMaterial:
	var sh: = Shader.new()
	sh.code = "\nshader_type spatial;\nrender_mode cull_disabled;\nuniform sampler2D grass_tex : source_color, filter_linear_mipmap, repeat_enable;\nuniform sampler2D grass_nrm : hint_normal, filter_linear_mipmap, repeat_enable;\nuniform sampler2D dirt_tex : source_color, filter_linear_mipmap, repeat_enable;\nuniform sampler2D rock_tex : source_color, filter_linear_mipmap, repeat_enable;\nuniform float uv_scale = 0.34;\nvarying vec3 wpos;\nvarying vec3 wnrm;\nvoid vertex() {\n\twpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;\n\twnrm = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);\n}\nvoid fragment() {\n\tvec2 uv = wpos.xz * uv_scale;\n\tfloat slope = 1.0 - clamp(wnrm.y, 0.0, 1.0);\n\tvec3 g = texture(dirt_tex, uv).rgb;\n\tvec3 d = texture(dirt_tex, uv * 1.7).rgb * 1.22;\n\tvec3 r = texture(rock_tex, uv * 1.4).rgb;\n\tfloat pz = 1.4 * sin(wpos.x * 0.075);\n\tfloat pd = abs(wpos.z - pz);\n\tfloat path = 1.0 - smoothstep(0.75, 1.55, pd);\n\tfloat rockm = max(smoothstep(0.10, 0.30, slope), smoothstep(3.5, 9.0, wpos.y));\n\tfloat grain = texture(grass_tex, uv * 0.13).r;\n\tfloat blend = clamp(path * 1.15 + (grain - 0.5) * 0.25, 0.0, 1.0);\n\tvec3 col = mix(g, d, blend);\n\tcol = mix(col, r, rockm);\n\tALBEDO = col;\n\tNORMAL_MAP = texture(grass_nrm, uv).rgb;\n\tROUGHNESS = 0.95;\n\tSPECULAR = 0.12;\n}\n"

































	var sm: = ShaderMaterial.new()
	sm.shader = sh
	var gt: Texture2D = _img("/tmp/sc/tex/grass_c.jpg")
	var gn: Texture2D = _img("/tmp/sc/tex/dirt_n.jpg")
	var dt: Texture2D = _img("/tmp/sc/tex/Ground054/Ground054_1K-JPG_Color.jpg")
	var rt: Texture2D = _img("/tmp/sc/tex/Rock030/Rock030_1K-JPG_Color.jpg")
	if dt != null: sm.set_shader_parameter("grass_tex", dt)
	if gn != null: sm.set_shader_parameter("grass_nrm", gn)
	if dt != null: sm.set_shader_parameter("dirt_tex", dt)
	if rt != null: sm.set_shader_parameter("rock_tex", rt)
	print("TEX blend grass=", gt != null, " dirt=", dt != null, " rock=", rt != null)
	return sm
