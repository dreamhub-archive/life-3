
client
	command_text = "> "
	command_prompt = "Enter text below to chat. Click HELP above for more information."
	script = {"
	<style type="text/css">
		BODY {
			background-color: #000000;
			color: #00CC00;
			font-family: Tahoma;
		}
		.a, .a:visited, .a:active {
			color: #00FF00;
		}
		.system {
			color: #00FF00;
			font-family: Tahoma;
		}
		.command {
			color: #006600;
			font-family: Tahoma;
		}
	</style>
	"}


	North()
		if(Hoster != mob) return
		for(var/obj/Cell/C in world)
			C.pixel_y -= 8
			if(C.pixel_y == -8)
				C.pixel_y = 24
			if(--C.Y < 1)
				C.Y = Size
			C.loc = locate(round((C.X + 1)/4,1)+1, round((C.Y + 1)/4, 1)+1, 1)
			grid[C.X][C.Y] = C
			C.name = "([C.X],[C.Y])"

	South()
		if(Hoster != mob) return
		for(var/obj/Cell/C in world)
			C.pixel_y += 8
			if(C.pixel_y == 32)
				C.pixel_y = 0
			if(++C.Y > Size)
				C.Y = 1
			C.loc = locate(round((C.X + 1)/4,1)+1, round((C.Y + 1)/4, 1)+1, 1)
			grid[C.X][C.Y] = C
			C.name = "([C.X],[C.Y])"

	East()
		if(Hoster != mob) return
		for(var/obj/Cell/C in world)
			C.pixel_x -= 8
			if(C.pixel_x == -8)
				C.pixel_x = 24
			if(--C.X < 1)
				C.X = Size
			C.loc = locate(round((C.X + 1)/4,1)+1, round((C.Y + 1)/4, 1)+1, 1)
			grid[C.X][C.Y] = C
			C.name = "([C.X],[C.Y])"

	West()
		if(Hoster != mob) return
		for(var/obj/Cell/C in world)
			C.pixel_x += 8
			if(C.pixel_x == 32)
				C.pixel_x = 0
			if(++C.X > Size)
				C.X = 1
			C.loc = locate(round((C.X + 1)/4,1)+1, round((C.Y + 1)/4, 1)+1, 1)
			grid[C.X][C.Y] = C
			C.name = "([C.X],[C.Y])"

	Northwest()
		if(Hoster != mob) return
		North()
		West()

	Southwest()
		if(Hoster != mob) return
		South()
		West()

	Northeast()
		if(Hoster != mob) return
		North()
		East()

	Southeast()
		if(Hoster != mob) return
		South()
		East()

