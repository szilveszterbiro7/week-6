extends ColorRect


var time=0

func _ready():
	color=Color(0.45, 0.85, 1, 0.08)
func _process(delta):
	time+=delta
	queue_redraw()
func _draw():
	var count=7
	var gust=(1+sin(time*3))/2
	var flow=time*0.8-0.12*cos(time*3)
	for i in range(7):
		var speed=0.48+(i%3)*0.08
		var progress=fmod(flow*speed+i*0.37+1, 1)
		var x=size.x*(i+0.5)/count
		var y=size.y*(1.0-progress)
		var length=16+(i%3)*4+gust*10
		var sway=time*2.5+i
		var points=PackedVector2Array()
		for k in range(5):
			var t=k/3.0
			var bend=sin(sway+t*1.4)*5
			points.append(Vector2(x+bend, y+t*length))
		var opacity=sin(progress*PI)*(0.55+gust*0.35)
		draw_polyline(points, Color(0.72, 0.96, 1, opacity), 3, true)
	for p in range(14):
		var rise=fmod(time*0.7+p*0.37,1)
		var x=size.x*(0.08+0.84*fmod(p*0.61,1))
		x+=sin(time*2+p)*3
		var y=size.y*(1-rise)
		var alpha= sin(rise*PI)*0.65
		draw_circle(Vector2(x,y), 1.5, Color(0.85, 0.97, 1, alpha))
