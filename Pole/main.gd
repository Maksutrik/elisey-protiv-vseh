extends "res://sim.gd"
const ART=preload("res://art/actors.png")
const BG=preload("res://art/menu.png")
const FIELD=preload("res://art/field.png")
const MOB=preload("res://art/mobs.png")
const ICONS=preload("res://art/icons.png")
const PROPS=preload("res://art/props.png")
const PIX=preload("res://art/pixel.ttf")
const TEXT=preload("res://art/text.ttf")
const INK=Color("211a35")
const MILK=Color("fff1cb")
const GOLD=Color("ffd361")
const MINT=Color("79f6c0")
const ICE=Color("a7dcec")
const PINK=Color("ff6870")
const HEIGHT=[44,76,51,61,65,84,71,69,44,77]
var buttons=[]
var cursor=Vector2.ZERO
var focus=-1
var snap=""
var frames=0
var auto=false
var mobile=OS.has_feature("android")
var pad=preload("res://touch.gd").new()
func change(s):
	pad.clear()
	focus=-1
	super.change(s)
func back():
	match state:
		"play":change("pause")
		"pause":change("play")
		"links":change("pause")
		"practice","dead","trained","collection","help","credits":menu()
		"menu":shutdown()
	focus=-1
func _ready():
	var args=OS.get_cmdline_user_args()
	mobile=mobile or args.has("touch")
	get_tree().quit_on_go_back=false
	testing=args.has("test")
	auto=args.has("qa")
	if not testing and not auto:read_data()
	audio_init()
	AudioServer.set_bus_mute(0,not sound)
	if OS.has_feature("editor") and FileAccess.file_exists("user://practice.txt"):
		var i=int(FileAccess.get_file_as_string("user://practice.txt"))
		DirAccess.remove_absolute(ProjectSettings.globalize_path("user://practice.txt"))
		if i>0 and i<=9:begin(i)
	if auto:
		testing=true
		snap=args[1]
		if snap=="play":
			begin()
			mobs.clear()
			start_phase(11)
			for i in 6:send_pack()
			note_time=0
			inv=0
			weapons=[3,2,2,2,1,0,1,0]
			items=[11,16] if mobile else [9,12]
		elif snap=="rage":
			begin(1)
			bh=3400
			inv=0
		elif snap.is_valid_int():begin(int(snap))
		elif snap=="credits":
			change("credits")
			stage=22
		elif snap=="upgrade":
			begin()
			xp=need()
			upgrade()
		elif snap=="collection":
			charms=[1,3,4,5]
			seen=[1,3,5,7]
			change(snap)
		elif snap=="granny":
			begin(3)
			call_granny()
			granny=2.1
		elif snap=="show":
			begin(7)
			bh=2900
			set_action("rap",4.8)
			for j in 35:tick(.03,Vector2.ZERO)
		elif snap=="flock":
			begin(1)
			bh=4000
			for i in 6:summon("bird",bp+Vector2.from_angle(i)*110,130).age=2
			next=5
		elif snap=="bats":
			begin(6)
			bh=12000
			volley=0
		elif snap=="lev":
			begin(4)
			bottle_ring(17,77)
			bottle_ring(9,159)
			for j in 20:tick(.03,Vector2.ZERO)
		elif snap=="links":
			begin(9)
			change("links")
		elif snap=="all":
			seen=[1,2,3,4,5,6,7,8,9]
		elif snap=="final":
			begin(9)
			phase=1
			set_action("stomp",2)
			bp=hero+Vector2(85,10)
			summon("tank",ZONE+Vector2(-158,60),440,Vector2.RIGHT*58).age=1.5
			shock(bp,105,182,390)
		elif snap=="ads":
			begin(1)
			popup()
	if testing and not auto:call_deferred("campaign_test" if args.has("long") else "tests")
	get_tree().auto_accept_quit=false
func _process(dt):
	if testing and not auto:return
	if rap_player and rap_player.stream==clips.rap:
		rap_player.stream_paused=state in ["pause","links"]
		if boss!=7 or action!="rap" or state not in ["play","pause","links"]:rap_player.stop()
		music.volume_db=-33 if rap_player.playing else -14
	current_time+=dt
	stage+=dt
	if state=="play":
		var dir=Vector2(float(held(KEY_D,KEY_RIGHT))-float(held(KEY_A,KEY_LEFT)),float(held(KEY_S,KEY_DOWN))-float(held(KEY_W,KEY_UP))).normalized()
		if mobile and pad.finger>=0:dir=pad.move
		tick(min(dt,.06),dir)
	elif state=="ads":
		ad_time-=dt
		if ad_time<=0:
			if ads.size()<10:ad()
			ad_time=2.3
	elif state=="credits" and stage>32:menu()
	cursor=Vector2(-100,-100) if mobile else get_local_mouse_position()
	queue_redraw()
	if auto:
		frames+=1
		if frames==24:
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png(OS.get_environment("POLE_QA")+"/"+snap+".png")
			shutdown()
func held(a,b):return Input.is_physical_key_pressed(a) or Input.is_key_pressed(b)
func shutdown():
	set_process(false)
	music.stop()
	for s in audio_pool:s.stop()
	await get_tree().create_timer(.14).timeout
	get_tree().quit()
func _notification(what):
	if what==NOTIFICATION_WM_CLOSE_REQUEST:shutdown()
	if what==NOTIFICATION_WM_GO_BACK_REQUEST:back()
	if what in [NOTIFICATION_APPLICATION_FOCUS_OUT,NOTIFICATION_APPLICATION_PAUSED] and state=="play" and not testing:change("pause")
func go(n):
	focus=-1
	match n:
		"start":begin()
		"menu":menu()
		"continue":change("play")
		"pause":change("pause")
		"quit":shutdown()
		"granny":call_granny()
		"peace":interact()
		"links":change("links")
		"links_back":change("pause")
		"again":begin(boss if practice else 0)
		"sound":
			sound=not sound
			AudioServer.set_bus_mute(0,not sound)
			save_data()
		"help","collection","practice":change(n)
		_:
			if n.begins_with("pick"):choose(int(n.trim_prefix("pick")))
			if n.begins_with("train"):begin(int(n.trim_prefix("train")))
func tap(pos):
	if state=="ads":
		for j in range(ads.size()-1,-1,-1):
			var r=ads[j][0]
			if Rect2(r,Vector2(190,79)).has_point(pos):
				var size=33 if mobile else 24
				if Rect2(r+Vector2(190-size,0),Vector2(size,size)).has_point(pos):
					ads.remove_at(j)
					if ads.is_empty():change("play")
				return
		return
	for b in buttons:
		if b[0].has_point(pos) and b[2]==state:
			go(b[1])
			return
func _input(e):
	if auto or testing:return
	if e is InputEventScreenTouch or e is InputEventScreenDrag:
		mobile=true
		pad.input(self,e)
		return
	if e is InputEventMouseMotion:focus=-1
	if e is InputEventMouseButton and e.pressed and e.button_index==MOUSE_BUTTON_LEFT:
		tap(get_local_mouse_position())
		return
	if not e is InputEventKey or not e.pressed or e.echo:return
	var k=e.physical_keycode
	if k==KEY_F11:
		get_window().mode=Window.MODE_WINDOWED if get_window().mode==Window.MODE_FULLSCREEN else Window.MODE_FULLSCREEN
		return
	if k==KEY_M:go("sound")
	if k==KEY_F10 and state=="menu":shutdown()
	if k==KEY_ESCAPE:
		match state:
			"links":change("pause")
			"play":change("pause")
			"pause":change("play")
			"practice","dead","trained","collection","help","credits":menu()
		focus=-1
		return
	if state=="play":
		if k==KEY_SPACE:dodge()
		if k==KEY_Q:ulti(11)
		if k==KEY_R:ulti(16)
		if k==KEY_E:interact()
		if k==KEY_G:call_granny()
		return
	if state in ["loot","upgrade"] and k>=KEY_1 and k<=KEY_3:choose(k-KEY_1)
	if buttons.size():
		if k in [KEY_DOWN,KEY_RIGHT,KEY_TAB]:focus=(focus+1)%buttons.size()
		if k in [KEY_LEFT,KEY_UP]:focus=posmod(focus-1,buttons.size())
		if k==KEY_ENTER and buttons[max(focus,0)][2]==state:go(buttons[max(focus,0)][1])
func box(x,y,w,h,c):draw_rect(Rect2(round(x),round(y),round(w),round(h)),c)
func panel(x,y,w,h,c=Color("342948"),edge=Color("9d7390")):
	box(x+2,y+4,w-4,h,Color("221833a1"))
	box(x+2,y-2,w-4,h+4,INK)
	box(x-2,y+2,w+4,h-4,INK)
	box(x,y,w,h,edge)
	box(x+2,y+2,w-4,h-4,c)
	box(x+4,y+3,w-8,1,Color(1,1,1,.10))
func txt(t,x,y,size=11,col=MILK,align=0,pixel=false,outline=0):
	var font=PIX if pixel else TEXT
	var s=str(t)
	var w=font.get_string_size(s,HORIZONTAL_ALIGNMENT_LEFT,-1,size).x
	var p=Vector2(round(x-w*align*.5),round(y))
	if outline>0:draw_string_outline(font,p,s,HORIZONTAL_ALIGNMENT_LEFT,-1,size,outline,INK)
	draw_string(font,p,s,HORIZONTAL_ALIGNMENT_LEFT,-1,size,col)
func tag(t,x,y,size=8,col=MILK):
	txt(t,x,y,size,col,1,true,3)
func icon(i,p,size=19):
	if i==21:
		prop(3,p,size)
		return
	draw_texture_rect_region(ICONS,Rect2((p-Vector2.ONE*size*.5).round(),Vector2.ONE*size),Rect2(32*i,0,32,32))
func actor(i,foot,h,anim=0,flip=1,angle=0.0,color=Color.WHITE):
	if i==9 and anim!=4:
		prop(2,foot-Vector2(0,h*.32),h*.84,sin(current_time*5)*.24)
		return
	if i==0 and anim==8:flip=1
	var w=round(h*56/72.0*(1.74 if i==8 else 1.0))
	var f=anim+int((current_time if state!="play" else beat)*(4 if anim==0 else 9))%4
	draw_set_transform((foot-Vector2(0,h*.5)).round(),angle,Vector2(flip,1))
	draw_texture_rect_region(ART,Rect2(-round(w*.5),-round(h*.5),w,h),Rect2(f*56,i*72,56,72),color)
	draw_set_transform(Vector2.ZERO)
func oval(pos,w,h,col):
	draw_set_transform(pos.round(),0,Vector2(w,h))
	draw_circle(Vector2.ZERO,1,col)
	draw_set_transform(Vector2.ZERO)
func button(key,t,x,y,w=182,h=28,primary=false,ic=-1):
	var hot=Rect2(x,y,w,h).has_point(cursor) if focus<0 else buttons.size()==focus
	buttons.append([Rect2(x,y,w,h),key,state])
	var dy=y-(2 if hot else 0)
	var main=Color("ffc34d") if primary else Color("423451")
	if hot:main=Color("ffe07b") if primary else Color("655077")
	panel(x,dy,w,h,main,MILK if hot else (Color("fff398") if primary else Color("bf8d78")))
	box(x+2,dy+h-5,w-4,3,Color("be623c") if primary else Color("2c223e"))
	if ic>=0:icon(ic,Vector2(x+16,dy+h*.5-1),18)
	txt(t,x+w*.5+(4 if ic>=0 else 0),dy+h*.5+3,12 if h>24 else 10,INK if primary else MILK,1)
func title(s,x,y,size,c):
	txt(s,x+1,y+4,size,Color("683548"),1,true,6)
	txt(s,x,y+2,size,Color("d06c43"),1,true,5)
	txt(s,x,y,size,c,1,true)
func background():
	draw_texture(BG,Vector2.ZERO)
	for i in 6:
		var x=fmod(current_time*9+i*21+310,690)-20
		var y=42+sin(i*2.7)*11+sin(current_time+i)*3
		var dy=sin(current_time*5+i)*2
		draw_polyline(PackedVector2Array([Vector2(x-4,y-2+dy),Vector2(x,y+1),Vector2(x+4,y-2+dy)]),INK,1)
	for i in 28:
		var x=fmod(i*113+current_time*11,640)
		box(x,190+sin(current_time+i)*15+fmod(i*49,145),2,2,Color(1,1,.63,.74))
func home():
	background()
	for k in seen.size():
		var p=Vector2([298,345,553,605,286,340,553,600,308][k],[218,214,220,213,284,281,284,277,339][k])
		oval(p,16,4,Color("18383280"))
		actor(seen[k],p,46,0)
	oval(Vector2(452,305),79,12,Color("59363975"))
	actor(0,Vector2(450,305),216,0)
	title("ЕЛИСЕЙ",161,82,39,MILK)
	title("ПРОТИВ ВСЕХ",160,118,22,GOLD)
	button("start","Начать забег",63,148,192,32,true,30)
	button("practice","Тренировка",63,189,192,28,false,1)
	button("collection","Коллекция",63,225,192,28,false,20)
	button("help","Как играть",63,261,192,28,false,15)
	button("sound","Звук  "+("ВКЛ" if sound else "ВЫКЛ"),510,16,111,22)
	button("quit","Выход",540,49,81,22)
	txt("Открыто боссов   "+str(seen.size())+" / 9",159,317,11,MILK,1,false,3)
	txt("Сенсорное управление" if mobile else "F11   Полный экран",16,348,9,MILK,0,false,3)
	txt("Рекорд   "+str(best),625,348,9,GOLD,2,false,3)
func seconds(t):
	var v=int(ceil(max(0,t)))
	return "%02d:%02d"%[int(v/60),v%60]
func bar(x,y,w,h,value,c):
	box(x,y,w,h,INK)
	box(x+2,y+2,w-4,h-4,Color("4b3752"))
	var a=clamp(value,0,1)*(w-4)
	box(x+2,y+2,a,h-4,c)
	box(x+2,y+2,a,1,Color(1,1,1,.37))
func hud():
	panel(9,9,147,35)
	icon(5,Vector2(22,21),20)
	bar(34,14,115,13,health/maximum,PINK)
	txt("%d / %d"%[ceil(health),maximum],92,24,9,Color.WHITE,1,false,2)
	txt("Ур. "+str(level),15,39,9,ICE)
	bar(44,31,105,9,float(xp)/need(),Color("48cdee"))
	if boss:
		panel(235,9,170,28)
		txt("Волна  "+str(wave)+"/4",245,27,11,GOLD)
		txt("КОНЦЕРТ  "+str(rap_stage) if boss==7 else "НАТИСК",394,27,11,PINK,2)
	else:
		panel(220,9,200,43)
		txt("Волна  %d/4"%wave,230,25,11,GOLD)
		txt("Фаза  %d/%d"%[round_no,PHASES],410,25,11,MILK,2)
		for j in PHASES:
			box(231+j*12,29,10,4,MINT if j<round_no-1 else (GOLD if j==round_no-1 else Color("695678")))
		txt("Пачки  %d/%d"%[packs_sent,packs_total],230,46,9,ICE)
		txt("Осталось  %d"%pending_count(),410,46,9,MILK,2)
	panel(505,9,86,26)
	icon(1,Vector2(520,22))
	txt(str(kills),580,26,12,MILK,2)
	if state=="play":button("pause","II",599,9,33,33 if mobile else 26)
	if boss:
		bar(171,57,298,11,bh/bmax,Color("aaa8b1") if boss==2 else PINK)
		txt(NAMES[boss],171,54,12,PINK if furious else MILK,0,false,3)
		txt("%d / %d"%[max(0,ceil(bh)),bmax],469,54,10,MILK,2,false,3)
		var hint=HINT[boss]
		if boss==3 and state=="play":button("granny","G   Бабушка   "+str(calls)+"/3" if calls>0 else "Бабушка ушла",12,57,139,27,calls>0 and granny<=0)
		if boss==4:
			if action in ["escape","phone"]:hint="Забери телефон"
			elif action=="last_call":hint="Последний залп!"
			elif state=="play":
				button("peace","E   Вести огонь" if ceasefire else "E   Не стрелять",12,57,139,27,ceasefire)
				hint="До телефона   "+str(ceili(18-peace))+" с" if ceasefire else HINT[4]
		if boss==6 and bh<=0:hint="Бита и охрана   •   Осталось "+str(adds.size())
		if boss==6 and slow>0:hint="Замедление   •   "+str(ceili(slow))+" с"
		txt(hint,320,81,10,MILK,1,false,3)
	if note_time>0:txt(notice,320,105,14,GOLD,1,false,4)
	var slot=0
	var first_x=320-(items.size()+weapons.slice(0,4).filter(func(l):return l>0).size())*16 if mobile else 12
	for i in 4:
		if weapons[i]>0:
			var x=first_x+slot*32
			panel(x,322,26,26)
			icon(i,Vector2(x+12,334),22)
			txt(weapons[i],x+24,347,10,GOLD,2,false,2)
			slot+=1
	for i in items:
		var x=first_x+slot*32
		panel(x,322,26,26,Color("543744"),GOLD)
		icon(i,Vector2(x+13,335),20)
		if i in [11,16] and not mobile:
			var cd=timers[8 if i==11 else 9]
			txt(("Q" if i==11 else "R") if cd<=0 else str(ceil(cd)),x+13,317,10,MILK,1,false,3)
		slot+=1
	if mobile:
		if state=="play":pad.draw(self)
		return
	txt("Пробел   •   Рывок",625,332,10,MILK,2,false,3)
	bar(534,338,92,9,1-cooldown/((1.37 if weapons[4]>=2 else 1.55)*(.95 if 3 in charms else 1.0)),MINT)
func screen_point(p):
	return (p-camera).round()
func pointer(pos,kind):
	var p=screen_point(pos)
	var s=p.clamp(Vector2(24,86),Vector2(616,303))
	if p.distance_to(s)<8:return
	draw_line(s,s+s.direction_to(p)*12,GOLD,3)
	draw_circle(s,10,INK)
	if kind>=0:icon(kind,s,17)
	else:txt("!",s.x,s.y+5,14,PINK,1)
func prop(id,pos,size,angle=0.0,col=Color.WHITE):
	draw_set_transform(pos.round(),angle)
	draw_texture_rect_region(PROPS,Rect2(-size*.5,-size*.5,size,size),Rect2(id*64,0,64,64),col)
	draw_set_transform(Vector2.ZERO)
func fight_art(b,h):
	for w in waves:
		var p=screen_point(w.p)
		draw_arc(p,w.r+1,0,TAU,55,INK,5)
		draw_arc(p,w.r+1,0,TAU,55,Color("fd91f5") if boss==7 else GOLD,3)
	for m in adds:
		var p=screen_point(m.p)
		var c=Color(1.7,1.3,1.3) if m.flash>0 else Color.WHITE
		var bh_y=16
		match m.kind:
			"bird","trapbird":
				if not m.alert and m.kind=="bird":draw_dashed_line(p,h,Color("ffe16d99"),1,6)
				oval(p+Vector2(0,7),9,3,Color("21163b73"))
				icon(10,p+Vector2(0,sin(beat*11)*2),24)
			"bat","chaser","rider":
				if m.kind=="rider":draw_dashed_line(p,Vector2(632,p.y),Color("ffc9749e"),2,9)
				prop(7,p,53 if m.kind=="rider" else 34,0 if m.kind=="rider" else beat*9,c)
				if m.kind=="chaser":draw_arc(p,16,0,TAU,18,PINK,1)
			"tank":
				if m.alert:draw_dashed_line(p,p+m.lock*340,Color("ff9461"),2,8)
				prop(2,p,52,m.lock.angle() if m.alert else p.direction_to(h).angle(),c)
				bh_y=27
			"guard","stalker":
				prop(8 if m.kind=="guard" else 10,p,29+sin(beat*10)*2,0,c)
				if m.kind=="stalker" and not m.alert:txt("?",p.x,p.y-18,12,GOLD,1,false,2)
		if m.hp<m.max or m.kind in ["rider","tank"]:bar(p.x-14,p.y-bh_y,28,5,m.hp/m.max,PINK)
	if boss==9:
		if action=="warning":
			var aim=screen_point(landing)
			if phase%3==0:
				draw_line(aim,aim+bv*596,Color("ff334d4a"),85)
				draw_dashed_line(aim,aim+bv*596,GOLD,3,15)
				prop(0,aim+bv*25,58,bv.x*PI*.5)
			else:
				prop(1 if phase%3==1 else 0,aim-Vector2(0,46+wait*106),78,0,Color(1,1,1,.75))
		elif is_visible_boss():
			var hit=Color(1.6,1.3,1.3) if flash>0 else Color.WHITE
			oval(b,49,22,Color("20192e77"))
			if action=="sweep":
				draw_line(b-bv*160,b,INK,49)
				draw_line(b-bv*160,b,Color("465133"),43)
				prop(0,b,91,-bv.x*PI*.5,hit)
			else:
				draw_line(Vector2(b.x,-5),b,INK,58)
				draw_line(Vector2(b.x,-5),b,Color("53603d"),52)
				draw_line(Vector2(b.x-14,-5),b-Vector2(14,0),Color("738547"),7)
				prop(1 if action=="stomp" else 0,b,103,0,hit)
		return
	if granny>0:
		var pos=Vector2(690-granny*267,220+sin(beat*9)*30)
		actor(9,pos,78,4)
		for j in 8:
			var u=pos-Vector2(j*13,1+sin(beat*9+j)*9)
			draw_circle(u,3+j%3,Color("adf9ff9b"))
	if action in ["hide","phone","last_call"] or bh<=0:return
	if action=="aim":
		var reach=151 if boss==7 else 426
		draw_line(b,b+bv*reach,Color("fa2a315d"),31)
		draw_dashed_line(b,b+bv*reach,Color("ffe5b6"),2,7)
	if action=="wind":
		draw_circle(b,58,Color("fa344854"))
		draw_arc(b,58,0,TAU,48,PINK,2)
	if boss==1 and rage:
		draw_circle(b,41,Color("62ff4a54"))
		draw_arc(b,41,0,TAU,30,Color.GREEN_YELLOW,2)
	var size=HEIGHT[boss]
	var rot=sin(beat*8)*.21 if boss==4 or action=="rest" else 0.0
	var col=Color(1.7,1.6,1.6) if flash>0 else Color.WHITE
	var foot=b+Vector2(0,size*.27)
	if action=="jump":foot.y-=sin(clamp(wait/.82,0,1)*PI)*62
	if boss==6 and not rage:
		prop(7,foot,80,sin(beat*6)*.14)
		foot.y-=3
	oval(b+Vector2(0,13),size*.31,7,Color("25163579"))
	actor(10 if boss==1 and rage else boss,foot,size,0 if action in ["aim","rest","squat"] else 4,1 if bp.x>=hero.x else -1,rot,col)
	if shame>0:
		oval(foot-Vector2(0,size*.67),10,6,Color("fa474982"))
		txt("Стыдно   "+str(ceili(shame)),b.x,b.y-50,10,MILK,1,false,3)
	if action=="rest":tag("Уф...",b.x,b.y-69)
	if action=="wind":icon(12,b+Vector2.from_angle(beat*18)*26,36)
	if boss==2 and action=="follow":icon(12,b+Vector2(19,-4),25)
	if boss==7:
		if action=="rap":
			prop(3,b+Vector2(-7,-17),26)
			draw_arc(b,35+fmod(beat*39,30),0,TAU,28,Color("ff8cdf8b"),2)
			txt(["В поле вышел я один,","С микрофоном господин!","Елисей, лови куплет,","У тебя уклона нет!"][clampi(int((4.8-wait)/1.2),0,3)],320,104,13,GOLD,1,false,3)
		elif action in ["aim","run"]:prop(3,b+bv*32,42,bv.angle()+.8)
	pointer(bp,-1)

func world():
	var old=camera
	if shake>0:camera+=Vector2(randi_range(-2,2),randi_range(-2,2))
	draw_texture_rect_region(FIELD,Rect2(0,0,640,360),Rect2(camera,Vector2(640,360)))
	box(0,0,640,360,[Color.TRANSPARENT,Color("ff832120"),Color("50285838"),Color("25144062")][wave-1])
	var h=screen_point(hero)
	var b=screen_point(bp)
	if boss==0 and charge_warning>0:
		for j in pack_size():
			var start=screen_point((rush_start+rush_dir.orthogonal()*(j-(pack_size()-1)*.5)*23).clamp(LO,HI))
			draw_line(start,start+rush_dir*346,Color("eb373550"),16)
			draw_dashed_line(start,start+rush_dir*346,Color("ffefb59b"),1,9)
			draw_circle(start,5,PINK)
	for z in zones:
		var p=screen_point(z.p)
		if z.k=="red":continue
		if z.k=="nest":
			draw_circle(p,19,Color("ffb0039e") if z.t>.36 else Color("ffff63db"))
			draw_arc(p,19,0,TAU,24,GOLD,2)
			continue
		if z.k=="gas":
			for j in 5:draw_circle(p+Vector2.from_angle(j*1.257+beat)*z.r*.47,z.r*.6,Color("adf24663"))
		if z.k=="note":prop(6,p-Vector2(0,160*max(0,z.t)),24)
		if z.k=="mine":
			icon(14,p,19)
		elif z.t>0:
			draw_circle(p,z.r,Color("e32a323d"))
			draw_arc(p,z.r,0,TAU,32,Color("ff3438"),2)
			draw_arc(p,z.r*(1-z.t/z.full),0,TAU,32,MILK,1)
		else:
			draw_circle(p,z.r,{"slow":Color("6699fcba"),"acid":Color("acff379c"),"mud":Color("754127dd"),"spill":Color("e9be40c5")}.get(z.k,Color("ff5c32bc")))
	for g in gems:
		var p=screen_point(g.p)
		if on_screen(p):icon(5 if g.heal else 29,p,14 if g.heal else 10)
	for t in tokens:
		var p=screen_point(t)
		var k=11 if boss==2 else 15
		draw_circle(p,15,Color("fff1b478"))
		icon(k,p+Vector2(0,sin(beat*4)*3),28)
		pointer(t,k)
	if 9 in items:
		draw_circle(h,60,Color("57ff6d38"))
		draw_arc(h,60,0,TAU,48,Color("95ff76"),1)
	for m in mobs:
		if packs_sent==packs_total and mobs.size()<=3:pointer(m.p,-1)
		var p=screen_point(m.p)
		if not on_screen(p):continue
		var sz=[26,23,34][m.type%3]
		oval(p+Vector2(0,8),sz*.38,4,Color("16233a54"))
		if m.get("shield",0)>0:draw_arc(p,16,0,TAU,18,ICE,2)
		if m.has("lock") and m.cd>3.36:draw_dashed_line(p,p+m.lock*76,Color("f48453af"),2,6)
		if m.type>=12:prop(m.type-4,p,27+sin(beat*9+m.speed)*2)
		else:draw_texture_rect_region(MOB,Rect2((p-Vector2(sz*.5,sz*.65)).round(),Vector2.ONE*sz),Rect2(m.type*32,int(beat*6+m.speed)%2*32,32,32),Color(1.7,1.3,1.4) if m.flash>0 else Color.WHITE)
		if m.hp<m.max:bar(p.x-10,p.y-21,20,5,m.hp/m.max,PINK)
	if boss:fight_art(b,h)
	if dash>0:
		for j in 3:actor(0,h+Vector2(0,12)-heading*10*(j+1),44,4,face,0,Color(1,1,1,.27))
	oval(h+Vector2(0,11),14,4,Color("20173565"))
	if 15 in items:
		draw_circle(h,26,Color("34def42b"))
		draw_arc(h,26,0,TAU,16,ICE,1.5)
	if 12 in items:
		var u=h+Vector2.from_angle(beat*5)*54
		draw_line(h,u,INK,1)
		icon(12,u,27)
	if 10 in items:icon(10,h+Vector2(-20,-24+sin(beat*6)*4),19)
	if carrying:icon(16,h+Vector2(15,-9),21)
	actor(0,h+Vector2(0,12),44,4 if moving else 0,face,1.5 if captured>0 else 0,Color(1,1,1,.48 if inv>0 and int(beat*16)%2 else 1))
	draw_colored_polygon(PackedVector2Array([h+Vector2(-5,-42),h+Vector2(5,-42),h+Vector2(0,-37)]),GOLD)
	for a in shots:
		var p=screen_point(a.p)
		if a.k==1:icon(10,p,22)
		elif a.k==2:prop(5,p,24,beat*3)
		elif a.k==3:
			draw_circle(p,6,INK)
			draw_circle(p,5,Color.GREEN_YELLOW)
		elif a.k==4:prop(4,p,23,beat*4)
		elif a.k in [5,6]:
			draw_circle(p,5,INK)
			draw_circle(p,3,Color("fa8efa") if a.k==5 else GOLD)
		elif a.k==7:prop(15,p,21)
		else:
			draw_circle(p,6,INK)
			draw_circle(p,5,PINK)
			draw_circle(p,2,MILK)
	for a in effects:
		var p=screen_point(a.p)
		var q=screen_point(a.q)
		var t=1-a.life/a.total
		var c=Color(a.col,1-t*.86)
		match a.k:
			"arrow":
				var tip=p.lerp(q,t)
				draw_line(tip,tip-tip.direction_to(q)*17,INK,3)
				draw_line(tip,tip-tip.direction_to(q)*16,c,1)
				draw_circle(tip,2,c)
			"beam":draw_line(p,q,c,3)
			"bird","acid","spill":
				var u=p.lerp(q,t)-Vector2(0,sin(t*PI)*70)
				if a.k=="bird":icon(10,u,25)
				elif a.k=="spill":icon(16,u,19)
				else:draw_circle(u,6,c)
			"bolt":
				draw_polyline(PackedVector2Array([p+Vector2(24,-190),p+Vector2(-10,-51),p+Vector2(14,-60),p]),c,4)
				draw_arc(p,a.q.x*t,0,TAU,24,c,2)
			"heel":icon(11,(b if boss==2 else p)-Vector2(0,180*(1-t)),68)
			"slash":draw_arc(p,a.q.x,t*6,t*6+5.25,36,c,4)
			"poof":
				for j in 8:
					var v=p+Vector2.from_angle(TAU*j/8)*t*23
					box(v.x,v.y,4,4,c)
	camera=old
	hud()
func on_screen(p):return p.x> -35 and p.y> -45 and p.x<675 and p.y<410
func window(t):
	box(0,0,640,360,Color("17122fb0"))
	panel(85,36,470,286,Color("302844"),Color("d99b6c"))
	tag(t,320,74,16,GOLD)
func book():
	background()
	match state:
		"help":
			window("Как играть")
			var lines=["WASD / Стрелки     Движение","Пробел     Рывок с короткой неуязвимостью","Атаки автоматические. Собирай кристаллы и сердца.","1 / 2 / 3     Выбрать улучшение или награду","Q   Каблук    R   Лечение    E   Перемирие    G   Бабушка","Esc     Пауза       M     Звук       F11     Полный экран","4 волны по 15 фаз. Зачисти все пачки, чтобы вызвать босса."]
			if mobile:
				lines=["Веди пальцем слева, чтобы двигаться.","Справа нажми «Рывок», чтобы уклониться.",lines[2],"Коснись карточки для выбора улучшения.","Каблук и лечение появятся над кнопкой рывка и рядом.","Используй кнопку под здоровьем в особых боях.",lines[6]]
			for i in lines.size():txt(lines[i],320,106+22*i,11,MINT if i==6 else MILK,1)
		"practice":
			window("Тренировка")
			txt("Любой босс без ожидания. Прогресс забега не меняется.",320,97,10,ICE,1)
			for i in 9:
				var x=107+i%3*146
				var y=119+int(i/3)*43
				button("train"+str(i+1),NAMES[i+1],x,y,135,31)
		"collection":
			window("Коллекция")
			txt("Брелоки Виталия действуют во всех забегах",320,98,11,ICE,1)
			for i in 7:
				var x=112+(i%2)*219
				var y=124+int(i/2)*37
				icon(i+22,Vector2(x+10,y),27)
				txt(CHARMS[i],x+30,y,11,MILK if i in charms else Color("ad94ad"))
				txt(BONUS[i] if i in charms else "Закрыто",x+30,y+12,9,MINT if i in charms else Color("ad94ad"))
			txt("Побеждено боссов    "+str(beaten.size())+" / 9",430,239,11,GOLD,1)
	button("menu","Вернуться",235,271,170,28,true)
func modal():
	match state:
		"pause":
			window("Пауза")
			txt("Волна %d     •     Уровень %d     •     Побед %d"%[wave,level,kills],320,109,12,ICE,1)
			button("continue","Продолжить",226,132,188,31,true)
			button("sound","Звук  "+("ВКЛ" if sound else "ВЫКЛ"),226,177,188)
			button("links","Связки оружия",226,215,188)
			button("menu","Завершить забег",226,251,188)
			txt("Слева движение   •   Справа рывок и способности" if mobile else "WASD   Бег      Пробел   Рывок      E   Мир    G   Бабушка    Q / R   Ульты",320,303,10,MILK,1)
		"links":
			window("Связки оружия")
			txt("Доведи оба оружия до 3-го уровня. Связки срабатывают сами.",320,97,10,ICE,1)
			for j in PAIRS.size():
				var y=114+j*24
				icon(PAIRS[j][0],Vector2(120,y),19)
				icon(PAIRS[j][1],Vector2(144,y),19)
				txt(SYNERGY[j],165,y+4,10,MINT if j in synergies else MILK)
				txt(SYNERGY_INFO[j],306,y+4,9,MINT if j in synergies else ICE)
			button("links_back","Назад",240,267,160,29,true)
		"loot","upgrade":
			window("Выбери награду" if state=="loot" else "Уровень "+str(level))
			txt("Побеждён  •  "+NAMES[boss] if state=="loot" else "Выбери одно улучшение",320,100,11,ICE,1)
			for j in choices.size():
				var i=choices[j]
				var y=122+j*60+(3-choices.size())*21
				var text=TITLES[i]
				var desc=DESC[i]
				if i<8:
					text=card_title(i)
					desc=card_description(i)
					if weapons[i]>0:text+="   •   "+TITLES[i]+" "+str(weapons[i]+1)
				if i==20:
					text+="   •   "+CHARMS[new_charm]
					desc=BONUS[new_charm]+" во всех забегах"
				var hot=Rect2(116,y,408,48).has_point(cursor) or focus==j
				buttons.append([Rect2(116,y,408,48),"pick"+str(j),state])
				panel(116,y,408,48,Color("594464") if hot else Color("443552"),GOLD if hot else Color("916888"))
				icon(i if i!=20 else 22+new_charm,Vector2(147,y+24),33)
				txt(text,175,y+20,12,GOLD)
				txt(desc,175,y+36,10,MILK)
				tag(j+1,498,y+29)
		"ads":
			box(0,0,640,360,Color("221c3999"))
			tag("Закрой все окна",320,44,16)
			for a in ads:
				var x=a[0].x
				var y=a[0].y
				panel(x,y,190,79,Color("fff2d6"),Color("cf916c"))
				box(x+2,y+2,186,17,Color("6253a4"))
				txt("СРОЧНЫЕ НОВОСТИ",x+7,y+14,9,Color.WHITE)
				box(x+169,y+2,19,17,PINK)
				txt("X",x+178,y+15,12,Color.WHITE,1)
				icon(10,Vector2(x+26,y+48),37)
				txt(["Пятница близко","Я не сплю.","Ну ты и фрукт!","Скинь на хлеб","Когда поел","Пока ты читал"][a[1]],x+114,y+43,11,INK,1)
				txt(["Если сегодня четверг","Я моргаю медленно","Отправь другу","Голубь просит","Уже не голодный","Прошла секунда"][a[1]],x+114,y+60,10,INK,1)
		"trained","dead":
			window("Победа!" if state=="trained" else "Забег окончен")
			actor(0,Vector2(320,201),108,8 if state=="trained" else 0)
			txt("Волна %d     •     %s     •     Убито %d"%[wave,seconds(elapsed),kills],320,232,12,ICE,1)
			button("again","Ещё раз",144,267,160,29,true)
			button("menu","Главное меню",336,267,160,29)
func ending():
	background()
	for j in 88:
		var y=fmod(stage*46+j*27,372)
		box(fmod(j*113+cos(j+stage)*11+24,640),y,3,5,[GOLD,MINT,PINK,ICE][j%4])
	txt("Мои поздравления! долбоёб!",320,55,22,GOLD,1,false,6)
	var names=["В главной роли   •   Елисей","Голуби и каблуки   •   Владимир и Тимур","Спорт и отдых   •   Денис и Лёва","Тяжёлая лига   •   Иван и Виталий","На микрофоне   •   Серёга","Танковая семья   •   Димарик и папа","Спасибо за игру!"]
	txt(names[min(6,int(stage/4.4))],320,90,14,MILK,1,false,4)
	for j in 10:
		if stage<j*2:continue
		var x=[320,244,396,176,464,111,529,48,590,319][j]
		var y=(181 if j==9 else 277)+sin(stage*12+j)*5
		actor(j,Vector2(x,y),84 if j==0 else HEIGHT[j],8,1 if int(stage*2+j)%2 else -1)
	button("menu","Главное меню",245,313,150,25)
func _draw():
	buttons=[]
	match state:
		"menu":home()
		"credits":ending()
		"collection","practice","help":book()
		_:
			world()
			if state!="play":modal()
func tests():
	seed(452)
	for i in range(1,10):
		begin(i)
		for j in 800:
			if state=="ads":change("play")
			if state!="play":break
			health=maximum
			tick(.033,Vector2.from_angle(j*.027))
		print("Boss ",i," ",state," ",action," ",bh)
	begin()
	for i in 4:
		wave=i+1
		start_wave()
		clock=999.0
		tick(.04,Vector2.ZERO)
		assert(boss==0 and round_no==1)
		for n in range(1,PHASES+1):
			assert(round_no==n and packs_total==n+1)
			while packs_sent<packs_total:
				advance_packs(3.0)
			assert(mobs.size()==phase_total and pending_count()==phase_total)
			var last_mob=mobs.back()
			mobs=[last_mob]
			advance_packs(60)
			assert(boss==0 and round_no==n)
			mobs.clear()
			advance_packs(2.0)
		assert(boss in [[1,2,7],[3,4],[5,6],[8]][i])
	for run in 50:
		begin()
		var earned=[]
		for level_up in 34:
			xp=need()
			upgrade()
			assert(state=="upgrade" and not choices.is_empty())
			for opt in choices:assert(card_title(opt) not in earned)
			var idx=randi_range(0,choices.size()-1)
			earned.append(card_title(choices[idx]))
			choose(idx)
		xp=need()
		upgrade()
		assert(state=="play" and earned.size()==34)
	begin()
	wave=2
	start_wave()
	mobs.clear()
	add_mob(hero+Vector2(80,0),1,true)
	packs_sent=packs_total
	for i in 60:mob_step(.05)
	assert(not mobs[0].has("line") and mobs[0].has("shield"))
	begin()
	start_boss(1)
	for j in 4:summon("bird",bp,100)
	for i in 33:add_step(.05)
	assert(shots.size()==16)
	summon("bird",bp,100)
	add_step(.05)
	adds.back().hp=0
	add_step(.05)
	assert(burst>0)
	wave=1
	start_boss(2)
	strike(null,10000)
	assert(bh==12)
	for j in 12:
		hero=tokens[0]
		timers[10]=0
		boss_step(.01)
		hazards(.42)
		boss_step(.01)
	assert(state=="loot")
	choose(0)
	assert(11 in items and wave==2)
	wave=1
	start_boss(1)
	victory()
	choose(1)
	assert(wave==2 and 10 in items)
	start_boss(3)
	for j in 3:
		granny=0
		zone(hero,12,0,5,11,"mud")
		call_granny()
		assert(zones.is_empty() and shame>0)
	assert(calls==0)
	start_boss(4)
	interact()
	assert(ceasefire)
	peace=18
	boss_step(.1)
	boss_step(1)
	hero=tokens[0]
	boss_step(.01)
	assert(15 in items and state=="play" and wave==3)
	start_boss(4)
	strike(null,999999)
	boss_step(.01)
	assert(action=="last_call" and shots.size()==10)
	boss_step(3)
	assert(state=="loot" and choices==[16])
	start_boss(6)
	bh=0
	boss_step(.1)
	assert(state=="play" and adds.size()>0)
	adds.clear()
	boss_step(.05)
	assert(state=="loot")
	choose(1)
	assert(charms.size()==1)
	start_boss(7)
	bh=3100
	set_action("rap",4.8)
	for i in 96:
		inv=1
		boss_step(.05)
		hazards(.05)
	assert(rap_stage==3 and combo==9 and shots.any(func(a):return a.k==6))
	victory()
	assert(choices==[21])
	start_boss(8)
	strike(null,10000)
	boss_step(.05)
	assert(boss==9 and state=="play")
	set_action("stomp",1.3)
	strike(null,1000000)
	boss_step(.1)
	assert(state=="credits")
	print("PASS: 60 phases, 50 complete upgrade pools, special bosses, charms, ending")
	get_tree().quit()
func campaign_test():
	seed(1277)
	begin()
	var deaths=0
	var last=-1
	var old_wave=1
	var waves_played=0
	var damage_taken=0.0
	for i in 140000:
		stage+=.05
		if last!=boss or old_wave!=wave:
			if boss==0:waves_played+=1
			print("Wave ",wave," / ",boss," time ",snapped(elapsed,.1)," hp ",int(health)," damage taken ",int(damage_taken)," level ",level," deaths ",deaths," kills ",kills)
			last=boss
			old_wave=wave
			damage_taken=0.0
		match state:
			"play":
				var goal=ZONE+Vector2(cos(clock*.62)*212,sin(clock*.62)*165)
				if boss==2 and tokens.size():goal=tokens[0]
				if boss==4 and action=="phone":goal=tokens[0]
				if boss==9 and is_visible_boss():goal=bp
				if boss==6 and bh<=0 and adds.size():goal=adds[0].p
				if state!="play":continue
				if boss in [1,3,4,5,6,7,8] and bp.distance_to(hero)>130:goal=bp
				if boss==0 and packs_sent==packs_total and mobs.size() in [1,2]:goal=mobs.front().p
				if health<maximum*.5:ulti(16)
				if boss:ulti(11)
				var before=health
				tick(.05,hero.direction_to(goal))
				damage_taken+=max(0,before-health)
			"ads":change("play")
			"upgrade":
				var pick=0
				for j in choices.size():
					if choices[j]<4:
						pick=j
						break
				choose(pick)
			"loot":choose(0)
			"dead":
				deaths+=1
				health=maximum
				change("play")
			"credits":
				assert(waves_played==4)
				print("PASS campaign at ",elapsed," seconds, simulated revivals ",deaths)
				get_tree().quit()
				return
	print("FAIL campaign ",state," ",action," ",wave," ",boss," phase ",round_no," mobs ",mobs.size()," kills ",kills," weaps ",weapons," hero ",hero," xp ",xp," between ",between)
	print(mobs.slice(0,3))
	get_tree().quit(1)

