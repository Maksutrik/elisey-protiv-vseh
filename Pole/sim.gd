extends Node2D
const NAMES = ["Елисей","Владимир","Тимур","Денис","Лёва","Иван","Виталий","Серёга","Димарик","Папа Димарика"]
const HINT = ["","Сбей голубей до четвёртого призыва","Собери 12 красных каблуков","G   •   Бабушка убирает лужи и газ","E   •   Прекрати огонь на 18 с ради телефона","После двух залпов жди три рывка","Уничтожь биты и охрану","Уходи от микрофона и нот","Маленький, но не один","Бей по рукам и ботинкам. Уклоняйся от танков!"]
const TITLES = ["Лук","Сабля","Мушкет","Гром","Кроссовки","Сердце","Магнит","Точность","Шаурма","Аура Володи","Плюшевый голубь","Каблук","Клавиатура","Очки","Тёплая мина","Гугл Пиксель","Бутылка китайского пойла","Длинное пальто","Кольца с wb","Тёплая кофта","Брелок","Студийный микрофон"]
const DESC = ["Стреляет в ближайших врагов","Круговой удар рядом с тобой","Пробивает строй по прямой","Молния бьёт по группе","+6% к скорости бега","+20 к запасу здоровья","+32 к радиусу сбора","+10% ко всему урону","Восстановить 45 здоровья","Ядовитый круг вокруг тебя","Прыгает на врагов сам","Q   Удар по площади каждые 60 с","Вращается и бьёт на ходу","+30% к дальности стрельбы","Оставляешь взрывные ловушки","Электрощит снижает урон на 26%","R   Полное лечение каждые 40 с","+14% к скорости и −12% урона","+15% ко всему урону","Получаешь на 24% меньше урона","Навсегда останется в коллекции","Ударная волна каждые 4 секунды"]
const CHARMS = ["Пандочка","Электронка","Красный болид","Синяя гонка","Золотое купе","Баскетбол","Футбол"]
const BONUS = ["+8 здоровья","+2% урона","+5% скорости","−5% к откату рывка","+12 к сбору","+3% дальности","−3% урона по тебе"]
const DROPS = [[],[9,10],[11,12],[13,14],[16],[17,18],[19,20],[21],[],[]]
const PHASES = 15
const BOSS_HP = [0,15800,12,28500,32000,42000,40500,12800,690,26500]
const PACK_SIZE = [0,5,6,7,8]
const MOB_HP = [0,25,53,85,116]
const MOB_GROWTH = [0,1.8,2.4,2.8,3.2]
# A card is identified by its branch and its exact step. A picked step is never dealt again.
const CARDS = [
	[["Лук","Стартовое оружие"],["Охотничий наконечник","Урон стрелы растёт с 14 до 20"],["Двойной выстрел","Вторая стрела в залпе"],["Быстрая тетива","Перерыв между залпами сокращается до 0,52 с"],["Соколиный глаз","Три стрелы в залпе, дальность +30"]],
	[["Сабля","Круговой удар рядом с тобой"],["Длинный клинок","Радиус удара растёт с 46 до 60"],["Заточка","Урон сабли растёт с 21 до 34"],["Лёгкая рукоять","Удар каждые 0,78 с"],["Вихрь","Радиус 69, урон 46"]],
	[["Мушкет","Пуля пробивает весь строй"],["Пороховой заряд","Урон пули растёт с 34 до 49"],["Длинный ствол","Линия огня шире, дальность +40"],["Быстрый затвор","Выстрел каждые 1,08 с"],["Картечь","Урон пули 72, ширина выстрела +10"]],
	[["Гром","Молния бьёт по группе врагов"],["Грозовая туча","Радиус взрыва растёт с 36 до 49"],["Высокое напряжение","Урон молнии растёт с 28 до 50"],["Проводник","Разряд каждые 1,55 с"],["Буря","Радиус 60, урон 70"]],
	[["Кроссовки","+5% к скорости бега"],["Пружины","Рывок заряжается на 0,18 с быстрее"],["Второе дыхание","+5% скорости, рывок защищает на 0,06 с дольше"]],
	[["Сердце","+15 к запасу здоровья и лечению при выборе"],["Аптечка","Сердца на поле лечат на 5 больше"],["Закалка","+20 к запасу здоровья с восстановлением"],["Стойкость","Получаешь на 8% меньше урона"]],
	[["Магнит","+24 к радиусу сбора"],["Притяжение","Кристаллы летят к тебе вдвое быстрее"],["Поле сбора","Радиус сбора увеличен ещё на 40"]],
	[["Точность","+6% ко всему урону"],["Слабое место","+10% урона по боссам"],["Острый взгляд","+12% дальности для стрел, пуль и молний"],["Без пощады","+15% урона по целям ниже половины здоровья"],["Меткий удар","Бонус ко всему урону растёт с 6% до 14%"]]
]
const ZONE = Vector2(768,512)
const MID = Vector2(320,180)
const LO = Vector2(114,122)
const HI = Vector2(1422,908)
const DATA = "user://pole_v1.json"
var state="menu"
const PAIRS=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]]
const SYNERGY=["Веер клинков","Сквозной залп","Цепная молния","Картечь в упор","Грозовой круг","Громовая пуля"]
const SYNERGY_INFO=["Пять лучей в сторону цели","Три параллельных выстрела","Разряд по четырём целям","Удар вокруг героя с отбрасыванием","Кольцо молний вокруг героя","Мощный взрыв в точке попадания"]
var adds=[]
var waves=[]
var calls=3
var granny=0.0
var shame=0.0
var peace=0.0
var slow=0.0
var burst=0.0
var expand=0.0
var bird_count=0
var rap_stage=1
var combo=0
var origin_pos=ZONE
var landing=ZONE
var flock=ZONE
var synergies=[]
var combo_time=2.0
var combo_index=0
var rap_player=null
func refresh_synergies():
	for i in PAIRS.size():
		if i not in synergies and weapons[PAIRS[i][0]]>=3 and weapons[PAIRS[i][1]]>=3:
			synergies.append(i)
			say("Связка   •   "+SYNERGY[i],2.7)
func synergy(dt,targets,p):
	combo_time-=dt
	if combo_time>0 or not synergies.size() or hero.distance_to(p)>240:return
	var id=synergies[combo_index%synergies.size()]
	combo_index+=1
	combo_time=3.85-.24*synergies.size()
	var dir=hero.direction_to(p)
	match id:
		0,1:
			for i in range(-2,3) if id==0 else range(-1,2):
				var u=hero if id==0 else hero+dir.orthogonal()*i*23
				var v=u+dir.rotated(i*.29 if id==0 else 0)*247
				fx("beam",u,v,.19,Color("ffdc87"))
				for m in targets:
					if Geometry2D.get_closest_point_to_segment(m.p,u,v).distance_to(m.p)<11:strike(m,51)
		2:
			var pool=targets.duplicate()
			var here=hero
			for i in 4:
				if pool.is_empty():break
				var near=pool[0]
				for z in pool:
					if here.distance_squared_to(z.p)<here.distance_squared_to(near.p):near=z
				if i>0 and here.distance_to(near.p)>139:break
				pool.erase(near)
				fx("beam",here,near.p,.28,Color.AQUA)
				strike(near,78)
				here=near.p
		3:
			aoe(hero,98,93)
			for m in mobs:
				if m.p.distance_to(hero)<98:m.p=(m.p+hero.direction_to(m.p)*52).clamp(LO,HI)
			fx("slash",hero,Vector2(98,0),.36,Color.GOLD)
		4:
			for j in 6:
				var pos=hero+Vector2.from_angle(j*TAU/6)*68
				fx("bolt",pos,Vector2(44,0),.29,Color.AQUA)
				aoe(pos,44,55)
		5:
			fx("beam",hero,p,.22,Color("ffc6fa"))
			fx("bolt",p,Vector2(83,0),.36,Color("ffc6fa"))
			aoe(p,83,115)
func special_motion(m,dt,delta):
	var aim=delta.normalized()
	var dist=delta.length()
	var kind=m.type
	if m.get("stun",0)>0:
		m.stun-=dt
		return Vector2.ZERO
	if kind in [0,1,7]:
		return aim.rotated(sin(beat*4+m.speed)*[.34,.74,0,0,0,0,0,1.08][kind])
	if kind in [2,6,12]:
		if m.cd<0 and dist<196:
			m.lock=aim
			m.cd=3.95
		if m.has("lock"):
			if m.cd>3.36:return Vector2.ZERO
			if m.cd>2.95:return m.lock*(4.2 if kind!=12 else 3.2)
		return aim
	if kind in [3,9]:
		if m.cd<=0:
			m.cd=3.2
			zone(m.p,18,.74,2.2,10,"acid" if kind==3 else "blast")
		return aim
	if kind==4:
		if m.cd<=0:
			m.cd=3
			m.shield=1.1
		m.shield=max(0,m.get("shield",0)-dt)
	if kind in [5,8,11]:
		if m.cd<=0 and dist<215:
			m.cd=4.3
			if kind==8:zone(hero,24,.94,.33,15,"shell")
			else:
				for i in range(-1,2) if kind==11 else [0]:
					enemy_shot(m.p,aim.rotated(i*.29)*127,9+wave*2)
		if dist<148 and mobs.size()>3:return aim.rotated(1.33)*.51
	if kind==10 and dist<105:return aim*1.73
	if kind==13 and m.cd<=0:
		m.cd=3.2
		for z in mobs:
			if z.hp>0 and z.type!=13 and z.p.distance_to(m.p)<87:
				z.hp=min(z.max,z.hp+z.max*.23)
				fx("beam",m.p,z.p,.25,Color.GREEN)
	if kind==14 and m.cd<=0:
		m.cd=4.4
		zone(hero,36,.88,.4,0,"slow")
	if kind==15 and dist<72 and m.cd<=0:
		zone(m.p,56,.79,.27,20,"shell")
		m.hp=0
	return aim

var ceasefire=false
var current_time=0.0
var clock=0.0
var elapsed=0.0
var stage=0.0
var wave=1
var spawn=0.0
var round_no=0
var packs_total=0
var packs_sent=0
var pack_angle=0.0
var phase_total=0
var between=-1.0
var last_pick=-1
var furious=false
var charge_warning=-1.0
var rush_dir=Vector2.ZERO
var rush_start=Vector2.ZERO
var boss=0
var practice=false
var testing=false
var seen=[]
var charms=[]
var beaten=[]
var sound=true
var best=0
var hero=ZONE
var camera=ZONE-MID
var face=1
var moving=false
var health=100.0
var maximum=100.0
var inv=0.0
var dash=0.0
var cooldown=0.0
var heading=Vector2.RIGHT
var push=Vector2.ZERO
var captured=0.0
var xp=0
var level=1
var kills=0
var items=[]
var choices=[]
var new_charm=0
var weapons=[1,0,0,0,0,0,0,0]
var timers=[]
var mobs=[]
var gems=[]
var shots=[]
var zones=[]
var effects=[]
var tokens=[]
var ads=[]
var ad_time=0.0
var bp=Vector2.ZERO
var bv=Vector2.ZERO
var bh=1.0
var bmax=1.0
var action=""
var wait=0.0
var phase=0
var next=0.0
var volley=0.0
var rage=false
var carrying=false
var flash=0.0
var notice=""
var note_time=0.0
var shake=0.0
var beat=0.0
var damage=1.0
var music=AudioStreamPlayer.new()
var clips={}
var audio_pool=[]
var hit_clock=0.0
var freeze=false
func audio_init():
	add_child(music)
	for n in ["field","dance","ivan","girl","laugh","hit","dash","level","rap"]:
		clips[n]=load("res://audio/"+n+".ogg")
	clips.field.loop=true
	for i in 12:
		var s=AudioStreamPlayer.new()
		add_child(s)
		audio_pool.append(s)
	track("field")
func track(n):
	if testing or clips.is_empty():return
	music.stream=clips[n]
	music.volume_db=-14 if n=="field" else -6
	music.play()
func sfx(n):
	if testing or not sound or clips.is_empty():return
	if n=="hit" and hit_clock>0:return
	if n=="hit":hit_clock=.19
	if n=="girl":
		for player in audio_pool:
			if player.playing and player.stream==clips.girl:return
	for s in audio_pool:
		if not s.playing and (s!=rap_player or n=="rap"):
			s.stream=clips[n]
			if n=="rap":rap_player=s
			s.volume_db={"rap":-6,"hit":-18,"dash":-11,"level":-13,"laugh":-7}.get(n,0)
			s.play()
			break
func save_data():
	if testing:return
	var file=FileAccess.open(DATA,FileAccess.WRITE)
	if file:file.store_string(JSON.stringify([seen,charms,beaten,best,sound,3]))
func read_data():
	if not FileAccess.file_exists(DATA):return
	var v=JSON.parse_string(FileAccess.get_file_as_string(DATA))
	if v is Array and v.size() in [5,6]:
		for i in v[0]:
			if v.size()==6 or int(i) not in [7,9]:seen.append(int(i))
		for i in v[1]:charms.append(int(i))
		for i in v[2]:
			if v.size()==6 or int(i) not in [7,9]:beaten.append(int(i))
		best=int(v[3])
		sound=v[4]
func say(t,d=2.3):
	notice=t
	note_time=d
func change(s):
	state=s
	stage=0.0
func menu():
	if state=="credits":track("field")
	change("menu")
	boss=0
	note_time=0
func begin(which=0):
	practice=which!=0
	wave=1
	level=1
	xp=0
	kills=0
	elapsed=0
	items=[]
	synergies=[]
	combo_index=0
	combo_time=2
	last_pick=-1
	choices=[]
	weapons=[1,0,0,0,0,0,0,0]
	maximum=108 if 0 in charms else 100
	timers=[]
	timers.resize(12)
	timers.fill(0.0)
	if practice:
		wave=[1,1,1,2,2,3,3,1,4,4][which]
		weapons=[[3,3,2,2,1,1,0,1],[4,4,3,3,2,3,1,2],[5,5,5,4,3,3,2,4],[5,5,5,5,3,4,3,5]][wave-1].duplicate()
		maximum+=15 if wave==1 else 35
		level=weapons.reduce(func(a,b):return a+b,0)
	health=maximum
	start_wave()
	if practice:
		refresh_synergies()
		start_boss(which)
func clean():
	if rap_player and rap_player.stream==clips.rap:rap_player.stop()
	adds=[]
	waves=[]
	calls=3
	granny=0
	shame=0
	peace=0
	ceasefire=false
	slow=0
	burst=0
	expand=0
	bird_count=0
	rap_stage=1
	combo=0
	phase=0
	mobs.clear()
	gems.clear()
	shots.clear()
	zones.clear()
	effects.clear()
	tokens.clear()
	ads.clear()
	hero=ZONE
	camera=hero-MID
	push=Vector2.ZERO
	inv=.9
	dash=0
	captured=0
	cooldown=0
	shake=0
	note_time=0
	flash=0
	moving=false
func start_wave():
	clean()
	set_action("",0)
	change("play")
	clock=0
	boss=0
	start_phase(1)
	charge_warning=-1
	health=min(maximum,health+35)
	say("Последняя волна, что то приближается...." if wave==4 else ["","Волна 1   •   Луговая шпана","Волна 2   •   Костяной патруль","Волна 3   •   Орда шаманов"][wave],3)
func start_boss(i):
	clean()
	change("play")
	boss=i
	clock=0
	bp=hero+Vector2(157,0)
	bv=Vector2.LEFT
	bmax=BOSS_HP[i]
	furious=true
	bh=bmax
	health=min(maximum,health+40)
	rage=false
	phase=0
	next=1
	volley=1.3
	carrying=false
	set_action("follow",1.3)
	if not practice and i not in seen:
		seen.append(i)
		save_data()
	if i==2:
		for k in 3:drop_token()
	if i==5:sfx("ivan")
	say(NAMES[i],1.6)
func set_action(a,t):
	action=a
	wait=t
func drop_token():
	tokens.append((hero+Vector2.from_angle(randf()*TAU)*randf_range(105,193)).clamp(LO,HI))
func victory(phone=false):
	if practice:
		change("trained")
		return
	best=max(best,kills)
	if boss not in beaten:beaten.append(boss)
	save_data()
	if boss==9:
		change("credits")
		track("dance")
		return
	if phone:
		items.append(15)
		next_wave()
		say("Получен Гугл Пиксель   •   Щит включён",3)
		return
	choices=DROPS[boss].duplicate()
	if boss==6:
		var pool=[]
		for j in 7:
			if j not in charms:pool.append(j)
		if pool.is_empty():choices.erase(20)
		else:new_charm=pool.pick_random()
	change("loot")
	sfx("level")
func next_wave():
	wave+=1
	start_wave()
func need():return 8+level*6
func card_title(id):return CARDS[id][weapons[id]][0]
func card_description(id):return CARDS[id][weapons[id]][1]
func upgrade():
	xp-=need()
	var options=[]
	var other=[]
	for j in CARDS.size():
		if weapons[j]>=CARDS[j].size():continue
		if j==last_pick:other.append(j)
		else:options.append(j)
	if options.is_empty() and other.is_empty():
		health=min(maximum,health+12)
		say("Все навыки открыты   •   +12 здоровья",1.7)
		return
	level+=1
	options.shuffle()
	# The first level must offer at least one way to hit a group.
	if level==2 and not options.slice(0,3).any(func(j):return j in [1,2,3]):
		var j=randi_range(1,3)
		options.erase(j)
		options.push_front(j)
	choices=options.slice(0,3)
	if choices.size()<3:choices.append_array(other)
	change("upgrade")
	sfx("level")
func choose(i):
	if i<0 or i>=choices.size():return
	var id=choices[i]
	if state=="upgrade":
		if weapons[id]>=CARDS[id].size():return
		weapons[id]+=1
		refresh_synergies()
		last_pick=id
		if id==5 and weapons[5] in [1,3]:
			var extra=15 if weapons[5]==1 else 20
			maximum+=extra
			health+=extra
		change("play")
	elif state=="loot":
		if id==20:
			charms.append(new_charm)
			save_data()
		else:items.append(id)
		next_wave()
func fx(k,p,q,t,col=Color.WHITE):
	effects.append({"k":k,"p":p,"q":q,"life":t,"total":t,"col":col})
func hurt(a):
	if inv>0 or state!="play":return
	var mult=(.74 if 15 in items else 1.0)*(.88 if 17 in items else 1.0)*(.76 if 19 in items else 1.0)*(.97 if 6 in charms else 1.0)
	health-=a*(.75 if boss==3 and shame>0 else 1.0)*mult*(.92 if weapons[5]>=4 else 1.0)*(1.32 if boss else 1.0)
	inv=.76
	shake=.19
	sfx("hit")
	if health<=0:
		health=0
		if not practice:
			best=max(kills,best)
			save_data()
		change("dead")
	elif boss==1 and randf()<.1:popup()
func popup():
	ads=[]
	for i in 5:ad()
	ad_time=3.0
	change("ads")
func ad():
	ads.append([Vector2(randi_range(36,406),randi_range(70,254)),randi_range(0,5)])
func enemy_shot(p,v,dmg,k=0):
	shots.append({"p":p,"v":v,"damage":dmg,"t":5.0,"k":k})
func zone(p,r,delay,life,dmg,k):
	zones.append({"p":p,"r":r,"t":delay,"full":delay,"life":life,"dmg":dmg,"k":k})
func pack_size():
	return PACK_SIZE[wave]+1+int((round_no-1)/5)
func start_phase(n):
	round_no=n
	packs_total=n+1
	packs_sent=0
	spawn=0
	between=-1
	charge_warning=-1
	pack_angle=randf()*TAU
	phase_total=packs_total*pack_size()
	if n>1:say("Фаза %d / %d   •   Врагов %d"%[n,PHASES,phase_total],1.45)
	send_pack()
func pending_count():
	return (packs_total-packs_sent)*pack_size()+mobs.size()
func add_mob(p,k,charge=false):
	var h=ceil((MOB_HP[wave]+(round_no-1)*MOB_GROWTH[wave])*[1.0,.72,1.65][k])
	var speed=(42+wave*4+round_no*.68+randf_range(-4,5))*[1,1.47,.78][k]
	var m={"p":p,"type":(wave-1)*3+k,"hp":h,"max":h,"speed":speed,"cd":randf_range(1.0,4.0),"flash":0.0}
	if charge:
		m.line=rush_dir
		m.cd=1.85
		m.speed=65.0
	mobs.append(m)
func send_pack():
	var charge=charge_warning>=0
	var count=pack_size()
	var dir=Vector2.from_angle(pack_angle)
	var center=hero+dir*randf_range(185,257)
	# Reflect a flank that would place its formation beyond the fence.
	if center.x<LO.x+50 or center.x>HI.x-50:dir.x=-dir.x
	if center.y<LO.y+50 or center.y>HI.y-50:dir.y=-dir.y
	center=hero+dir*randf_range(193,244)
	var pattern=(packs_sent+round_no+wave)%4
	for j in count:
		var offset=j-(count-1)*.5
		var p=center+dir.orthogonal()*offset*17+dir*(j%2)*21
		var k=0
		if j%3==1:k=1
		if j==0 and (round_no>1 or wave>1):k=2
		if pattern==0 and j%2==1:k=1
		if pattern==1 and j>0:k=0
		if pattern==2 and j==count-1 and round_no>=5:k=2
		if charge:
			k=1
			p=rush_start+rush_dir.orthogonal()*offset*23
		add_mob(p.clamp(LO,HI),k,charge)
		if j==count-1 and not charge and round_no>=2:mobs.back().type=11+wave
	packs_sent+=1
	charge_warning=-1
	pack_angle+=PI*.78+randf_range(-.17,.17)
	spawn=max(.56,2.15-.087*round_no-.085*wave)
func advance_packs(dt):
	if packs_sent<packs_total:
		if charge_warning>=0:
			charge_warning=maxf(0,charge_warning-dt)
			if charge_warning==0:send_pack()
			return
		spawn-=dt
		if spawn>0 and not mobs.is_empty():return
		if round_no>=3 and (packs_sent+1)%5==0:
			charge_warning=1.25
			rush_dir=Vector2.from_angle(PI*.5*randi_range(0,3)).round()
			if (hero-rush_dir*155).clamp(LO,HI)!=hero-rush_dir*155:rush_dir=-rush_dir
			rush_start=hero-rush_dir*155
			say("Засада!  Уходи с линии атаки",1.17)
		else:send_pack()
	elif mobs.is_empty():
		if between<0:
			between=1.6
			shots.clear()
			for g in gems:g.pull=true
			say("Босс выходит на поле!" if round_no==PHASES else "Фаза %d пройдена"%round_no,1.4)
		between-=dt
		if between<=0 and xp<need():
			if round_no==PHASES:
				start_boss([[],[1,2,7],[3,4],[5,6],[8]][wave].pick_random())
			else:start_phase(round_no+1)
func mob_step(dt):
	advance_packs(dt)
	if boss:return
	var grid={}
	for m in mobs:
		var delta=hero-m.p
		m.flash-=dt
		m.cd-=dt
		if m.has("line") and m.cd<=0:m.erase("line")
		var motion=m.line*(2.5+.13*wave) if m.has("line") else special_motion(m,dt,delta)
		var cell=Vector2i(m.p/15)
		if grid.has(cell):
			var diff=m.p-grid[cell]
			motion+=diff.normalized()*(1.1 if diff.length()<13 else .1)
		grid[cell]=m.p
		m.p=(m.p+motion*m.speed*dt).clamp(LO,HI)
		if delta.length()<16:hurt(9+wave*2)
	for g in gems:
		var dist=g.p.distance_to(hero)
		if dist<52+[0,24,24,64][weapons[6]]+(12 if 4 in charms else 0):g.pull=true
		if g.pull:g.p=g.p.move_toward(hero,dt*(1200 if between>=0 else (590 if weapons[6]>=2 else 295)))
		if dist<13:
			if g.heal:health=min(maximum,health+(17 if weapons[5]>=2 else 12))
			else:xp+=g.value
			g.value=0
	gems=gems.filter(func(g):return g.value>0)
	if gems.size()>500:
		var a=gems.pop_front()
		gems[0].value+=a.value
	if xp>=need() and state=="play":upgrade()
func strike(m,amount):
	if boss:
		if boss==4 and ceasefire:return
		if m!=null and m.has("kind"):
			if m.hp>0:
				m.hp-=amount*damage
				m.flash=.08
				if m.hp<=0:fx("poof",m.p,Vector2.ZERO,.25,Color.GOLD)
			return
		if boss==2 or not is_visible_boss():return
		if boss==4:peace=0
		bh-=amount*damage*(1.1 if weapons[7]>=2 else 1.0)*(1.15 if weapons[7]>=4 and bh<bmax*.5 else 1.0)*(1.22 if shame>0 and boss==3 else 1.0)
		flash=.07
		return
	if m.hp<=0:return
	m.hp-=amount*damage*(.42 if m.get("shield",0)>0 else 1.0)*(1.15 if weapons[7]>=4 and m.hp<m.max*.5 else 1.0)
	m.flash=.08
	if m.hp<=0:
		kills+=1
		fx("poof",m.p,Vector2.ZERO,.25,Color("ffe797"))
		gems.append({"p":m.p,"value":2 if m.type%3==2 else 1,"heal":randf()<.022,"pull":false})
func aoe(p,r,a):
	if boss and is_visible_boss() and bp.distance_to(p)<r+(32 if boss==9 else 18):strike(null,a)
	for m in adds if boss else mobs:
		if m.p.distance_to(p)<r+10:strike(m,a)
func attack(dt):
	for i in timers.size():timers[i]-=dt
	damage=(1.14 if weapons[7]>=5 else (1.06 if weapons[7]>0 else 1.0))*(1.15 if 18 in items else 1.0)*(1.02 if 1 in charms else 1.0)
	if boss==4 and (ceasefire or action in ["escape","phone","last_call"]):return
	var reach=(1.12 if weapons[7]>=3 else 1.0)*(1.3 if 13 in items else 1.0)*(1.03 if 5 in charms else 1.0)
	var bow_range=(185 if weapons[0]==5 else 155)*reach
	var targets=adds.filter(func(m):return m.hp>0) if boss else mobs
	if is_visible_boss():targets.append({"p":bp,"hp":bh})
	var closest=null
	var dist=9999
	for m in targets:
		var u=m.p.distance_to(hero)
		if u<dist:
			dist=u
			closest=m
	if closest!=null:synergy(dt,targets,closest.p)
	if 21 in items and timers[11]<=0:
		timers[11]=4
		aoe(hero,111,85)
		fx("slash",hero,Vector2(111,0),.48,Color("ff77de"))
	for i in 4:
		var l=weapons[i]
		if not l or timers[i]>0 or closest==null:continue
		var p=closest.p
		if i==0 and dist<bow_range:
			timers[i]=.52 if l>=4 else .72
			var count=3 if l==5 else (2 if l>=3 else 1)
			var chosen=[]
			for j in count:
				var target=closest
				if j>0:
					for other in targets:
						if other not in chosen and other.hp>0 and other.p.distance_to(hero)<bow_range:
							target=other
							break
				chosen.append(target)
				fx("arrow",hero,target.p,.16,Color("fff8ae"))
				strike(target,(14 if l==1 else 20)*(.6 if j>0 and target==closest else 1.0))
		if i==1 and dist<[0,46,60,60,60,69][l]+7:
			timers[i]=.78 if l>=4 else 1.08
			var radius=[0,46,60,60,60,69][l]
			aoe(hero,radius,[0,21,21,34,34,46][l])
			fx("slash",hero,Vector2(radius,0),.26,Color("ccfff8"))
			sfx("hit")
		if i==2 and dist<(236 if l>=3 else 196)*reach:
			timers[i]=1.08 if l>=4 else 1.5
			var end=hero+hero.direction_to(p)*(236 if l>=3 else 196)*reach
			fx("beam",hero,end,.13,Color("ffb849"))
			for m in targets:
				if Geometry2D.get_closest_point_to_segment(m.p,hero,end).distance_to(m.p)<[0,10,10,14,14,19][l]:strike(m,[0,34,49,49,49,72][l])
		if i==3 and dist<185*reach:
			timers[i]=1.55 if l>=4 else 2.25
			var radius=[0,36,49,49,49,60][l]
			aoe(p,radius,[0,28,28,50,50,70][l])
			fx("bolt",p,Vector2(radius,0),.34,Color("9cefff"))
	if 9 in items and timers[4]<=0:
		timers[4]=.48
		aoe(hero,60,12)
	if 10 in items and timers[5]<=0 and closest!=null and dist<300:
		timers[5]=1.35
		fx("bird",hero,closest.p,.48)
		strike(closest,54)
	if 12 in items and timers[6]<=0:
		timers[6]=.17
		aoe(hero+Vector2.from_angle(beat*5)*54,20,20)
	if 14 in items and timers[7]<=0:
		timers[7]=3.5
		zone(hero,24,.4,17,92,"mine")
	mobs=mobs.filter(func(m):return m.hp>0)
func ulti(id):
	if id==11 and id in items and timers[8]<=0:
		timers[8]=60
		var p=bp if boss else hero
		zone(p,128,.48,.15,620,"heel")
		fx("heel",p,Vector2.ZERO,.52)
	if id==16 and id in items and timers[9]<=0:
		timers[9]=40
		health=maximum
		sfx("level")
		fx("slash",hero,Vector2(75,0),.4,Color.GREEN)
func interact():
	if state=="play" and boss==4 and action not in ["escape","phone","last_call"]:
		ceasefire=not ceasefire
		say("Огонь прекращён" if ceasefire else "Огонь открыт",1.3)
func fan(n,speed,spacing,k=0):
	for j in n:
		enemy_shot(bp,bp.direction_to(hero).rotated((j-(n-1)*.5)*spacing)*speed,12+wave,k)
func ring(n,speed):
	for j in n:enemy_shot(bp,Vector2.from_angle(phase*.4+j*TAU/n)*speed,14)
func call_granny():
	if state!="play" or boss!=3 or calls<=0 or granny>0:return
	calls-=1
	granny=2.8
	shame=8
	sfx("level")
	say("Денис, а ну убрал за собой!    −25% урона",2.5)
	clean_floor()
func clean_floor():
	zones=zones.filter(func(z):return z.k not in ["mud","gas","acid","poo"])
	shots=shots.filter(func(a):return a.k!=2)
func is_visible_boss():
	return boss!=0 and bh>0 and action not in ["hide","escape","last_call","phone","between","sleep"] and (boss!=9 or action in ["stomp","punch","sweep"])
func summon(kind,p,hp,v=Vector2.ZERO):
	var m={"kind":kind,"p":p,"v":v,"hp":hp,"max":hp,"cd":.95,"age":0.0,"flash":0.0,"alert":false}
	adds.append(m)
	return m
func split_fan(p,aim):
	for j in [-1,0,1]:
		enemy_shot(p+aim.orthogonal()*j*13,aim*144,11,1)
func shock(p,speed,radius,force):
	waves.append({"p":p,"r":0.0,"speed":speed,"end":radius,"force":force,"hit":false})
func bat_squad():
	var chase=phase%2==1
	for j in (2 if chase else 4):
		var angle=TAU*j/(2 if chase else 4)+.48
		summon("chaser" if chase else "bat",bp,155,Vector2.from_angle(angle)*151)
	phase+=1
func add_step(dt):
	var count=0
	for m in adds:
		if m.kind=="bird" and m.hp>0:count+=1
	if count==4 and bird_count!=4:
		# Let a newly summoned fourth bird fire its initial shot and reach orbit.
		var joining=adds.any(func(m):return m.kind=="bird" and m.hp>0 and m.age<.95)
		burst=1.32 if joining else .6
		expand=burst+.91
	bird_count=count
	var idx=0
	for m in adds:
		if m.hp<=0:continue
		m.age+=dt
		m.flash-=dt
		m.cd-=dt
		var aim=m.p.direction_to(hero)
		match m.kind:
			"bird":
				if m.age<.95:continue
				if not m.alert:
					enemy_shot(m.p,aim*159,12,1)
					m.alert=true
					m.cd=1.8+idx*.31
				var center=flock if action=="flock" else bp
				var radius=110 if expand>0 else (83 if action=="flock" else 54)
				var target=center+Vector2.from_angle(clock*1.95+idx*TAU/max(1,count))*radius
				m.p=m.p.move_toward(target,dt*254)
				if burst>0 and burst<=dt:
					split_fan(m.p,aim)
					m.cd=2.45
				elif m.cd<=0:
					m.cd=3.45
					if rage:split_fan(m.p,aim)
					else:enemy_shot(m.p,aim*153,11,1)
				idx+=1
			"trapbird":
				if m.cd<=0:
					enemy_shot(m.p,aim*165,13,1)
					m.cd=1.6
				if m.age>4:m.hp=0
			"bat","chaser":
				if m.kind=="chaser" and m.age>.44:m.v=m.v.move_toward(aim*142,dt*312)
				m.p+=m.v*dt
				if abs(m.p.x-ZONE.x)>273:m.v.x=-sign(m.p.x-ZONE.x)*abs(m.v.x)
				if m.p.y<ZONE.y-78 or m.p.y>ZONE.y+135:m.v.y=-sign(m.p.y-ZONE.y)*abs(m.v.y)
				if m.age>8:m.hp=0
			"rider":
				m.p.x+=dt*258
				if m.p.x>ZONE.x+307:
					m.p.x=ZONE.x-307
					m.p.y+=38
					if m.p.y>ZONE.y+139:m.p.y=ZONE.y-81
				for z in adds:
					if z.kind in ["guard","stalker"] and z.p.distance_to(m.p)<25:z.hp=0
			"guard","stalker":
				if m.kind=="guard" or m.p.distance_to(hero)<172 or m.alert or bh<=0:
					m.alert=true
					m.p+=aim*(112 if m.kind=="stalker" else 69)*dt
			"tank":
				if m.age<1.1:continue
				m.p+=m.v*dt
				if m.cd<.58 and not m.alert:
					m.lock=aim
					m.alert=true
				if m.cd<=0:
					m.cd=2.2
					m.alert=false
					enemy_shot(m.p,m.lock*211,17,7)
					fx("poof",m.p+m.lock*19,Vector2.ZERO,.25,Color.ORANGE)
				if abs(m.p.x-ZONE.x)>335:m.hp=0
		if m.p.distance_to(hero)<(26 if m.kind=="tank" else 17) and m.hp>0:
			hurt(15 if m.kind!="bird" else 8)
	adds=adds.filter(func(m):return m.hp>0)
	burst-=dt
	expand-=dt

func vladimir(dt,aim,dist):
	if bh<=bmax*.5 and not rage:
		rage=true
		set_action("follow",4)
		fx("poof",bp,Vector2.ZERO,.47,Color.GREEN)
		say("Зелёная аура! Держись подальше")
	if action=="hide":
		if next<=0:
			next=.95
			for i in 3:zone((hero+Vector2.from_angle(TAU*i/3+clock)*73).clamp(LO,HI),19,1.05,.2,0,"nest")
		if wait<=0:
			bp=hero+Vector2(146 if hero.x<ZONE.x else -146,0)
			set_action("follow",5)
		return
	bp+=aim.rotated(.88*sin(clock*1.1))*dt*(85 if dist>95 else -28)
	if next<=0:
		next=1.52
		if bird_count<(7 if rage else 4):
			var p=hero+Vector2.from_angle(randf()*TAU)*81
			summon("bird",p.clamp(LO,HI),135 if rage else 95)
			if bird_count%2==0:sfx("laugh")
	if rage:
		if dist<41:hurt(21)
		if wait<=0:
			if action=="follow":
				flock=hero
				set_action("flock",3.3)
			elif action=="flock":set_action("return",1.3)
			else:
				next=0
				set_action("hide",3.6)

func denis(dt,aim,dist):
	rage=bh<=bmax*.5
	if action=="follow":
		bp+=aim*dt*105
		if wait<=0:
			combo=randi_range(1,3)
			bv=aim
			set_action("aim",.57)
	elif action=="aim" and wait<=0:
		set_action("run",.77)
		volley=0
	elif action=="run":
		bp+=bv*dt*376
		if volley<=0:
			zone(bp,21,1.2,.29,17,"gas")
			volley=.105
		if wait<=0 or bp!=bp.clamp(LO,HI):
			combo-=1
			if combo>0:
				bv=aim
				set_action("aim",.48)
			else:
				for j in (2 if rage else 1):
					enemy_shot(bp,aim.rotated((j-.5)*.24 if rage else 0)*181,16,2)
				if rage:
					zone(bp,64,1,.46,21,"gas")
					set_action("squat",.85)
				else:set_action("follow",.94)
	elif action=="squat" and wait<=0:
		landing=hero
		origin_pos=bp
		zone(landing,39,.82,6,14,"mud")
		set_action("jump",.82)
	elif action=="jump":
		bp=origin_pos.lerp(landing,clampf(1-wait/.82,0,1))
		if wait<=0:
			ring(8,153)
			phase+=1
			shake=.16
			set_action("follow",1)
	if dist<25 and action!="jump":hurt(17)

func leva(dt,aim):
	if action=="phone":
		if hero.distance_to(tokens[0])<25:victory(true)
		return
	if action=="escape":
		bp.y-=dt*410
		if wait<=0:set_action("phone",0)
		return
	if action=="last_call":
		if wait<=0:victory()
		return
	if bh<=0:
		shots.clear()
		zones.clear()
		bottle_ring(10,132)
		set_action("last_call",2.7)
		return
	peace+=dt
	if peace>=18:
		shots.clear()
		zones.clear()
		tokens=[bp]
		say("Лёва улетел. Забери телефон!",3)
		set_action("escape",.95)
		return
	if action=="follow":
		bp+=aim*dt*45
		if wait<=0:
			volley=0
			if phase%3==0:
				bv=Vector2(1 if aim.x>=0 else -1,1 if aim.y>=0 else -1).normalized()
				set_action("stream",1.15)
			elif phase%3==1:
				bv=aim
				set_action("curl",2.2)
			else:set_action("jump",.82)
			phase+=1
	elif action=="stream":
		bp-=bv*dt*124
		if volley<=0:
			enemy_shot(bp,bv*242,13,3)
			volley=.065
	elif action=="curl":
		bp+=(aim*64+bv.rotated(-wait*TAU/2.2)*109)*dt
		if volley<=0:
			enemy_shot(bp,bv.rotated(-wait*6)*109,12,3)
			volley=.112
	elif action=="jump" and wait<=0:
		bottle_ring(17,77)
		bottle_ring(9,159)
		zone(bp,46,0,7,13,"acid")
		shake=.18
	if wait<=0:set_action("follow",1.54)
func bottle_ring(n,speed):
	for j in n:enemy_shot(bp,Vector2.from_angle(j*TAU/n+clock)*speed,13,4)

func ivan(dt,aim,dist):
	match action:
		"follow":
			if wait<=0:
				fan(3,180,.23)
				set_action("laugh",.95)
		"laugh":
			if wait<=0:
				sfx("laugh")
				fan(3,207,.32)
				combo=3
				bv=aim
				set_action("aim",.64)
		"aim":
			if wait<=0:set_action("run",.87)
		"run":
			bp+=bv*dt*497
			if dist<33 and inv<=0:
				hurt(34)
				push=bv*720
			if wait<=0 or bp!=bp.clamp(LO,HI):
				combo-=1
				if combo>0:
					bv=aim
					set_action("aim",.42)
				else:set_action("rest",1.6)
		"rest":
			if wait<=0:set_action("follow",.31)

func vitaliy(dt,aim):
	if not rage and bh<=bmax*.5:
		rage=true
		adds.clear()
		summon("rider",bp,1360)
		say("Сбей биту и добей охрану!",2)
		set_action("foot",0)
		next=0
	if not rage:
		bp=ZONE+Vector2(cos(clock*1.2)*188,sin(clock*2.4)*88+16)
		if next<=0:
			bat_squad()
			next=6.9
	else:
		if bh>0:
			bp+=aim*dt*72
			if bp.distance_to(hero)<25:hurt(21)
			if next<=0:
				for j in 4:
					var z=(ZONE+Vector2.from_angle(j*TAU/4+clock)*136).clamp(ZONE-Vector2(257,76),ZONE+Vector2(257,132))
					summon("guard" if randf()<.6 else "stalker",z,142)
				next=7.8
		elif adds.is_empty():victory()
	if volley<=0 and bh>0:
		zone(hero,54,.96,.62,0,"slow")
		volley=6.4

func serega(dt,aim,dist):
	rap_stage=3 if bh<=bmax/3 else (2 if bh<=bmax*2/3 else 1)
	match action:
		"follow":
			bp+=aim*dt*107
			if wait<=0 or dist<56:
				bv=aim
				set_action("aim",.54)
		"aim":
			if wait<=0:
				fan(5,134,.21)
				set_action("run",.42)
		"run":
			bp+=bv*dt*342
			if dist<44:hurt(18)
			if wait<=0:
				fx("slash",bp,Vector2(54,0),.3,Color("ff85ce"))
				if dist<54:hurt(18)
				phase+=1
				if rap_stage>=2 and phase%2==0:
					sfx("rap")
					volley=0
					combo=0
					set_action("rap",4.8)
					if rap_stage==3:shock(bp,174,293,640)
				else:set_action("follow",1.22)
		"rap":
			if volley<=0 and combo<9:
				volley=.51
				combo+=1
				zone(hero+Vector2.from_angle(clock*4)*randf_range(0,27),22,.9,.16,13,"note")
				if rap_stage==3:
					for j in range(2,11):
						var dir=aim.rotated(j*TAU/12)
						enemy_shot(bp,dir*68,10,5)
						if j==2 or j==10:shots.back().edge=-1 if j==2 else 1
			if wait<=0:set_action("follow",1.3)

func father(dt):
	if next<=0:
		next=3.8 if bh>bmax*.5 else 2.7
		var side=1 if phase%2==0 else -1
		var tank=summon("tank",ZONE+Vector2(side*285,randf_range(-69,118)),440,Vector2(-side*58,0))
		tank.cd=1.96
		if bh<bmax*.45:
			zone(hero,32,1.1,.35,18,"shell")
	if action=="follow" and wait<=0:
		phase+=1
		landing=hero
		bv=Vector2.RIGHT if hero.x<ZONE.x else Vector2.LEFT
		if phase%3==0:
			landing.x=ZONE.x-bv.x*298
			set_action("warning",1.05)
		else:
			zone(landing,54 if phase%3==1 else 45,.92,.21,27,"impact")
			set_action("warning",.92)
	elif action=="warning" and wait<=0:
		bp=landing
		shake=.2
		if phase%3==0:set_action("sweep",1.68)
		else:
			set_action("stomp" if phase%3==1 else "punch",2.05)
			if action=="stomp":shock(bp,117,199,390)
			else:ring(12,121)
	elif action=="sweep":
		bp+=bv*dt*355
		if hero.distance_to(bp)<40:hurt(21)
		if wait<=0:set_action("follow",.48)
	elif action in ["stomp","punch"] and wait<=0:set_action("follow",.42)
func boss_step(dt):
	var dist=bp.distance_to(hero)
	var aim=bp.direction_to(hero)
	wait-=dt
	next-=dt*1.28
	volley-=dt*1.28
	flash-=dt
	granny-=dt
	shame-=dt
	if granny>0:clean_floor()
	add_step(dt)
	if boss==1:vladimir(dt,aim,dist)
	elif boss==2:
		if action=="follow":
			bp+=aim*dt*(128 if furious else 103)
			if dist<65:
				set_action("wind",.48)
				bv=aim
		elif action=="wind" and wait<=0:
			bp+=bv*23
			fx("slash",bp,Vector2(55,0),.3,Color("ff976a"))
			if bp.distance_to(hero)<58:hurt(24)
			set_action("recover",.64)
		elif wait<=0:set_action("follow",1)
		for p in tokens:
			if p.distance_to(hero)<20 and timers[10]<=0:
				timers[10]=.55
				tokens.erase(p)
				fx("heel",bp,Vector2.ZERO,.46)
				zone(bp,0,.4,.12,1,"red")
				if tokens.size()<2 and bh>2:drop_token()
				sfx("girl")
				say("Тимур! А ну быстро домой, к своей девушке!",2)
				break
	elif boss==3:denis(dt,aim,dist)
	elif boss==4:
		leva(dt,aim)
		if boss!=4 or action in ["escape","phone","last_call"]:return
	elif boss==5:ivan(dt,aim,dist)
	elif boss==6:vitaliy(dt,aim)
	elif boss==7:serega(dt,aim,dist)
	elif boss==8:
		bp+=aim*dt*61
		if dist<24:hurt(12)
		if next<=0:
			next=2.1
			fan(3,119,.35)
	elif boss==9:father(dt)
	bp=bp.clamp(LO,HI)
	if boss in [6,9]:bp=bp.clamp(ZONE-Vector2(310,88),ZONE+Vector2(310,135))
	if bh<=0 and state=="play" and boss!=6:
		if boss==8:
			if not practice and 8 not in beaten:beaten.append(8)
			start_boss(9)
			say("Папа Димарика   •   Бей по рукам и ногам!",2.3)
		else:victory()
func hazards(dt):
	for w in waves:
		w.r+=dt*w.speed
		if not w.hit and abs(hero.distance_to(w.p)-w.r)<10:
			w.hit=true
			if inv<=0:
				push=w.p.direction_to(hero)*w.force
				hurt(11)
	waves=waves.filter(func(w):return w.r<w.end)
	var parts=[]
	for a in shots:
		a.p+=a.v*dt
		a.t-=dt
		if a.k==5 and a.t<3.78:
			for side in [-1,1]:
				parts.append({"p":a.p,"v":a.v.rotated(side*(1.60 if side==a.get("edge",0) else .84))*1.62,"damage":11,"k":6,"t":2.55})
			a.t=0
			continue
		if a.p.distance_to(hero)<(10 if a.k in [5,6] else 14):
			hurt(a.damage)
			a.t=0
		if a.k==2 and a.t<3.78:
			zone(a.p,25,0,4.2,12,"mud")
			a.t=0
	shots.append_array(parts)
	shots=shots.filter(func(a):return a.t>0)
	for z in zones:
		z.t-=dt
		if z.t>0:continue
		z.life-=dt
		if z.k=="nest":
			var bird=summon("trapbird",z.p,74)
			bird.cd=.1
			z.life=0
		elif z.k=="slow":
			if z.p.distance_to(hero)<z.r and inv<=0:slow=1.85
		elif z.k=="mine":
			var tripped=boss!=0 and bp.distance_to(z.p)<34
			if not boss:
				for m in mobs:
					if m.p.distance_to(z.p)<25:
						tripped=true
						break
			if tripped:
				aoe(z.p,74,z.dmg)
				fx("poof",z.p,Vector2.ZERO,.34,Color("ffb448"))
				z.life=0
		elif z.k=="heel":
			aoe(z.p,z.r,z.dmg)
			fx("slash",z.p,Vector2(128,0),.4,Color("ff8e86"))
			shake=.2
			z.life=0
		elif z.k=="red":
			bh-=1
			flash=.18
			z.life=0
		elif z.p.distance_to(hero)<z.r+6:hurt(z.dmg)
	zones=zones.filter(func(z):return z.life>0)
func tick(dt,move):
	beat+=dt
	clock+=dt
	elapsed+=dt
	inv-=dt
	cooldown-=dt
	dash-=dt
	captured-=dt
	note_time-=dt
	shake-=dt
	hit_clock-=dt
	if move!=Vector2.ZERO and dash<=0:
		heading=move
		if move.x!=0:face=sign(move.x)
	moving=move!=Vector2.ZERO
	var speed=134*(1+[0,.05,.05,.1][weapons[4]]+(.05 if 2 in charms else 0)+(.14 if 17 in items else 0))
	slow-=dt
	if slow>0:speed*=.55
	if captured>0:hero=bp+Vector2(0,14)
	else:hero+=dt*((heading*475 if dash>0 else move*speed)+push)
	push=push.move_toward(Vector2.ZERO,dt*3000)
	hero=hero.clamp(LO,HI)
	camera=(hero-MID).clamp(Vector2(22,28),Vector2(874,636)).round()
	if boss in [6,9]:
		hero=hero.clamp(ZONE-Vector2(285,85),ZONE+Vector2(285,130))
		camera=ZONE-MID
	if boss not in [0,5,6,9] and bp.distance_to(hero)>296 and action not in ["escape","phone","last_call","hide","run","jump","rest"]:
		bp=bp.move_toward(hero,dt*132)
	for a in effects:a.life-=dt
	effects=effects.filter(func(a):return a.life>0)
	if boss:boss_step(dt)
	else:mob_step(dt)
	if state!="play":return
	hazards(dt)
	if state=="play":attack(dt)
func dodge():
	if cooldown<=0 and captured<=0:
		cooldown=(1.37 if weapons[4]>=2 else 1.55)*(.95 if 3 in charms else 1.0)
		dash=.17
		inv=max(inv,.37 if weapons[4]==3 else .31)
		fx("echo",hero,Vector2.ZERO,.25)
		sfx("dash")

