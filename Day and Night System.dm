
/*
Outside Area Demo
By: Shadowdarke (shadowdarke@hotmail.com)
Sept. 6th, 2001

Outside Area Demo demonstrates how to implement day/night cycles two ways,
with overlays or with the luminosity variable. This demo also shows how to
change a turf from one area to another.

The area overlay day/night cycle is much faster than turf overlay day/night
systems, accomplishing the same effect with a couple lines of code and no
lag producing loops. I've tested it with maps as large as 500x500x5 with no
lag at all from the day/night cycle.
*/

world
	area = /area/outside	// make outside the default area
	area = /area/outside2	// make outside the default area

	New()									// When the world begins
		..()								// do the regular things
		for(var/area/outside/O in world)	// Look for outside areas
			spawn() O.daycycle()			// begin the daycycle
area
	outside2	// lay this area on the map anywhere you want it to change from night to day
		layer = -99999999999999999999999999	// set this layer above everything else so the overlay obscures everything
		var
			lit = 1	// determines if the area is lit or dark.
			obj/weather/Weather	// what type of weather the area is having


		proc
			daycycle_jutsu()
				world << "<font color = #EE82EE>It begins to rain......"
				overlays += /obj/rain3
			daycycle_jutsu2()
				world << "<font color = #EE82EE>It begins to rain......"
				overlays += /obj/rain4
			daycycle_jutsu3()
				world << "<font color = #EE82EE>It begins to stop raining......"
				overlays -= /obj/rain4
				overlays -= /obj/rain4
				overlays -= /obj/rain4
				overlays -= /obj/rain3
				overlays -= /obj/rain3
				overlays -= /obj/rain3
area
	outside	// lay this area on the map anywhere you want it to change from night to day
		layer = 15	// set this layer above everything else so the overlay obscures everything
		var
			lit = 1	// determines if the area is lit or dark.
			obj/weather/Weather	// what type of weather the area is having


		proc
			daycycle()
				lit = 1 - lit	// toggle lit between 1 and 0
				if(lit)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'windy.dmi'
					overlays -= 'thunder.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
				else
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'windy.dmi'
					overlays -= 'thunder.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					sleep(5)
					overlays -= 'sunset2.dmi'
					world << "<font color = #ff8c00>It becomes day time..."
					sleep(9200)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'windy.dmi'
					overlays -= 'thunder.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
					sleep(9200)
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'rain.dmi'
					world << "<font color = #EE82EE>It begins to sprinkle."
					sleep(300)
					overlays -= 'rain.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					overlays -= 'windy.dmi'
					overlays -= 'thunder.dmi'
					sleep(5)
					overlays += 'rain2.dmi'
					world << "<font color = #ff8c00>It begins to rain..."
					sleep(9200)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'windy.dmi'
					overlays -= 'thunder.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
					sleep(9200)
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'rain.dmi'
					world << "<font color = #EE82EE>It begins to thunder."
					sleep(300)
					overlays -= 'rain.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					overlays -= 'rain2.dmi'
					sleep(5)
					overlays += 'rain.dmi'
					overlays += 'windy.dmi'
					overlays += 'thunder.dmi'
					world << "<font color = #ff8c00>It begins to Storm..."
					sleep(9200)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'windy.dmi'
					overlays -= 'thunder.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'rain.dmi'
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time but its still drizzling..."
					sleep(9200)
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise and the rain stops."
					overlays -= 'rain.dmi'
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'fog2.dmi'
					overlays -= 'windy.dmi'
					overlays -= 'thunder.dmi'
					sleep(5)
					overlays += 'snow.dmi'
					world << "<font color = #ff8c00>It begins to snow..."
					sleep(9200)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'windy.dmi'
					overlays -= 'thunder.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
					sleep(9200)
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'windy.dmi'
					overlays -= 'thunder.dmi'
					overlays += 'fog.dmi'
					world << "<font color = #EE82EE>A fog rolls in."
					sleep(200)
					overlays -= 'fog.dmi'
					sleep(5)
					overlays += 'fog2.dmi'
					world << "<font color = #ff8c00>It becomes foggy out..."
				spawn(9200) daycycle2()	// change the 20 to make longer days and nights
		proc
			daycycle2()
				lit = 1 - lit	// toggle lit between 1 and 0
				if(lit)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
				else
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'fog2.dmi'
					sleep(5)
					overlays += 'snow.dmi'
					world << "<font color = #ff8c00>It begins to snow..."
					sleep(9200)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
					sleep(9200)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'windy.dmi'
					overlays -= 'thunder.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
					sleep(9200)
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'rain.dmi'
					world << "<font color = #EE82EE>It begins to thunder."
					sleep(300)
					overlays -= 'rain.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					overlays -= 'rain2.dmi'
					sleep(5)
					overlays += 'rain.dmi'
					overlays += 'windy.dmi'
					overlays += 'thunder.dmi'
					world << "<font color = #ff8c00>It begins to Storm..."
					sleep(9200)
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays += 'fog.dmi'
					world << "<font color = #EE82EE>A fog rolls in."
					sleep(200)
					overlays -= 'fog.dmi'
					sleep(5)
					overlays += 'fog2.dmi'
					world << "<font color = #ff8c00>It becomes foggy out..."
					sleep(9200)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
					sleep(9200)
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					sleep(5)
					overlays -= 'sunset2.dmi'
					world << "<font color = #ff8c00>It becomes day time..."
					sleep(9200)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
					sleep(9200)
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'rain.dmi'
					world << "<font color = #EE82EE>It begins to sprinkle."
					sleep(300)
					overlays -= 'rain.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					sleep(5)
					overlays += 'rain2.dmi'
					world << "<font color = #ff8c00>It begins to rain..."
				spawn(9200) daycycle3()	// change the 20 to make longer days and nights
		proc
			daycycle3()
				lit = 1 - lit	// toggle lit between 1 and 0
				if(lit)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'rain.dmi'
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time but its still drizzling..."
				else
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise and the rain stops."
					overlays -= 'rain.dmi'
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays += 'fog.dmi'
					world << "<font color = #EE82EE>A fog rolls in."
					sleep(200)
					overlays -= 'fog.dmi'
					sleep(5)
					overlays += 'fog2.dmi'
					world << "<font color = #ff8c00>It becomes foggy out..."
					sleep(9200)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
					sleep(9200)
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'fog2.dmi'
					sleep(5)
					overlays += 'snow.dmi'
					world << "<font color = #ff8c00>It begins to snow..."
					sleep(9200)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'windy.dmi'
					overlays -= 'thunder.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
					sleep(9200)
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'rain.dmi'
					world << "<font color = #EE82EE>It begins to thunder."
					sleep(300)
					overlays -= 'rain.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					overlays -= 'rain2.dmi'
					sleep(5)
					overlays += 'rain.dmi'
					overlays += 'windy.dmi'
					overlays += 'thunder.dmi'
					world << "<font color = #ff8c00>It begins to Storm..."
					sleep(9200)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
					sleep(9200)
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					sleep(5)
					overlays -= 'sunset2.dmi'
					world << "<font color = #ff8c00>It becomes day time..."
					sleep(7200)
					world << "<font color = #EE82EE>The sun begins to set."
					overlays += 'sunset2.dmi'
					sleep(3)
					overlays -= 'sunset2.dmi'
					overlays -= 'rain2.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					overlays += 'sunset.dmi'	// add a 25% dither for a fading effect
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					world << "<font color =#800080>It becomes night time..."
					sleep(9200)
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(5)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					world << "<font color = #EE82EE>The sun begins to rise."
					overlays += 'sunset.dmi'	// remove the dither
					sleep(350)	// pause a moment
					overlays -= 'sunset.dmi'
					overlays += 'rain.dmi'
					world << "<font color = #EE82EE>It begins to sprinkle."
					sleep(300)
					overlays -= 'rain.dmi'
					overlays -= 'snow.dmi'
					overlays -= 'fog2.dmi'
					sleep(5)
					overlays += 'rain2.dmi'
					world << "<font color = #ff8c00>It begins to rain..."
				spawn(9200) daycycle()	// change the 20 to make longer days and nights


/*
	If you prefer real darkness (luminosity = 0), replace the daycycle() proc
	with the one below. Using luminosity for outside darkness is better if
	you want to use other light sources like torches.

			daycycle()
				luminosity = 1 - luminosity	// toggle between 1 and 0
				spawn(20) daycycle()	// change the 20 to make longer days and nights
*/

			SetWeather(WeatherType)
				if(Weather)	// see if this area already has a weather effect
					if(istype(Weather,WeatherType)) return	// no need to reset it
					overlays -= Weather	// remove the weather display
					del(Weather)	// destroy the weather object
				if(WeatherType)	// if WeatherType is null, it just removes the old settings
					Weather = new WeatherType()	// make a new obj/weather of the right type
					overlays += Weather	// display it as an overlay for the area

	inside	// a sample area not affected by the daycycle or weather
		luminosity = 1
obj/rain3
	layer = 99999999999999999999999999999999	// weather appears over the darkness because I think it looks better that way
	icon = 'rain3.dmi'
obj/rain4
	layer = 99999999999999999999999999999999	// weather appears over the darkness because I think it looks better that way
	icon = 'rain4.dmi'
obj/weather
	layer = 7	// weather appears over the darkness because I think it looks better that way

	rain
		icon = 'rain.dmi'

	snow
		icon = 'snow.dmi'