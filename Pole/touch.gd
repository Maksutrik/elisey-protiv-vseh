extends RefCounted

const DASH = Vector2(565,285)
const ACTION = Vector2(575,201)
const STOMP = Vector2(482,298)
const HEAL = Vector2(497,219)
const REST = Vector2(82,274)
const RADIUS = 34.0
const OUTLINE = Color("201935cf")
const GLASS = Color("30294e88")
const GOLD = Color("ffdb79")
const WHITE = Color("fff3dc")
const AQUA = Color("80f4d0")

var finger = -1
var origin = REST
var move = Vector2.ZERO
var handle = Vector2.ZERO

func clear():
	finger=-1
	origin=REST
	move=Vector2.ZERO
	handle=Vector2.ZERO

func drag(p):
	handle=(p-origin).limit_length(RADIUS)
	move=handle.normalized()*clampf((handle.length()-4.0)/24.0,0.0,1.0)

func action_text(_g):return ""
func input(g,e):
	var p=g.get_global_transform_with_canvas().affine_inverse()*e.position
	if e is InputEventScreenDrag:
		if e.index==finger and g.state=="play":drag(p)
		return
	if not e.pressed or e.canceled:
		if e.index==finger:clear()
		return
	if g.state=="play":
		if p.distance_to(DASH)<=41:
			if move.length_squared()>.04:g.heading=move.normalized()
			g.dodge()
			return
		if action_text(g)!="" and p.distance_to(ACTION)<=36:
			if g.hero.distance_to(g.bp)<=64:g.interact()
			else:g.say("Подойди ближе",.9)
			return
		if 11 in g.items and p.distance_to(STOMP)<=35:
			g.ulti(11)
			return
		if 16 in g.items and p.distance_to(HEAL)<=35:
			g.ulti(16)
			return
		if p.x<313 and p.y>=80 and finger==-1:
			finger=e.index
			origin=p.clamp(Vector2(49,92),Vector2(268,311))
			drag(p)
			return
	g.tap(p)

func disk(g,p,r,c,ready=1.0):
	g.draw_circle(p,r+2,OUTLINE)
	g.draw_circle(p,r,GLASS)
	g.draw_arc(p,r-1,-PI*.5,TAU*clampf(ready,0,1)-PI*.5,40,c,2.4)

func ability(g,pos,id,cd,total):
	disk(g,pos,26,GOLD,1.0-cd/total)
	g.icon(id,pos,33)
	if cd>0:
		g.draw_circle(pos,22,Color("221933a6"))
		g.txt(str(ceili(cd)),pos.x,pos.y+5,16,WHITE,1,false,2)

func draw(g):
	g.draw_circle(origin,49,Color("1e18374d"))
	g.draw_arc(origin,48,0,TAU,48,Color("ffefbca9"),2)
	for j in 4:
		var v=Vector2.from_angle(PI*.5*j)
		var a=origin+v*41
		g.draw_line(a-v*5-v.orthogonal()*4,a,WHITE,2)
		g.draw_line(a,a-v*5+v.orthogonal()*4,WHITE,2)
	g.draw_circle(origin+handle,20,OUTLINE)
	g.draw_circle(origin+handle,17,Color("ffce66dd") if finger>=0 else Color("fff4df9a"))
	var cd=(1.37 if g.weapons[4]>=2 else 1.55)*(.95 if 3 in g.charms else 1.0)
	disk(g,DASH,35,AQUA,1-g.cooldown/cd)
	for i in [-1,1]:
		var a=DASH+Vector2(i*6,-6)
		g.draw_polyline(PackedVector2Array([a+Vector2(-5,-8),a+Vector2(4,0),a+Vector2(-5,8)]),AQUA if g.cooldown<=0 else WHITE,4)
	g.txt("Рывок" if g.cooldown<=0 else "%.1f"%g.cooldown,DASH.x,DASH.y+19,11,WHITE,1)
	var label=action_text(g)
	if label!="":
		var near=g.hero.distance_to(g.bp)<=64
		disk(g,ACTION,31,GOLD if near else Color("aca3b6"))
		g.txt(label,ACTION.x,ACTION.y+4,11,GOLD if near else WHITE,1)
	if 11 in g.items:ability(g,STOMP,11,g.timers[8],60)
	if 16 in g.items:ability(g,HEAL,16,g.timers[9],40)

