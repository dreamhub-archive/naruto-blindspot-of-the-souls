obj/var/tmp
	walk = 0
	walkm = 7
	Owner
	haveowner = 0
	speeding = 0
	Move_Delay = 0


obj/Move()
	if(!src.move)
		return
	if(src.speeding <= 0)
		src.speeding = 1
		..()
		sleep(src.Move_Delay)
		src.speeding = 0
mob
	var/tmp
		target=""
		Oover
		handseals=0
mob/var
	seals=100
	sealtime=28
mob
	proc
		Handseals()
			if(src.Kaiten)
				return
			if(src.resting)
				return
			if(src.meditating)
				return
			if(src.sphere)
				return
			if(src.ingat)
				return
			if(src.firing)
				return
			if(src.handseals)
				return
			if(src.seals<=5&&src.seals>=0)
				src.random=rand(1,5)
				if(src.random==3)
					usr.firing=1
					usr.handsealsformed += 1
					src<<output("<b><font size=1>You begin to perform your neccessary hand seals","chat")
					sleep(sealtime)
					usr.firing=0
					src.handseals=1
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					sleep(50)
					src.handseals=0
					src.random=rand(1,11)
					if(src.random==4)
						if(src.seals<=99)
							src<<output("<font size=1>Your accuracy with seals increase.","chat")
							src.seals+=rand(1,2)
						else
							return
					if(src.random==2)
						if(src.sealtime>=11)
							src<<output("<font size=1>Your speed with seals increase.","chat")
							src.sealtime-=1
				else
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					usr.firing=1
					src<<output("<b><font size=1>Your hand slipped","chat")
					sleep(10)
					usr.firing=0
			if(src.seals<=30&&src.seals>=6)
				src.random=rand(1,4)
				if(src.random==4)
					usr.firing=1
					src<<output("<b><font size=1>You begin to perform your neccessary hand seals","chat")
					sleep(sealtime)
					usr.firing=0
					src.handseals=1
					usr.handsealsformed += 1
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					sleep(50)
					src.handseals=0
					src.random=rand(1,11)
					if(src.random==4)
						if(src.seals<=99)
							src<<output("<font size=1>Your accuracy with seals increase.","chat")
							src.seals+=rand(1,2)
						else
							return
					if(src.random==2)
						if(src.sealtime>=11)
							src<<output("<font size=1>Your speed with seals increase.","chat")
							src.sealtime-=1
				else
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					usr.firing=1
					src<<output("<b><font size=1>Your hand slipped","chat")
					sleep(10)
					usr.firing=0
			if(src.seals<=60&&src.seals>=31)
				src.random=rand(1,3)
				if(src.random==2)
					usr.firing=1
					usr.handsealsformed += 1
					src<<output("<b><font size=1>You begin to perform your neccessary hand seals","chat")
					sleep(sealtime)
					usr.firing=0
					src.handseals=1
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					sleep(50)
					src.handseals=0
					src.random=rand(1,11)
					if(src.random==4)
						if(src.seals<=99)
							src<<output("<font size=1>Your accuracy with seals increase.","chat")
							src.seals+=rand(1,2)
						else
							return
					if(src.random==2)
						if(src.sealtime>=11)
							src<<output("<font size=1>Your speed with seals increase.","chat")
							src.sealtime-=1
				else
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					usr.firing=1
					src<<output("<b><font size=1>Your hand slipped","chat")
					sleep(10)
					usr.firing=0
			if(src.seals<=90&&src.seals>=61)
				src.random=rand(1,2)
				if(src.random==1)
					usr.firing=1
					usr.handsealsformed += 1
					src<<output("<b><font size=1>You begin to perform your neccessary hand seals","chat")
					sleep(sealtime)
					usr.firing=0
					src.handseals=1
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					sleep(50)
					src.handseals=0
					src.random=rand(1,11)
					if(src.random==4)
						if(src.seals<=99)
							src<<output("<font size=1>Your accuracy with seals increase.","chat")
							src.seals+=rand(1,2)
						else
							return
					if(src.random==2)
						if(src.sealtime>=11)
							src<<output("<font size=1>Your speed with seals increase.","chat")
							src.sealtime-=1
				else
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					src.overlays-='seals.dmi'
					usr.firing=1
					src<<output("<b><font size=1>Your hand slipped","chat")
					sleep(10)
					usr.firing=0
			if(src.seals>=100)
				usr.firing=1
				usr.handsealsformed += 1
				src<<output("<b><font size=1>You begin to perform your neccessary hand seals","chat")
				sleep(sealtime)
				usr.firing=0
				src.handseals=1
				src.overlays-='seals.dmi'
				src.overlays-='seals.dmi'
				src.overlays-='seals.dmi'
				src.overlays-='seals.dmi'
				src.overlays-='seals.dmi'
				sleep(50)
				src.handseals=0
				src.random=rand(1,10)
				if(src.random==2)
					if(src.sealtime>=11)
						src<<output("<font size=1>Your speed with seals increase.","chat")
						src.sealtime-=1
			return
		Chakragain()
			src.random=rand(1,5)
			if(src.random==4)
				src<<output("Your base chakra rises!","chat")
				src.Mchakra+=rand(5,10)
mob/shurikenmove
	verb
		KageShuriken()
			set category="Ninjutsu"
			set name = "Kage Shuriken No Jutsu"
			if(usr.firing)
				return
			if(usr.chakra<=100)
				usr<<output("Not enough chakra.","chat")
				return
			for(var/obj/Shuriken/S in oview(3,usr))
				if(S.Gowner==usr)
					S.icon='kageshuriken.dmi'
					usr.haskageshuriken += 1
					view(usr)<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Kage Shuriken No Jutsu!"
					usr.firing=1
					usr.chakra-=100
					usr.Chakragain()
					S.tai=usr.tai*2

obj
	Shuriken
		icon = 'shuriken.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Shuriken for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)


mob/shurikenmove
	verb
		MeleeShuriken()
			set category="Ninjutsu"
			set name = "Shuriken Melee"
			if(usr.firing)
				return
			var/obj/Shuriken/P = new /obj/Shuriken
			var/obj/Shuriken/S = new /obj/Shuriken
			var/obj/Shuriken/K = new /obj/Shuriken
			var/obj/Shuriken/M = new /obj/Shuriken
			usr.Chakragain()
			usr.hasshurikenmelee += 1
			var/obj/Shuriken/N = new /obj/Shuriken
			if(K)
				K.loc = usr.loc
				K.nin=usr.nin
				K.name="[usr]"
				K.Move_Delay=1.4
				K.Gowner=usr
				walk(K,usr.dir)
			sleep(6)
			if(P)
				P.loc = usr.loc
				if(usr.dir==NORTH)
					P.x-=1
				if(usr.dir==SOUTH)
					P.x+=1
				if(usr.dir==WEST)
					P.y+=1
				if(usr.dir==EAST)
					P.y-=1
				P.nin=usr.nin
				P.name="[usr]"
				P.Move_Delay=1.4
				P.Gowner=usr
				walk(P,usr.dir)
			sleep(6)
			if(M)
				M.loc = usr.loc
				if(usr.dir==NORTH)
					M.x+=1
				if(usr.dir==SOUTH)
					M.x-=1
				if(usr.dir==WEST)
					M.y-=1
				if(usr.dir==EAST)
					M.y+=1
				M.Move_Delay=1.4
				M.nin=usr.nin
				M.name="[usr]"
				M.Gowner=usr
				walk(M,usr.dir)
			sleep(13)
			if(S)
				S.loc = usr.loc
				if(usr.dir==NORTH)
					S.x+=1
				if(usr.dir==SOUTH)
					S.x-=1
				if(usr.dir==WEST)
					S.y-=1
				if(usr.dir==EAST)
					S.y+=1
				S.Move_Delay=1.4
				S.nin=usr.nin
				S.name="[usr]"
				S.Gowner=usr
				walk(S,usr.dir)
			sleep(5)
			if(N)
				N.loc = usr.loc
				if(usr.dir==NORTH)
					N.x-=1
				if(usr.dir==SOUTH)
					N.x+=1
				if(usr.dir==WEST)
					N.y+=1
				if(usr.dir==EAST)
					N.y-=1
				N.Move_Delay=1.4
				N.nin=usr.nin
				N.name="[usr]"
				N.Gowner=usr
				walk(N,usr.dir)
			sleep(10)
			usr.firing = 0
			sleep(21)
			del(P)
			del(S)
			del(K)
			del(M)
			del(N)
mob/Buyou
	verb
		Kagebuyou(mob/M in view(10))
			set category = "Ninjutsu"
			set name = "Kage Konoha Buyou"
			if(usr.buoyu)
				return
			if(M==usr)
				return
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(usr.resting)
				return
			if(usr.chakra<5)
				usr<<output("You don´t have enough chakra.","chat")
				return
			var/nz = M.z
			var/nx = M.x
			var/ny = M.y
			usr.buoyu=1
			usr.haskagekonohabuyou += 1
			usr.overlays -= usr.hair
			var/turf/T=locate(nx,ny+1,nz)
			var/turf/T2=locate(nx,ny-1,nz)
			var/turf/T3=locate(nx+1,ny,nz)
			var/turf/T4=locate(nx-1,ny,nz)
			if(T&&T2&&T3&&T4&&T.density&&T2.density&&T3.density&&T4.density)
				usr<<output("Sorry you can´t go neither any sides of [M]","chat")
				return
			var/random = rand(1,10)
			if(random == 6||random==1)
				if(usr.tai<=10)
					usr.taiexp += rand(1,15)
					usr.exp += rand(1,10)
				if(usr.tai>10&&usr.tai<=30)
					usr.taiexp += rand(1,10)
					usr.exp += rand(1,7)
				if(usr.tai>30)
					usr.taiexp += rand(1,5)
					usr.exp += rand(1,5)
				usr.taiup()
				usr.Levelup()
			usr.chakra-=5
			if(M.dir==SOUTH)
				if(T.density==0)
					flick("zan",usr)
					sleep(2)
					usr.loc=locate(nx,ny+1,nz)
					if(M.dir==SOUTH)
						usr.dir=SOUTH
					if(M.dir==NORTH)
						usr.dir=NORTH
					if(M.dir==EAST)
						usr.dir=EAST
					if(M.dir==WEST)
						usr.dir=WEST
					if(M.dir==NORTHEAST)
						usr.dir=NORTHEAST
					if(M.dir==NORTHWEST)
						usr.dir=NORTHWEST
					if(M.dir==SOUTHEAST)
						usr.dir=SOUTHEAST
					if(M.dir==SOUTHWEST)
						usr.dir=SOUTHWEST
					usr.buoyu=0
					usr.overlays += usr.hair
					return
			if(M.dir==NORTH)
				if(T2.density==0)
					flick("zan",usr)
					sleep(2)
					usr.loc=locate(nx,ny-1,nz)
					if(M.dir==SOUTH)
						usr.dir=SOUTH
					if(M.dir==NORTH)
						usr.dir=NORTH
					if(M.dir==EAST)
						usr.dir=EAST
					if(M.dir==WEST)
						usr.dir=WEST
					if(M.dir==NORTHEAST)
						usr.dir=NORTHEAST
					if(M.dir==NORTHWEST)
						usr.dir=NORTHWEST
					if(M.dir==SOUTHEAST)
						usr.dir=SOUTHEAST
					if(M.dir==SOUTHWEST)
						usr.dir=SOUTHWEST
					usr.buoyu=0
					usr.overlays += usr.hair
					return
			if(M.dir==WEST)
				if(T3.density==0)
					flick("zan",usr)
					sleep(2)
					usr.loc=locate(nx+1,ny,nz)
					if(M.dir==SOUTH)
						usr.dir=SOUTH
					if(M.dir==NORTH)
						usr.dir=NORTH
					if(M.dir==EAST)
						usr.dir=EAST
					if(M.dir==WEST)
						usr.dir=WEST
					if(M.dir==NORTHEAST)
						usr.dir=NORTHEAST
					if(M.dir==NORTHWEST)
						usr.dir=NORTHWEST
					if(M.dir==SOUTHEAST)
						usr.dir=SOUTHEAST
					if(M.dir==SOUTHWEST)
						usr.dir=SOUTHWEST
					usr.buoyu=0
					usr.overlays += usr.hair
					return
			if(M.dir==WEST)
				if(T4.density==0)
					flick("zan",usr)
					sleep(2)
					usr.loc=locate(nx-1,ny,nz)
					if(M.dir==SOUTH)
						usr.dir=SOUTH
					if(M.dir==NORTH)
						usr.dir=NORTH
					if(M.dir==EAST)
						usr.dir=EAST
					if(M.dir==WEST)
						usr.dir=WEST
					if(M.dir==NORTHEAST)
						usr.dir=NORTHEAST
					if(M.dir==NORTHWEST)
						usr.dir=NORTHWEST
					if(M.dir==SOUTHEAST)
						usr.dir=SOUTHEAST
					if(M.dir==SOUTHWEST)
						usr.dir=SOUTHWEST
					usr.buoyu=0
					usr.overlays += usr.hair
					return
			if(M.dir==SOUTHWEST)
				if(T.density==0)
					flick("zan",usr)
					sleep(2)
					usr.loc=locate(nx+1,ny+1,nz)
					if(M.dir==SOUTH)
						usr.dir=SOUTH
					if(M.dir==NORTH)
						usr.dir=NORTH
					if(M.dir==EAST)
						usr.dir=EAST
					if(M.dir==WEST)
						usr.dir=WEST
					if(M.dir==NORTHEAST)
						usr.dir=NORTHEAST
					if(M.dir==NORTHWEST)
						usr.dir=NORTHWEST
					if(M.dir==SOUTHEAST)
						usr.dir=SOUTHEAST
					if(M.dir==SOUTHWEST)
						usr.dir=SOUTHWEST
					usr.buoyu=0
					usr.overlays += usr.hair
					return
			if(M.dir==SOUTHEAST)
				if(T.density==0)
					flick("zan",usr)
					sleep(2)
					usr.loc=locate(nx-1,ny+1,nz)
					if(M.dir==SOUTH)
						usr.dir=SOUTH
					if(M.dir==NORTH)
						usr.dir=NORTH
					if(M.dir==EAST)
						usr.dir=EAST
					if(M.dir==WEST)
						usr.dir=WEST
					if(M.dir==NORTHEAST)
						usr.dir=NORTHEAST
					if(M.dir==NORTHWEST)
						usr.dir=NORTHWEST
					if(M.dir==SOUTHEAST)
						usr.dir=SOUTHEAST
					if(M.dir==SOUTHWEST)
						usr.dir=SOUTHWEST
					usr.buoyu=0
					usr.overlays += usr.hair
					return
			if(M.dir==NORTHWEST)
				if(T.density==0)
					flick("zan",usr)
					sleep(2)
					usr.loc=locate(nx+1,ny-1,nz)
					if(M.dir==SOUTH)
						usr.dir=SOUTH
					if(M.dir==NORTH)
						usr.dir=NORTH
					if(M.dir==EAST)
						usr.dir=EAST
					if(M.dir==WEST)
						usr.dir=WEST
					if(M.dir==NORTHEAST)
						usr.dir=NORTHEAST
					if(M.dir==NORTHWEST)
						usr.dir=NORTHWEST
					if(M.dir==SOUTHEAST)
						usr.dir=SOUTHEAST
					if(M.dir==SOUTHWEST)
						usr.dir=SOUTHWEST
					usr.buoyu=0
					usr.overlays += usr.hair
					return
			if(M.dir==NORTHEAST)
				if(T.density==0)
					flick("zan",usr)
					sleep(2)
					usr.loc=locate(nx-1,ny-1,nz)
					if(M.dir==SOUTH)
						usr.dir=SOUTH
					if(M.dir==NORTH)
						usr.dir=NORTH
					if(M.dir==EAST)
						usr.dir=EAST
					if(M.dir==WEST)
						usr.dir=WEST
					if(M.dir==NORTHEAST)
						usr.dir=NORTHEAST
					if(M.dir==NORTHWEST)
						usr.dir=NORTHWEST
					if(M.dir==SOUTHEAST)
						usr.dir=SOUTHEAST
					if(M.dir==SOUTHWEST)
						usr.dir=SOUTHWEST
					usr.buoyu=0
					usr.overlays += usr.hair
					return
			usr.buoyu=0
			usr.overlays += usr.hair


mob
	verb
		HengeNoJutsu(mob/M in oview(6))
			set category = "Genjutsu"
			set name = "Henge No Jutsu"
			usr.Handseals()
			if(usr.Henge)
				return
			if(usr.firing)
				return
			if(usr.Kaiten)
				return
			if(usr.resting)
				return
			if(usr.inso)
				return
			if(!usr.handseals)
				return
			if(M&&M.kuchiyose)
				usr<<output("Cannot Henge that.","chat")
				return
			else
				if(usr.hengeN>=100)
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Henge!","chat")
					var/list/O = usr.overlays.Copy()
					usr.firing = 1
					usr.move = 0
					usr.hashengenojutsu += 1
					usr.chakra -= 10
					usr.Henge=1
					usr.Chakragain()
					usr.hengeN += 1
					usr.firing = 0
					usr.overlays = usr.overlays.Remove(usr.overlays)
					usr.icon = M.icon
					flick("smoke2",usr)
					usr.overlays += M.overlays
					XD
						sleep(170)
						switch(input("Do you wish to revert from Henge?","Henge",) in list("Yes","No"))
							if("Yes")
								usr.overlays = null
								usr.overlays += usr.hair
								usr.Henge = 0
								usr.firing=0
								usr.overlays = O.Copy()
								usr.icon = usr.Oicon
								usr.random = rand(1,15)
								if(random == 5||random==1)
									usr.genexp += rand(1,10)
									usr.genup()
									usr.Skills()
									return
								return
							if("No")
								usr.chakra-=20
								usr.random = rand(1,22)
								if(random == 5||random==1)
									usr.genexp += rand(1,10)
									usr.genup()
									usr.Chakragain()
									usr.Skills()
								goto XD
				else
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Henge!","chat")
					var/list/O = usr.overlays.Copy()
					usr.firing = 1
					usr.move = 0
					usr.chakra -= 10
					usr.Henge=1
					usr.hengeN += 1
					usr.move = 1
					usr.firing = 0
					usr.overlays = usr.overlays.Remove(usr.overlays)
					if(M)
						usr.icon = M.icon
					flick("smoke2",usr)
					usr.overlays += M.overlays
					sleep(170)
					usr.overlays = null
					usr.overlays += usr.hair
					usr.Henge = 0
					usr.overlays = O.Copy()
					usr.icon = usr.Oicon
					usr.random = rand(1,15)
					if(random == 5||random==1)
						usr.genexp += rand(1,10)
						usr.genup()
						usr.Skills()




mob/var/tmp/goingmange=0
mob/uchiha
	verb
		MangekyouPrep()
			set category="Doujutsu"
			set name = "Use Mangekyou"
			if(usr.firing)
				return
			usr.goingmange=1
			usr.sharingan3=0
			if(usr.Suses<=200)
				usr.Suses=201
			usr<<output("Now use Sharingan","chat")
			sleep(100)
			usr.goingmange=0
			usr.sharingan3=1

/*			if(usr.firing)
				return
			usr.goingmange=1
			usr.sharingan3=0
			if(usr.Suses<=w00)
				usr.Suses=w01
			usr<<output("Now use Sharingan","chat")
			sleep(100)
			usr.goingmange=0
			usr.sharingan3=1
*/
obj
	Sharingan1_1
		icon = 'Sharingan1.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	Sharingan1_2
		icon = 'Sharingan1.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	Sharingan2_1
		icon = 'Sharingan2.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	Sharingan2_2
		icon = 'Sharingan2.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	Sharingan3_1
		icon = 'Sharingan3.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	Sharingan3_2
		icon = 'Sharingan3.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	MangekyouBrother1
		icon = 'MangekyouBrother.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouBrother2
		icon = 'MangekyouBrother.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	MangekyouSasuke1
		icon = 'MangekyouSasuke.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouSasuke2
		icon = 'MangekyouSasuke.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	MangekyouMadara1
		icon = 'MangekyouMadara.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouMadara2
		icon = 'MangekyouMadara.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	MangekyouItachi1
		icon = 'MangekyouItachi.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouItachi2
		icon = 'MangekyouItachi.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	MangekyouCustom1_1
		icon = 'MangekyouCustom1.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouCustom1_2
		icon = 'MangekyouCustom1.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32

obj
	MangekyouCustom2_1
		icon = 'MangekyouCustom2.dmi'
		icon_state = "left"
		pixel_x = -32
		pixel_y = 32
obj
	MangekyouCustom2_2
		icon = 'MangekyouCustom2.dmi'
		icon_state = "right"
		pixel_x = 32
		pixel_y = 32


mob/uchiha
	verb
		Sharingan_Revert() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Sharingan Revert"
			if(usr.shari) // If the mob's firing var is one...
				usr<<output("You release your Sharingan.","chat")
				usr.icon = usr.Oicon
				usr.see_invisible = 0
				usr.nin=usr.Mnin
				usr.gen=usr.Mgen
				usr.inmangekyou = 0
				usr.goingmange=0
				usr.inspecialstate = 0
				usr.verbs -= /mob/uchiha/verb/Sharinganilluminate
				usr.verbs -= /mob/uchiha/verb/Sharinganfreeze
				usr.verbs -= /mob/uchiha/verb/Amateratsu
				usr.verbs -= /mob/uchiha/verb/Tsukiyomi
				usr.verbs -= /mob/uchiha/verb/Susanoo
				usr.verbs -= /mob/uchiha/verb/Utakata
				usr.verbs -= /mob/uchi/verb/Counter
				usr.verbs -= /mob/uchiha/verb/Sharingan_Revert
				usr.shari = 0
				sleep(50)
				usr.ST=0
				return

mob/uchiha
	verb
		Sharinganfreeze(mob/M in oview(1)) // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Sharingan Freeze"
			if(usr.firing)
				return
			if(M)
				if(M.froze)
					usr << "Their already froze.."
					return

			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(usr.froze)
				return
			else // If the firing var isn't 1...
				M<<output("Your frozen by [usr]'s Sharingan.","chat")
				usr<<output("You froze [M] with your Sharingan","chat")
				var/Sleeptime = round(usr.gen -M.gen)
				if(Sleeptime <= 1)
					Sleeptime = 55
					M.Frozen = 1
					M.froze = 1
					sleep(Sleeptime)
					if(M)
						M.Frozen=0
						M<<output("You break out of [usr]'s Sharingan freeze.","chat")
						usr<<output("[M] is free from your Sharingan!","chat")
						M.froze = 0
					sleep(8)
				else
					M.Frozen=1
					M.froze = 1
					sleep(Sleeptime)
					if(M)
						M.Frozen=0
						M<<output("You break out of [usr]'s Sharingan freeze.","chat")
						usr<<output("[M] is free from your Sharingan!","chat")
						M.froze = 0
					sleep(8)
				sleep(100)
				usr.froze=0
				if(M)
					M.froze=0
					M.Frozen=0
mob/var/tmp/illuminating=0
mob/uchiha
	verb
		Sharinganilluminate() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Illuminate"
			if(usr.illuminating)
				return
			usr.illuminating=1
			usr.hassharinganilluminate += 1
			for(var/mob/npcs/Bunshin/B in world)
				if(usr.Mnin <= 25&&usr.Mgen <= 15&&usr.Mtai <= 20)
					usr << "Sorry not strong enough......"
					return
				else
					var/image/I = image('Bun.dmi',B,"googa")
					src << I
					usr.illu = 1
			for(var/mob/npcs/KBunshin/K in world)
				if(usr.Mnin <= 100&&usr.Mgen <= 111&&usr.Mtai <= 100)
					usr << "no......"
					return
				else
					var/image/I = image('Bun.dmi',K,"googa")
					src << I
					usr.illu = 1
			for(var/mob/M in oview(10))
				M.invisibility = 0
				if(M.kawa)
					M.overlays+='Bun.dmi'
			sleep(40)
			usr.illuminating=0

mob/proc/stoptsuki()
	hurt
		if(src.stop == 0)
			src.health -= times
			src<<output("[dude] tsukiyomi does [times] damage.","chat")
			dude<<"tsukiyomi does [times]."
			sleep(20)
			goto hurt
		else
			return

turf/Entered(O)
	for(var/obj/tsukiyomimemory1/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/tsukiyomimemory2/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/tsukiyomimemory3/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/tsukiyomimemoryfree/Obj in src.contents)
		Obj.Trigger(O)
	..()
obj/tsukiyomimemoryfree
	icon = 'tsukiyomi light.dmi'
	proc/Trigger(mob/M)
		if(istype(M,/obj/)) del(M)
		else
			if(M.tsukiyomimemories>=3)
				M.loc = locate(10,319,3)
				del src
				return
obj/tsukiyomimemory1
	icon = 'tsukiyomi light.dmi'
	proc/Trigger(mob/M)
		if(istype(M,/obj/)) del(M)
		else
			if(M.immortal)
				M<<output("Madara: heehee now i will show you how they all fell!!!!!","chat")
				M.Frozen=1
				M.tsukiyomimemories += 1
				M.firing=1
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				sleep(2)
				M.loc = locate(148,27,3)
				sleep(20)
				M<<output("Madara: i needed to test my power so.........","chat")
				sleep(25)
				M.loc = locate(117,30,3)
				M<<output("Madara: in one blink of the eye they were all dead!!!!!","chat")
				sleep(30)
				M<<output("Madara: now you know the truth so feel the pain!!!!!","chat")
				M.move=1
				M.loc = locate(M.xco,M.yco,M.zco)
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				M.firing=0
				del src
				return
			if(M.Parmor)
				M.armorhitrate += 10
				M<<output("Madara: heehee now i will show you how they all fell!!!!!","chat")
				M.Frozen=1
				M.tsukiyomimemories += 1
				M.firing=1
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				sleep(2)
				M.loc = locate(148,27,3)
				sleep(20)
				M<<output("Madara: i needed to test my power so.........","chat")
				sleep(25)
				M.loc = locate(117,30,3)
				M<<output("Madara: in one blink of the eye they were all dead!!!!!","chat")
				sleep(30)
				M<<output("Madara: now you know the truth so feel the pain!!!!!","chat")
				M.move=1
				M.loc = locate(M.xco,M.yco,M.zco)
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				M.firing=0
				del src
				return
			if(M.Sarmor)
				M.armorhitrate += 10
				M<<output("Madara: heehee now i will show you how they all fell!!!!!","chat")
				M.Frozen=1
				M.tsukiyomimemories += 1
				M.firing=1
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				sleep(2)
				M.loc = locate(148,27,3)
				sleep(20)
				M<<output("Madara: i needed to test my power so.........","chat")
				sleep(25)
				M.loc = locate(117,30,3)
				M<<output("Madara: in one blink of the eye they were all dead!!!!!","chat")
				sleep(30)
				M<<output("Madara: now you know the truth so feel the pain!!!!!","chat")
				M.move=1
				M.loc = locate(M.xco,M.yco,M.zco)
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				M.firing=0
				del src
				return
			if(M.health>=1)
				var/mob/O = src.owner
				M<<output("Madara: heehee now i will show you how they all fell!!!!!","chat")
				M.Frozen=1
				M.tsukiyomimemories += 1
				M.firing=1
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				sleep(2)
				M.loc = locate(148,27,3)
				sleep(20)
				M<<output("Madara: i needed to test my power so.........","chat")
				sleep(25)
				M.loc = locate(117,30,3)
				M<<output("Madara: in one blink of the eye they were all dead!!!!!","chat")
				sleep(30)
				M<<output("Madara: now you know the truth so feel the pain!!!!!","chat")
				M.move=1
				M.loc = locate(M.xco,M.yco,M.zco)
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				var/damage = round(O.gen*3)
				M.health -= damage
				view(O)<<output("[M] has recieved [damage] damage from Tsukiyomi God of the Moon (Moon Reader)","chat")
				view(M)<<output("[M] has recieved [damage] damage from Tsukiyomi God of the Moon (Moon Reader)","chat")
				M.firing=0
				if(M.health <=0)
					M.Death(O)
				del src


obj/tsukiyomimemory2
	icon = 'tsukiyomi light.dmi'
	proc/Trigger(mob/M)
		if(istype(M,/obj/)) del(M)
		else
			if(M.immortal)
				M<<output("Obito: what's wrong [M]!?!?!?","chat")
				M.Frozen=1
				M.tsukiyomimemories += 2
				M.firing=1
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				sleep(2)
				M.loc = locate(148,27,3)
				sleep(20)
				M<<output("[M]: there all dead who did this.........","chat")
				sleep(25)
				M.loc = locate(117,30,3)
				M<<output("Obito: hehehe foolish child you still dont understand","chat")
				sleep(30)
				M<<output("[M]: Obito WHY!?!?!?!?! AHHHHHHHHHHH!!!!!!!!!!!!! STOP IT!!!!!!!","chat")
				M.move=1
				M.loc = locate(M.xco,M.yco,M.zco)
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				M.firing=0
				del src
				return
			if(M.Parmor)
				M.armorhitrate += 10
				M<<output("Obito: what's wrong [M]!?!?!?","chat")
				M.Frozen=1
				M.tsukiyomimemories += 2
				M.firing=1
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				sleep(2)
				M.loc = locate(148,27,3)
				sleep(20)
				M<<output("[M]: there all dead who did this.........","chat")
				sleep(25)
				M.loc = locate(117,30,3)
				M<<output("Obito: hehehe foolish child you still dont understand","chat")
				sleep(30)
				M<<output("[M]: Obito WHY!?!?!?!?! AHHHHHHHHHHH!!!!!!!!!!!!! STOP IT!!!!!!!","chat")
				M.move=1
				M.loc = locate(M.xco,M.yco,M.zco)
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				M.firing=0
				del src
				return
			if(M.Sarmor)
				M.armorhitrate += 10
				M<<output("Obito: what's wrong [M]!?!?!?","chat")
				M.Frozen=1
				M.tsukiyomimemories += 2
				M.firing=1
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				sleep(2)
				M.loc = locate(148,27,3)
				sleep(20)
				M<<output("[M]: there all dead who did this.........","chat")
				sleep(25)
				M.loc = locate(117,30,3)
				M<<output("Obito: hehehe foolish child you still dont understand","chat")
				sleep(30)
				M<<output("[M]: Obito WHY!?!?!?!?! AHHHHHHHHHHH!!!!!!!!!!!!! STOP IT!!!!!!!","chat")
				M.move=1
				M.loc = locate(M.xco,M.yco,M.zco)
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				M.firing=0
				del src
				return
			if(M.health>=1)
				var/mob/O = src.owner
				M<<output("Obito: what's wrong [M]!?!?!?","chat")
				M.Frozen=1
				M.tsukiyomimemories += 2
				M.firing=1
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				sleep(2)
				M.loc = locate(148,27,3)
				sleep(20)
				M<<output("Obito: there all dead who did this.........","chat")
				sleep(25)
				M.loc = locate(117,30,3)
				M<<output("Obito: hehehe foolish child you still dont understand","chat")
				sleep(30)
				M<<output("[M]: Obito WHY!?!?!?!?! AHHHHHHHHHHH!!!!!!!!!!!!! STOP IT!!!!!!!","chat")
				M.move=1
				M.loc = locate(M.xco,M.yco,M.zco)
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				var/damage = round(O.gen*3)
				M.health -= damage
				view(O)<<output("[M] has recieved [damage] damage from Tsukiyomi God of the Moon (Moon Reader)","chat")
				view(M)<<output("[M] has recieved [damage] damage from Tsukiyomi God of the Moon (Moon Reader)","chat")
				M.firing=0
				if(M.health <=0)
					M.Death(O)
				del src

obj/tsukiyomimemory3
	icon = 'tsukiyomi light.dmi'
	proc/Trigger(mob/M)
		if(istype(M,/obj/)) del(M)
		else
			if(M.immortal)
				M<<output("Itachi: hehehe","chat")
				M.Frozen=1
				M.tsukiyomimemories += 2
				M.firing=1
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				sleep(2)
				M.loc = locate(148,27,3)
				sleep(20)
				M<<output("[M]: there all dead who did this.........","chat")
				sleep(25)
				M.loc = locate(117,30,3)
				M<<output("Itachi: hehehe foolish child you still dont understand","chat")
				sleep(30)
				M<<output("[M]: ITACHI WHY!?!?!?!?! AHHHHHHHHHHH!!!!!!!!!!!!! STOP IT!!!!!!!","chat")
				M.move=1
				M.loc = locate(M.xco,M.yco,M.zco)
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				M.firing=0
				del src
				return
			if(M.Parmor)
				M.armorhitrate += 10
				M<<output("Itachi: hehehe","chat")
				M.Frozen=1
				M.tsukiyomimemories += 2
				M.firing=1
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				sleep(2)
				M.loc = locate(148,27,3)
				sleep(20)
				M<<output("[M]: there all dead who did this.........","chat")
				sleep(25)
				M.loc = locate(117,30,3)
				M<<output("Itachi: hehehe foolish child you still dont understand","chat")
				sleep(30)
				M<<output("[M]: ITACHI WHY!?!?!?!?! AHHHHHHHHHHH!!!!!!!!!!!!! STOP IT!!!!!!!","chat")
				M.move=1
				M.loc = locate(M.xco,M.yco,M.zco)
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				M.firing=0
				del src
				return
			if(M.Sarmor)
				M.armorhitrate += 10
				M<<output("Itachi: hehehe","chat")
				M.Frozen=1
				M.tsukiyomimemories += 2
				M.firing=1
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				sleep(2)
				M.loc = locate(148,27,3)
				sleep(20)
				M<<output("[M]: there all dead who did this.........","chat")
				sleep(25)
				M.loc = locate(117,30,3)
				M<<output("Itachi: hehehe foolish child you still dont understand","chat")
				sleep(30)
				M<<output("[M]: ITACHI WHY!?!?!?!?! AHHHHHHHHHHH!!!!!!!!!!!!! STOP IT!!!!!!!","chat")
				M.move=1
				M.loc = locate(M.xco,M.yco,M.zco)
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				M.firing=0
				del src
				return
			if(M.health>=1)
				var/mob/O = src.owner
				M<<output("Itachi: hehehe","chat")
				M.Frozen=1
				M.tsukiyomimemories += 2
				M.firing=1
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				sleep(2)
				M.loc = locate(148,27,3)
				sleep(20)
				M<<output("[M]: there all dead who did this.........","chat")
				sleep(25)
				M.loc = locate(117,30,3)
				M<<output("Itachi: hehehe foolish child you still dont understand","chat")
				sleep(30)
				M<<output("[M]: ITACHI WHY!?!?!?!?! AHHHHHHHHHHH!!!!!!!!!!!!! STOP IT!!!!!!!","chat")
				M.move=1
				M.loc = locate(M.xco,M.yco,M.zco)
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				var/damage = round(O.gen*3)
				M.health -= damage
				view(O)<<output("[M] has recieved [damage] damage from Tsukiyomi God of the Moon (Moon Reader)","chat")
				view(M)<<output("[M] has recieved [damage] damage from Tsukiyomi God of the Moon (Moon Reader)","chat")
				M.firing=0
				if(M.health <=0)
					M.Death(O)
				del src

//Tsukiyomi

mob/uchiha
	verb
		Tsukiyomi(mob/M in oview(5)) // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Tsukiyomi"
			set desc = "Tsukuyomi - God of the Moon (Moon Reader)"
			if(usr.tsukiyomifired)
				usr<<output("Your right eye can only handle 1 Tsukiyomi at a time!!!","chat")
				switch(input("Are you sure you would like to push the limit?", "Push Limit?") in list ("Yes","No"))
					if("Yes")
						if(!usr.eternalms)
							usr.hastsukiyomi += 1
							usr.blindnessing += 9
							M<<output("[usr]: You shall learn pain!","chat")
							M.Frozen=1
							M.firing=1
							usr.tsukiyomifired = 1
							usr.verbs += /mob/uchiha/verb/TsukiyomiFireBall
							M.froze = 1
							M.xco = M.x
							M.yco = M.y
							M.zco = M.z
							var/obj/tsukiyomimemoryfree/Q = new /obj/tsukiyomimemoryfree
							var/obj/tsukiyomimemoryfree/QQ = new /obj/tsukiyomimemoryfree
							var/obj/tsukiyomimemoryfree/QQQ = new /obj/tsukiyomimemoryfree
							var/obj/tsukiyomimemoryfree/QQQQ = new /obj/tsukiyomimemoryfree
							var/obj/tsukiyomimemoryfree/QQQQQ = new /obj/tsukiyomimemoryfree
							var/obj/tsukiyomimemory1/W = new /obj/tsukiyomimemory1
							var/obj/tsukiyomimemory1/WW = new /obj/tsukiyomimemory1
							var/obj/tsukiyomimemory1/WWW = new /obj/tsukiyomimemory1
							var/obj/tsukiyomimemory1/WWWW = new /obj/tsukiyomimemory1
							var/obj/tsukiyomimemory1/WWWWW = new /obj/tsukiyomimemory1
							var/obj/tsukiyomimemory2/R = new /obj/tsukiyomimemory2
							var/obj/tsukiyomimemory2/RR = new /obj/tsukiyomimemory2
							var/obj/tsukiyomimemory2/RRR = new /obj/tsukiyomimemory2
							var/obj/tsukiyomimemory2/RRRR = new /obj/tsukiyomimemory2
							var/obj/tsukiyomimemory3/E = new /obj/tsukiyomimemory3
							var/obj/tsukiyomimemory3/EE = new /obj/tsukiyomimemory3
							var/obj/tsukiyomimemory3/EEE = new /obj/tsukiyomimemory3
							var/obj/tsukiyomimemory3/EEEE = new /obj/tsukiyomimemory3
							Q.loc = locate(12,41,3)
							QQ.loc = locate(21,37,3)
							QQQ.loc = locate(58,56,3)
							QQQQ.loc = locate(44,44,3)
							QQQQQ.loc = locate(60,1,3)
							W.loc = locate(1,46,3)
							WW.loc = locate(36,48,3)
							WWW.loc = locate(50,37,3)
							WWWW.loc = locate(11,29,3)
							WWWWW.loc = locate(1,26,3)
							R.loc = locate(16,33,3)
							RR.loc = locate(24,21,3)
							RRR.loc = locate(15,2,3)
							RRRR.loc = locate(29,3,3)
							E.loc = locate(43,14,3)
							EE.loc = locate(45,2,3)
							EEE.loc = locate(57,23,3)
							EEEE.loc = locate(46,22,3)
							sleep(2)
							Q.owner = usr
							QQ.owner = usr
							QQQ.owner = usr
							QQQQ.owner = usr
							QQQQQ.owner = usr
							W.owner = usr
							WW.owner = usr
							WWW.owner = usr
							WWWW.owner = usr
							WWWWW.owner = usr
							R.owner = usr
							RR.owner = usr
							RRR.owner = usr
							RRRR.owner = usr
							E.owner = usr
							EE.owner = usr
							EEE.owner = usr
							EEEE.owner = usr
							usr.loc = locate(36,22,3)
							M.loc = locate(2,10,3)
							sleep(20)
							M.move=1
							M.froze = 0
							M.Frozen=0
							M.firing=0
							sleep(20)
							var/damage = round(usr.gen*3)
							M.health -= damage
							view(usr)<<output("[M] has recieved [damage] damage from Tsukiyomi God of the Moon (Moon Reader)","chat")
							M.firing=0
							if(M.health <=0)
								M.Death(usr)
							sleep(2900)
							usr.tsukiyomifired = 0
							usr.verbs -= /mob/uchiha/verb/TsukiyomiFireBall
							usr.blindnessing += 1
							for(var/obj/tsukiyomimemory1/F)
								if(F.owner==usr)
									del(F)
							for(var/obj/tsukiyomimemory2/FF)
								if(FF.owner==usr)
									del(FF)
							for(var/obj/tsukiyomimemory3/FFF)
								if(FFF.owner==usr)
									del(FFF)
							for(var/obj/tsukiyomimemoryfree/FFFF)
								if(FFFF.owner==usr)
									del(FFFF)
							return
						else
							usr<<output("Your right eye can only handle 1 Tsukiyomi at a time!!!","chat")
							return
					if("No")
						return
			if(usr.firing)
				return
			if(M.froze)
				return
			if(M.immortal)
				usr.hastsukiyomi += 1
				M<<output("[usr]: You shall learn pain!","chat")
				M.Frozen=1
				M.firing=1
				usr.tsukiyomifired = 1
				usr.verbs += /mob/uchiha/verb/TsukiyomiFireBall
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				var/obj/tsukiyomimemoryfree/Q = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQQQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQQQQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemory1/W = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WWW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WWWW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WWWWW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory2/R = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory2/RR = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory2/RRR = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory2/RRRR = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory3/E = new /obj/tsukiyomimemory3
				var/obj/tsukiyomimemory3/EE = new /obj/tsukiyomimemory3
				var/obj/tsukiyomimemory3/EEE = new /obj/tsukiyomimemory3
				var/obj/tsukiyomimemory3/EEEE = new /obj/tsukiyomimemory3
				Q.loc = locate(12,41,3)
				QQ.loc = locate(21,37,3)
				QQQ.loc = locate(58,56,3)
				QQQQ.loc = locate(44,44,3)
				QQQQQ.loc = locate(60,1,3)
				W.loc = locate(1,46,3)
				WW.loc = locate(36,48,3)
				WWW.loc = locate(50,37,3)
				WWWW.loc = locate(11,29,3)
				WWWWW.loc = locate(1,26,3)
				R.loc = locate(16,33,3)
				RR.loc = locate(24,21,3)
				RRR.loc = locate(15,2,3)
				RRRR.loc = locate(29,3,3)
				E.loc = locate(43,14,3)
				EE.loc = locate(45,2,3)
				EEE.loc = locate(57,23,3)
				EEEE.loc = locate(46,22,3)
				sleep(2)
				Q.owner = usr
				QQ.owner = usr
				QQQ.owner = usr
				QQQQ.owner = usr
				QQQQQ.owner = usr
				W.owner = usr
				WW.owner = usr
				WWW.owner = usr
				WWWW.owner = usr
				WWWWW.owner = usr
				R.owner = usr
				RR.owner = usr
				RRR.owner = usr
				RRRR.owner = usr
				E.owner = usr
				EE.owner = usr
				EEE.owner = usr
				EEEE.owner = usr
				usr.loc = locate(36,22,3)
				M.loc = locate(2,10,3)
				sleep(20)
				M.move=1
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				M.firing=0
				sleep(2900)
				usr.tsukiyomifired = 0
				usr.verbs -= /mob/uchiha/verb/TsukiyomiFireBall
				usr.blindnessing += 1
				for(var/obj/tsukiyomimemory1/F)
					if(F.owner==usr)
						del(F)
				for(var/obj/tsukiyomimemory2/FF)
					if(FF.owner==usr)
						del(FF)
				for(var/obj/tsukiyomimemory3/FFF)
					if(FFF.owner==usr)
						del(FFF)
				for(var/obj/tsukiyomimemoryfree/FFFF)
					if(FFFF.owner==usr)
						del(FFFF)
				return
			if(M.Parmor)
				M.armorhitrate += 10
				usr.hastsukiyomi += 1
				M<<output("[usr]: You shall learn pain!","chat")
				M.Frozen=1
				M.firing=1
				usr.tsukiyomifired = 1
				usr.verbs += /mob/uchiha/verb/TsukiyomiFireBall
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				var/obj/tsukiyomimemoryfree/Q = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQQQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQQQQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemory1/W = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WWW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WWWW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WWWWW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory2/R = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory2/RR = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory2/RRR = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory2/RRRR = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory3/E = new /obj/tsukiyomimemory3
				var/obj/tsukiyomimemory3/EE = new /obj/tsukiyomimemory3
				var/obj/tsukiyomimemory3/EEE = new /obj/tsukiyomimemory3
				var/obj/tsukiyomimemory3/EEEE = new /obj/tsukiyomimemory3
				Q.loc = locate(12,41,3)
				QQ.loc = locate(21,37,3)
				QQQ.loc = locate(58,56,3)
				QQQQ.loc = locate(44,44,3)
				QQQQQ.loc = locate(60,1,3)
				W.loc = locate(1,46,3)
				WW.loc = locate(36,48,3)
				WWW.loc = locate(50,37,3)
				WWWW.loc = locate(11,29,3)
				WWWWW.loc = locate(1,26,3)
				R.loc = locate(16,33,3)
				RR.loc = locate(24,21,3)
				RRR.loc = locate(15,2,3)
				RRRR.loc = locate(29,3,3)
				E.loc = locate(43,14,3)
				EE.loc = locate(45,2,3)
				EEE.loc = locate(57,23,3)
				EEEE.loc = locate(46,22,3)
				sleep(2)
				Q.owner = usr
				QQ.owner = usr
				QQQ.owner = usr
				QQQQ.owner = usr
				QQQQQ.owner = usr
				W.owner = usr
				WW.owner = usr
				WWW.owner = usr
				WWWW.owner = usr
				WWWWW.owner = usr
				R.owner = usr
				RR.owner = usr
				RRR.owner = usr
				RRRR.owner = usr
				E.owner = usr
				EE.owner = usr
				EEE.owner = usr
				EEEE.owner = usr
				usr.loc = locate(36,22,3)
				M.loc = locate(2,10,3)
				sleep(20)
				M.move=1
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				M.firing=0
				sleep(2900)
				usr.tsukiyomifired = 0
				usr.verbs -= /mob/uchiha/verb/TsukiyomiFireBall
				usr.blindnessing += 1
				for(var/obj/tsukiyomimemory1/F)
					if(F.owner==usr)
						del(F)
				for(var/obj/tsukiyomimemory2/FF)
					if(FF.owner==usr)
						del(FF)
				for(var/obj/tsukiyomimemory3/FFF)
					if(FFF.owner==usr)
						del(FFF)
				for(var/obj/tsukiyomimemoryfree/FFFF)
					if(FFFF.owner==usr)
						del(FFFF)
				return
			if(M.Sarmor)
				M.armorhitrate += 10
				usr.hastsukiyomi += 1
				M<<output("[usr]: You shall learn pain!","chat")
				M.Frozen=1
				M.firing=1
				usr.tsukiyomifired = 1
				usr.verbs += /mob/uchiha/verb/TsukiyomiFireBall
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				var/obj/tsukiyomimemoryfree/Q = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQQQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQQQQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemory1/W = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WWW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WWWW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WWWWW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory2/R = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory2/RR = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory2/RRR = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory2/RRRR = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory3/E = new /obj/tsukiyomimemory3
				var/obj/tsukiyomimemory3/EE = new /obj/tsukiyomimemory3
				var/obj/tsukiyomimemory3/EEE = new /obj/tsukiyomimemory3
				var/obj/tsukiyomimemory3/EEEE = new /obj/tsukiyomimemory3
				Q.loc = locate(12,41,3)
				QQ.loc = locate(21,37,3)
				QQQ.loc = locate(58,56,3)
				QQQQ.loc = locate(44,44,3)
				QQQQQ.loc = locate(60,1,3)
				W.loc = locate(1,46,3)
				WW.loc = locate(36,48,3)
				WWW.loc = locate(50,37,3)
				WWWW.loc = locate(11,29,3)
				WWWWW.loc = locate(1,26,3)
				R.loc = locate(16,33,3)
				RR.loc = locate(24,21,3)
				RRR.loc = locate(15,2,3)
				RRRR.loc = locate(29,3,3)
				E.loc = locate(43,14,3)
				EE.loc = locate(45,2,3)
				EEE.loc = locate(57,23,3)
				EEEE.loc = locate(46,22,3)
				sleep(2)
				Q.owner = usr
				QQ.owner = usr
				QQQ.owner = usr
				QQQQ.owner = usr
				QQQQQ.owner = usr
				W.owner = usr
				WW.owner = usr
				WWW.owner = usr
				WWWW.owner = usr
				WWWWW.owner = usr
				R.owner = usr
				RR.owner = usr
				RRR.owner = usr
				RRRR.owner = usr
				E.owner = usr
				EE.owner = usr
				EEE.owner = usr
				EEEE.owner = usr
				usr.loc = locate(36,22,3)
				M.loc = locate(2,10,3)
				sleep(20)
				M.move=1
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				M.firing=0
				sleep(2900)
				usr.tsukiyomifired = 0
				usr.verbs -= /mob/uchiha/verb/TsukiyomiFireBall
				usr.blindnessing += 1
				for(var/obj/tsukiyomimemory1/F)
					if(F.owner==usr)
						del(F)
				for(var/obj/tsukiyomimemory2/FF)
					if(FF.owner==usr)
						del(FF)
				for(var/obj/tsukiyomimemory3/FFF)
					if(FFF.owner==usr)
						del(FFF)
				for(var/obj/tsukiyomimemoryfree/FFFF)
					if(FFFF.owner==usr)
						del(FFFF)
				return
			if(usr.froze)
				return
			else
				usr.hastsukiyomi += 1
				M<<output("[usr]: You shall learn pain!","chat")
				M.Frozen=1
				M.firing=1
				usr.tsukiyomifired = 1
				usr.verbs += /mob/uchiha/verb/TsukiyomiFireBall
				M.froze = 1
				M.xco = M.x
				M.yco = M.y
				M.zco = M.z
				var/obj/tsukiyomimemoryfree/Q = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQQQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemoryfree/QQQQQ = new /obj/tsukiyomimemoryfree
				var/obj/tsukiyomimemory1/W = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WWW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WWWW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory1/WWWWW = new /obj/tsukiyomimemory1
				var/obj/tsukiyomimemory2/R = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory2/RR = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory2/RRR = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory2/RRRR = new /obj/tsukiyomimemory2
				var/obj/tsukiyomimemory3/E = new /obj/tsukiyomimemory3
				var/obj/tsukiyomimemory3/EE = new /obj/tsukiyomimemory3
				var/obj/tsukiyomimemory3/EEE = new /obj/tsukiyomimemory3
				var/obj/tsukiyomimemory3/EEEE = new /obj/tsukiyomimemory3
				Q.loc = locate(12,41,3)
				QQ.loc = locate(21,37,3)
				QQQ.loc = locate(58,56,3)
				QQQQ.loc = locate(44,44,3)
				QQQQQ.loc = locate(60,1,3)
				W.loc = locate(1,46,3)
				WW.loc = locate(36,48,3)
				WWW.loc = locate(50,37,3)
				WWWW.loc = locate(11,29,3)
				WWWWW.loc = locate(1,26,3)
				R.loc = locate(16,33,3)
				RR.loc = locate(24,21,3)
				RRR.loc = locate(15,2,3)
				RRRR.loc = locate(29,3,3)
				E.loc = locate(43,14,3)
				EE.loc = locate(45,2,3)
				EEE.loc = locate(57,23,3)
				EEEE.loc = locate(46,22,3)
				sleep(2)
				Q.owner = usr
				QQ.owner = usr
				QQQ.owner = usr
				QQQQ.owner = usr
				QQQQQ.owner = usr
				W.owner = usr
				WW.owner = usr
				WWW.owner = usr
				WWWW.owner = usr
				WWWWW.owner = usr
				R.owner = usr
				RR.owner = usr
				RRR.owner = usr
				RRRR.owner = usr
				E.owner = usr
				EE.owner = usr
				EEE.owner = usr
				EEEE.owner = usr
				usr.loc = locate(36,22,3)
				M.loc = locate(2,10,3)
				sleep(20)
				M.move=1
				M.froze = 0
				M.Frozen=0
				M.firing=0
				sleep(20)
				var/damage = round(usr.gen*3)
				M.health -= damage
				view(usr)<<output("[M] has recieved [damage] damage from Tsukiyomi God of the Moon (Moon Reader)","chat")
				M.firing=0
				if(M.health <=0)
					M.Death(usr)
				sleep(2900)
				usr.tsukiyomifired = 0
				usr.verbs -= /mob/uchiha/verb/TsukiyomiFireBall
				usr.blindnessing += 1
				for(var/obj/tsukiyomimemory1/F)
					if(F.owner==usr)
						del(F)
				for(var/obj/tsukiyomimemory2/FF)
					if(FF.owner==usr)
						del(FF)
				for(var/obj/tsukiyomimemory3/FFF)
					if(FFF.owner==usr)
						del(FFF)
				for(var/obj/tsukiyomimemoryfree/FFFF)
					if(FFFF.owner==usr)
						del(FFFF)

obj
	TsukiyomiFireBall
		icon = 'tsukiyomi fire ball.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by God of the Sun: Tsukiyomi Fire Ball for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/TsukiyomiFireBalltrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 TsukiyomiFireBalltrail
  icon = 'tsukiyomi fire ball.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/uchiha
	verb
		TsukiyomiFireBall() // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Tsukiyomi Fire Ball"
			set desc = "God of the Sun: Tsukiyomi Fire Ball"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 200000)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(!usr.firing)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.chakra -= 100000
					usr.blindnessing += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>God of the Sun: Tsukiyomi Fire Ball</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/TsukiyomiFireBall/K = new /obj/TsukiyomiFireBall
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					usr<<output("You failed to use God of the Sun: Tsukiyomi Fire Ball","chat")

mob/uchiha
	verb
		Utakata(mob/M in oview(5)) // Verb used for firing the beam
			set category = "Doujutsu"
			set name = "Utakata"
			set desc = "Utakata - Ephemeral"
			if(usr.firing)
				return
			if(usr.usingutakata)
				usr<<output("Your eyes can only handle one Utakata at a time!","chat")
				switch(input("Are you sure you would like to push the limit?", "Push Limit?") in list ("Yes","No"))
					if("Yes")
						if(!usr.eternalms)
							usr.blindnessing += 9
							view()<<output("[usr]: Utakata - Ephemeral!!!!!","chat")
							M.Frozen=1
							M.firing=1
							M.froze = 1
							M.overlays += 'Utakata.dmi'
							sleep(200)
							M.froze = 0
							usr.usingutakata = 1
							M.Frozen=0
							M.firing=0
							M.overlays -= 'Utakata.dmi'
							sleep(20)
							var/damage = round(usr.gen*6)
							M.health -= damage
							view(usr)<<output("[M] has recieved [damage] damage from Utakata - Ephemeral","chat")
							M.firing=0
							if(M.health <=0)
								M.Death(usr)
							sleep(500)
							usr.usingutakata = 0
							usr.blindnessing += 1
							return
						else
							usr<<output("Your eyes can only handle one Utakata at a time!","chat")
							return
					if("No")
						return
			if(M.froze)
				return
			if(M.immortal)
				view()<<output("[usr]: Utakata - Ephemeral!!!!!","chat")
				usr.blindnessing += 1
				M.Frozen=1
				M.firing=1
				M.froze = 1
				M.overlays += 'Utakata.dmi'
				sleep(200)
				M.froze = 0
				usr.usingutakata = 1
				M.Frozen=0
				M.firing=0
				M.overlays -= 'Utakata.dmi'
				sleep(20)
				M.firing=0
				if(M.health <=0)
					M.Death(usr)
				sleep(500)
				usr.usingutakata = 0
				return
			if(M.Parmor)
				M.armorhitrate += 1
				view()<<output("[usr]: Utakata - Ephemeral!!!!!","chat")
				usr.blindnessing += 1
				M.Frozen=1
				M.firing=1
				M.froze = 1
				M.overlays += 'Utakata.dmi'
				sleep(200)
				M.froze = 0
				usr.usingutakata = 1
				M.Frozen=0
				M.firing=0
				M.overlays -= 'Utakata.dmi'
				sleep(20)
				M.firing=0
				if(M.health <=0)
					M.Death(usr)
				sleep(500)
				usr.usingutakata = 0
				return
			if(M.Sarmor)
				M.armorhitrate += 6
				view()<<output("[usr]: Utakata - Ephemeral!!!!!","chat")
				usr.blindnessing += 1
				M.Frozen=1
				M.firing=1
				M.froze = 1
				M.overlays += 'Utakata.dmi'
				sleep(200)
				M.froze = 0
				usr.usingutakata = 1
				M.Frozen=0
				M.firing=0
				M.overlays -= 'Utakata.dmi'
				sleep(20)
				M.firing=0
				if(M.health <=0)
					M.Death(usr)
				sleep(500)
				usr.usingutakata = 0
				return
			if(usr.froze)
				return
			else
				view()<<output("[usr]: Utakata - Ephemeral!!!!!","chat")
				M.Frozen=1
				M.firing=1
				M.froze = 1
				M.overlays += 'Utakata.dmi'
				sleep(200)
				M.froze = 0
				usr.usingutakata = 1
				M.Frozen=0
				M.firing=0
				M.overlays -= 'Utakata.dmi'
				sleep(20)
				var/damage = round(usr.gen*6)
				M.health -= damage
				view(usr)<<output("[M] has recieved [damage] damage from Utakata - Ephemeral","chat")
				M.firing=0
				if(M.health <=0)
					M.Death(usr)
				sleep(500)
				usr.usingutakata = 0
				usr.blindnessing += 1

obj
	SoundWave1
		icon = 'SoundWave.dmi'
		icon_state = "0,0"
		layer = 999999999999
		density = 0
obj
	SoundWave2
		icon = 'SoundWave.dmi'
		icon_state = "1,0"
		layer = 999999999999
		density = 0
obj
	SoundWave3
		icon = 'SoundWave.dmi'
		icon_state = "2,0"
		layer = 999999999999
		density = 0
obj
	SoundWave4
		icon = 'SoundWave.dmi'
		icon_state = "0,1"
		layer = 999999999999
		density = 0
obj
	SoundWave6
		icon = 'SoundWave.dmi'
		icon_state = "2,1"
		layer = 999999999999
		density = 0
obj
	SoundWave7
		icon = 'SoundWave.dmi'
		icon_state = "0,2"
		layer = 999999999999
		density = 0
obj
	SoundWave8
		icon = 'SoundWave.dmi'
		icon_state = "1,2"
		layer = 999999999999
		density = 0
obj
	SoundWave9
		icon = 'SoundWave.dmi'
		icon_state = "2,2"
		layer = 999999999999
		density = 0

mob/Tayuya
	verb
		Mateki(mob/M in oview(2)) // Verb used for firing the beam
			set category = "Genjutsu"
			set name = "Mugen Onsa"
			set desc = "Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains"
			if(usr.firing)
				return
			if(M.froze)
				return
			if(M.immortal)
				if(usr.wearingtayuyaflute)
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains!!!!!","chat")
					M.Frozen=1
					M.firing=1
					M.froze = 1
					M.xco = M.x
					M.yco = M.y
					M.zco = M.z
					sleep(2)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.loc = locate(241,47,3)
					M.overlays += 'tayuya_gen_jutsu.dmi'
					sleep(200)
					M.move=1
					M.loc = locate(M.xco,M.yco,M.zco)
					M.froze = 0
					M.Frozen=0
					M.firing=0
					M.overlays -= 'tayuya_gen_jutsu.dmi'
					return
			if(M.Parmor)
				if(usr.wearingtayuyaflute)
					M.armorhitrate += 3
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains!!!!!","chat")
					M.Frozen=1
					M.firing=1
					M.froze = 1
					M.xco = M.x
					M.yco = M.y
					M.zco = M.z
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.loc = locate(241,47,3)
					M.overlays += 'tayuya_gen_jutsu.dmi'
					sleep(200)
					M.move=1
					M.loc = locate(M.xco,M.yco,M.zco)
					M.froze = 0
					M.Frozen=0
					M.firing=0
					M.overlays -= 'tayuya_gen_jutsu.dmi'
					return
			if(M.Sarmor)
				if(usr.wearingtayuyaflute)
					M.armorhitrate += 3
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains!!!!!","chat")
					M.Frozen=1
					M.firing=1
					M.froze = 1
					M.xco = M.x
					M.yco = M.y
					M.zco = M.z
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.loc = locate(241,47,3)
					M.overlays += 'tayuya_gen_jutsu.dmi'
					sleep(200)
					M.move=1
					M.loc = locate(M.xco,M.yco,M.zco)
					M.froze = 0
					M.Frozen=0
					M.firing=0
					M.overlays -= 'tayuya_gen_jutsu.dmi'
					return
			if(usr.froze)
				return
			else
				if(usr.wearingtayuyaflute)
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains!!!!!","chat")
					M.Frozen=1
					M.firing=1
					M.froze = 1
					M.xco = M.x
					M.yco = M.y
					M.zco = M.z
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					M.loc = locate(241,47,3)
					M.overlays += 'tayuya_gen_jutsu.dmi'
					sleep(200)
					M.move=1
					M.loc = locate(M.xco,M.yco,M.zco)
					M.froze = 0
					M.Frozen=0
					M.firing=0
					M.overlays -= 'tayuya_gen_jutsu.dmi'
					sleep(20)
					var/damage = round(usr.gen*4)
					M.health -= damage
					view(usr)<<output("[M] has recieved [damage] damage from Mateki - Mugen Onsa - Demon Flute - Illusion Tune Chains","chat")
					M.firing=0
					if(M.health <=0)
						M.Death(usr)
				else if(!usr.wearingtayuyaflute)
					usr<<output("Equip your Flute","chat")

mob/Tayuya
	verb
		Mateki2(mob/M in oview(4)) // Verb used for firing the beam
			set category = "Genjutsu"
			set name = "Mugen Onsa Melody"
			set desc = "Mateki - Mugen Onsa - Demon Flute - Paralisis Melody"
			if(usr.firing)
				return
			else
				if(usr.wearingtayuyaflute)
					usr.overlays += 'SoundWave.dmi'
					var/obj/SoundWave1/A = new /obj/SoundWave1/
					var/obj/SoundWave2/B = new /obj/SoundWave2/
					var/obj/SoundWave3/C = new /obj/SoundWave3/
					var/obj/SoundWave4/D = new /obj/SoundWave4/
					var/obj/SoundWave6/F = new /obj/SoundWave6/
					var/obj/SoundWave7/G = new /obj/SoundWave7/
					var/obj/SoundWave8/H = new /obj/SoundWave8/
					var/obj/SoundWave9/I = new /obj/SoundWave9/
					A.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					D.loc = locate(usr.x-1, usr.y, usr.z)
					F.loc = locate(usr.x+1, usr.y, usr.z)
					G.loc = locate(usr.x-1, usr.y+1, usr.z)
					H.loc = locate(usr.x, usr.y+1, usr.z)
					I.loc = locate(usr.x+1, usr.y+1, usr.z)
					view()<<output("[usr]: Mateki - Mugen Onsa - Demon Flute - Paralisis Melody!!!!!","chat")
					M.Frozen=1
					M.firing=1
					M.froze = 1
					M.xco = M.x
					M.yco = M.y
					M.zco = M.z
					sleep(8)
					usr.overlays -= 'SoundWave.dmi'
					del(A)
					del(B)
					del(C)
					del(D)
					del(F)
					del(G)
					del(H)
					del(I)
					sleep(100)
					M.move=1
					M.froze = 0
					M.Frozen=0
					M.firing=0
				else if(!usr.wearingtayuyaflute)
					usr<<output("Equip your Flute","chat")

mob
	verb
		Kawariminojutsu() // Verb used for firing the beam
			set category = "Genjutsu"
			set name = "Kawarimi no jutsu"
			usr.Handseals()
			if(usr.firing||usr.kawa||usr.Kaiten)
				return
			if(usr.inso)
				usr<<output("Not while in Soutourou!","chat")
				return
			if(usr.crowdepart)
				usr<<output("Not while in Crow Department!","chat")
				return
			if(!usr.handseals)

				return
			if(usr.chakra <= 5)
				usr<<output("Not enough chakra.","chat")
				return
			else
				if(usr.KawaN >= 12)
					var/list/O = usr.overlays.Copy()
					usr.firing = 1
					usr.haskawariminojutsu += 1
					usr.KawaN += 1
					usr.move = 0
					usr.kawa = 1
					usr.chakra -= 5
					sleep(1)
					usr.move = 1
					var/mob/L=new/mob/Klog
					L.name = usr.name
					L.icon = usr.icon
					L.dir=usr.dir
					L.health=99999999999
					L.overlays = usr.overlays
					L.loc=locate(usr.x,usr.y,usr.z)
					usr.overlays = usr.overlays.Remove(usr.overlays)
					usr.icon = 'blank.dmi'
					usr.Chakragain()
					sleep(52)
					usr.icon = usr.Oicon
					usr.overlays = O.Copy()
					usr.overlays += usr.hair
					usr.overlays-='Bun.dmi'
					usr.overlays-='Bun.dmi'
					usr.overlays-='Bun.dmi'
					usr.overlays-='Bun.dmi'
					usr.overlays-='Bun.dmi'
					usr.kawa = 0
					L.overlays = L.overlays.Remove(L.overlays)
					L.icon = 'Landscapes.dmi'
					L.icon_state="Log"
					flick("smoke2",L)
					sleep(30)
					flick("smoke2",L)
					sleep(8)
					del(L)
					usr.random = rand(1,20)
					if(random == 5||random==1||random==10)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your nin increased!","chat")
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						var/list/O = usr.overlays.Copy()
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.move = 0
						usr.KawaN += 1
						usr.haskawariminojutsu += 1
						usr.kawa = 1 // Disables the mob's movement
						usr.chakra -= 5
						sleep(1)
						usr.move = 1
						var/mob/L=new/mob/Klog
						L.name = usr.name
						L.icon = usr.icon
						L.overlays = usr.overlays
						L.loc=locate(usr.x,usr.y,usr.z)
						usr.icon = 'blank.dmi' // Sets the mob's icon_state
						usr.overlays = usr.overlays.Remove(usr.overlays)
						sleep(52)
						usr.icon = usr.Oicon
						usr.overlays = O.Copy()
						usr.overlays += usr.hair
						usr.kawa = 0
						L.overlays = L.overlays.Remove(L.overlays)
						L.icon= 'Landscapes.dmi'
						L.icon_state = "Log"
						flick("smoke2",L)
						sleep(30)
						flick("smoke2",L)
						sleep(8)
						del(L)
						usr.random = rand(1,20)
						if(random == 5||random==1||random==10)
							usr.Mnin += 1
							usr.nin += 1
							usr.Skills()
							usr<<output("<font color = blue>Your nin increased!","chat")
			sleep(30)
			usr.firing =0
			usr.kawa=0
mob/var/tmp
	kawa = 0

mob
	Klog
		name = "Log"
		icon = 'Landscapes.dmi'
		icon_state= "Log"

mob/uchiha
	verb
		CrowDepartGenjutsu() // Verb used for firing the beam
			set category = "Genjutsu"
			set name = "Crow Department"
			usr.Handseals()
			if(usr.firing||usr.kawa||usr.Kaiten)
				return
			if(usr.inso)
				usr<<output("Not while in Soutourou!","chat")
				return
			if(usr.kawa)
				usr<<output("Not while in Kawarimi No Jutsu!","chat")
				return
			if(!usr.handseals)

				return
			if(usr.chakra <= 50000)
				usr<<output("Not enough chakra.","chat")
				return
			else
				var/list/O = usr.overlays.Copy()
				usr.firing = 1
				usr.hascrowdepartgenjutsu += 1
				usr.move = 0
				usr.crowdepart = 1
				usr.chakra -= 50000
				sleep(1)
				usr.move = 1
				usr.Kaiten = 1
				usr.overlays = usr.overlays.Remove(usr.overlays)
				usr.icon = 'crow depart genjutsu 1.dmi'
				sleep(80)
				usr.icon = 'crow depart genjutsu 2.dmi'
				usr.Chakragain()
				sleep(200)
				usr.Kaiten = 0
				usr.icon = usr.Oicon
				usr.overlays = O.Copy()
				usr.overlays += usr.hair
				usr.overlays-='Bun.dmi'
				usr.overlays-='Bun.dmi'
				usr.overlays-='Bun.dmi'
				usr.overlays-='Bun.dmi'
				usr.overlays-='Bun.dmi'
				sleep(30)
				usr.firing =0
				usr.crowdepart=0
mob/var/tmp
	crowdepart = 0

mob/kakuzu
	verb
		CheckHeart(var/mob/M in oview(10))
			set category = "Ninjutsu"
			set name = "Check Heart"
			set desc = "Check Heart"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.firing)
				usr<<"Not now!!"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(M.caught)
				usr<<"They're already captured"
				return
			if(M.captured)
				usr<<"They're already captured"
				return
			else
				usr<<output("<font color = red>[M] Heart Type is [M.FirstElement]!","chat")
				return

mob/kakuzu
	verb
		StealHeart(var/mob/M in oview(1))
			set category = "Ninjutsu"
			set name = "Steal Heart"
			set desc = "Steal Heart"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.firing)
				usr<<"Not now!!"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.SecondElement == M.FirstElement)
				usr<<"You already have this type of heart"
				return
			if(M.FirstElement == "Sand")
				usr<<"You can't steal this type of heart!"
				return
			if(M.FirstElement == "Clay")
				usr<<"You can't steal this type of heart!"
				return
			if(M.caught)
				usr<<"They're already captured"
				return
			if(M.captured)
				usr<<"They're already captured"
				return
			if(usr.heartstaken <= 0)
				usr.heartstaken = 1
				view()<<"<font color = red>[usr] rippes out [M]'s heart and then absorbs it for themself!"
				M.Frozen = 1
				M.firing = 1
				usr.hasheart2 = 1
				usr.Frozen = 1
				usr.firing = 1
				sleep(45)
				usr.verbs -= new /mob/kakuzu/verb/StealHeart()
				usr.verbs += new /mob/kakuzu/verb/StealHeart2()
				usr.verbs += new /mob/kakuzu/verb/FormSecondHeart()
				sleep(10)
				M.Frozen = 0
				M.firing = 0
				usr.Frozen = 0
				usr.firing = 0
				usr.SecondElement = M.FirstElement
				M.health = 0
				if(M.health <= 0)
					M.Death(usr)
				return
mob/kakuzu
	verb
		StealHeart2(var/mob/M in oview(1))
			set category = "Ninjutsu"
			set name = "Steal Heart"
			set desc = "Steal Heart"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.firing)
				usr<<"Not now!!"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.SecondElement == M.FirstElement)
				usr<<"You already have this type of heart"
				return
			if(usr.ThirdElement == M.FirstElement)
				usr<<"You already have this type of heart"
				return
			if(M.FirstElement == "Sand")
				usr<<"You can't steal this type of heart!"
				return
			if(M.FirstElement == "Clay")
				usr<<"You can't steal this type of heart!"
				return
			if(M.caught)
				usr<<"They're already captured"
				return
			if(usr.heartstaken == 1)
				usr.heartstaken = 2
				view()<<"<font color = red>[usr] rippes out [M]'s heart and then absorbs it for themself!"
				M.Frozen = 1
				M.firing = 1
				usr.hasheart3 = 1
				usr.Frozen = 1
				usr.firing = 1
				sleep(45)
				usr.verbs -= new /mob/kakuzu/verb/StealHeart()
				usr.verbs -= new /mob/kakuzu/verb/StealHeart2()
				usr.verbs += new /mob/kakuzu/verb/StealHeart3()
				usr.verbs += new /mob/kakuzu/verb/FormThirdHeart()
				sleep(10)
				M.Frozen = 0
				M.firing = 0
				usr.Frozen = 0
				usr.firing = 0
				usr.ThirdElement = M.FirstElement
				M.health = 0
				if(M.health <= 0)
					M.Death(usr)
				return
mob/kakuzu
	verb
		StealHeart3(var/mob/M in oview(1))
			set category = "Ninjutsu"
			set name = "Steal Heart"
			set desc = "Steal Heart"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.firing)
				usr<<"Not now!!"
				return
			if(usr.SecondElement == M.FirstElement)
				usr<<"You already have this type of heart"
				return
			if(usr.ThirdElement == M.FirstElement)
				usr<<"You already have this type of heart"
				return
			if(usr.ForthElement == M.FirstElement)
				usr<<"You already have this type of heart"
				return
			if(M.FirstElement == "Sand")
				usr<<"You can't steal this type of heart!"
				return
			if(M.FirstElement == "Clay")
				usr<<"You can't steal this type of heart!"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(M.caught)
				usr<<"They're already captured"
				return
			if(usr.heartstaken == 2)
				usr.heartstaken = 3
				view()<<"<font color = red>[usr] rippes out [M]'s heart and then absorbs it for themself!"
				M.Frozen = 1
				M.firing = 1
				usr.hasheart4 = 1
				usr.Frozen = 1
				usr.firing = 1
				sleep(45)
				usr.verbs -= new /mob/kakuzu/verb/StealHeart()
				usr.verbs -= new /mob/kakuzu/verb/StealHeart2()
				usr.verbs -= new /mob/kakuzu/verb/StealHeart3()
				usr.verbs += new /mob/kakuzu/verb/StealHeart4()
				usr.verbs += new /mob/kakuzu/verb/FormForthHeart()
				sleep(10)
				M.Frozen = 0
				M.firing = 0
				usr.Frozen = 0
				usr.firing = 0
				usr.ForthElement = M.FirstElement
				M.health = 0
				if(M.health <= 0)
					M.Death(usr)
				return
mob/kakuzu
	verb
		StealHeart4(var/mob/M in oview(1))
			set category = "Ninjutsu"
			set name = "Steal Heart"
			set desc = "Steal Heart"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.firing)
				usr<<"Not now!!"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.SecondElement == M.FirstElement)
				usr<<"You already have this type of heart"
				return
			if(usr.ThirdElement == M.FirstElement)
				usr<<"You already have this type of heart"
				return
			if(usr.ForthElement == M.FirstElement)
				usr<<"You already have this type of heart"
				return
			if(usr.FifthElement == M.FirstElement)
				usr<<"You already have this type of heart"
				return
			if(M.FirstElement == "Sand")
				usr<<"You can't steal this type of heart!"
				return
			if(M.FirstElement == "Clay")
				usr<<"You can't steal this type of heart!"
				return
			if(M.caught)
				usr<<"They're already captured"
				return
			if(M.captured)
				usr<<"They're already captured"
				return
			if(usr.heartstaken == 3)
				usr.heartstaken = 4
				view()<<"<font color = red>[usr] rippes out [M]'s heart and then absorbs it for themself!"
				M.Frozen = 1
				M.firing = 1
				usr.hasheart5 = 1
				usr.Frozen = 1
				usr.firing = 1
				sleep(45)
				usr.verbs -= new /mob/kakuzu/verb/StealHeart()
				usr.verbs -= new /mob/kakuzu/verb/StealHeart2()
				usr.verbs -= new /mob/kakuzu/verb/StealHeart3()
				usr.verbs -= new /mob/kakuzu/verb/StealHeart4()
				usr.verbs += new /mob/kakuzu/verb/FormFifthHeart()
				sleep(10)
				M.Frozen = 0
				M.firing = 0
				usr.Frozen = 0
				usr.firing = 0
				usr.FifthElement = M.FirstElement
				M.health = 0
				if(M.health <= 0)
					M.Death(usr)
				return

obj
	LightingShock
		icon = 'Lighting Shock.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*8)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Lighting Shock for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/LightingShocktrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 LightingShocktrail
  icon = 'Lighting Shock.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/RaitonHeartDemon
	verb
		TripleLightingShock() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Raiton: Triple Lighting Shock"
			set desc = "Raiton: Triple Lighting Shock"
			for(var/mob/npcs/RaitonHeartDemon/E)
				if(E.owner==usr)
					if(!usr.firing)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.chakra -= 10000
						usr.firing = 1
						var/obj/LightingShock/K = new /obj/LightingShock
						var/obj/LightingShock/K2 = new /obj/LightingShock
						var/obj/LightingShock/K3 = new /obj/LightingShock
						usr.Chakragain()
						if(K)
							K.loc = E.loc
							K.nin=usr.nin*6
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=E
							walk(K,E.dir)
						if(K2)
							K2.loc = E.loc
							if(E.dir==NORTH)
								K2.x-=1
							if(E.dir==SOUTH)
								K2.x-=1
							if(E.dir==WEST)
								K2.y-=1
							if(E.dir==EAST)
								K2.y-=1
							K2.nin=usr.nin*6
							K2.name="[usr]"
							K2.Move_Delay=1.4
							K2.Gowner=E
							walk(K2,E.dir)
						if(K3)
							K3.loc = E.loc
							if(E.dir==NORTH)
								K3.x+=1
							if(E.dir==SOUTH)
								K3.x+=1
							if(E.dir==WEST)
								K3.y+=1
							if(E.dir==EAST)
								K3.y+=1
							K3.nin=usr.nin*6
							K3.name="[usr]"
							K3.Move_Delay=1.4
							K3.Gowner=E
							walk(K3,E.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						del(K2)
						del(K3)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return

obj
	FuutonShot
		icon = 'Fuuton Shot.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*8)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Fuuton Shot for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/FuutonHeartDemon
	verb
		FuutonShot() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Fuuton: Triple Fuuton Shot"
			set desc = "Fuuton: Triple Fuuton Shot"
			for(var/mob/npcs/FuutonHeartDemon/E)
				if(E.owner==usr)
					if(!usr.firing)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.chakra -= 10000
						usr.firing = 1
						var/obj/FuutonShot/K = new /obj/FuutonShot
						var/obj/FuutonShot/K2 = new /obj/FuutonShot
						var/obj/FuutonShot/K3 = new /obj/FuutonShot
						usr.Chakragain()
						if(K)
							K.loc = E.loc
							K.nin=usr.nin*6
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=E
							walk(K,E.dir)
						if(K2)
							K2.loc = E.loc
							if(E.dir==NORTH)
								K2.x-=1
							if(E.dir==SOUTH)
								K2.x-=1
							if(E.dir==WEST)
								K2.y-=1
							if(E.dir==EAST)
								K2.y-=1
							K2.nin=usr.nin*6
							K2.name="[usr]"
							K2.Move_Delay=1.4
							K2.Gowner=E
							walk(K2,E.dir)
						if(K3)
							K3.loc = E.loc
							if(E.dir==NORTH)
								K3.x+=1
							if(E.dir==SOUTH)
								K3.x+=1
							if(E.dir==WEST)
								K3.y+=1
							if(E.dir==EAST)
								K3.y+=1
							K3.nin=usr.nin*6
							K3.name="[usr]"
							K3.Move_Delay=1.4
							K3.Gowner=E
							walk(K3,E.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						del(K2)
						del(K3)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return

obj
	DotonShot
		icon = 'Doton Shot.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*8)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Doton Shot for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/DotonHeartDemon
	verb
		DotonShot() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Doton: Triple Doton Shot"
			set desc = "Doton: Triple Doton Shot"
			for(var/mob/npcs/DotonHeartDemon/E)
				if(E.owner==usr)
					if(!usr.firing)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.chakra -= 10000
						usr.firing = 1
						var/obj/DotonShot/K = new /obj/DotonShot
						var/obj/DotonShot/K2 = new /obj/DotonShot
						var/obj/DotonShot/K3 = new /obj/DotonShot
						usr.Chakragain()
						if(K)
							K.loc = E.loc
							K.nin=usr.nin*6
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=E
							walk(K,E.dir)
						if(K2)
							K2.loc = E.loc
							if(E.dir==NORTH)
								K2.x-=1
							if(E.dir==SOUTH)
								K2.x-=1
							if(E.dir==WEST)
								K2.y-=1
							if(E.dir==EAST)
								K2.y-=1
							K2.nin=usr.nin*6
							K2.name="[usr]"
							K2.Move_Delay=1.4
							K2.Gowner=E
							walk(K2,E.dir)
						if(K3)
							K3.loc = E.loc
							if(E.dir==NORTH)
								K3.x+=1
							if(E.dir==SOUTH)
								K3.x+=1
							if(E.dir==WEST)
								K3.y+=1
							if(E.dir==EAST)
								K3.y+=1
							K3.nin=usr.nin*6
							K3.name="[usr]"
							K3.Move_Delay=1.4
							K3.Gowner=E
							walk(K3,E.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						del(K2)
						del(K3)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return

obj
	FireBallShot
		icon = 'Fire Ball Shot.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*8)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Fire Ball Shot for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/FireBallShottrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 FireBallShottrail
  icon = 'Fire Ball Shot.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/KatonHeartDemon
	verb
		FireBallShot() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Katon: Triple Fire Ball Shot"
			set desc = "Katon: Triple Fire Ball Shot"
			for(var/mob/npcs/KatonHeartDemon/E)
				if(E.owner==usr)
					if(!usr.firing)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.chakra -= 10000
						usr.firing = 1
						var/obj/FireBallShot/K = new /obj/FireBallShot
						var/obj/FireBallShot/K2 = new /obj/FireBallShot
						var/obj/FireBallShot/K3 = new /obj/FireBallShot
						usr.Chakragain()
						if(K)
							K.loc = E.loc
							K.nin=usr.nin*6
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=E
							walk(K,E.dir)
						if(K2)
							K2.loc = E.loc
							if(E.dir==NORTH)
								K2.x-=1
							if(E.dir==SOUTH)
								K2.x-=1
							if(E.dir==WEST)
								K2.y-=1
							if(E.dir==EAST)
								K2.y-=1
							K2.nin=usr.nin*6
							K2.name="[usr]"
							K2.Move_Delay=1.4
							K2.Gowner=E
							walk(K2,E.dir)
						if(K3)
							K3.loc = E.loc
							if(E.dir==NORTH)
								K3.x+=1
							if(E.dir==SOUTH)
								K3.x+=1
							if(E.dir==WEST)
								K3.y+=1
							if(E.dir==EAST)
								K3.y+=1
							K3.nin=usr.nin*6
							K3.name="[usr]"
							K3.Move_Delay=1.4
							K3.Gowner=E
							walk(K3,E.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						del(K2)
						del(K3)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return


mob/kakuzu
	verb
		FormSecondHeart()
			set name = "Form Second Heart"
			set desc = "Form Second Heart Demon"
			set category = "Ninjutsu"
			usr.Handseals()
			if(usr.firing)
				return
			if(usr.chakra <= 10)
				usr << output("Not enough chakra!","chat")
				return
			if(usr.inso)
				return
			if(usr.Kaiten)
				return
			if(usr.meditating)
				return
			if(usr.resting)
				return
			if(!usr.handseals)

				return
			else
				if(usr.SecondElement == "Katon")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Second Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/KatonHeartDemon/A = new /mob/npcs/KatonHeartDemon
					usr.verbs += new /mob/KatonHeartDemon/verb/FireBallShot()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon katon.dmi'
						A.name = "Heart Demon: Katon"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.exp = 2
						A.owner = usr
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				if(usr.SecondElement == "Doton")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Second Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/DotonHeartDemon/A = new /mob/npcs/DotonHeartDemon
					usr.verbs += new /mob/DotonHeartDemon/verb/DotonShot()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon doton.dmi'
						A.name = "Heart Demon: Doton"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.exp = 2
						A.owner = usr
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				if(usr.SecondElement == "Fuuton")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Second Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/FuutonHeartDemon/A = new /mob/npcs/FuutonHeartDemon
					usr.verbs += new /mob/FuutonHeartDemon/verb/FuutonShot()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon fuuton.dmi'
						A.name = "Heart Demon: Fuuton"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.exp = 2
						A.owner = usr
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				if(usr.SecondElement == "Raiton")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Second Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/RaitonHeartDemon/A = new /mob/npcs/RaitonHeartDemon
					usr.verbs += new /mob/RaitonHeartDemon/verb/TripleLightingShock()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon raiton.dmi'
						A.name = "Heart Demon: Raiton"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.owner = usr
						A.exp = 2
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				else
					usr<<"You toke a unusable element for this heart spot!"
mob/kakuzu
	verb
		FormThirdHeart()
			set name = "Form Third Heart"
			set desc = "Form Third Heart Demon"
			set category = "Ninjutsu"
			usr.Handseals()
			if(usr.firing)
				return
			if(usr.chakra <= 10)
				usr << output("Not enough chakra!","chat")
				return
			if(usr.inso)
				return
			if(usr.Kaiten)
				return
			if(usr.meditating)
				return
			if(usr.resting)
				return
			if(!usr.handseals)

				return
			else
				if(usr.ThirdElement == "Katon")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Third Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/KatonHeartDemon/A = new /mob/npcs/KatonHeartDemon
					usr.verbs += new /mob/KatonHeartDemon/verb/FireBallShot()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon katon.dmi'
						A.name = "Heart Demon: Katon"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.owner = usr
						A.exp = 2
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				if(usr.ThirdElement == "Doton")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Third Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/DotonHeartDemon/A = new /mob/npcs/DotonHeartDemon
					usr.verbs += new /mob/DotonHeartDemon/verb/DotonShot()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon doton.dmi'
						A.name = "Heart Demon: Doton"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.exp = 2
						A.owner = usr
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				if(usr.ThirdElement == "Fuuton")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Third Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/FuutonHeartDemon/A = new /mob/npcs/FuutonHeartDemon
					usr.verbs += new /mob/FuutonHeartDemon/verb/FuutonShot()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon fuuton.dmi'
						A.name = "Heart Demon: Fuuton"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.owner = usr
						A.exp = 2
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				if(usr.ThirdElement == "Raiton")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Third Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/RaitonHeartDemon/A = new /mob/npcs/RaitonHeartDemon
					usr.verbs += new /mob/RaitonHeartDemon/verb/TripleLightingShock()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon raiton.dmi'
						A.name = "Heart Demon: Raiton"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.exp = 2
						A.owner = usr
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				else
					usr<<"You toke a unusable element for this heart spot!"

mob/kakuzu
	verb
		FormForthHeart()
			set name = "Form Forth Heart"
			set desc = "Form Forth Heart Demon"
			set category = "Ninjutsu"
			usr.Handseals()
			if(usr.firing)
				return
			if(usr.chakra <= 10)
				usr << output("Not enough chakra!","chat")
				return
			if(usr.inso)
				return
			if(usr.Kaiten)
				return
			if(usr.meditating)
				return
			if(usr.resting)
				return
			if(!usr.handseals)

				return
			else
				if(usr.ForthElement == "Katon")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Forth Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/KatonHeartDemon/A = new /mob/npcs/KatonHeartDemon
					usr.verbs += new /mob/KatonHeartDemon/verb/FireBallShot()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon katon.dmi'
						A.name = "Heart Demon: Katon"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.owner = usr
						A.exp = 2
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				if(usr.ForthElement == "Doton")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Forth Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/DotonHeartDemon/A = new /mob/npcs/DotonHeartDemon
					usr.verbs += new /mob/DotonHeartDemon/verb/DotonShot()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon doton.dmi'
						A.name = "Heart Demon: Doton"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.exp = 2
						A.owner = usr
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				if(usr.ForthElement == "Fuuton")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Forth Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/FuutonHeartDemon/A = new /mob/npcs/FuutonHeartDemon
					usr.verbs += new /mob/FuutonHeartDemon/verb/FuutonShot()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon fuuton.dmi'
						A.name = "Heart Demon: Fuuton"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.exp = 2
						A.owner = usr
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				if(usr.ForthElement == "Raiton")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Forth Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/RaitonHeartDemon/A = new /mob/npcs/RaitonHeartDemon
					usr.verbs += new /mob/RaitonHeartDemon/verb/TripleLightingShock()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.owner = usr
						A.icon = 'heart demon raiton.dmi'
						A.name = "Heart Demon: Raiton"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.exp = 2
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				else
					usr<<"You toke a unusable element for this heart spot!"

mob/kakuzu
	verb
		FormFifthHeart()
			set name = "Form Fifth Heart"
			set desc = "Form Fifth Heart Demon"
			set category = "Ninjutsu"
			usr.Handseals()
			if(usr.firing)
				return
			if(usr.chakra <= 10)
				usr << output("Not enough chakra!","chat")
				return
			if(usr.inso)
				return
			if(usr.Kaiten)
				return
			if(usr.meditating)
				return
			if(usr.resting)
				return
			if(!usr.handseals)

				return
			else
				if(usr.FifthElement == "Katon")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Fifth Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/KatonHeartDemon/A = new /mob/npcs/KatonHeartDemon
					usr.verbs += new /mob/KatonHeartDemon/verb/FireBallShot()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon katon.dmi'
						A.name = "Heart Demon: Katon"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.owner = usr
						A.exp = 2
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				if(usr.FifthElement == "Doton")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Fifth Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/DotonHeartDemon/A = new /mob/npcs/DotonHeartDemon
					usr.verbs += new /mob/DotonHeartDemon/verb/DotonShot()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon doton.dmi'
						A.name = "Heart Demon: Doton"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.owner = usr
						A.exp = 2
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				if(usr.FifthElement == "Fuuton")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Fifth Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/FuutonHeartDemon/A = new /mob/npcs/FuutonHeartDemon
					usr.verbs += new /mob/FuutonHeartDemon/verb/FuutonShot()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon fuuton.dmi'
						A.name = "Heart Demon: Fuuton"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.owner = usr
						A.exp = 2
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				if(usr.FifthElement == "Raiton")
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Fifth Heart Forming<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/RaitonHeartDemon/A = new /mob/npcs/RaitonHeartDemon
					usr.verbs += new /mob/RaitonHeartDemon/verb/TripleLightingShock()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'heart demon raiton.dmi'
						A.name = "Heart Demon: Raiton"
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.exp = 2
						A.owner = usr
						A.health = usr.maxhealth*3
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin += 1
						usr.Skills()
						usr<<output("<font color = blue>Your ninjutsu increased!","chat")
						return
				else
					usr<<"You toke a unusable element for this heart spot!"

obj
	verb/BunshinNoJutsu()
		set name = "Bunshin no jutsu"
		set desc = "Create a clone"
		set category = "Genjutsu"
		usr.Handseals()
		if(usr.firing)
			return
		if(usr.chakra <= 10)
			usr << output("Not enough chakra!","chat")
			return
		if(usr.inso)
			return
		if(usr.Kaiten)
			return
		if(usr.meditating)
			return
		if(usr.resting)
			return
		if(!usr.handseals)
			return
		else
			if(usr.BunshinN >= 50)
				view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>B</FONT><FONT COLOR=#b2b1ba>u</FONT><FONT COLOR=#a3a0b4>n</FONT><FONT COLOR=#9490ad>s</FONT><FONT COLOR=#857fa6>h</FONT><FONT COLOR=#756f9f>i</FONT><FONT COLOR=#665e99>n</FONT><FONT COLOR=#574e92> </FONT><FONT COLOR=#483d8b>N</FONT><FONT COLOR=#4d468c>o</FONT><FONT COLOR=#524e8d> </FONT><FONT COLOR=#57578d>J</FONT><FONT COLOR=#5d5f8e>u</FONT><FONT COLOR=#62688f>t</FONT><FONT COLOR=#677090>s</FONT><FONT COLOR=#6c7990>u</FONT><FONT COLOR=#708090>!</FONT>","chat")
				usr.firing = 1
				usr.hasbunshinnojutsu += 1
				usr.KillBunshin()
				var/mob/npcs/Bunshin/A = new /mob/npcs/Bunshin
				var/mob/npcs/Bunshin/B = new /mob/npcs/Bunshin
				var/mob/npcs/Bunshin/C = new /mob/npcs/Bunshin
				usr.BunshinN += 1
				usr.Chakragain()
				usr.bunshin += 3
				if(A)
					A.original = usr
					A.icon = usr.icon
					A.name = "[usr]"
					A.overlays += usr.overlays
					A.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",A)
					A.max_exp = 2
					A.exp = 2
					A.health = 1
				sleep(5)
				if(B)
					B.original = usr
					B.icon = usr.icon
					B.name = "[usr]"
					B.overlays += usr.overlays
					B.loc = locate(usr.x+2, usr.y, usr.z)
					flick("smoke2",B)
					B.max_exp = 2
					B.exp = 2
					B.health = 1
				sleep(5)
				if(C)
					C.original = usr
					C.icon = usr.icon
					C.name = "[usr]"
					C.overlays += usr.overlays
					C.loc = locate(usr.x+3, usr.y, usr.z)
					flick("smoke2",C)
					C.max_exp = 2
					C.exp = 2
					C.health = 1
				sleep(15)
				usr.firing=0
				usr.chakra -= 10
				usr.random = rand(1,3)
				if(usr.random == 1)
					usr.genexp += rand(1,10)
					usr.Skills()
					usr.genup()
				if(usr.random == 3)
					usr.Mgen += 1
					usr.gen += 1
					usr.Skills()
					usr<<output("<font color = blue>Your genjutsu increased!","chat")
			else
				usr.random = rand (1,4)
				if(usr.random == 1||usr.random == 4)
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>B</FONT><FONT COLOR=#b2b1ba>u</FONT><FONT COLOR=#a3a0b4>n</FONT><FONT COLOR=#9490ad>s</FONT><FONT COLOR=#857fa6>h</FONT><FONT COLOR=#756f9f>i</FONT><FONT COLOR=#665e99>n</FONT><FONT COLOR=#574e92> </FONT><FONT COLOR=#483d8b>N</FONT><FONT COLOR=#4d468c>o</FONT><FONT COLOR=#524e8d> </FONT><FONT COLOR=#57578d>J</FONT><FONT COLOR=#5d5f8e>u</FONT><FONT COLOR=#62688f>t</FONT><FONT COLOR=#677090>s</FONT><FONT COLOR=#6c7990>u</FONT><FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					var/mob/npcs/Bunshin/A = new /mob/npcs/Bunshin
					var/mob/npcs/Bunshin/B = new /mob/npcs/Bunshin
					usr.KillBunshin()
					usr.BunshinN += 1
					usr.Chakragain()
					usr.bunshin += 2
					if(A)
						A.original = usr
						A.icon = usr.icon
						A.name = "[usr]"
						A.overlays += usr.overlays
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.exp = 2
						A.health = 1
					sleep(5)
					if(B)
						B.original = usr
						B.icon = usr.icon
						B.name = "[usr]"
						B.overlays += usr.overlays
						B.loc = locate(usr.x-1, usr.y, usr.z)
						flick("smoke2",B)
						B.max_exp = 2
						B.exp = 2
						B.health = 1
					sleep(15)
					usr.firing=0
					usr.chakra -= 10
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.genexp += rand(1,7)
						usr.Skills()
						usr.genup()
					if(usr.random == 2)
						usr.Mgen += 1
						usr.gen += 1
						usr.Skills()
						usr<<output("<font color = blue>Your genjutsu increased!","chat")

mob/Uzumaki
	verb/TajuuKageBunshinNoJutsu()
		set name = "Tajuu Kage Bunshin no jutsu"
		set desc = "Create a clone that can attack"
		set category = "Ninjutsu"
		usr.Handseals()
		if(usr.firing)
			return
		if(usr.chakra <= 15)
			usr << "Not enough chakra!"
			return
		if(usr.inso)
			return
		if(usr.meditating)
			return
		if(usr.resting)
			return
		if(usr.Kaiten)
			return
		if(usr.gate1)
			return
		if(usr.gate2)
			return
		if(usr.gate3)
			return
		if(usr.gate4)
			return
		if(usr.gate5)
			return
		if(usr.gate6)
			return
		if(usr.gate7)
			return
		if(usr.gate8)
			return
		if(!usr.handseals)

			return
		else
			usr.random = rand (1,4)
			if(usr.random == 1||usr.random == 4)
				usr.firing = 1
				usr.tajuuhasbunshinnojutsu += 1
				usr.KillBunshin()
				view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Tajuu K</FONT><FONT COLOR=#ff4f00>a</FONT><FONT COLOR=#ff5800>g</FONT><FONT COLOR=#ff6200>e</FONT><FONT COLOR=#ff6c00> </FONT><FONT COLOR=#ff7600>B</FONT><FONT COLOR=#ff7f00>u</FONT><FONT COLOR=#ff8900>n</FONT><FONT COLOR=#ff9300>s</FONT><FONT COLOR=#ff9c00>h</FONT><FONT COLOR=#ffa500>i</FONT><FONT COLOR=#f3a30d>n</FONT><FONT COLOR=#e69f1a> </FONT><FONT COLOR=#d99c28>N</FONT><FONT COLOR=#cc9835>o</FONT><FONT COLOR=#bf9542> </FONT><FONT COLOR=#b1914f>J</FONT><FONT COLOR=#a48e5c>u</FONT><FONT COLOR=#978a69>t</FONT><FONT COLOR=#8a8777>s</FONT><FONT COLOR=#7d8384>u</FONT><FONT COLOR=#708090>!</FONT>","chat")
				var/mob/npcs/Bunshin/K = new /mob/npcs/KBunshin
				var/mob/npcs/Bunshin/L = new /mob/npcs/KBunshin
				var/mob/npcs/Bunshin/M = new /mob/npcs/KBunshin
				var/mob/npcs/Bunshin/N = new /mob/npcs/KBunshin
				var/mob/npcs/Bunshin/O = new /mob/npcs/KBunshin
				var/mob/npcs/Bunshin/P = new /mob/npcs/KBunshin
				var/mob/npcs/Bunshin/Q = new /mob/npcs/KBunshin
				var/mob/npcs/Bunshin/R = new /mob/npcs/KBunshin
				var/mob/npcs/Bunshin/S = new /mob/npcs/KBunshin
				var/mob/npcs/Bunshin/T = new /mob/npcs/KBunshin
				usr.KbunshinN += 1
				usr.bunshin += 4
				usr.Chakragain()
				if(K)
					K.name = "[usr.name]"
					K.original = usr
					K.icon = usr.icon
					K.overlays += usr.overlays
					K.loc = locate(usr.x-1, usr.y, usr.z)
					flick("smoke2",K)
					K.max_exp = 2
					K.exp = 2
					K.tai = usr.tai/5
					K.health = 1
				sleep(5)
				if(L)
					L.name = "[usr.name]"
					L.original = usr
					L.icon = usr.icon
					L.overlays += usr.overlays
					L.loc = locate(usr.x-2, usr.y, usr.z)
					flick("smoke2",L)
					L.max_exp = 2
					L.exp = 2
					L.tai = usr.tai/5
					L.health = 1
				sleep(5)
				if(M)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)
				if(N)
					N.name = "[usr.name]"
					N.original = usr
					N.icon = usr.icon
					N.overlays += usr.overlays
					N.loc = locate(usr.x+2, usr.y, usr.z)
					flick("smoke2",N)
					N.max_exp = 2
					N.exp = 2
					N.tai = usr.tai/5
					N.health = 1
				if(O)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)
				if(P)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)
				if(Q)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)
				if(R)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)

				if(S)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)
				if(T)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)
				sleep(14)
				usr.firing=0
				usr.chakra -= 15
				usr.random = rand(1,3)
				if(usr.random == 1)
					usr.ninexp += rand(1,10)
					usr.Skills()
					usr.ninup()
				if(usr.random == 3)
					usr.Mnin += 1
					usr.nin+= 1
					usr.Skills()
					usr<<output("<font color = blue>Your Ninjutsu increased!","chat")
/*			else
				usr.random = rand (1,4)
				if(usr.random == 1||usr.random == 4)
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Tajuu K</FONT><FONT COLOR=#ff4f00>a</FONT><FONT COLOR=#ff5800>g</FONT><FONT COLOR=#ff6200>e</FONT><FONT COLOR=#ff6c00> </FONT><FONT COLOR=#ff7600>B</FONT><FONT COLOR=#ff7f00>u</FONT><FONT COLOR=#ff8900>n</FONT><FONT COLOR=#ff9300>s</FONT><FONT COLOR=#ff9c00>h</FONT><FONT COLOR=#ffa500>i</FONT><FONT COLOR=#f3a30d>n</FONT><FONT COLOR=#e69f1a> </FONT><FONT COLOR=#d99c28>N</FONT><FONT COLOR=#cc9835>o</FONT><FONT COLOR=#bf9542> </FONT><FONT COLOR=#b1914f>J</FONT><FONT COLOR=#a48e5c>u</FONT><FONT COLOR=#978a69>t</FONT><FONT COLOR=#8a8777>s</FONT><FONT COLOR=#7d8384>u</FONT><FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.KillBunshin()
					var/mob/npcs/Bunshin/K = new /mob/npcs/KBunshin
					var/mob/npcs/Bunshin/L = new /mob/npcs/KBunshin
					var/mob/npcs/Bunshin/M = new /mob/npcs/KBunshin
					var/mob/npcs/Bunshin/N = new /mob/npcs/KBunshin
					var/mob/npcs/Bunshin/O = new /mob/npcs/KBunshin
					var/mob/npcs/Bunshin/P = new /mob/npcs/KBunshin
					var/mob/npcs/Bunshin/Q = new /mob/npcs/KBunshin
					var/mob/npcs/Bunshin/R = new /mob/npcs/KBunshin
					var/mob/npcs/Bunshin/S = new /mob/npcs/KBunshin
					var/mob/npcs/Bunshin/T = new /mob/npcs/KBunshin
					usr.KbunshinN += 1
					usr.Chakragain()
					usr.bunshin += 2
					sleep(5)
				if(K)
					K.name = "[usr.name]"
					K.original = usr
					K.icon = usr.icon
					K.overlays += usr.overlays
					K.loc = locate(usr.x-1, usr.y, usr.z)
					flick("smoke2",K)
					K.max_exp = 2
					K.exp = 2
					K.tai = usr.tai/5
					K.health = 1
				sleep(5)
				if(L)
					L.name = "[usr.name]"
					L.original = usr
					L.icon = usr.icon
					L.overlays += usr.overlays
					L.loc = locate(usr.x-2, usr.y, usr.z)
					flick("smoke2",L)
					L.max_exp = 2
					L.exp = 2
					L.tai = usr.tai/5
					L.health = 1
				sleep(5)
				if(M)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)
				if(N)
					N.name = "[usr.name]"
					N.original = usr
					N.icon = usr.icon
					N.overlays += usr.overlays
					N.loc = locate(usr.x+2, usr.y, usr.z)
					flick("smoke2",N)
					N.max_exp = 2
					N.exp = 2
					N.tai = usr.tai/5
					N.health = 1
				if(O)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)
				if(P)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)
				if(Q)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)
				if(R)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)

				if(S)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
				sleep(5)
				if(T)
					M.name = "[usr.name]"
					M.original = usr
					M.icon = usr.icon
					M.overlays += usr.overlays
					M.loc = locate(usr.x+1, usr.y, usr.z)
					flick("smoke2",M)
					M.max_exp = 2
					M.exp = 2
					M.tai = usr.tai/5
					M.health = 1
					sleep(14)
					usr.firing=0
					usr.chakra -= 15
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 2)
						usr.Mnin += 1
						usr.nin+= 1
						usr.Skills()
						usr<<output("<font color = blue>Your Ninjutsu increased!","chat")

*/
mob/Uzumaki
	verb
		KageBunshinNoJutsu()
			set name = "Kage Bunshin no jutsu"
			set desc = "Create a clone that can attack"
			set category = "Ninjutsu"
			usr.Handseals()
			if(usr.firing)
				return
			if(usr.chakra <= 15)
				usr << "Not enough chakra!"
				return
			if(usr.inso)
				return
			if(usr.meditating)
				return
			if(usr.resting)
				return
			if(usr.Kaiten)
				return
			if(usr.gate1)
				return
			if(usr.gate2)
				return
			if(usr.gate3)
				return
			if(usr.gate4)
				return
			if(usr.gate5)
				return
			if(usr.gate6)
				return
			if(usr.gate7)
				return
			if(usr.gate8)
				return
			if(!usr.handseals)
				return
			else
				if(usr.KbunshinN >= 50)
					usr.firing = 1
					usr.haskagebunshinnojutsu += 1
					usr.KillBunshin()
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>K</FONT><FONT COLOR=#ff4f00>a</FONT><FONT COLOR=#ff5800>g</FONT><FONT COLOR=#ff6200>e</FONT><FONT COLOR=#ff6c00> </FONT><FONT COLOR=#ff7600>B</FONT><FONT COLOR=#ff7f00>u</FONT><FONT COLOR=#ff8900>n</FONT><FONT COLOR=#ff9300>s</FONT><FONT COLOR=#ff9c00>h</FONT><FONT COLOR=#ffa500>i</FONT><FONT COLOR=#f3a30d>n</FONT><FONT COLOR=#e69f1a> </FONT><FONT COLOR=#d99c28>N</FONT><FONT COLOR=#cc9835>o</FONT><FONT COLOR=#bf9542> </FONT><FONT COLOR=#b1914f>J</FONT><FONT COLOR=#a48e5c>u</FONT><FONT COLOR=#978a69>t</FONT><FONT COLOR=#8a8777>s</FONT><FONT COLOR=#7d8384>u</FONT><FONT COLOR=#708090>!</FONT>","chat")
					var/mob/npcs/Bunshin/K = new /mob/npcs/KBunshin
					var/mob/npcs/Bunshin/L = new /mob/npcs/KBunshin
					var/mob/npcs/Bunshin/M = new /mob/npcs/KBunshin
					var/mob/npcs/Bunshin/N = new /mob/npcs/KBunshin
					usr.KbunshinN += 1
					usr.bunshin += 4
					usr.Chakragain()
					if(K)
						K.name = "[usr.name]"
						K.original = usr
						K.icon = usr.icon
						K.overlays += usr.overlays
						K.loc = locate(usr.x-1, usr.y, usr.z)
						flick("smoke2",K)
						K.max_exp = 2
						K.exp = 2
						K.tai = usr.tai/5
						K.health = 1
					sleep(5)
					if(L)
						L.name = "[usr.name]"
						L.original = usr
						L.icon = usr.icon
						L.overlays += usr.overlays
						L.loc = locate(usr.x-2, usr.y, usr.z)
						flick("smoke2",L)
						L.max_exp = 2
						L.exp = 2
						L.tai = usr.tai/5
						L.health = 1
					sleep(5)
					if(M)
						M.name = "[usr.name]"
						M.original = usr
						M.icon = usr.icon
						M.overlays += usr.overlays
						M.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",M)
						M.max_exp = 2
						M.exp = 2
						M.tai = usr.tai/5
						M.health = 1
					sleep(5)
					if(N)
						N.name = "[usr.name]"
						N.original = usr
						N.icon = usr.icon
						N.overlays += usr.overlays
						N.loc = locate(usr.x+2, usr.y, usr.z)
						flick("smoke2",N)
						N.max_exp = 2
						N.exp = 2
						N.tai = usr.tai/5
						N.health = 1
					sleep(14)
					usr.firing=0
					usr.chakra -= 15
					usr.random = rand(1,3)
					if(usr.random == 1)
						usr.ninexp += rand(1,10)
						usr.Skills()
						usr.ninup()
					if(usr.random == 3)
						usr.Mnin += 1
						usr.nin+= 1
						usr.Skills()
						usr<<output("<font color = blue>Your Ninjutsu increased!","chat")
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>K</FONT><FONT COLOR=#ff4f00>a</FONT><FONT COLOR=#ff5800>g</FONT><FONT COLOR=#ff6200>e</FONT><FONT COLOR=#ff6c00> </FONT><FONT COLOR=#ff7600>B</FONT><FONT COLOR=#ff7f00>u</FONT><FONT COLOR=#ff8900>n</FONT><FONT COLOR=#ff9300>s</FONT><FONT COLOR=#ff9c00>h</FONT><FONT COLOR=#ffa500>i</FONT><FONT COLOR=#f3a30d>n</FONT><FONT COLOR=#e69f1a> </FONT><FONT COLOR=#d99c28>N</FONT><FONT COLOR=#cc9835>o</FONT><FONT COLOR=#bf9542> </FONT><FONT COLOR=#b1914f>J</FONT><FONT COLOR=#a48e5c>u</FONT><FONT COLOR=#978a69>t</FONT><FONT COLOR=#8a8777>s</FONT><FONT COLOR=#7d8384>u</FONT><FONT COLOR=#708090>!</FONT>","chat")
						usr.firing = 1
						usr.KillBunshin()
						var/mob/npcs/Bunshin/K = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/M = new /mob/npcs/KBunshin
						usr.KbunshinN += 1
						usr.Chakragain()
						usr.bunshin += 2
						sleep(5)
						if(K)
							K.name = "[usr.name]"
							K.original = usr
							K.icon = usr.icon
							K.overlays += usr.overlays
							K.loc = locate(usr.x-1, usr.y, usr.z)
							flick("smoke2",K)
							K.max_exp = 2
							K.exp = 2
							K.tai = usr.tai/5
							K.health = 1
						sleep(5)
						if(M)
							M.name = "[usr.name]"
							M.original = usr
							M.icon = usr.icon
							M.overlays += usr.overlays
							M.loc = locate(usr.x+1, usr.y, usr.z)
							flick("smoke2",M)
							M.max_exp = 2
							M.exp = 2
							M.tai = usr.tai/5
							M.health = 1
						sleep(14)
						usr.firing=0
						usr.chakra -= 15
						usr.random = rand(1,3)
						if(usr.random == 1)
							usr.ninexp += rand(1,10)
							usr.Skills()
							usr.ninup()
						if(usr.random == 2)
							usr.Mnin += 1
							usr.nin+= 1
							usr.Skills()
							usr<<output("<font color = blue>Your Ninjutsu increased!","chat")


obj/var/tmp
	Gowner=""
	moved=0
	total=6
	nin=0



mob/katon
	verb
		KatonHousenka() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Katon Housenka No Jutsu"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.Katon2N >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
					usr.Katon2N += 1
					usr.haskatonjousenkanojutsu += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>K</FONT><FONT COLOR=#f44a0c>a</FONT><FONT COLOR=#e84f18>t</FONT><FONT COLOR=#dc5424>o</FONT><FONT COLOR=#d05930>n</FONT><FONT COLOR=#c45e3c>:</FONT><FONT COLOR=#b86349> </FONT><FONT COLOR=#ac6855>H</FONT><FONT COLOR=#a06d61>o</FONT><FONT COLOR=#94726d>u</FONT><FONT COLOR=#887779>s</FONT><FONT COLOR=#7c7c85>e</FONT><FONT COLOR=#708090>n</FONT><FONT COLOR=#727685>k</FONT><FONT COLOR=#756c79>a</FONT><FONT COLOR=#77616d> </FONT><FONT COLOR=#795661>N</FONT><FONT COLOR=#7c4b55>o</FONT><FONT COLOR=#7e4149> </FONT><FONT COLOR=#80363c>J</FONT><FONT COLOR=#832b30>u</FONT><FONT COLOR=#852024>t</FONT><FONT COLOR=#871618>s</FONT><FONT COLOR=#8a0b0c>u</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/katonG/D = new /obj/katonG
					var/obj/katonG/S = new /obj/katonG
					var/obj/katonG/K = new /obj/katonG
					var/obj/katonG/L = new /obj/katonG
					usr.Chakragain()
					var/obj/katonG/N = new /obj/katonG
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(6)
					if(D)
						D.loc = usr.loc
						if(usr.dir==NORTH)
							D.x-=1
						if(usr.dir==SOUTH)
							D.x+=1
						if(usr.dir==WEST)
							D.y+=1
						if(usr.dir==EAST)
							D.y-=1
						D.nin=usr.nin
						D.name="[usr]"
						D.Move_Delay=1.4
						D.Gowner=usr
						walk(D,usr.dir)
					sleep(6)
					if(L)
						L.loc = usr.loc
						if(usr.dir==NORTH)
							L.x+=1
						if(usr.dir==SOUTH)
							L.x-=1
						if(usr.dir==WEST)
							L.y-=1
						if(usr.dir==EAST)
							L.y+=1
						L.Move_Delay=1.4
						L.nin=usr.nin
						L.name="[usr]"
						L.Gowner=usr
						walk(L,usr.dir)
					sleep(13)
					if(S)
						S.loc = usr.loc
						if(usr.dir==NORTH)
							S.x+=1
						if(usr.dir==SOUTH)
							S.x-=1
						if(usr.dir==WEST)
							S.y-=1
						if(usr.dir==EAST)
							S.y+=1
						S.Move_Delay=1.4
						S.nin=usr.nin
						S.name="[usr]"
						S.Gowner=usr
						walk(S,usr.dir)
					sleep(5)
					if(N)
						N.loc = usr.loc
						if(usr.dir==NORTH)
							N.x-=1
						if(usr.dir==SOUTH)
							N.x+=1
						if(usr.dir==WEST)
							N.y+=1
						if(usr.dir==EAST)
							N.y-=1
						N.Move_Delay=1.4
						N.nin=usr.nin
						N.name="[usr]"
						N.Gowner=usr
						walk(N,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(D)
					del(S)
					del(K)
					del(L)
					del(N)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.Katon2N += 1
						usr.haskatonjousenkanojutsu += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>K</FONT><FONT COLOR=#f44a0c>a</FONT><FONT COLOR=#e84f18>t</FONT><FONT COLOR=#dc5424>o</FONT><FONT COLOR=#d05930>n</FONT><FONT COLOR=#c45e3c>:</FONT><FONT COLOR=#b86349> </FONT><FONT COLOR=#ac6855>H</FONT><FONT COLOR=#a06d61>o</FONT><FONT COLOR=#94726d>u</FONT><FONT COLOR=#887779>s</FONT><FONT COLOR=#7c7c85>e</FONT><FONT COLOR=#708090>n</FONT><FONT COLOR=#727685>k</FONT><FONT COLOR=#756c79>a</FONT><FONT COLOR=#77616d> </FONT><FONT COLOR=#795661>N</FONT><FONT COLOR=#7c4b55>o</FONT><FONT COLOR=#7e4149> </FONT><FONT COLOR=#80363c>J</FONT><FONT COLOR=#832b30>u</FONT><FONT COLOR=#852024>t</FONT><FONT COLOR=#871618>s</FONT><FONT COLOR=#8a0b0c>u</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/katonG/D = new /obj/katonG
						var/obj/katonG/S = new /obj/katonG
						var/obj/katonG/K = new /obj/katonG
						var/obj/katonG/L = new /obj/katonG
						usr.Chakragain()
						var/obj/katonG/N = new /obj/katonG
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(6)
						if(D)
							D.loc = usr.loc
							if(usr.dir==NORTH)
								D.x-=1
							if(usr.dir==SOUTH)
								D.x+=1
							if(usr.dir==WEST)
								D.y+=1
							if(usr.dir==EAST)
								D.y-=1
							D.nin=usr.nin
							D.name="[usr]"
							D.Move_Delay=1.4
							D.Gowner=usr
							walk(D,usr.dir)
						sleep(6)
						if(L)
							L.loc = usr.loc
							if(usr.dir==NORTH)
								L.x+=1
							if(usr.dir==SOUTH)
								L.x-=1
							if(usr.dir==WEST)
								L.y-=1
							if(usr.dir==EAST)
								L.y+=1
							L.Move_Delay=1.4
							L.nin=usr.nin
							L.name="[usr]"
							L.Gowner=usr
							walk(L,usr.dir)
						sleep(13)
						if(S)
							S.loc = usr.loc
							if(usr.dir==NORTH)
								S.x+=1
							if(usr.dir==SOUTH)
								S.x-=1
							if(usr.dir==WEST)
								S.y-=1
							if(usr.dir==EAST)
								S.y+=1
							S.Move_Delay=1.4
							S.nin=usr.nin
							S.name="[usr]"
							S.Gowner=usr
							walk(S,usr.dir)
						sleep(5)
						if(N)
							N.loc = usr.loc
							if(usr.dir==NORTH)
								N.x-=1
							if(usr.dir==SOUTH)
								N.x+=1
							if(usr.dir==WEST)
								N.y+=1
							if(usr.dir==EAST)
								N.y-=1
							N.Move_Delay=1.4
							N.nin=usr.nin
							N.name="[usr]"
							N.Gowner=usr
							walk(N,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(D)
						del(S)
						del(K)
						del(L)
						del(N)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Katon Housenka","chat")

obj
	heartarm
		icon = 'kakuzuhand.dmi'
		icon_state = "tip2"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 3
					return
				if(M.Sarmor)
					M.armorhitrate += 3
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Heart Arm Shot for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/heartarmtrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 heartarmtrail
  icon = 'kakuzuhand.dmi'
  icon_state = "middle"
  New()
   spawn(30)
   del src

mob/kakuzu
	verb
		HeartArmShot() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Heart Arm Shot"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.chakra >= 40001)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.chakra -= 40000
					usr.Frozen = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Heart Arm Shot</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					usr.overlays += 'kakuzuhand.dmi'
					var/obj/heartarm/K = new /obj/heartarm
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(10)
					usr.firing = 0
					usr.Frozen=0
					sleep(21)
					usr.overlays -= 'kakuzuhand.dmi'
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					usr<<output("You failed to use Heart Arm Shot","chat")

obj
	sunatsunami
		icon = 'suna tsunami.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					view(M) << output("[M] was hit by Ryuusa Bakuryuu!!","chat")
					return
				if(M.Parmor)
					view(M) << output("[M] was hit by Ryuusa Bakuryuu!!","chat")
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					view(M) << output("[M] was hit by Ryuusa Bakuryuu!!","chat")
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*8)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Ryuusa Bakuryuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/sunatsunamitrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 sunatsunamitrail
  icon = 'suna tsunami.dmi'
  icon_state = "trail"
  New()
   spawn(30)
   del src

mob/gaara
	verb
		SunaTsunami() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Ryuusa Bakuryuu"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 201)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.sunatsunami2 >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.sunatsunami2 += 1
					usr.hassunatsunami += 1
					usr.chakra -= 200
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Ryuusa Bakuryuu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/sunatsunami/D = new /obj/sunatsunami
					var/obj/sunatsunami/K = new /obj/sunatsunami
					var/obj/sunatsunami/L = new /obj/sunatsunami
					var/obj/sunatsunami/F = new /obj/sunatsunami
					var/obj/sunatsunami/M = new /obj/sunatsunami
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					if(D)
						D.loc = usr.loc
						if(usr.dir==NORTH)
							D.x-=1
						if(usr.dir==SOUTH)
							D.x+=1
						if(usr.dir==WEST)
							D.y+=1
						if(usr.dir==EAST)
							D.y-=1
						D.nin=usr.nin
						D.name="[usr]"
						D.Move_Delay=1.4
						D.Gowner=usr
						walk(D,usr.dir)
					if(L)
						L.loc = usr.loc
						if(usr.dir==NORTH)
							L.x+=1
						if(usr.dir==SOUTH)
							L.x-=1
						if(usr.dir==WEST)
							L.y-=1
						if(usr.dir==EAST)
							L.y+=1
						L.Move_Delay=1.4
						L.nin=usr.nin
						L.name="[usr]"
						L.Gowner=usr
						walk(L,usr.dir)
					if(F)
						F.loc = usr.loc
						if(usr.dir==NORTH)
							F.x-=2
						if(usr.dir==SOUTH)
							F.x+=2
						if(usr.dir==WEST)
							F.y+=2
						if(usr.dir==EAST)
							F.y-=2
						F.nin=usr.nin
						F.name="[usr]"
						F.Move_Delay=1.4
						F.Gowner=usr
						walk(F,usr.dir)
					if(M)
						M.loc = usr.loc
						if(usr.dir==NORTH)
							M.x+=2
						if(usr.dir==SOUTH)
							M.x-=2
						if(usr.dir==WEST)
							M.y-=2
						if(usr.dir==EAST)
							M.y+=2
						M.Move_Delay=1.4
						M.nin=usr.nin
						M.name="[usr]"
						M.Gowner=usr
						walk(M,usr.dir)
					sleep(10)
					usr.firing = 0
					usr.Frozen=0
					sleep(81)
					del(D)
					del(K)
					del(L)
					del(F)
					del(M)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.sunatsunami2 += 1
						usr.hassunatsunami += 1
						usr.Frozen=1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Ryuusa Bakuryuu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/sunatsunami/D = new /obj/sunatsunami
						var/obj/sunatsunami/K = new /obj/sunatsunami
						var/obj/sunatsunami/L = new /obj/sunatsunami
						var/obj/sunatsunami/F = new /obj/sunatsunami
						var/obj/sunatsunami/M = new /obj/sunatsunami
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						if(D)
							D.loc = usr.loc
							if(usr.dir==NORTH)
								D.x-=1
							if(usr.dir==SOUTH)
								D.x+=1
							if(usr.dir==WEST)
								D.y+=1
							if(usr.dir==EAST)
								D.y-=1
							D.nin=usr.nin
							D.name="[usr]"
							D.Move_Delay=1.4
							D.Gowner=usr
							walk(D,usr.dir)
						if(L)
							L.loc = usr.loc
							if(usr.dir==NORTH)
								L.x+=1
							if(usr.dir==SOUTH)
								L.x-=1
							if(usr.dir==WEST)
								L.y-=1
							if(usr.dir==EAST)
								L.y+=1
							L.Move_Delay=1.4
							L.nin=usr.nin
							L.name="[usr]"
							L.Gowner=usr
							walk(L,usr.dir)
						if(F)
							F.loc = usr.loc
							if(usr.dir==NORTH)
								F.x-=2
							if(usr.dir==SOUTH)
								F.x+=2
							if(usr.dir==WEST)
								F.y+=2
							if(usr.dir==EAST)
								F.y-=2
							F.nin=usr.nin
							F.name="[usr]"
							F.Move_Delay=1.4
							F.Gowner=usr
							walk(F,usr.dir)
						if(M)
							M.loc = usr.loc
							if(usr.dir==NORTH)
								M.x+=2
							if(usr.dir==SOUTH)
								M.x-=2
							if(usr.dir==WEST)
								M.y-=2
							if(usr.dir==EAST)
								M.y+=2
							M.Move_Delay=1.4
							M.nin=usr.nin
							M.name="[usr]"
							M.Gowner=usr
							walk(M,usr.dir)
						sleep(10)
						usr.firing = 0
						usr.Frozen=0
						sleep(51)
						del(D)
						del(K)
						del(L)
						del(F)
						del(M)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Suna Tsunami","chat")

mob/hyuuga
	verb
		Jyuken()
			set category = "Ninjutsu"
			set name = "Jyuken"
			set desc = "The Hyuuga fighting style"
			if(!usr.Jyuken)
				usr<<output("Your now useing jyuken.","chat")
				usr.Jyuken = 1
				usr.Tekken = 0
				usr.Basic = 0
				usr.medicalstyle = 0
				return
			if(usr.Jyuken)
				usr<<output("Your already useing jyuken.","chat")
				return
mob
	verb
		Tekken()
			set category = "Taijutsu"
			set name = "Tekken"
			set desc = "A common fighting style"
			if(!usr.Tekken)
				usr<<output("Your now useing tekken.","chat")
				usr.Jyuken = 0
				usr.Tekken = 1
				usr.Basic = 0
				usr.medicalstyle = 0
				return
			if(usr.Tekken)
				usr<<output("Your already useing Tekken.","chat")
				return
mob
	verb
		Basic()
			set category = "Taijutsu"
			set name = "Basic"
			set desc = "The basic fighting style."
			if(!usr.Basic)
				usr<<output("Your now useing the basic fighting style.","chat")
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.medicalstyle = 0
				usr.Basic = 1
				return
			if(usr.Basic)
				usr<<output("Your already useing the basic fighting style.","chat")
				return
mob/medic
	verb
		MedicalStyle()
			set category = "Taijutsu"
			set name = "Medical Style"
			set desc = "A common fighting style"
			if(!usr.medicalstyle)
				usr<<output("Your now useing Medical Style.","chat")
				usr.Jyuken = 0
				usr.Tekken = 0
				usr.Basic = 0
				usr.medicalstyle = 1
				return
			if(usr.medicalstyle)
				usr<<output("Your already useing Medical Style.","chat")
				return

obj
	ECB
		icon = 'exsplosiveclaybird.dmi'
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 2
					return
				if(M.Sarmor)
					M.armorhitrate += 2
					return
				var/damage = round(src.nin*3)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Exsplosive Clay Bird for [damage] damage!!","chat")
					flick("explosion",M)
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/Deidara
	verb
		ExplosiveClayBird(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Explosive Clay Bird"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 24)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.clayamountheld <= 1000)
				usr<<"You dont have enough clay formed(1000)!"
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.ECBU >= 100)
					usr.firing = 24 // Sets the firing var to 1, so he cant fire another beam
					usr.hasexsplosiveclaybirds += 1
					usr.ECBU += 1
					usr.clayamountheld -= 1000
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#8b0000>Katsu!</FONT>","chat")
					var/obj/ECB/K = new /obj/ECB
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					K.Gowner=usr
					usr.Chakragain()
					K.Move_Delay=2
					walk_towards(K,m)
					sleep(1)
					usr.move = 1
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.firing = 24 // Sets the firing var to 1, so he cant fire another beam
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#8b0000>Katsu!</FONT>","chat")
						var/obj/ECB/K = new /obj/ECB
						usr.target=m
						usr.ECBU += 1
						usr.hasexsplosiveclaybirds += 1
						K.loc = usr.loc
						K.nin=usr.nin
						usr.Chakragain()
						usr.clayamountheld -= 1000
						K.name="[usr]"
						K.Move_Delay=2
						K.Gowner=usr
						walk_towards(K,m)
						sleep(1)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					else
						usr<<output("You failed to use Explosive Clay Bird","chat")

mob/Deidara
	verb
		FormClay()
			set category = "Ninjutsu"
			set name = "Form Clay"
			if(usr.Henge)
				return
			if(usr.firing)
				return
			if(usr.Kaiten)
				return
			if(usr.resting)
				return
			if(usr.inso)
				return
			if(usr.formingclay)
				usr << "<B><font color = blue>Your already Forming Clay!"
				return
			if(usr.handseals)
				return
			else
				if(usr.chakra>=50000)
					src.random = rand(1,8)
					if(random==1)
						usr <<output("<font size=1><font face=verdana><b><font color=white>You begin to Form Clay!","chat")
						usr.formingclay = 1
						sleep(300)
						usr.clayamountheld += 300
						usr.formingclay = 0
						usr <<output("<font size=1><font face=verdana><b><font color=white>You finish Forming the Clay(100)!","chat")
					if(random==2)
						usr <<output("<font size=1><font face=verdana><b><font color=white>You begin to Form Clay!","chat")
						usr.formingclay = 1
						sleep(300)
						usr.clayamountheld += 600
						usr.formingclay = 0
						usr <<output("<font size=1><font face=verdana><b><font color=white>You finish Forming the Clay(200)!","chat")
					if(random==3)
						usr <<output("<font size=1><font face=verdana><b><font color=white>You begin to Form Clay!","chat")
						usr.formingclay = 1
						sleep(300)
						usr.clayamountheld += 800
						usr.formingclay = 0
						usr <<output("<font size=1><font face=verdana><b><font color=white>You finish Forming the Clay(100)!","chat")
					if(random==4)
						usr <<output("<font size=1><font face=verdana><b><font color=white>You begin to Form Clay!","chat")
						usr.formingclay = 1
						sleep(300)
						usr.clayamountheld += 500
						usr.formingclay = 0
						usr <<output("<font size=1><font face=verdana><b><font color=white>You finish Forming the Clay(400)!","chat")
					if(random==5)
						usr <<output("<font size=1><font face=verdana><b><font color=white>You begin to Form Clay!","chat")
						usr.formingclay = 1
						sleep(300)
						usr.clayamountheld += 7400
						usr.formingclay = 0
						usr <<output("<font size=1><font face=verdana><b><font color=white>You finish Forming the Clay(2400)!","chat")
					if(random==6)
						usr <<output("<font size=1><font face=verdana><b><font color=white>You begin to Form Clay!","chat")
						usr.formingclay = 1
						sleep(300)
						usr.clayamountheld += 4000
						usr.formingclay = 0
						usr <<output("<font size=1><font face=verdana><b><font color=white>You finish Forming the Clay(1000)!","chat")
					if(random==7)
						usr <<output("<font size=1><font face=verdana><b><font color=white>You failed to Form Clay!","chat")
					if(random==8)
						usr <<output("<font size=1><font face=verdana><b><font color=white>You begin to Form Clay!","chat")
						usr.formingclay = 1
						sleep(300)
						usr.clayamountheld += 600
						usr.formingclay = 0
						usr <<output("<font size=1><font face=verdana><b><font color=white>You finish Forming the Clay(100)!","chat")
				else
					usr << "<B><font color = blue>You dont got enough chakra(need 50000)!"

obj
	ECS
		icon = 'exsplosiveclayspider.dmi'
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 2
					return
				if(M.Sarmor)
					M.armorhitrate += 2
					return
				var/damage = round(src.nin*3)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Exsplosive Clay Spider for [damage] damage!!","chat")
					flick("Boom",M)
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/Deidara
	verb
		ExplosiveClaySpider(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Explosive Clay Spider"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 24)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.clayamountheld <= 1000)
				usr<<"You dont have enough clay formed(1000)!"
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.ECSU >= 100)
					usr.firing = 24 // Sets the firing var to 1, so he cant fire another beam
					usr.hasexsplosiveclayspider += 1
					usr.ECSU += 1
					usr.clayamountheld -= 1000
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#8b0000>Katsu!</FONT>","chat")
					var/obj/ECS/K = new /obj/ECS
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					K.Gowner=usr
					usr.Chakragain()
					K.Move_Delay=2
					walk_towards(K,m)
					sleep(1)
					usr.move = 1
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.firing = 24 // Sets the firing var to 1, so he cant fire another beam
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#8b0000>Katsu!</FONT>","chat")
						var/obj/ECS/K = new /obj/ECS
						usr.target=m
						usr.ECSU += 1
						usr.hasexsplosiveclayspider += 1
						K.loc = usr.loc
						usr.clayamountheld -= 1000
						K.nin=usr.nin
						usr.Chakragain()
						K.name="[usr]"
						K.Move_Delay=2
						K.Gowner=usr
						walk_towards(K,m)
						sleep(1)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					else
						usr<<output("You failed to use Explosive Clay Spider","chat")

mob/Hidan
	verb
		LifeRegain()
			set category = "Ninjutsu"
			set name = "Life Regeneration"
			usr.Handseals()
			if(usr.Henge)
				return
			if(usr.firing)
				return
			if(usr.Kaiten)
				return
			if(usr.resting)
				return
			if(usr.inso)
				return
			if(!usr.handseals)
				return
			if(usr.liferegencooldown)
				usr<<"This jutsu was already used wait to use it again!"
				return
			else
				if(usr.chakra>=50000)
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Life Regeneration!","chat")
					usr.hashidanliferegain += 1
					usr.liferegencooldown = 1
					usr.health = maxhealth/4
					sleep(90)
					usr.health = maxhealth/3
					sleep(90)
					usr.health = maxhealth/2
					sleep(90)
					usr.health = maxhealth
					sleep(250)
					usr.liferegencooldown = 0
				else
					usr << "<B><font color = blue>You dont got enough chakra(need 50000)!"

mob/Hidan
	verb
		ScytheHeral(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Scythe Heral"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 2400)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.wearingscythe)
				usr<<output("Must be wearing your Scythe","chat")
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.wearingscythe&&usr.chakra >= 2400)
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
					usr.hashidanscytheheral += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#8b0000>Dodge</FONT> <FONT COLOR=#980000>this</FONT> <FONT COLOR=#a50000>Scy</FONT><FONT COLOR=#b20000>th</FONT><FONT COLOR=#bf0000>e</FONT> <FONT COLOR=#cc0000>He</FONT><FONT COLOR=#d90000></FONT><FONT COLOR=#e60000>ra</FONT><FONT COLOR=#f30000>l</FONT><FONT COLOR=#dc143c>!</FONT>","chat")
					var/obj/scytheheral/K = new /obj/scytheheral
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					K.Gowner=usr
					usr.Chakragain()
					K.Move_Delay=2
					walk_towards(K,m)
					sleep(1)
					usr.move = 1
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							usr<<output("You failed to use Scythe Heral","chat")

obj
	scytheheral
		icon = 'scytheheral.dmi'
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 3
					return
				if(M.Sarmor)
					M.armorhitrate += 3
					return
				var/damage = round(src.nin*3)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by a Hidan clan members Scythe for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/katon
	verb
		KatonKaryuuEndan(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Katon Karyuu Endan"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 24)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.Katon3N >= 100)
					usr.firing = 24 // Sets the firing var to 1, so he cant fire another beam
					usr.Katon3N += 1
					usr.haskatonkaryuuendan += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#8b0000>K</FONT><FONT COLOR=#980000>a</FONT><FONT COLOR=#a50000>t</FONT><FONT COLOR=#b20000>o</FONT><FONT COLOR=#bf0000>n</FONT><FONT COLOR=#cc0000>:</FONT><FONT COLOR=#d90000> </FONT><FONT COLOR=#e60000>K</FONT><FONT COLOR=#f30000>a</FONT><FONT COLOR=#ff0000>r</FONT><FONT COLOR=#fc0206>y</FONT><FONT COLOR=#f9040c>u</FONT><FONT COLOR=#f50612>u</FONT><FONT COLOR=#f20818> </FONT><FONT COLOR=#ee0b1f>E</FONT><FONT COLOR=#ea0d25>n</FONT><FONT COLOR=#e70f2b>d</FONT><FONT COLOR=#e31131>a</FONT><FONT COLOR=#e01337>n</FONT><FONT COLOR=#dc143c>!</FONT>","chat")
					var/obj/katonEndan/K = new /obj/katonEndan
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					K.Gowner=usr
					usr.Chakragain()
					K.Move_Delay=2
					walk_towards(K,m)
					sleep(1)
					usr.move = 1
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.firing = 24 // Sets the firing var to 1, so he cant fire another beam
						usr.Katon3N += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#8b0000>K</FONT><FONT COLOR=#980000>a</FONT><FONT COLOR=#a50000>t</FONT><FONT COLOR=#b20000>o</FONT><FONT COLOR=#bf0000>n</FONT><FONT COLOR=#cc0000>:</FONT><FONT COLOR=#d90000> </FONT><FONT COLOR=#e60000>K</FONT><FONT COLOR=#f30000>a</FONT><FONT COLOR=#ff0000>r</FONT><FONT COLOR=#fc0206>y</FONT><FONT COLOR=#f9040c>u</FONT><FONT COLOR=#f50612>u</FONT><FONT COLOR=#f20818> </FONT><FONT COLOR=#ee0b1f>E</FONT><FONT COLOR=#ea0d25>n</FONT><FONT COLOR=#e70f2b>d</FONT><FONT COLOR=#e31131>a</FONT><FONT COLOR=#e01337>n</FONT><FONT COLOR=#dc143c>!</FONT>","chat")
						var/obj/katonEndan/K = new /obj/katonEndan
						usr.target=m
						K.loc = usr.loc
						K.nin=usr.nin
						usr.Chakragain()
						K.name="[usr]"
						K.Move_Delay=2
						K.Gowner=usr
						walk_towards(K,m)
						sleep(1)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					else
						usr<<output("You failed to use Katon Karyuu Endan","chat")





mob/Suiton
	verb
		SuitonDaibakufunoJutsu() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Suiton Daibakufu no Jutsu"
			usr.Handseals()
			if(usr.firing||usr.Kaiten) // If the mob's firing var is one...
				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
				return
			if(!usr.handseals)

				return
			if(usr.chakra <= 25)
				usr<<output("You dont have enough chakra!","chat")
				return
			else // If the firing var isn't 1...
				if(SN >= 100)
					usr.chakra -= 25
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
					usr.SN += 1
					usr.hassuitondaibakufunojutsu += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#87ceeb>S</FONT><FONT COLOR=#90d1ec>u</FONT><FONT COLOR=#98d4ed>i</FONT><FONT COLOR=#a1d7ee>t</FONT><FONT COLOR=#a9daee>o</FONT><FONT COLOR=#b2ddef>n</FONT><FONT COLOR=#bae0f0>:</FONT><FONT COLOR=#c3e4f1> </FONT><FONT COLOR=#cbe7f2>D</FONT><FONT COLOR=#d4eaf3>a</FONT><FONT COLOR=#dcedf3>i</FONT><FONT COLOR=#e5f0f4>b</FONT><FONT COLOR=#edf3f5>a</FONT><FONT COLOR=#f5f5f5>k</FONT><FONT COLOR=#e3f6f6>u</FONT><FONT COLOR=#d0f7f7>f</FONT><FONT COLOR=#bdf8f8>u</FONT><FONT COLOR=#aaf8f8> </FONT><FONT COLOR=#97f9f9>N</FONT><FONT COLOR=#84fafa>o</FONT><FONT COLOR=#72fbfb> </FONT><FONT COLOR=#5ffcfc>J</FONT><FONT COLOR=#4cfdfd>u</FONT><FONT COLOR=#39fdfd>t</FONT><FONT COLOR=#26fefe>s</FONT><FONT COLOR=#13ffff>u</FONT><FONT COLOR=#00ffff>!</FONT>","chat")
					var/obj/SuitonDaib/K = new /obj/SuitonDaib
					K.loc = usr.loc
					K.nin=usr.nin
					K.dir = usr.dir
					K.name="[usr]"
					K.Move_Delay=3
					K.Move_Delay=2
					usr.Chakragain()
					K.Gowner=usr
					walk(K,usr.dir)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					sleep(10)
					usr.firing = 0
					usr.Move_Delay = usr.Savedspeed
					sleep(45)
					del(K)
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 25
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
						usr.SN += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#87ceeb>S</FONT><FONT COLOR=#90d1ec>u</FONT><FONT COLOR=#98d4ed>i</FONT><FONT COLOR=#a1d7ee>t</FONT><FONT COLOR=#a9daee>o</FONT><FONT COLOR=#b2ddef>n</FONT><FONT COLOR=#bae0f0>:</FONT><FONT COLOR=#c3e4f1> </FONT><FONT COLOR=#cbe7f2>D</FONT><FONT COLOR=#d4eaf3>a</FONT><FONT COLOR=#dcedf3>i</FONT><FONT COLOR=#e5f0f4>b</FONT><FONT COLOR=#edf3f5>a</FONT><FONT COLOR=#f5f5f5>k</FONT><FONT COLOR=#e3f6f6>u</FONT><FONT COLOR=#d0f7f7>f</FONT><FONT COLOR=#bdf8f8>u</FONT><FONT COLOR=#aaf8f8> </FONT><FONT COLOR=#97f9f9>N</FONT><FONT COLOR=#84fafa>o</FONT><FONT COLOR=#72fbfb> </FONT><FONT COLOR=#5ffcfc>J</FONT><FONT COLOR=#4cfdfd>u</FONT><FONT COLOR=#39fdfd>t</FONT><FONT COLOR=#26fefe>s</FONT><FONT COLOR=#13ffff>u</FONT><FONT COLOR=#00ffff>!</FONT>","chat")
						var/obj/SuitonDaib/K = new /obj/SuitonDaib
						K.loc = usr.loc
						K.nin=usr.nin
						K.dir = usr.dir
						K.name="[usr]"
						usr.Chakragain()
						K.Gowner=usr
						walk(K,usr.dir)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						sleep(10)
						usr.firing = 0
						usr.Move_Delay = usr.Savedspeed
						sleep(45)
						del(K)
mob/Suiton
	verb
		SuitonSuiryuudannoJutsu(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Suiton Suiryuudan no Jutsu"
			usr.Handseals()
			if(usr.firing||usr.Kaiten) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.onwater == 0)
				usr<<output("You must be on water to do this!","chat")
				return
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.SS >= 52)
					usr.chakra -= 15
					usr.hassuitonsuiryuudannojutsu += 1
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
					usr.move = 0 // Disables the mob's movement
					usr.SS += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#87ceeb>S</FONT><FONT COLOR=#90d1ec>u</FONT><FONT COLOR=#98d4ed>i</FONT><FONT COLOR=#a1d7ee>t</FONT><FONT COLOR=#a9daee>o</FONT><FONT COLOR=#b2ddef>n</FONT><FONT COLOR=#bae0f0>:</FONT><FONT COLOR=#c3e4f1> </FONT><FONT COLOR=#cbe7f2>Su</FONT><FONT COLOR=#d4eaf3>i</FONT><FONT COLOR=#dcedf3>r</FONT><FONT COLOR=#e5f0f4>y</FONT><FONT COLOR=#edf3f5>u</FONT><FONT COLOR=#f5f5f5>u</FONT><FONT COLOR=#e3f6f6>d</FONT><FONT COLOR=#d0f7f7>a</FONT><FONT COLOR=#bdf8f8>n</FONT><FONT COLOR=#aaf8f8> </FONT><FONT COLOR=#97f9f9>N</FONT><FONT COLOR=#84fafa>o</FONT><FONT COLOR=#72fbfb> </FONT><FONT COLOR=#5ffcfc>J</FONT><FONT COLOR=#4cfdfd>u</FONT><FONT COLOR=#39fdfd>t</FONT><FONT COLOR=#26fefe>s</FONT><FONT COLOR=#13ffff>u</FONT><FONT COLOR=#00ffff>!</FONT>","chat")
					var/obj/Suiryedan/K = new /obj/Suiryedan
					usr.target=m
					usr.Chakragain()
					K.loc = usr.loc
					K.nin=usr.nin
					K.Move_Delay=2
					K.name="[usr]"
					K.Gowner=usr
					walk_towards(K,m)
					sleep(1)
					usr.move = 1
					sleep(8)
					usr.firing = 0
					sleep(21)
					del(K)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							if(usr.ninexp >= usr.mninexp)
								usr.Mnin += 1
								usr.nin += 1
								usr.ninexp=0
								usr<<output("<font color = blue>Your ninjutsu increased!","chat")
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 15
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.move = 0 // Disables the mob's movement
						usr.SS += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#87ceeb>S</FONT><FONT COLOR=#90d1ec>u</FONT><FONT COLOR=#98d4ed>i</FONT><FONT COLOR=#a1d7ee>t</FONT><FONT COLOR=#a9daee>o</FONT><FONT COLOR=#b2ddef>n</FONT><FONT COLOR=#bae0f0>:</FONT><FONT COLOR=#c3e4f1> </FONT><FONT COLOR=#cbe7f2>Su</FONT><FONT COLOR=#d4eaf3>i</FONT><FONT COLOR=#dcedf3>r</FONT><FONT COLOR=#e5f0f4>y</FONT><FONT COLOR=#edf3f5>u</FONT><FONT COLOR=#f5f5f5>u</FONT><FONT COLOR=#e3f6f6>d</FONT><FONT COLOR=#d0f7f7>a</FONT><FONT COLOR=#bdf8f8>n</FONT><FONT COLOR=#aaf8f8> </FONT><FONT COLOR=#97f9f9>N</FONT><FONT COLOR=#84fafa>o</FONT><FONT COLOR=#72fbfb> </FONT><FONT COLOR=#5ffcfc>J</FONT><FONT COLOR=#4cfdfd>u</FONT><FONT COLOR=#39fdfd>t</FONT><FONT COLOR=#26fefe>s</FONT><FONT COLOR=#13ffff>u</FONT><FONT COLOR=#00ffff>!</FONT>","chat")
						var/obj/Suiryedan/K = new /obj/Suiryedan
						usr.target=m
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Gowner=usr
						K.Move_Delay=2
						walk_towards(K,m)
						usr.Chakragain()
						sleep(1)
						usr.move = 1
						sleep(8)
						usr.firing = 0
						sleep(21)
						del(K)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return





obj
	kriga
		icon = 'mist.dmi'
		layer = 999999999999

mob/mist
	verb
		KirigakurenoJutsu(mob/M in oview(11)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Kirigakure no Jutsu"
			usr.Handseals()
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.inso)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 10)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
				M.Frozen = 1 // Disables the mob's movement
				usr.chakra -= 10
				usr.haskirigakurenojutsu += 1
				usr.Chakragain()
				view()<<output("[usr] creates a shroud of mist around [M]!","chat")
				var/obj/kriga/F = new /obj/kriga/
				var/obj/kriga/G = new /obj/kriga/
				var/obj/kriga/H = new /obj/kriga/
				var/obj/kriga/I = new /obj/kriga/
				var/obj/kriga/J = new /obj/kriga/
				var/obj/kriga/L = new /obj/kriga/
				var/obj/kriga/A = new /obj/kriga/
				var/obj/kriga/B = new /obj/kriga/
				var/obj/kriga/M2 = new /obj/kriga/
				var/obj/kriga/N = new /obj/kriga/
				var/obj/kriga/O = new /obj/kriga/
				var/obj/kriga/P = new /obj/kriga/
				var/obj/kriga/D = new /obj/kriga/
				var/obj/kriga/E = new /obj/kriga/
				var/obj/kriga/C = new /obj/kriga/
				var/obj/kriga/K = new /obj/kriga/
				var/obj/kriga/Q = new /obj/kriga/
				var/obj/kriga/R = new /obj/kriga/
				var/obj/kriga/S = new /obj/kriga/
				var/obj/kriga/T = new /obj/kriga/
				var/obj/kriga/W = new /obj/kriga/
				var/obj/kriga/X = new /obj/kriga/
				var/obj/kriga/Y = new /obj/kriga/
				var/obj/kriga/Z = new /obj/kriga/
				var/obj/kriga/AB = new /obj/kriga/
				var/obj/kriga/AC = new /obj/kriga/
				var/obj/kriga/AD = new /obj/kriga/
				var/obj/kriga/AE = new /obj/kriga/
				var/obj/kriga/AF = new /obj/kriga/
				var/obj/kriga/AG = new /obj/kriga/
				var/obj/kriga/AH = new /obj/kriga/
				var/obj/kriga/AI = new /obj/kriga/
				var/obj/kriga/AJ = new /obj/kriga/
				var/obj/kriga/AK = new /obj/kriga/
				var/obj/kriga/AL = new /obj/kriga/
				var/obj/kriga/AM = new /obj/kriga/
				var/obj/kriga/AN = new /obj/kriga/
				var/obj/kriga/AO = new /obj/kriga/
				var/obj/kriga/AP = new /obj/kriga/
				var/obj/kriga/AQ = new /obj/kriga/
				var/obj/kriga/AR = new /obj/kriga/
				var/obj/kriga/AS = new /obj/kriga/
				var/obj/kriga/AT = new /obj/kriga/
				var/obj/kriga/AU = new /obj/kriga/
				var/obj/kriga/AV = new /obj/kriga/
				var/obj/kriga/AW = new /obj/kriga/
				var/obj/kriga/AX= new /obj/kriga/
				var/obj/kriga/AY = new /obj/kriga/
				var/obj/kriga/AZ = new /obj/kriga/
				K.loc = locate(M.x,M.y,M.z)
				A.loc = locate(M.x+1,M.y,M.z)
				C.loc = locate(M.x-1,M.y,M.z)
				B.loc = locate(M.x,M.y+1,M.z)
				D.loc = locate(M.x,M.y-1,M.z)
				E.loc = locate(M.x+1,M.y+1,M.z)
				F.loc = locate(M.x-1,M.y-1,M.z)
				G.loc = locate(M.x-1,M.y+1,M.z)
				H.loc = locate(M.x+1,M.y-1,M.z)
				I.loc = locate(M.x+2,M.y,M.z)
				J.loc = locate(M.x-2,M.y,M.z)
				L.loc = locate(M.x,M.y+2,M.z)
				M2.loc = locate(M.x,M.y-2,M.z)
				N.loc = locate(M.x+2,M.y+2,M.z)
				O.loc = locate(M.x-2,M.y-2,M.z)
				P.loc = locate(M.x-2,M.y+2,M.z)
				Q.loc = locate(M.x+2,M.y-2,M.z)
				R.loc = locate(M.x+3,M.y,M.z)
				S.loc = locate(M.x-3,M.y,M.z)
				T.loc = locate(M.x,M.y+3,M.z)
				W.loc = locate(M.x,M.y-3,M.z)
				X.loc = locate(M.x+3,M.y+3,M.z)
				Y.loc = locate(M.x-3,M.y-3,M.z)
				Z.loc = locate(M.x-3,M.y+3,M.z)
				AB.loc = locate(M.x-3,M.y-2,M.z)
				AC.loc = locate(M.x+3,M.y+2,M.z)
				AD.loc = locate(M.x+3,M.y-2,M.z)
				AE.loc = locate(M.x-3,M.y+2,M.z)
				AF.loc = locate(M.x+2,M.y+3,M.z)
				AG.loc = locate(M.x-2,M.y-3,M.z)
				AH.loc = locate(M.x-2,M.y+3,M.z)
				AI.loc = locate(M.x+2,M.y-3,M.z)
				AJ.loc = locate(M.x-1,M.y-2,M.z)
				AK.loc = locate(M.x+1,M.y+2,M.z)
				AL.loc = locate(M.x+1,M.y-2,M.z)
				AM.loc = locate(M.x-1,M.y+2,M.z)
				AN.loc = locate(M.x+2,M.y+1,M.z)
				AO.loc = locate(M.x-2,M.y-1,M.z)
				AP.loc = locate(M.x-2,M.y+1,M.z)
				AQ.loc = locate(M.x+2,M.y-1,M.z)
				AR.loc = locate(M.x-1,M.y-3,M.z)
				AS.loc = locate(M.x+1,M.y+3,M.z)
				AT.loc = locate(M.x+1,M.y-3,M.z)
				AU.loc = locate(M.x-1,M.y+3,M.z)
				AV.loc = locate(M.x+3,M.y+1,M.z)
				AW.loc = locate(M.x-3,M.y-1,M.z)
				AX.loc = locate(M.x-3,M.y+1,M.z)
				AY.loc = locate(M.x+3,M.y-1,M.z)
				AZ.loc = locate(M.x+3,M.y-3,M.z)
				M.Frozen = 1
				sleep(250)
				M.Frozen = 0
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)

mob/Katon
	verb
		KatonRyuukanoJutsu() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Katon Ryuuka no Jutsu"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 30)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.Katon4N >= 165)
					usr.chakra -= 30
					usr.haskatonryuukanojutsu += 1
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#dc143c>K</FONT><FONT COLOR=#d8163b>a</FONT><FONT COLOR=#d3183a>t</FONT><FONT COLOR=#ce1a38>o</FONT><FONT COLOR=#c91c36>n</FONT><FONT COLOR=#c41e34>:</FONT><FONT COLOR=#be2133> </FONT><FONT COLOR=#b92331>R</FONT><FONT COLOR=#b4252f>y</FONT><FONT COLOR=#af272d>u</FONT><FONT COLOR=#aa292c>u</FONT><FONT COLOR=#a52a2a>k</FONT><FONT COLOR=#a62a2a>a</FONT><FONT COLOR=#a82929> </FONT><FONT COLOR=#a92929>N</FONT><FONT COLOR=#aa2828>o</FONT><FONT COLOR=#ab2727> </FONT><FONT COLOR=#ad2626>J</FONT><FONT COLOR=#ae2525>u</FONT><FONT COLOR=#af2424>t</FONT><FONT COLOR=#b02424>s</FONT><FONT COLOR=#b22323>u</FONT><FONT COLOR=#b22222>!</FONT>","chat")
					usr.Katon4N += 1
					var/obj/KRyuuka/K = new /obj/KRyuuka
					K.loc = usr.loc
					K.nin=usr.nin
					K.Move_Delay=2
					usr.Chakragain()
					K.dir = usr.dir
					K.name="[usr]"
					K.Gowner=usr
					walk(K,usr.dir)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					sleep(10)
					usr.firing = 0
					sleep(45)
					del(K)
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 30
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
						usr.Katon4N += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#dc143c>K</FONT><FONT COLOR=#d8163b>a</FONT><FONT COLOR=#d3183a>t</FONT><FONT COLOR=#ce1a38>o</FONT><FONT COLOR=#c91c36>n</FONT><FONT COLOR=#c41e34>:</FONT><FONT COLOR=#be2133> </FONT><FONT COLOR=#b92331>R</FONT><FONT COLOR=#b4252f>y</FONT><FONT COLOR=#af272d>u</FONT><FONT COLOR=#aa292c>u</FONT><FONT COLOR=#a52a2a>k</FONT><FONT COLOR=#a62a2a>a</FONT><FONT COLOR=#a82929> </FONT><FONT COLOR=#a92929>N</FONT><FONT COLOR=#aa2828>o</FONT><FONT COLOR=#ab2727> </FONT><FONT COLOR=#ad2626>J</FONT><FONT COLOR=#ae2525>u</FONT><FONT COLOR=#af2424>t</FONT><FONT COLOR=#b02424>s</FONT><FONT COLOR=#b22323>u</FONT><FONT COLOR=#b22222>!</FONT>","chat")
						var/obj/KRyuuka/K = new /obj/KRyuuka
						K.loc = usr.loc
						K.nin=usr.nin
						usr.Chakragain()
						K.dir = usr.dir
						K.name="[usr]"
						K.Move_Delay=2
						K.Gowner=usr
						walk(K,usr.dir)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						sleep(10)
						usr.firing = 0
						usr.Move_Delay = usr.Savedspeed
						sleep(45)
						del(K)
					else
						usr<<output("You failed to use Katon Ryuuka no Jutsu.","chat")
turf/Entered(O)
	for(var/obj/Amateratsu1/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu2/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu3/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu4/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu5/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu6/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu7/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu8/Obj in src.contents)
		Obj.Trigger(O)
	..()
turf/Entered(O)
	for(var/obj/Amateratsu9/Obj in src.contents)
		Obj.Trigger(O)
	..()
obj
	Amateratsu1
		icon = 'ama.dmi'
		icon_state = "0,0"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	Amateratsu2
		icon = 'ama.dmi'
		icon_state = "1,0"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	Amateratsu3
		icon = 'ama.dmi'
		icon_state = "2,0"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	Amateratsu4
		icon = 'ama.dmi'
		icon_state = "0,1"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	Amateratsu5
		icon = 'ama.dmi'
		icon_state = "1,1"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	Amateratsu6
		icon = 'ama.dmi'
		icon_state = "2,1"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	Amateratsu7
		icon = 'ama.dmi'
		icon_state = "0,2"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	Amateratsu8
		icon = 'ama.dmi'
		icon_state = "1,2"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return
obj
	Amateratsu9
		icon = 'ama.dmi'
		icon_state = "2,2"
		layer = 999999999999
		proc/Trigger(mob/M)
			if(istype(M,/obj/)) del(M)
			else
				if(M.immortal)
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Parmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.Sarmor)
					M.armorhitrate += 7
					M.overlays += 'ama burn.dmi'
					sleep(35)
					M.overlays -= 'ama burn.dmi'
					return
				if(M.client)
					var/mob/O = src.Gowner
					M.overlays -= 'ama burn.dmi'
					M.health -= O.gen*5
					M.overlays += 'ama burn.dmi'
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					if(M.health<=0)
						M.overlays -= 'ama burn.dmi'
						M.Death(O)
						return
					sleep(10)
					M.health -= O.gen*5
					M.overlays -= 'ama burn.dmi'
					M.Death(O)
					return

mob/uchiha
	verb
		Amateratsu()
			set category = "Doujutsu"
			set name = "Amateratsu"
			set desc = "Amateratsu Shining Heaven"
			if(usr.inamause)
				usr<<"Your left eye can only handle one Amateratsu use at a time!!!"
				switch(input("Are you sure you would like to push the limit?", "Push Limit?") in list ("Yes","No"))
					if("Yes")
						if(!usr.eternalms)
							usr.usingama = 1
							usr.inamause = 1
							usr.blindnessing += 9
							usr << "Double Click where you want Amateratsu to appear!"
							return
						else
							usr<<"Your left eye can only handle one Amateratsu use at a time!!!"
							return
					if("No")
						return
			if(!usr.usingama)
				usr.usingama = 1
				usr.inamause = 1
				usr << "Double Click where you want Amateratsu to appear!"

turf/DblClick()
	if(usr.usingama)
		usr.usingama = 0
		view()<<"<font color = red>[usr]: Amateratsu Shining Heaven!"
		var/obj/Amateratsu1/A = new /obj/Amateratsu1/
		var/obj/Amateratsu2/B = new /obj/Amateratsu2/
		var/obj/Amateratsu3/C = new /obj/Amateratsu3/
		var/obj/Amateratsu4/D = new /obj/Amateratsu4/
		var/obj/Amateratsu5/E = new /obj/Amateratsu5/
		var/obj/Amateratsu6/F = new /obj/Amateratsu6/
		var/obj/Amateratsu7/G = new /obj/Amateratsu7/
		var/obj/Amateratsu8/H = new /obj/Amateratsu8/
		var/obj/Amateratsu9/I = new /obj/Amateratsu9/
		A.loc = locate(x-1, y-1, z)
		B.loc = locate(x, y-1, z)
		C.loc = locate(x+1, y-1, z)
		D.loc = locate(x-1, y, z)
		E.loc = locate(x, y, z)
		F.loc = locate(x+1, y, z)
		G.loc = locate(x-1, y+1, z)
		H.loc = locate(x, y+1, z)
		I.loc = locate(x+1, y+1, z)
		A.Gowner=usr
		B.Gowner=usr
		C.Gowner=usr
		D.Gowner=usr
		E.Gowner=usr
		F.Gowner=usr
		G.Gowner=usr
		H.Gowner=usr
		I.Gowner=usr
		usr.blindnessing += 1
		sleep(600)
		del(A)
		del(B)
		del(C)
		del(D)
		del(E)
		del(F)
		del(G)
		del(H)
		del(I)
		sleep(100)
		usr.inamause = 0
		return
	if(usr.usingkamui)
		var/obj/Kamui/A = new /obj/Kamui/
		A.loc = locate(x, y, z)
		view(A)<<"<font color = red>[usr]: Kamui!"
		for(var/mob/M in oview(6,A))
			usr.usingkamui = 0
			M.Frozen = 0
			walk_towards(M,A)
			usr.blindnessing += 2
			sleep(400)
			del(A)
			sleep(100)
			walk_towards(M,M)
			usr.inkamuiuse = 0
			return
	else
		return

//FIRST AMATERATSU
/*
mob/uchiha
	verb
		Amateratsu(mob/M in oview(11))
			set category = "Doujutsu"
			set name = "Amateratsu"
			set desc = "Amateratsu Shining Heaven"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(M.immortal)
				usr.inamause = 1
				view()<<"<font color = red>[usr]: Amateratsu Shining Heaven!"
				var/obj/Amateratsu1/A = new /obj/Amateratsu1/
				var/obj/Amateratsu2/B = new /obj/Amateratsu2/
				var/obj/Amateratsu3/C = new /obj/Amateratsu3/
				var/obj/Amateratsu4/D = new /obj/Amateratsu4/
				var/obj/Amateratsu5/E = new /obj/Amateratsu5/
				var/obj/Amateratsu6/F = new /obj/Amateratsu6/
				var/obj/Amateratsu7/G = new /obj/Amateratsu7/
				var/obj/Amateratsu8/H = new /obj/Amateratsu8/
				var/obj/Amateratsu9/I = new /obj/Amateratsu9/
				A.loc = locate(M.x-1, M.y-1, M.z)
				B.loc = locate(M.x, M.y-1, M.z)
				C.loc = locate(M.x+1, M.y-1, M.z)
				D.loc = locate(M.x-1, M.y, M.z)
				E.loc = locate(M.x, M.y, M.z)
				F.loc = locate(M.x+1, M.y, M.z)
				G.loc = locate(M.x-1, M.y+1, M.z)
				H.loc = locate(M.x, M.y+1, M.z)
				I.loc = locate(M.x+1, M.y+1, M.z)
				usr.health -= usr.nin*4
				usr.Death(usr)
				usr.blindnessing += 1
				sleep(600)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				sleep(100)
				usr.inamause = 0
				return
			if(M.Parmor)
				usr.inamause = 1
				M.armorhitrate += 7
				view()<<"<font color = red>[usr]: Amateratsu Shining Heaven!"
				usr.verbs += new /mob/uchiha/verb/AmateratsuFocus()
				var/obj/Amateratsu1/A = new /obj/Amateratsu1/
				var/obj/Amateratsu2/B = new /obj/Amateratsu2/
				var/obj/Amateratsu3/C = new /obj/Amateratsu3/
				var/obj/Amateratsu4/D = new /obj/Amateratsu4/
				var/obj/Amateratsu5/E = new /obj/Amateratsu5/
				var/obj/Amateratsu6/F = new /obj/Amateratsu6/
				var/obj/Amateratsu7/G = new /obj/Amateratsu7/
				var/obj/Amateratsu8/H = new /obj/Amateratsu8/
				var/obj/Amateratsu9/I = new /obj/Amateratsu9/
				A.loc = locate(M.x-1, M.y-1, M.z)
				B.loc = locate(M.x, M.y-1, M.z)
				C.loc = locate(M.x+1, M.y-1, M.z)
				D.loc = locate(M.x-1, M.y, M.z)
				E.loc = locate(M.x, M.y, M.z)
				F.loc = locate(M.x+1, M.y, M.z)
				G.loc = locate(M.x-1, M.y+1, M.z)
				H.loc = locate(M.x, M.y+1, M.z)
				I.loc = locate(M.x+1, M.y+1, M.z)
				usr.health -= usr.nin*4
				usr.Death(usr)
				usr.blindnessing += 1
				sleep(600)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				sleep(100)
				usr.inamause = 0
				return
			if(M.Sarmor)
				usr.inamause = 1
				M.armorhitrate += 7
				view()<<"<font color = red>[usr]: Amateratsu Shining Heaven!"
				usr.verbs += new /mob/uchiha/verb/AmateratsuFocus()
				var/obj/Amateratsu1/A = new /obj/Amateratsu1/
				var/obj/Amateratsu2/B = new /obj/Amateratsu2/
				var/obj/Amateratsu3/C = new /obj/Amateratsu3/
				var/obj/Amateratsu4/D = new /obj/Amateratsu4/
				var/obj/Amateratsu5/E = new /obj/Amateratsu5/
				var/obj/Amateratsu6/F = new /obj/Amateratsu6/
				var/obj/Amateratsu7/G = new /obj/Amateratsu7/
				var/obj/Amateratsu8/H = new /obj/Amateratsu8/
				var/obj/Amateratsu9/I = new /obj/Amateratsu9/
				A.loc = locate(M.x-1, M.y-1, M.z)
				B.loc = locate(M.x, M.y-1, M.z)
				C.loc = locate(M.x+1, M.y-1, M.z)
				D.loc = locate(M.x-1, M.y, M.z)
				E.loc = locate(M.x, M.y, M.z)
				F.loc = locate(M.x+1, M.y, M.z)
				G.loc = locate(M.x-1, M.y+1, M.z)
				H.loc = locate(M.x, M.y+1, M.z)
				I.loc = locate(M.x+1, M.y+1, M.z)
				usr.health -= usr.nin*4
				usr.Death(usr)
				usr.blindnessing += 1
				sleep(600)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				sleep(100)
				usr.inamause = 0
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.inamause)
				usr<<"Your left eye can only handle one Amateratsu use at a time!!!"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.firing)
				usr.inamause = 1
				view()<<"<font color = red>[usr]: Amateratsu Shining Heaven!"
				usr.verbs += new /mob/uchiha/verb/AmateratsuFocus()
				var/obj/Amateratsu1/A = new /obj/Amateratsu1/
				var/obj/Amateratsu2/B = new /obj/Amateratsu2/
				var/obj/Amateratsu3/C = new /obj/Amateratsu3/
				var/obj/Amateratsu4/D = new /obj/Amateratsu4/
				var/obj/Amateratsu5/E = new /obj/Amateratsu5/
				var/obj/Amateratsu6/F = new /obj/Amateratsu6/
				var/obj/Amateratsu7/G = new /obj/Amateratsu7/
				var/obj/Amateratsu8/H = new /obj/Amateratsu8/
				var/obj/Amateratsu9/I = new /obj/Amateratsu9/
				A.loc = locate(M.x-1, M.y-1, M.z)
				B.loc = locate(M.x, M.y-1, M.z)
				C.loc = locate(M.x+1, M.y-1, M.z)
				D.loc = locate(M.x-1, M.y, M.z)
				E.loc = locate(M.x, M.y, M.z)
				F.loc = locate(M.x+1, M.y, M.z)
				G.loc = locate(M.x-1, M.y+1, M.z)
				H.loc = locate(M.x, M.y+1, M.z)
				I.loc = locate(M.x+1, M.y+1, M.z)
				usr.health -= usr.nin*4
				usr.Death(usr)
				M.health -= usr.nin*6
				M.Death(usr)
				usr.blindnessing += 1
				sleep(600)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				sleep(100)
				usr.verbs -= new /mob/uchiha/verb/AmateratsuFocus()
				usr.inamause = 0
				usr.inamafocus = 0
*/

mob/pain
	verb
		SennenGoroshi()
			set name = "Sennen Goroshi"
			set desc = ""
			set category = "Ninjutsu"
			for(var/mob/M in get_step(usr,usr.dir))
				if(M.ingat)
					return
				if(usr.firing)
					return
				if (M.intank)
					return
				if (usr.Kaiten)
					return
				if (M.sphere)
					usr<<output("Your attack bounces off of the sand!","chat")
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				if(usr.inso)
					usr<<output("Not while in Soutourou!","chat")
					return
				if (M.Kaiten)
					var/damage = round(usr.Mtai)
					usr <<"You attack [M] but their kaiten reflects the damage back at you."
					usr.firing = 1
					M <<"You reflect [usr]'s attack causing them to hurt themselfs."
					usr.health -= damage
					usr.Death(M)
				else					//otherwise...
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#808080>F</FONT><FONT COLOR=#888888>o</FONT><FONT COLOR=#8f8f8f>r</FONT><FONT COLOR=#979797>b</FONT><FONT COLOR=#9e9e9e>i</FONT><FONT COLOR=#a6a6a6>d</FONT><FONT COLOR=#adadad>d</FONT><FONT COLOR=#b5b5b5>e</FONT><FONT COLOR=#bcbcbc>n</FONT><FONT COLOR=#c4c4c4> </FONT><FONT COLOR=#cbcbcb>J</FONT><FONT COLOR=#d3d3d3>u</FONT><FONT COLOR=#dadada>t</FONT><FONT COLOR=#e2e2e2>s</FONT><FONT COLOR=#e9e9e9>u</FONT><FONT COLOR=#f1f1f1>:</FONT><FONT COLOR=#f8f8f8> </FONT><FONT COLOR=#ffffff>1</FONT><FONT COLOR=#f8f9fa>0</FONT><FONT COLOR=#f0f2f4>0</FONT><FONT COLOR=#e8ebee>0</FONT><FONT COLOR=#e0e4e8> </FONT><FONT COLOR=#d8dde2>Y</FONT><FONT COLOR=#d0d6dc>e</FONT><FONT COLOR=#c8cfd6>a</FONT><FONT COLOR=#c0c8d0>r</FONT><FONT COLOR=#b7c0c9>s</FONT><FONT COLOR=#afb9c3> </FONT><FONT COLOR=#a7b2bd>O</FONT><FONT COLOR=#9fabb7>f</FONT><FONT COLOR=#97a4b1> </FONT><FONT COLOR=#8f9dab>P</FONT><FONT COLOR=#8796a5>a</FONT><FONT COLOR=#7f8f9f>i</FONT><FONT COLOR=#778899>n</FONT>","chat")
					usr << "You attack [M] with Sennen Goroshi!"
					usr.firing = 1
					var/damage = round(usr.Mtai)
					view() <<output("[usr] hits [M] with Sennen Goroshi for [damage] damage!","chat")
					M.health -= damage
					M.Death(usr)
					usr.hassennengoroshi += 1
					if(usr.Mtai <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.taiexp += rand(1,10)
							usr.taiup()
							usr.Skills()
							sleep(30)
							usr.firing = 0
						else
							sleep(30)
							usr.firing = 0
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.taiexp += rand(1,10)
							usr.taiup()
							usr.Skills()
							sleep(30)
							usr.firing = 0
						else
							sleep(30)
							usr.firing = 0
							return
					sleep(30)
					usr.firing=0

mob/Inuzuka
	verb
		Gatsuuga()
			set category = "Ninjutsu"
			set name = "Tsuuga"
			if(usr.ingat == 1||usr.Kaiten == 1||usr.firing)

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			else .
				if(GatN >= 35)
					var/list/O = usr.overlays.Copy()
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#708090>T</FONT><FONT COLOR=#a0abb5>s</FONT><FONT COLOR=#d0d5db>u</FONT><FONT COLOR=#ffffff>u</FONT><FONT COLOR=#d5d5d5>g</FONT><FONT COLOR=#ababab>a</FONT><FONT COLOR=#808080>!</FONT>","chat")
					usr.GatN += 1
					usr.ingat = 1
					usr.hasinzukatsuuga += 1
					usr.firing = 1
					usr.icon = null
					usr.overlays = usr.overlays.Remove(usr.overlays)
					usr.overlays+='gatsuuga.dmi'
					sleep(100)
					usr.ingat = 0
					usr.overlays-='gatsuuga.dmi'
					usr.overlays-='gatsuuga.dmi'
					usr.overlays-='gatsuuga.dmi'
					usr.Move_Delay = usr.Savedspeed
					usr.firing = 0
					usr.icon = usr.Oicon
					usr.overlays = O.Copy()
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						var/list/O = usr.overlays.Copy()
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#708090>T</FONT><FONT COLOR=#a0abb5>s</FONT><FONT COLOR=#d0d5db>u</FONT><FONT COLOR=#ffffff>u</FONT><FONT COLOR=#d5d5d5>g</FONT><FONT COLOR=#ababab>a</FONT><FONT COLOR=#808080>!</FONT>","chat")
						usr.GatN += 1
						usr.ingat = 1
						usr.hasinzukatsuuga += 1
						usr.firing = 1
						usr.icon = null
						usr.overlays = usr.overlays.Remove(usr.overlays)
						usr.overlays+='gatsuuga.dmi'
						sleep(100)
						usr.ingat = 0
						usr.overlays-='gatsuuga.dmi'
						usr.overlays-='gatsuuga.dmi'
						usr.overlays-='gatsuuga.dmi'
						usr.firing = 0
						usr.icon = usr.Oicon
						usr.overlays = O.Copy()
mob/Inuzuka
	verb
		Gatsuuga1()
			set category = "Ninjutsu"
			set name = "Gatsuuga"
			if(usr.ingat||usr.Kaiten||usr.firing)
				return
			if(usr.inso)
				return
			else
				for(var/mob/pet/P in oview(11,usr))
					if(!usr.Jujin)
						usr<<output("You need to use Juujin Bunshin No Jutsu first!","chat")
						return
					view(usr)<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Gatsuuga!"
					usr.GatN += 1
					usr.ingat = 1
					usr.hasinuzukagatsuuga += 1
					usr.overlays+='gatsuuga.dmi'
					usr.firing = 1
					P.ingat = 1
					P.overlays = null
					P.icon='gatsuuga.dmi'
					sleep(100)
					usr.firing=0
					usr.Jujin=0
					usr.overlays-='gatsuuga.dmi'
					usr.ingat = 0
					P.firing=0
					P.Jujin=0
					P.icon = 'dog.dmi'
					P.overlays = null
					P.ingat = 0
mob/Inuzuka
	verb
		Garouga()
			set category = "Ninjutsu"
			set name = "Garouga"
			if(usr.ingat == 1||usr.Kaiten == 1||usr.firing||usr.ingar == 1)

				return
			else .
				if(garN >= 145)
					if(usr.inso == 1)
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#87ceeb>G</FONT><FONT COLOR=#afdff2>a</FONT><FONT COLOR=#d8eff9>r</FONT><FONT COLOR=#ffffff>o</FONT><FONT COLOR=#c0f0ff>u</FONT><FONT COLOR=#80e0ff>g</FONT><FONT COLOR=#40cfff>a</FONT><FONT COLOR=#00bfff>!</FONT>","chat")
						usr.garN += 1
						usr.hasinuzukagarouga += 1
						usr.ingar = 1
						usr.bigicon(list(usr.icon,'Garouga .dmi'))
						usr.firing = 1
						sleep(100)
						usr.ingar = 0
						usr.firing = 0
						usr.bigicon(list(usr.icon,'Garouga .dmi'))
					else
						usr<<output("You must be in soutourou to use Garouga.","chat")
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.inso == 1)
							view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#87ceeb>G</FONT><FONT COLOR=#afdff2>a</FONT><FONT COLOR=#d8eff9>r</FONT><FONT COLOR=#ffffff>o</FONT><FONT COLOR=#c0f0ff>u</FONT><FONT COLOR=#80e0ff>g</FONT><FONT COLOR=#40cfff>a</FONT><FONT COLOR=#00bfff>!</FONT>","chat")
							usr.garN += 1
							usr.hasinuzukagarouga += 1
							usr.ingar = 1
							usr.bigicon(list(usr.icon,'Garouga .dmi'))
							usr.firing = 1
							sleep(100)
							usr.ingar = 0
							usr.firing = 0
							usr.bigicon(list(usr.icon,'Garouga .dmi'))
						else
							usr<<output("You must be in soutourou to use Garouga.","chat")

mob/Bump(mob/src)
	..()
	if(istype(src,/turf))//if it's turf...
		return//return...
	if(istype(src,/obj))//if it's obj...
		return
	if(src.immortal)
		return
	if(src.Parmor)
		src.armorhitrate += 1
		return
	if(src.Sarmor)
		src.armorhitrate += 1
		return
	if(usr.Rasenganon)
		if(src.Rasenganon)
			if(usr.dir==NORTH)
				step(usr,SOUTH)
			if(usr.dir==SOUTH)
				step(usr,NORTH)
			if(usr.dir==WEST)
				step(usr,EAST)
			if(usr.dir==EAST)
				step(usr,WEST)
			if(src.dir==NORTH)
				step(src,SOUTH)
			if(src.dir==SOUTH)
				step(src,NORTH)
			if(src.dir==WEST)
				step(src,EAST)
			if(src.dir==EAST)
				step(src,WEST)
			usr.firing=0
			src.firing=0
			usr.Rasenganon=0
			src.Rasenganon=0
			return
		if(src.Chidorion&&!usr.battlingRC)
			usr.battlingRC=1
			src.battlingRC=1
			usr.Frozen=1
			src.Frozen=1
			usr.firing=1
			src.firing=1
			usr.overlays+='rasenganover.dmi'
			src.overlays+='chidoriover.dmi'
			sleep(10)
			if(usr.dir==NORTH&&src.dir==SOUTH)
				usr.y-=1
				src.y-=1
				sleep(20)
				usr.y+=1
				src.y+=1
				sleep(20)
				usr.y-=1
				src.y-=1
				sleep(20)
				usr.y+=1
				src.y+=1
				sleep(20)
				if(usr.RasenganD > src.ChidoriD)
					if(usr.tai > src.tai)
						if(usr.nin > src.nin)
							view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD]!","chat")
							src.health -= usr.RasenganD
							src.battlingRC=0
							usr.battlingRC=0
							src.overlays-='chidoriover.dmi'
							usr.overlays-='rasenganover.dmi'
							usr.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.firing=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
						else
							view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD/1.5]!","chat")
							src.health -= usr.RasenganD/1.5
							src.battlingRC=0
							usr.battlingRC=0
							src.overlays-='chidoriover.dmi'
							usr.overlays-='rasenganover.dmi'
							usr.firing=0
							src.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
					else
						view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD/2]!","chat")
						src.health -= usr.RasenganD/2
						src.battlingRC=0
						usr.battlingRC=0
						src.overlays-='chidoriover.dmi'
						usr.overlays-='rasenganover.dmi'
						usr.firing=0
						src.Frozen=0
						usr.Frozen=0
						src.Chidorion=0
						usr.Rasenganon=0
						src.firing=0
						src.RasenganD=0
						usr.ChidoriD=0
						src.Death(usr)
						return
				else
					view()<<output("[src] hit [usr] with their Chidori for [src.ChidoriD]!","chat")
					usr.health -= src.ChidoriD
					src.battlingRC=0
					usr.battlingRC=0
					src.overlays-='chidoriover.dmi'
					usr.overlays-='rasenganover.dmi'
					usr.firing=0
					usr.Frozen=0
					src.Frozen=0
					src.Chidorion=0
					usr.Rasenganon=0
					src.firing=0
					src.RasenganD=0
					usr.ChidoriD=0
					usr.Death(src)
					return
			if(usr.dir==SOUTH&&src.dir==NORTH)
				usr.y-=1
				src.y-=1
				sleep(20)
				usr.y+=1
				src.y+=1
				sleep(20)
				usr.y-=1
				src.y-=1
				sleep(20)
				usr.y+=1
				src.y+=1
				sleep(20)
				if(usr.RasenganD > src.ChidoriD)
					if(usr.tai > src.tai)
						if(usr.nin > src.nin)
							view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD]!","chat")
							src.health -= usr.RasenganD
							src.battlingRC=0
							usr.battlingRC=0
							src.overlays-='chidoriover.dmi'
							usr.overlays-='rasenganover.dmi'
							usr.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.firing=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
						else
							view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD/1.5]!","chat")
							src.health -= usr.RasenganD/1.5
							src.battlingRC=0
							usr.battlingRC=0
							src.overlays-='chidoriover.dmi'
							usr.overlays-='rasenganover.dmi'
							usr.firing=0
							src.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
					else
						view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD/2]!","chat")
						src.health -= usr.RasenganD/2
						src.battlingRC=0
						usr.battlingRC=0
						src.overlays-='chidoriover.dmi'
						usr.overlays-='rasenganover.dmi'
						usr.firing=0
						src.Frozen=0
						usr.Frozen=0
						src.Chidorion=0
						usr.Rasenganon=0
						src.firing=0
						src.RasenganD=0
						usr.ChidoriD=0
						src.Death(usr)
						return
				else
					view()<<output("[src] hit [usr] with their Chidori for [src.ChidoriD]!","chat")
					usr.health -= src.ChidoriD
					src.battlingRC=0
					usr.battlingRC=0
					src.overlays-='chidoriover.dmi'
					usr.overlays-='rasenganover.dmi'
					usr.firing=0
					usr.Frozen=0
					src.Frozen=0
					src.Chidorion=0
					usr.Rasenganon=0
					src.firing=0
					src.RasenganD=0
					usr.ChidoriD=0
					usr.Death(src)
					return
			if(usr.dir==WEST&&src.dir==EAST)
				usr.x-=1
				src.x-=1
				sleep(20)
				usr.x+=1
				src.x+=1
				sleep(20)
				usr.x-=1
				src.x-=1
				sleep(20)
				usr.x+=1
				src.x+=1
				sleep(20)
				if(usr.RasenganD > src.ChidoriD)
					if(usr.tai > src.tai)
						if(usr.nin > src.nin)
							view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD]!","chat")
							src.health -= usr.RasenganD
							src.battlingRC=0
							usr.battlingRC=0
							src.overlays-='chidoriover.dmi'
							usr.overlays-='rasenganover.dmi'
							usr.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.firing=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
						else
							view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD/1.5]!","chat")
							src.health -= usr.RasenganD/1.5
							src.battlingRC=0
							usr.battlingRC=0
							src.overlays-='chidoriover.dmi'
							usr.overlays-='rasenganover.dmi'
							usr.firing=0
							src.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
					else
						view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD/2]!","chat")
						src.health -= usr.RasenganD/2
						src.battlingRC=0
						usr.battlingRC=0
						src.overlays-='chidoriover.dmi'
						usr.overlays-='rasenganover.dmi'
						usr.firing=0
						src.Frozen=0
						usr.Frozen=0
						src.Chidorion=0
						usr.Rasenganon=0
						src.firing=0
						src.RasenganD=0
						usr.ChidoriD=0
						src.Death(usr)
						return
				else
					view()<<output("[src] hit [usr] with their Chidori for [src.ChidoriD]!","chat")
					usr.health -= src.ChidoriD
					src.battlingRC=0
					usr.battlingRC=0
					src.overlays-='chidoriover.dmi'
					usr.overlays-='rasenganover.dmi'
					usr.firing=0
					usr.Frozen=0
					src.Frozen=0
					src.Chidorion=0
					usr.Rasenganon=0
					src.firing=0
					src.RasenganD=0
					usr.ChidoriD=0
					usr.Death(src)
					return
			if(usr.dir==EAST&&src.dir==WEST)
				usr.x-=1
				src.x-=1
				sleep(20)
				usr.x+=1
				src.x+=1
				sleep(20)
				usr.x-=1
				src.x-=1
				sleep(20)
				usr.x+=1
				src.x+=1
				sleep(20)
				if(usr.RasenganD > src.ChidoriD)
					if(usr.tai > src.tai)
						if(usr.nin > src.nin)
							view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD]!","chat")
							src.health -= usr.RasenganD
							src.battlingRC=0
							usr.battlingRC=0
							src.overlays-='chidoriover.dmi'
							usr.overlays-='rasenganover.dmi'
							usr.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.firing=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
						else
							view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD/1.5]!","chat")
							src.health -= usr.RasenganD/1.5
							src.battlingRC=0
							usr.battlingRC=0
							src.overlays-='chidoriover.dmi'
							usr.overlays-='rasenganover.dmi'
							usr.firing=0
							src.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
					else
						view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD/2]!","chat")
						src.health -= usr.RasenganD/2
						src.battlingRC=0
						usr.battlingRC=0
						src.overlays-='chidoriover.dmi'
						usr.overlays-='rasenganover.dmi'
						usr.firing=0
						src.Frozen=0
						usr.Frozen=0
						src.Chidorion=0
						usr.Rasenganon=0
						src.firing=0
						src.RasenganD=0
						usr.ChidoriD=0
						src.Death(usr)
						return
				else
					view()<<output("[src] hit [usr] with their Chidori for [src.ChidoriD]!","chat")
					usr.health -= src.ChidoriD
					src.battlingRC=0
					usr.battlingRC=0
					src.overlays-='chidoriover.dmi'
					usr.overlays-='rasenganover.dmi'
					usr.firing=0
					usr.Frozen=0
					src.Frozen=0
					src.Chidorion=0
					usr.Rasenganon=0
					src.firing=0
					src.RasenganD=0
					usr.ChidoriD=0
					usr.Death(src)
					return
		else
			if(!src.Rasenganon&&!src.Chidorion)
				view()<<output("[usr] hit [src] with their Rasengan for [usr.RasenganD]!","chat")
				src.health -= usr.RasenganD
				usr.battlingRC=0
				src.battlingRC=0
				usr.firing=0
				usr.Rasenganon = 0
				usr.RasenganD = 0
				src.Death(usr)
				return
	if(usr.Chidorion)
		if(src.Chidorion)
			if(usr.dir==NORTH)
				step(usr,SOUTH)
			if(usr.dir==SOUTH)
				step(usr,NORTH)
			if(usr.dir==WEST)
				step(usr,EAST)
			if(usr.dir==EAST)
				step(usr,WEST)
			if(src.dir==NORTH)
				step(src,SOUTH)
			if(src.dir==SOUTH)
				step(src,NORTH)
			if(src.dir==WEST)
				step(src,EAST)
			if(src.dir==EAST)
				step(src,WEST)
			usr.firing=0
			src.firing=0
			usr.Chidorion=0
			src.Chidorion=0
			return
		if(src.Rasenganon&&!usr.battlingRC)
			usr.battlingRC=1
			src.battlingRC=1
			usr.Frozen=1
			src.Frozen=1
			usr.firing=1
			src.firing=1
			src.overlays+='rasenganover.dmi'
			usr.overlays+='chidoriover.dmi'
			sleep(10)
			if(usr.dir==NORTH&&src.dir==SOUTH)
				usr.y-=1
				src.y-=1
				sleep(20)
				usr.y+=1
				src.y+=1
				sleep(20)
				usr.y-=1
				src.y-=1
				sleep(20)
				usr.y+=1
				src.y+=1
				sleep(20)
				if(usr.ChidoriD > src.RasenganD)
					if(usr.tai > src.tai)
						if(usr.nin > src.nin)
							view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD]!","chat")
							src.health -= usr.ChidoriD
							src.battlingRC=0
							usr.battlingRC=0
							usr.overlays-='chidoriover.dmi'
							src.overlays-='rasenganover.dmi'
							usr.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.firing=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
						else
							view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD/1.5]!","chat")
							src.health -= usr.ChidoriD/1.5
							src.battlingRC=0
							usr.battlingRC=0
							usr.overlays-='chidoriover.dmi'
							src.overlays-='rasenganover.dmi'
							usr.firing=0
							src.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
					else
						view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD/2]!","chat")
						src.health -= usr.ChidoriD/2
						src.battlingRC=0
						usr.battlingRC=0
						usr.overlays-='chidoriover.dmi'
						src.overlays-='rasenganover.dmi'
						usr.firing=0
						src.Frozen=0
						usr.Frozen=0
						src.Chidorion=0
						usr.Rasenganon=0
						src.firing=0
						src.RasenganD=0
						usr.ChidoriD=0
						src.Death(usr)
						return
				else
					view()<<output("[src] hit [usr] with their Rasengan for [src.RasenganD]!","chat")
					usr.health -= src.RasenganD
					src.battlingRC=0
					usr.battlingRC=0
					usr.overlays-='chidoriover.dmi'
					src.overlays-='rasenganover.dmi'
					usr.firing=0
					usr.Frozen=0
					src.Frozen=0
					src.Chidorion=0
					usr.Rasenganon=0
					src.firing=0
					src.RasenganD=0
					usr.ChidoriD=0
					usr.Death(src)
					return
			if(usr.dir==SOUTH&&src.dir==NORTH)
				usr.y-=1
				src.y-=1
				sleep(20)
				usr.y+=1
				src.y+=1
				sleep(20)
				usr.y-=1
				src.y-=1
				sleep(20)
				usr.y+=1
				src.y+=1
				sleep(20)
				if(usr.ChidoriD > src.RasenganD)
					if(usr.tai > src.tai)
						if(usr.nin > src.nin)
							view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD]!","chat")
							src.health -= usr.ChidoriD
							src.battlingRC=0
							usr.battlingRC=0
							usr.overlays-='chidoriover.dmi'
							src.overlays-='rasenganover.dmi'
							usr.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.firing=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
						else
							view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD/1.5]!","chat")
							src.health -= usr.ChidoriD/1.5
							src.battlingRC=0
							usr.battlingRC=0
							usr.overlays-='chidoriover.dmi'
							src.overlays-='rasenganover.dmi'
							usr.firing=0
							src.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
					else
						view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD/2]!","chat")
						src.health -= usr.ChidoriD/2
						src.battlingRC=0
						usr.battlingRC=0
						usr.overlays-='chidoriover.dmi'
						src.overlays-='rasenganover.dmi'
						usr.firing=0
						src.Frozen=0
						usr.Frozen=0
						src.Chidorion=0
						usr.Rasenganon=0
						src.firing=0
						src.RasenganD=0
						usr.ChidoriD=0
						src.Death(usr)
						return
				else
					view()<<output("[src] hit [usr] with their Rasengan for [src.RasenganD]!","chat")
					usr.health -= src.RasenganD
					src.battlingRC=0
					usr.battlingRC=0
					usr.overlays-='chidoriover.dmi'
					src.overlays-='rasenganover.dmi'
					usr.firing=0
					usr.Frozen=0
					src.Frozen=0
					src.Chidorion=0
					usr.Rasenganon=0
					src.firing=0
					src.RasenganD=0
					usr.ChidoriD=0
					usr.Death(src)
					return
			if(usr.dir==WEST&&src.dir==EAST)
				usr.x-=1
				src.x-=1
				sleep(20)
				usr.x+=1
				src.x+=1
				sleep(20)
				usr.x-=1
				src.x-=1
				sleep(20)
				usr.x+=1
				src.x+=1
				sleep(20)
				if(usr.ChidoriD > src.RasenganD)
					if(usr.tai > src.tai)
						if(usr.nin > src.nin)
							view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD]!","chat")
							src.health -= usr.ChidoriD
							src.battlingRC=0
							usr.battlingRC=0
							usr.overlays-='chidoriover.dmi'
							src.overlays-='rasenganover.dmi'
							usr.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.firing=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
						else
							view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD/1.5]!","chat")
							src.health -= usr.ChidoriD/1.5
							src.battlingRC=0
							usr.battlingRC=0
							usr.overlays-='chidoriover.dmi'
							src.overlays-='rasenganover.dmi'
							usr.firing=0
							src.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
					else
						view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD/2]!","chat")
						src.health -= usr.ChidoriD/2
						src.battlingRC=0
						usr.battlingRC=0
						usr.overlays-='chidoriover.dmi'
						src.overlays-='rasenganover.dmi'
						usr.firing=0
						src.Frozen=0
						usr.Frozen=0
						src.Chidorion=0
						usr.Rasenganon=0
						src.firing=0
						src.RasenganD=0
						usr.ChidoriD=0
						src.Death(usr)
						return
				else
					view()<<output("[src] hit [usr] with their Rasengan for [src.RasenganD]!","chat")
					usr.health -= src.RasenganD
					src.battlingRC=0
					usr.battlingRC=0
					usr.overlays-='chidoriover.dmi'
					src.overlays-='rasenganover.dmi'
					usr.firing=0
					usr.Frozen=0
					src.Frozen=0
					src.Chidorion=0
					usr.Rasenganon=0
					src.firing=0
					src.RasenganD=0
					usr.ChidoriD=0
					usr.Death(src)
					return
			if(usr.dir==EAST&&src.dir==WEST)
				usr.x-=1
				src.x-=1
				sleep(20)
				usr.x+=1
				src.x+=1
				sleep(20)
				usr.x-=1
				src.x-=1
				sleep(20)
				usr.x+=1
				src.x+=1
				sleep(20)
				if(usr.ChidoriD > src.RasenganD)
					if(usr.tai > src.tai)
						if(usr.nin > src.nin)
							view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD]!","chat")
							src.health -= usr.ChidoriD
							src.battlingRC=0
							usr.battlingRC=0
							usr.overlays-='chidoriover.dmi'
							src.overlays-='rasenganover.dmi'
							usr.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.firing=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
						else
							view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD/1.5]!","chat")
							src.health -= usr.ChidoriD/1.5
							src.battlingRC=0
							usr.battlingRC=0
							usr.overlays-='chidoriover.dmi'
							src.overlays-='rasenganover.dmi'
							usr.firing=0
							src.firing=0
							src.Frozen=0
							usr.Frozen=0
							src.Chidorion=0
							usr.Rasenganon=0
							src.RasenganD=0
							usr.ChidoriD=0
							src.Death(usr)
							return
					else
						view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD/2]!","chat")
						src.health -= usr.ChidoriD/2
						src.battlingRC=0
						usr.battlingRC=0
						usr.overlays-='chidoriover.dmi'
						src.overlays-='rasenganover.dmi'
						usr.firing=0
						src.Frozen=0
						usr.Frozen=0
						src.Chidorion=0
						usr.Rasenganon=0
						src.firing=0
						src.RasenganD=0
						usr.ChidoriD=0
						src.Death(usr)
						return
				else
					view()<<output("[src] hit [usr] with their Rasengan for [src.RasenganD]!","chat")
					usr.health -= src.RasenganD
					src.battlingRC=0
					usr.battlingRC=0
					usr.overlays-='chidoriover.dmi'
					src.overlays-='rasenganover.dmi'
					usr.firing=0
					usr.Frozen=0
					src.Frozen=0
					src.Chidorion=0
					usr.Rasenganon=0
					src.firing=0
					src.RasenganD=0
					usr.ChidoriD=0
					usr.Death(src)
					return
			else
				usr<<output("It cancels out!","chat")
				src<<output("They cancel out!","chat")
				return
		else
			if(!src.Rasenganon&&!src.Chidorion)
				view()<<output("[usr] hit [src] with their Chidori for [usr.ChidoriD]!","chat")
				src.health -= usr.ChidoriD
				usr.battlingRC=0
				src.battlingRC=0
				usr.firing=0
				usr.ChidoriD = 0
				usr.Chidorion = 0
				src.Death(usr)
				return
 if(istype(src,/turf))//if it's turf...
  return//return...
 if(istype(src,/obj))//if it's obj...
  return//return..
 else if(usr.ingat)//GATSUUGA
  if(src.isdog)
   return
  if(src==usr.owner)
   return
  if(src.immortal)
   return
  if(src.Parmor)
   src.armorhitrate += 1
   return
  if(src.Sarmor)
   src.armorhitrate += 1
   return
  var/Damage = round(usr.tai*1.2)//define var damage(you can make it better)
  if(Damage <= 0)//if damage = 0
   Damage = 1//damage = 1
   src.health -= Damage//lose hp..
   view()<<output("[usr] hit [src] with their Tsuuga for [Damage]!","chat")//say it to those who are near you...
   src.Death(usr)//Call death proc
   usr.loc = locate(src.x,src.y,src.z)
  else
   if(src==usr.owner)
    return
   src.health -= Damage//lose hp...
   view()<<output("[usr] hit [src] with their Tsuuga for [Damage]!","chat")//say it to those who are near you...
   usr.loc = locate(src.x,src.y,src.z)
   src.Death(usr)
 else if(usr.intank == 1)//MEAT TANK
  var/Damage = round(usr.tai*1.7)//define var damage(you can make it better)
  if(Damage <= 0)//if damage = 0
   Damage = 1//damage = 1
   src.health -= Damage//lose hp..
   view()<<output("[usr] hit [src] with their Nikudan Sensha for [Damage]!","chat")//say it to those who are near you...
   src.Death(usr)//Call death proc
   usr.loc = locate(src.x,src.y,src.z)
  else//else..
   src.health -= Damage//lose hp...
   view()<<output("[usr] hit [src] with their Nikudan Sensha for [Damage]!","chat")//say it to those who are near you...
   usr.loc = locate(src.x,src.y,src.z)
   src.Death(usr)
 else if(usr.ingar)//GAROUGA
  var/Damage = round(usr.tai*2.2)//define var damage(you can make it better)
  if(Damage <= 0)//if damage = 0
   Damage = 1//damage = 1
   src.health -= Damage//lose hp..
   view()<<output("[usr] hit [src] with their garouga for [Damage]!","chat")//say it to those who are near you...
   src.Death(usr)//Call death proc
   usr.loc = locate(src.x,src.y,src.z)
  else//else..
   src.health -= Damage//lose hp...
   view()<<output("[usr] hit [src] with their garouga for [Damage]!","chat")//say it to those who are near you...
   usr.loc = locate(src.x,src.y,src.z)
   src.Death(usr)
 else if(usr.inspike == 1)//SPIKES MEAT TANK
  var/Damage = round(usr.tai*2.5)//define var damage(you can make it better)
  if(Damage <= 0)//if damage = 0
   Damage = 1//damage = 1
   src.health -= Damage//lose hp..
   view()<<output("[usr] hit [src] with their Nikudan Hari Sensha for [Damage]!","chat")//say it to those who are near you...
   src.Death(usr)//Call death proc
   usr.loc = locate(src.x,src.y,src.z)
  else//else..
   src.health -= Damage//lose hp...
   view()<<output("[usr] hit [src] with their Nikudan Hari Sensha for [Damage]!","chat")//say it to those who are near you...
   usr.loc = locate(src.x,src.y,src.z)
   src.Death(usr)
 else if(usr.inpaper == 1)// PAPER SCATTER FULL
  var/Damage = pick(281654,124634,242645)*2//define var damage(you can make it better)
  if(Damage <= 0)//if damage = 0
   Damage = 1//damage = 1
   src.health -= Damage//lose hp..
   view()<<"Paper hits [src] for [Damage]!"//say it to those who are near you...
   src.Death(usr)//Call death proc
   usr.loc = locate(src.x,src.y,src.z)
  else//else..
   src.health -= Damage//lose hp...
   view()<<"Paper hits [src] for [Damage]!"//say it to those who are near you...
   usr.loc = locate(src.x,src.y,src.z)
   src.Death(usr)
mob/Inuzuka
	verb
		JuujinBunshin() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Juujin Bunshin No Jutsu"
			usr.Handseals()
			if(usr.firing) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(JuU >= 11)
					for(var/mob/pet/M in oview(6))
						if(M.owner == usr)
							usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
							usr.move = 0 // Disables the mob's movement
							usr.chakra -= 15
							usr.Jujin=1
							usr.hasinuzukajuujinbunshinnojutsu += 1
							usr.JuU += 1
							sleep(3)
							usr.move = 1
							usr.Chakragain()
							usr.firing = 0
							M.icon = usr.icon
							flick("smoke2",M)
							M.overlays += usr.overlays
							view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f4a460>J</FONT><FONT COLOR=#ee9a5c>u</FONT><FONT COLOR=#e68f57>u</FONT><FONT COLOR=#df8352>j</FONT><FONT COLOR=#d8784d>i</FONT><FONT COLOR=#d16d48>n</FONT><FONT COLOR=#c96243> </FONT><FONT COLOR=#c2573e>B</FONT><FONT COLOR=#bb4c39>u</FONT><FONT COLOR=#b44034>n</FONT><FONT COLOR=#ac352f>s</FONT><FONT COLOR=#a52a2a>h</FONT><FONT COLOR=#a62a2a>i</FONT><FONT COLOR=#a72a2a>n</FONT><FONT COLOR=#a92929> </FONT><FONT COLOR=#aa2828>N</FONT><FONT COLOR=#ab2727>o</FONT><FONT COLOR=#ac2727> </FONT><FONT COLOR=#ad2626>J</FONT><FONT COLOR=#ae2525>u</FONT><FONT COLOR=#b02424>t</FONT><FONT COLOR=#b12424>s</FONT><FONT COLOR=#b22323>u</FONT><FONT COLOR=#b22222>!</FONT>","chat")
							sleep(600)
							M.overlays =null
							M.icon = 'dog.dmi'
							usr.Jujin = 0
							if(usr.Mnin <= usr.cap)
								usr.random = rand(1,6)
								if(random == 5||random==1)
									usr.ninexp += rand(1,10)
									usr.ninup()
									usr.Skills()
									var/ccrandom=rand(1,15)
									if(ccrandom==4||ccrandom==10)
										var/ccgain=rand(1,3)
										if(usr.ChakraC>=100)
											usr.ChakraC=100
											return
										else
											usr.ChakraC+=ccgain
											usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
								else
									return
							else
								usr.random = rand(1,20)
								if(random == 5||random==1)
									usr.ninexp += rand(1,10)
									usr.ninup()
									usr.Skills()
									var/ccrandom=rand(1,15)
									if(ccrandom==4||ccrandom==10)
										var/ccgain=rand(1,3)
										if(usr.ChakraC>=100)
											usr.ChakraC=100
											return
										else
											usr.ChakraC+=ccgain
											usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
								else
									return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						for(var/mob/pet/M in oview(6))
							if(M.owner == usr)
								usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
								usr.move = 0 // Disables the mob's movement
								usr.chakra -= 15
								Jujin=1
								usr.hasinuzukajuujinbunshinnojutsu += 1
								JuU += 1
								usr.Chakragain()
								sleep(3)
								usr.move = 1
								usr.firing = 0
								M.icon = usr.icon
								flick("smoke2",M)
								M.overlays += usr.overlays
								view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f4a460>J</FONT><FONT COLOR=#ee9a5c>u</FONT><FONT COLOR=#e68f57>u</FONT><FONT COLOR=#df8352>j</FONT><FONT COLOR=#d8784d>i</FONT><FONT COLOR=#d16d48>n</FONT><FONT COLOR=#c96243> </FONT><FONT COLOR=#c2573e>B</FONT><FONT COLOR=#bb4c39>u</FONT><FONT COLOR=#b44034>n</FONT><FONT COLOR=#ac352f>s</FONT><FONT COLOR=#a52a2a>h</FONT><FONT COLOR=#a62a2a>i</FONT><FONT COLOR=#a72a2a>n</FONT><FONT COLOR=#a92929> </FONT><FONT COLOR=#aa2828>N</FONT><FONT COLOR=#ab2727>o</FONT><FONT COLOR=#ac2727> </FONT><FONT COLOR=#ad2626>J</FONT><FONT COLOR=#ae2525>u</FONT><FONT COLOR=#b02424>t</FONT><FONT COLOR=#b12424>s</FONT><FONT COLOR=#b22323>u</FONT><FONT COLOR=#b22222>!</FONT>","chat")
								sleep(600)
								M.overlays -= usr.overlays
								M.icon = 'dog.dmi'
								Jujin = 0
								if(usr.Mnin <= usr.cap)
									usr.random = rand(1,6)
									if(random == 5||random==1)
										usr.ninexp += rand(1,10)
										usr.ninup()
										usr.Skills()
										var/ccrandom=rand(1,15)
										if(ccrandom==4||ccrandom==10)
											var/ccgain=rand(1,3)
											if(usr.ChakraC>=100)
												usr.ChakraC=100
												return
											else
												usr.ChakraC+=ccgain
												usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
									else
										return
								else
									usr.random = rand(1,20)
									if(random == 5||random==1)
										usr.ninexp += rand(1,10)
										usr.ninup()
										usr.Skills()
										var/ccrandom=rand(1,15)
										if(ccrandom==4||ccrandom==10)
											var/ccgain=rand(1,3)
											if(usr.ChakraC>=100)
												usr.ChakraC=100
												return
											else
												usr.ChakraC+=ccgain
												usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
									else
										return

mob/Inuzuka
	verb
		Soutourou() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Soutourou"
			usr.Handseals()
			if(usr.Jujin == 0||usr.Henge||usr.firing||usr.Kaiten == 1||usr.inso==1) // If the mob's firing var is one...

				return
			if(usr.canS==1)
				usr<<output("You have used soutourou to recently...","chat")
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)
				return
			else // If the firing var isn't 1...
				if(soU >= 150)
					for(var/mob/pet/M in oview(6))
						if(M.immortal)
							return
						if(M.owner == usr)
							if(usr.Jujin == 1)
								var/list/O = usr.overlays.Copy()
								usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
								usr.move = 0 // Disables the mob's movement
								usr.chakra -= 55
								inso=1
								soU += 1
								usr.hasinuzukasoutourou += 1
								sleep(3)
								usr.move = 1
								usr.firing = 0
								usr.Chakragain()
								M.loc=locate(0,0,0)
								usr.overlays = usr.overlays.Remove(usr.overlays)
								usr.bigicon(list(usr.icon,'souta2.dmi'))
								usr.icon = null
								usr.tai = usr.tai*2.2
								usr.Savedspeed = usr.Move_Delay
								usr.Move_Delay = usr.Speed2
								sleep(300)
								usr<<output("<font color = blue>You stop using soutoutou!","chat")
								usr.overlays = O.Copy()
								M.loc = locate(usr.x,usr.y,usr.z)
								usr.icon = usr.Oicon
								usr.tai = usr.Mtai
								M.icon='dog.dmi'
								M.Jujin=0
								usr.inso = 0
								sleep(100)
								usr.canS = 0
								if(usr.Mnin <= usr.cap)
									usr.random = rand(1,6)
									if(random == 5||random==1)
										usr.ninexp += rand(1,10)
										usr.ninup()
										usr.Skills()
										var/ccrandom=rand(1,15)
										if(ccrandom==4||ccrandom==10)
											var/ccgain=rand(1,3)
											if(usr.ChakraC>=100)
												usr.ChakraC=100
												return
											else
												usr.ChakraC+=ccgain
												usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
									else
										return
								else
									usr.random = rand(1,20)
									if(random == 5||random==1)
										usr.ninexp += rand(1,10)
										usr.ninup()
										usr.Skills()
										var/ccrandom=rand(1,15)
										if(ccrandom==4||ccrandom==10)
											var/ccgain=rand(1,3)
											if(usr.ChakraC>=100)
												usr.ChakraC=100
												return
											else
												usr.ChakraC+=ccgain
												usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
									else
										return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						for(var/mob/pet/M in oview(6))
							if(M.owner == usr)
								if(usr.Jujin == 1)
									var/list/O = usr.overlays.Copy()
									usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
									usr.move = 0 // Disables the mob's movement
									usr.chakra -= 55
									inso=1
									soU += 1
									usr.hasinuzukasoutourou += 1
									sleep(3)
									usr.move = 1
									usr.firing = 0
									usr.Chakragain()
									M.loc=locate(0,0,0)
									usr.overlays = usr.overlays.Remove(usr.overlays)
									usr.bigicon(list(usr.icon,'souta2.dmi'))
									usr.icon = null
									usr.tai = usr.tai*2.2
									usr.Savedspeed = usr.Move_Delay
									usr.Move_Delay = usr.Speed2
									sleep(300)
									usr<<output("<font color = blue>You stop using soutoutou!","chat")
									usr.overlays = O.Copy()
									M.loc = locate(usr.x,usr.y,usr.z)
									usr.icon = usr.Oicon
									usr.tai = usr.Mtai
									M.icon='dog.dmi'
									M.Jujin=0
									usr.inso = 0
									sleep(100)
									usr.canS = 0
									if(usr.Mnin <= usr.cap)
										usr.random = rand(1,6)
										if(random == 5||random==1)
											usr.ninexp += rand(1,10)
											usr.ninup()
											usr.Skills()
											var/ccrandom=rand(1,15)
											if(ccrandom==4||ccrandom==10)
												var/ccgain=rand(1,3)
												if(usr.ChakraC>=100)
													usr.ChakraC=100
													return
												else
													usr.ChakraC+=ccgain
													usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
										else
											return
									else
										usr.random = rand(1,20)
										if(random == 5||random==1)
											usr.ninexp += rand(1,10)
											usr.ninup()
											usr.Skills()
											var/ccrandom=rand(1,15)
											if(ccrandom==4||ccrandom==10)
												var/ccgain=rand(1,3)
												if(usr.ChakraC>=100)
													usr.ChakraC=100
													return
												else
													usr.ChakraC+=ccgain
													usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
										else
											return
obj
	GoukakyuuHead
		icon='goukakyuuthing.dmi'
		icon_state="head"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Goukakyuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
/*			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)*/

	GoukakyuuTail
		icon='goukakyuuthing.dmi'
		icon_state="tail"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Goukakyuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
/*			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)*/
	middleleft
		icon='goukakyuuthing.dmi'
		icon_state="8"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Goukakyuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
/*			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)*/
	middleright
		icon='goukakyuuthing.dmi'
		icon_state="7"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Goukakyuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
/*			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)*/
	topmiddle
		icon='goukakyuuthing.dmi'
		icon_state="1"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Goukakyuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
/*			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)*/
	bottommiddle
		icon='goukakyuuthing.dmi'
		icon_state="9"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Goukakyuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
/*			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)*/
	middle
		icon='goukakyuuthing.dmi'
		icon_state="6"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Goukakyuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
/*			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)*/

	topleft
		icon='goukakyuuthing.dmi'
		icon_state="2"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Goukakyuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
/*			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)*/
	topright
		icon='goukakyuuthing.dmi'
		icon_state="3"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Goukakyuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
/*			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)*/
	bottomleft
		icon='goukakyuuthing.dmi'
		icon_state="4"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Goukakyuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
/*			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)*/
	bottomright
		icon='goukakyuuthing.dmi'
		icon_state="5"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Goukakyuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
/*			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)*/

mob/marionet
	verb
		TiteresHumanosTransformacion()
			set category = "Marionet"
			set name = "Titeres Humanos Transformacion"
			set desc = "Human Puppet Transformation"

			if(usr.chakra <= 500000)
				usr<<"You dont have enough chakra!"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			else
				view()<<"<font color=silver><b><font face=verdana>[usr]: Titeres Humanos Transformacion(But it comes at a costly price)!!"
				usr.Mchakra = 1000
				usr.hasTiteresHumanosTransformacion += 1
				usr.maxhealth = 1000
				usr.HumanPuppet = 1
				usr.PuppetMaster = 0
				usr.Clan = "Human Puppet"
				usr.icon='human puppet base.dmi'
				usr.Oicon='human puppet base.dmi'
				usr.verbs -= new /mob/marionet/verb/TiteresHumanosTransformacion()

mob/marionet
	verb
		PuppetForm1()
			set category = "Marionet"
			set name = "Form 1"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.puppetform1)
				view()<<"<font color = red>[usr]: Puppet Form 1!"
				usr.overlays += 'puppet form 1.dmi'
				usr.puppetform1 = 1
				usr.haspuppetform1 += 1
				usr.inspecialstate = 1
				usr.nin = usr.nin*2
				usr.tai = usr.tai*2
				usr.gen = usr.gen*2
				usr.verbs += new /mob/marionet/verb/PuppetFormsRevert()
				usr.verbs += new /mob/marionet/verb/PuppetForm2()
			else if(usr.puppetform1)
				usr<<"Your already in this form."

mob/marionet
	verb
		PuppetForm2()
			set category = "Marionet"
			set name = "Form 2"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.puppetform2)
				view()<<"<font color = red>[usr]: Puppet Form 2!"
				usr.overlays += 'puppet form 2.dmi'
				usr.puppetform2 = 1
				usr.haspuppetform2 += 1
				usr.inspecialstate = 1
				usr.nin = usr.nin*2
				usr.tai = usr.tai*2
				usr.gen = usr.gen*2
			else if(usr.puppetform2)
				usr<<"Your already in this form."

mob/marionet
	verb
		PuppetFormsRevert()
			set category = "Marionet"
			set name = "Form Revert"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.puppetform1)
				usr.overlays -= 'puppet form 1.dmi'
				usr.overlays -= 'puppet form 2.dmi'
				usr.puppetform1 =0
				usr.puppetform2 =0
				usr.haspuppetformrevert += 1
				usr.inspecialstate = 0
				usr.nin = usr.Mnin
				usr.tai = usr.Mtai
				usr.gen = usr.Mgen
				usr.verbs -= new /mob/marionet/verb/PuppetFormsRevert()
				usr.verbs -= new /mob/marionet/verb/PuppetForm2()
				usr<<"You revert from your puppet forms."

obj
	marionet
		AkaHigiHyakkinoSoen //being worked on dont use
			verb/AkaHigiHyakkinoSoen()
				set name = "Aka Higi: Hyakki no Soen"
				set desc = "Red Secret Technique: Performance of a Hundred Puppets"
				set category = "Marionet"
				usr.Handseals()
				if(usr.firing)
					return
				if(usr.caught)
					usr<<"Your captured"
					return
				if(usr.chakra <= 8000000)
					usr << "Not enough chakra(8000000)!"
					return
				if(usr.inso)
					return
				if(usr.froze)
					usr<<"Your frozen"
					return
				if(usr.Frozen)
					usr<<"Your frozen"
					return
				if(usr.captured)
					usr<<"Your captured"
					return
				if(usr.resting)
					usr<<"Not while resting"
					return
				if(usr.meditating)
					usr<<"Not while meditating"
					return
				if(usr.Kaiten||usr.counter)
					return
				if(usr.gate1)
					return
				if(usr.gate2)
					return
				if(usr.gate3)
					return
				if(usr.gate4)
					return
				if(usr.gate5)
					return
				if(usr.gate6)
					return
				if(usr.gate7)
					return
				if(usr.gate8)
					return
				if(!usr.handseals)
					return
				else
					if(usr.AkaHigi >= 10)
						usr.firing = 1
						usr.KillBunshin()
						usr.hasAkaHigiHyakkinoSoen += 1
						view() << "<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Aka Higi: Hyakki no Soen (Red Secret Technique: Performance of a Hundred Puppets)!!!!</FONT>"
						usr<<"WARNING READ: This jutsu takes about two or three minutes to work i'm tring to make it faster ok but don't worry you're not bugged but when this jutsu works hehe just wait and see *gulp*!!!"
						var/mob/npcs/Bunshin/A = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/B = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/C = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/D = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/E = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/ET = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/EU = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/EA = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/F = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/G = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/H = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/I = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/J = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/K = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/L = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/M = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/N = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/O = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/YF = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/YG = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/YH = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/YI = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/YJ = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/YK = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/YL = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/YM = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/YN = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/YO = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/P = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/Q = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/R = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/S = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/T = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/U = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AA = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AB = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AC = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AD = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AE = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AF = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AG = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AH = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AI = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AJ = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AK = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AL = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AM = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AN = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AO = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AP = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AQ = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AR = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AS = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AT = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/AU = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BA = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BB = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BC = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BD = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BE = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BET = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BEU = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BEA = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BF = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BG = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BH = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BI = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BJ = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BK = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BL = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BM = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BN = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BO = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BP = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BQ = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BR = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BS = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BT = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BU = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAA = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAB = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAC = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAD = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAE = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAF = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAG = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAH = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAI = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAJ = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAK = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAL = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAM = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAN = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAO = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAP = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAQ = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAR = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAS = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAT = new /mob/npcs/KBunshin
						var/mob/npcs/Bunshin/BAU = new /mob/npcs/KBunshin
						usr.AkaHigi += 100
						usr.Chakragain()
						usr.inspecialstate = 1
						if(A)
							A.name = "Puppet"
							A.original = usr
							A.icon = 'Aka Higi Puppet1.dmi'
							A.loc = locate(usr.x-1, usr.y, usr.z)
							flick("smoke2",A)
							A.max_exp = 2
							A.exp = 2
							A.tai = usr.tai/2
							A.health = 1

						if(B)
							B.name = "Puppet"
							B.original = usr
							B.icon = 'Aka Higi Puppet2.dmi'
							B.loc = locate(usr.x-2, usr.y, usr.z)
							flick("smoke2",B)
							B.max_exp = 2
							B.exp = 2
							B.tai = usr.tai/2
							B.health = 1

						if(C)
							C.name = "Puppet"
							C.original = usr
							C.icon = 'Aka Higi Puppet3.dmi'
							C.loc = locate(usr.x+1, usr.y, usr.z)
							flick("smoke2",C)
							C.max_exp = 2
							C.exp = 2
							C.tai = usr.tai/2
							C.health = 1

						if(D)
							D.name = "Puppet"
							D.original = usr
							D.icon = 'Aka Higi Puppet4.dmi'
							D.loc = locate(usr.x+2, usr.y, usr.z)
							flick("smoke2",D)
							D.max_exp = 2
							D.exp = 2
							D.tai = usr.tai/2
							D.health = 1

						if(E)
							E.name = "Puppet"
							E.original = usr
							E.icon = 'Aka Higi Puppet5.dmi'
							E.loc = locate(usr.x+3, usr.y, usr.z)
							flick("smoke2",E)
							E.max_exp = 2
							E.exp = 2
							E.tai = usr.tai/2
							E.health = 1

						if(F)
							F.name = "Puppet"
							F.original = usr
							F.icon = 'Aka Higi Puppet6.dmi'
							F.loc = locate(usr.x-3, usr.y, usr.z)
							flick("smoke2",F)
							F.max_exp = 2
							F.exp = 2
							F.tai = usr.tai/2
							F.health = 1

						if(G)
							G.name = "Puppet"
							G.original = usr
							G.icon = 'Aka Higi Puppet1.dmi'
							G.loc = locate(usr.x+4, usr.y, usr.z)
							flick("smoke2",G)
							G.max_exp = 2
							G.exp = 2
							G.tai = usr.tai/2
							G.health = 1

						if(H)
							H.name = "Puppet"
							H.original = usr
							H.icon = 'Aka Higi Puppet2.dmi'
							H.loc = locate(usr.x-4, usr.y, usr.z)
							flick("smoke2",H)
							H.max_exp = 2
							H.exp = 2
							H.tai = usr.tai/2
							H.health = 1

						if(I)
							I.name = "Puppet"
							I.original = usr
							I.icon = 'Aka Higi Puppet3.dmi'
							I.loc = locate(usr.x+5, usr.y, usr.z)
							flick("smoke2",I)
							I.max_exp = 2
							I.exp = 2
							I.tai = usr.tai/2
							I.health = 1

						if(J)
							J.name = "Puppet"
							J.original = usr
							J.icon = 'Aka Higi Puppet4.dmi'
							J.loc = locate(usr.x-5, usr.y, usr.z)
							flick("smoke2",J)
							J.max_exp = 2
							J.exp = 2
							J.tai = usr.tai/2
							J.health = 1

						if(K)
							K.name = "Puppet"
							K.original = usr
							K.icon = 'Aka Higi Puppet5.dmi'
							K.loc = locate(usr.x+1, usr.y+1, usr.z)
							flick("smoke2",K)
							K.max_exp = 2
							K.exp = 2
							K.tai = usr.tai/2
							K.health = 1

						if(L)
							L.name = "Puppet"
							L.original = usr
							L.icon = 'Aka Higi Puppet6.dmi'
							L.loc = locate(usr.x-1, usr.y+1, usr.z)
							flick("smoke2",L)
							L.max_exp = 2
							L.exp = 2
							L.tai = usr.tai/2
							L.health = 1

						if(M)
							M.name = "Puppet"
							M.original = usr
							M.icon = 'Aka Higi Puppet1.dmi'
							M.loc = locate(usr.x+2, usr.y+1, usr.z)
							flick("smoke2",M)
							M.max_exp = 2
							M.exp = 2
							M.tai = usr.tai/2
							M.health = 1

						if(N)
							N.name = "Puppet"
							N.original = usr
							N.icon = 'Aka Higi Puppet2.dmi'
							N.loc = locate(usr.x-2, usr.y+1, usr.z)
							flick("smoke2",N)
							N.max_exp = 2
							N.exp = 2
							N.tai = usr.tai/2
							N.health = 1

						if(O)
							O.name = "Puppet"
							O.original = usr
							O.icon = 'Aka Higi Puppet3.dmi'
							O.loc = locate(usr.x+3, usr.y+1, usr.z)
							flick("smoke2",O)
							O.max_exp = 2
							O.exp = 2
							O.tai = usr.tai/2
							O.health = 1

						if(P)
							P.name = "Puppet"
							P.original = usr
							P.icon = 'Aka Higi Puppet4.dmi'
							P.loc = locate(usr.x-3, usr.y+1, usr.z)
							flick("smoke2",P)
							P.max_exp = 2
							P.exp = 2
							P.tai = usr.tai/2
							P.health = 1

						if(Q)
							Q.name = "Puppet"
							Q.original = usr
							Q.icon = 'Aka Higi Puppet5.dmi'
							Q.loc = locate(usr.x+4, usr.y+1, usr.z)
							flick("smoke2",Q)
							Q.max_exp = 2
							Q.exp = 2
							Q.tai = usr.tai/2
							Q.health = 1

						if(R)
							R.name = "Puppet"
							R.original = usr
							R.icon = 'Aka Higi Puppet6.dmi'
							R.loc = locate(usr.x-4, usr.y+1, usr.z)
							flick("smoke2",R)
							R.max_exp = 2
							R.exp = 2
							R.tai = usr.tai/2
							R.health = 1

						if(S)
							S.name = "Puppet"
							S.original = usr
							S.icon = 'Aka Higi Puppet1.dmi'
							S.loc = locate(usr.x+5, usr.y+1, usr.z)
							flick("smoke2",S)
							S.max_exp = 2
							S.exp = 2
							S.tai = usr.tai/2
							S.health = 1

						if(T)
							T.name = "Puppet"
							T.original = usr
							T.icon = 'Aka Higi Puppet2.dmi'
							T.loc = locate(usr.x-5, usr.y+1, usr.z)
							flick("smoke2",T)
							T.max_exp = 2
							T.exp = 2
							T.tai = usr.tai/2
							T.health = 1

						if(U)
							U.name = "Puppet"
							U.original = usr
							U.icon = 'Aka Higi Puppet3.dmi'
							U.loc = locate(usr.x, usr.y+1, usr.z)
							flick("smoke2",U)
							U.max_exp = 2
							U.exp = 2
							U.tai = usr.tai/2
							U.health = 1

						if(ET)
							ET.name = "Puppet"
							ET.original = usr
							ET.icon = 'Aka Higi Puppet4.dmi'
							ET.loc = locate(usr.x-5, usr.y+1, usr.z)
							flick("smoke2",ET)
							ET.max_exp = 2
							ET.exp = 2
							ET.tai = usr.tai/2
							ET.health = 1

						if(EU)
							EU.name = "Puppet"
							EU.original = usr
							EU.icon = 'Aka Higi Puppet5.dmi'
							EU.loc = locate(usr.x, usr.y+1, usr.z)
							flick("smoke2",EU)
							EU.max_exp = 2
							EU.exp = 2
							EU.tai = usr.tai/2
							EU.health = 1

						if(EA)
							EA.name = "Puppet"
							EA.original = usr
							EA.icon = 'Aka Higi Puppet6.dmi'
							EA.loc = locate(usr.x, usr.y+1, usr.z)
							flick("smoke2",EA)
							EA.max_exp = 2
							EA.exp = 2
							EA.tai = usr.tai/2
							EA.health = 1

						if(AA)
							AA.name = "Puppet"
							AA.original = usr
							AA.icon = 'Aka Higi Puppet1.dmi'
							AA.loc = locate(usr.x-1, usr.y, usr.z)
							flick("smoke2",AA)
							AA.max_exp = 2
							AA.exp = 2
							AA.tai = usr.tai/2
							AA.health = 1

						if(AB)
							AB.name = "Puppet"
							AB.original = usr
							AB.icon = 'Aka Higi Puppet2.dmi'
							AB.loc = locate(usr.x-2, usr.y, usr.z)
							flick("smoke2",AB)
							AB.max_exp = 2
							AB.exp = 2
							AB.tai = usr.tai/2
							AB.health = 1

						if(AC)
							AC.name = "Puppet"
							AC.original = usr
							AC.icon = 'Aka Higi Puppet3.dmi'
							AC.loc = locate(usr.x+1, usr.y, usr.z)
							flick("smoke2",AC)
							AC.max_exp = 2
							AC.exp = 2
							AC.tai = usr.tai/2
							AC.health = 1

						if(AD)
							AD.name = "Puppet"
							AD.original = usr
							AD.icon = 'Aka Higi Puppet4.dmi'
							AD.loc = locate(usr.x+2, usr.y, usr.z)
							flick("smoke2",AD)
							AD.max_exp = 2
							AD.exp = 2
							AD.tai = usr.tai/2
							AD.health = 1

						if(AE)
							AE.name = "Puppet"
							AE.original = usr
							AE.icon = 'Aka Higi Puppet5.dmi'
							AE.loc = locate(usr.x+3, usr.y, usr.z)
							flick("smoke2",AE)
							AE.max_exp = 2
							AE.exp = 2
							AE.tai = usr.tai/2
							AE.health = 1

						if(AF)
							AF.name = "Puppet"
							AF.original = usr
							AF.icon = 'Aka Higi Puppet6.dmi'
							AF.loc = locate(usr.x-3, usr.y, usr.z)
							flick("smoke2",AF)
							AF.max_exp = 2
							AF.exp = 2
							AF.tai = usr.tai/2
							AF.health = 1

						if(AG)
							AG.name = "Puppet"
							AG.original = usr
							AG.icon = 'Aka Higi Puppet1.dmi'
							AG.loc = locate(usr.x+4, usr.y, usr.z)
							flick("smoke2",AG)
							AG.max_exp = 2
							AG.exp = 2
							AG.tai = usr.tai/2
							AG.health = 1

						if(AH)
							AH.name = "Puppet"
							AH.original = usr
							AH.icon = 'Aka Higi Puppet2.dmi'
							AH.loc = locate(usr.x-4, usr.y, usr.z)
							flick("smoke2",AH)
							AH.max_exp = 2
							AH.exp = 2
							AH.tai = usr.tai/2
							AH.health = 1

						if(AI)
							AI.name = "Puppet"
							AI.original = usr
							AI.icon = 'Aka Higi Puppet3.dmi'
							AI.loc = locate(usr.x+5, usr.y, usr.z)
							flick("smoke2",AI)
							AI.max_exp = 2
							AI.exp = 2
							AI.tai = usr.tai/2
							AI.health = 1

						if(AJ)
							AJ.name = "Puppet"
							AJ.original = usr
							AJ.icon = 'Aka Higi Puppet4.dmi'
							AJ.loc = locate(usr.x-5, usr.y, usr.z)
							flick("smoke2",AJ)
							AJ.max_exp = 2
							AJ.exp = 2
							AJ.tai = usr.tai/2
							AJ.health = 1

						if(AK)
							AK.name = "Puppet"
							AK.original = usr
							AK.icon = 'Aka Higi Puppet5.dmi'
							AK.loc = locate(usr.x+1, usr.y+1, usr.z)
							flick("smoke2",AK)
							AK.max_exp = 2
							AK.exp = 2
							AK.tai = usr.tai/2
							AK.health = 1

						if(AL)
							AL.name = "Puppet"
							AL.original = usr
							AL.icon = 'Aka Higi Puppet6.dmi'
							AL.loc = locate(usr.x-1, usr.y+1, usr.z)
							flick("smoke2",AL)
							AL.max_exp = 2
							AL.exp = 2
							AL.tai = usr.tai/2
							AL.health = 1

						if(AM)
							AM.name = "Puppet"
							AM.original = usr
							AM.icon = 'Aka Higi Puppet1.dmi'
							AM.loc = locate(usr.x+2, usr.y+1, usr.z)
							flick("smoke2",AM)
							AM.max_exp = 2
							AM.exp = 2
							AM.tai = usr.tai/2
							AM.health = 1

						if(AN)
							AN.name = "Puppet"
							AN.original = usr
							AN.icon = 'Aka Higi Puppet2.dmi'
							AN.loc = locate(usr.x-2, usr.y+1, usr.z)
							flick("smoke2",AN)
							AN.max_exp = 2
							AN.exp = 2
							AN.tai = usr.tai/2
							AN.health = 1

						if(AO)
							AO.name = "Puppet"
							AO.original = usr
							AO.icon = 'Aka Higi Puppet3.dmi'
							AO.loc = locate(usr.x+3, usr.y+1, usr.z)
							flick("smoke2",AO)
							AO.max_exp = 2
							AO.exp = 2
							AO.tai = usr.tai/2
							AO.health = 1

						if(AP)
							AP.name = "Puppet"
							AP.original = usr
							AP.icon = 'Aka Higi Puppet4.dmi'
							AP.loc = locate(usr.x-3, usr.y+1, usr.z)
							flick("smoke2",AP)
							AP.max_exp = 2
							AP.exp = 2
							AP.tai = usr.tai/2
							AP.health = 1

						if(AQ)
							AQ.name = "Puppet"
							AQ.original = usr
							AQ.icon = 'Aka Higi Puppet5.dmi'
							AQ.loc = locate(usr.x+4, usr.y+1, usr.z)
							flick("smoke2",AQ)
							AQ.max_exp = 2
							AQ.exp = 2
							AQ.tai = usr.tai/2
							AQ.health = 1

						if(AR)
							AR.name = "Puppet"
							AR.original = usr
							AR.icon = 'Aka Higi Puppet6.dmi'
							AR.loc = locate(usr.x-4, usr.y+1, usr.z)
							flick("smoke2",AR)
							AR.max_exp = 2
							AR.exp = 2
							AR.tai = usr.tai/2
							AR.health = 1

						if(AS)
							AS.name = "Puppet"
							AS.original = usr
							AS.icon = 'Aka Higi Puppet1.dmi'
							AS.loc = locate(usr.x+5, usr.y+1, usr.z)
							flick("smoke2",AS)
							AS.max_exp = 2
							AS.exp = 2
							AS.tai = usr.tai/2
							AS.health = 1

						if(AT)
							AT.name = "Puppet"
							AT.original = usr
							AT.icon = 'Aka Higi Puppet2.dmi'
							AT.loc = locate(usr.x-5, usr.y+1, usr.z)
							flick("smoke2",AT)
							AT.max_exp = 2
							AT.exp = 2
							AT.tai = usr.tai/2
							AT.health = 1

						if(AU)
							AU.name = "Puppet"
							AU.original = usr
							AU.icon = 'Aka Higi Puppet3.dmi'
							AU.loc = locate(usr.x, usr.y+1, usr.z)
							flick("smoke2",AU)
							AU.max_exp = 2
							AU.exp = 2
							AU.tai = usr.tai/2
							AU.health = 1

						if(BA)
							BA.name = "Puppet"
							BA.original = usr
							BA.icon = 'Aka Higi Puppet1.dmi'
							BA.loc = locate(usr.x-1, usr.y, usr.z)
							flick("smoke2",BA)
							BA.max_exp = 2
							BA.exp = 2
							BA.tai = usr.tai/2
							BA.health = 1

						if(BB)
							BB.name = "Puppet"
							BB.original = usr
							BB.icon = 'Aka Higi Puppet2.dmi'
							BB.loc = locate(usr.x-2, usr.y, usr.z)
							flick("smoke2",BB)
							BB.max_exp = 2
							BB.exp = 2
							BB.tai = usr.tai/2
							BB.health = 1

						if(BC)
							BC.name = "Puppet"
							BC.original = usr
							BC.icon = 'Aka Higi Puppet3.dmi'
							BC.loc = locate(usr.x+1, usr.y, usr.z)
							flick("smoke2",BC)
							BC.max_exp = 2
							BC.exp = 2
							BC.tai = usr.tai/2
							BC.health = 1

						if(BD)
							BD.name = "Puppet"
							BD.original = usr
							BD.icon = 'Aka Higi Puppet4.dmi'
							BD.loc = locate(usr.x+2, usr.y, usr.z)
							flick("smoke2",BD)
							BD.max_exp = 2
							BD.exp = 2
							BD.tai = usr.tai/2
							BD.health = 1

						if(BE)
							BE.name = "Puppet"
							BE.original = usr
							BE.icon = 'Aka Higi Puppet5.dmi'
							BE.loc = locate(usr.x+3, usr.y, usr.z)
							flick("smoke2",BE)
							BE.max_exp = 2
							BE.exp = 2
							BE.tai = usr.tai/2
							BE.health = 1

						if(BF)
							BF.name = "Puppet"
							BF.original = usr
							BF.icon = 'Aka Higi Puppet6.dmi'
							BF.loc = locate(usr.x-3, usr.y, usr.z)
							flick("smoke2",BF)
							BF.max_exp = 2
							BF.exp = 2
							BF.tai = usr.tai/2
							BF.health = 1

						if(BG)
							BG.name = "Puppet"
							BG.original = usr
							BG.icon = 'Aka Higi Puppet1.dmi'
							BG.loc = locate(usr.x+4, usr.y, usr.z)
							flick("smoke2",BG)
							BG.max_exp = 2
							BG.exp = 2
							BG.tai = usr.tai/2
							BG.health = 1

						if(BH)
							BH.name = "Puppet"
							BH.original = usr
							BH.icon = 'Aka Higi Puppet2.dmi'
							BH.loc = locate(usr.x-4, usr.y, usr.z)
							flick("smoke2",BH)
							BH.max_exp = 2
							BH.exp = 2
							BH.tai = usr.tai/2
							BH.health = 1

						if(BI)
							BI.name = "Puppet"
							BI.original = usr
							BI.icon = 'Aka Higi Puppet3.dmi'
							BI.loc = locate(usr.x+5, usr.y, usr.z)
							flick("smoke2",BI)
							BI.max_exp = 2
							BI.exp = 2
							BI.tai = usr.tai/2
							BI.health = 1

						if(BJ)
							BJ.name = "Puppet"
							BJ.original = usr
							BJ.icon = 'Aka Higi Puppet4.dmi'
							BJ.loc = locate(usr.x-5, usr.y, usr.z)
							flick("smoke2",BJ)
							BJ.max_exp = 2
							BJ.exp = 2
							BJ.tai = usr.tai/2
							BJ.health = 1

						if(BK)
							BK.name = "Puppet"
							BK.original = usr
							BK.icon = 'Aka Higi Puppet5.dmi'
							BK.loc = locate(usr.x+1, usr.y+1, usr.z)
							flick("smoke2",BK)
							BK.max_exp = 2
							BK.exp = 2
							BK.tai = usr.tai/2
							BK.health = 1

						if(BL)
							BL.name = "Puppet"
							BL.original = usr
							BL.icon = 'Aka Higi Puppet6.dmi'
							BL.loc = locate(usr.x-1, usr.y+1, usr.z)
							flick("smoke2",BL)
							BL.max_exp = 2
							BL.exp = 2
							BL.tai = usr.tai/2
							BL.health = 1

						if(BM)
							BM.name = "Puppet"
							BM.original = usr
							BM.icon = 'Aka Higi Puppet1.dmi'
							BM.loc = locate(usr.x+2, usr.y+1, usr.z)
							flick("smoke2",BM)
							BM.max_exp = 2
							BM.exp = 2
							BM.tai = usr.tai/2
							BM.health = 1

						if(BN)
							BN.name = "Puppet"
							BN.original = usr
							BN.icon = 'Aka Higi Puppet2.dmi'
							BN.loc = locate(usr.x-2, usr.y+1, usr.z)
							flick("smoke2",BN)
							BN.max_exp = 2
							BN.exp = 2
							BN.tai = usr.tai/2
							BN.health = 1

						if(BO)
							BO.name = "Puppet"
							BO.original = usr
							BO.icon = 'Aka Higi Puppet3.dmi'
							BO.loc = locate(usr.x+3, usr.y+1, usr.z)
							flick("smoke2",BO)
							BO.max_exp = 2
							BO.exp = 2
							BO.tai = usr.tai/2
							BO.health = 1

						if(BP)
							BP.name = "Puppet"
							BP.original = usr
							BP.icon = 'Aka Higi Puppet4.dmi'
							BP.loc = locate(usr.x-3, usr.y+1, usr.z)
							flick("smoke2",BP)
							BP.max_exp = 2
							BP.exp = 2
							BP.tai = usr.tai/2
							BP.health = 1

						if(BQ)
							BQ.name = "Puppet"
							BQ.original = usr
							BQ.icon = 'Aka Higi Puppet5.dmi'
							BQ.loc = locate(usr.x+4, usr.y+1, usr.z)
							flick("smoke2",BQ)
							BQ.max_exp = 2
							BQ.exp = 2
							BQ.tai = usr.tai/2
							BQ.health = 1

						if(BR)
							BR.name = "Puppet"
							BR.original = usr
							BR.icon = 'Aka Higi Puppet6.dmi'
							BR.loc = locate(usr.x-4, usr.y+1, usr.z)
							flick("smoke2",BR)
							BR.max_exp = 2
							BR.exp = 2
							BR.tai = usr.tai/2
							BR.health = 1

						if(BS)
							BS.name = "Puppet"
							BS.original = usr
							BS.icon = 'Aka Higi Puppet1.dmi'
							BS.loc = locate(usr.x+5, usr.y+1, usr.z)
							flick("smoke2",BS)
							BS.max_exp = 2
							BS.exp = 2
							BS.tai = usr.tai/2
							BS.health = 1

						if(BT)
							BT.name = "Puppet"
							BT.original = usr
							BT.icon = 'Aka Higi Puppet2.dmi'
							BT.loc = locate(usr.x-5, usr.y+1, usr.z)
							flick("smoke2",BT)
							BT.max_exp = 2
							BT.exp = 2
							BT.tai = usr.tai/2
							BT.health = 1

						if(BU)
							BU.name = "Puppet"
							BU.original = usr
							BU.icon = 'Aka Higi Puppet3.dmi'
							BU.loc = locate(usr.x, usr.y+1, usr.z)
							flick("smoke2",BU)
							BU.max_exp = 2
							BU.exp = 2
							BU.tai = usr.tai/2
							BU.health = 1

						if(BET)
							BET.name = "Puppet"
							BET.original = usr
							BET.icon = 'Aka Higi Puppet4.dmi'
							BET.loc = locate(usr.x-5, usr.y+1, usr.z)
							flick("smoke2",BET)
							BET.max_exp = 2
							BET.exp = 2
							BET.tai = usr.tai/2
							BET.health = 1

						if(BEU)
							BEU.name = "Puppet"
							BEU.original = usr
							BEU.icon = 'Aka Higi Puppet5.dmi'
							BEU.loc = locate(usr.x, usr.y+1, usr.z)
							flick("smoke2",BEU)
							BEU.max_exp = 2
							BEU.exp = 2
							BEU.tai = usr.tai/2
							BEU.health = 1

						if(BEA)
							BEA.name = "Puppet"
							BEA.original = usr
							BEA.icon = 'Aka Higi Puppet6.dmi'
							BEA.loc = locate(usr.x, usr.y+1, usr.z)
							flick("smoke2",BEA)
							BEA.max_exp = 2
							BEA.exp = 2
							BEA.tai = usr.tai/2
							BEA.health = 1

						if(BAA)
							BAA.name = "Puppet"
							BAA.original = usr
							BAA.icon = 'Aka Higi Puppet1.dmi'
							BAA.loc = locate(usr.x-1, usr.y, usr.z)
							flick("smoke2",BAA)
							BAA.max_exp = 2
							BAA.exp = 2
							BAA.tai = usr.tai/2
							BAA.health = 1

						if(BAB)
							BAB.name = "Puppet"
							BAB.original = usr
							BAB.icon = 'Aka Higi Puppet2.dmi'
							BAB.loc = locate(usr.x-2, usr.y, usr.z)
							flick("smoke2",BAB)
							BAB.max_exp = 2
							BAB.exp = 2
							BAB.tai = usr.tai/2
							BAB.health = 1

						if(BAC)
							BAC.name = "Puppet"
							BAC.original = usr
							BAC.icon = 'Aka Higi Puppet3.dmi'
							BAC.loc = locate(usr.x+1, usr.y, usr.z)
							flick("smoke2",BAC)
							BAC.max_exp = 2
							BAC.exp = 2
							BAC.tai = usr.tai/2
							BAC.health = 1

						if(BAD)
							BAD.name = "Puppet"
							BAD.original = usr
							BAD.icon = 'Aka Higi Puppet4.dmi'
							BAD.loc = locate(usr.x+2, usr.y, usr.z)
							flick("smoke2",BAD)
							BAD.max_exp = 2
							BAD.exp = 2
							BAD.tai = usr.tai/2
							BAD.health = 1

						if(BAE)
							BAE.name = "Puppet"
							BAE.original = usr
							BAE.icon = 'Aka Higi Puppet5.dmi'
							BAE.loc = locate(usr.x+3, usr.y, usr.z)
							flick("smoke2",BAE)
							BAE.max_exp = 2
							BAE.exp = 2
							BAE.tai = usr.tai/2
							BAE.health = 1

						if(BAF)
							BAF.name = "Puppet"
							BAF.original = usr
							BAF.icon = 'Aka Higi Puppet6.dmi'
							BAF.loc = locate(usr.x-3, usr.y, usr.z)
							flick("smoke2",BAF)
							BAF.max_exp = 2
							BAF.exp = 2
							BAF.tai = usr.tai/2
							BAF.health = 1

						if(BAG)
							BAG.name = "Puppet"
							BAG.original = usr
							BAG.icon = 'Aka Higi Puppet1.dmi'
							BAG.loc = locate(usr.x+4, usr.y, usr.z)
							flick("smoke2",BAG)
							BAG.max_exp = 2
							BAG.exp = 2
							BAG.tai = usr.tai/2
							BAG.health = 1

						if(BAH)
							BAH.name = "Puppet"
							BAH.original = usr
							BAH.icon = 'Aka Higi Puppet2.dmi'
							BAH.loc = locate(usr.x-4, usr.y, usr.z)
							flick("smoke2",BAH)
							BAH.max_exp = 2
							BAH.exp = 2
							BAH.tai = usr.tai/2
							BAH.health = 1

						if(BAI)
							BAI.name = "Puppet"
							BAI.original = usr
							BAI.icon = 'Aka Higi Puppet3.dmi'
							BAI.loc = locate(usr.x+5, usr.y, usr.z)
							flick("smoke2",BAI)
							BAI.max_exp = 2
							BAI.exp = 2
							BAI.tai = usr.tai/2
							BAI.health = 1

						if(BAJ)
							BAJ.name = "Puppet"
							BAJ.original = usr
							BAJ.icon = 'Aka Higi Puppet4.dmi'
							BAJ.loc = locate(usr.x-5, usr.y, usr.z)
							flick("smoke2",BAJ)
							BAJ.max_exp = 2
							BAJ.exp = 2
							BAJ.tai = usr.tai/2
							BAJ.health = 1

						if(BAK)
							BAK.name = "Puppet"
							BAK.original = usr
							BAK.icon = 'Aka Higi Puppet5.dmi'
							BAK.loc = locate(usr.x+1, usr.y+1, usr.z)
							flick("smoke2",BAK)
							BAK.max_exp = 2
							BAK.exp = 2
							BAK.tai = usr.tai/2
							BAK.health = 1

						if(BAL)
							BAL.name = "Puppet"
							BAL.original = usr
							BAL.icon = 'Aka Higi Puppet6.dmi'
							BAL.loc = locate(usr.x-1, usr.y+1, usr.z)
							flick("smoke2",BAL)
							BAL.max_exp = 2
							BAL.exp = 2
							BAL.tai = usr.tai/2
							BAL.health = 1

						if(BAM)
							BAM.name = "Puppet"
							BAM.original = usr
							BAM.icon = 'Aka Higi Puppet1.dmi'
							BAM.loc = locate(usr.x+2, usr.y+1, usr.z)
							flick("smoke2",BAM)
							BAM.max_exp = 2
							BAM.exp = 2
							BAM.tai = usr.tai/2
							BAM.health = 1

						if(BAN)
							BAN.name = "Puppet"
							BAN.original = usr
							BAN.icon = 'Aka Higi Puppet2.dmi'
							BAN.loc = locate(usr.x-2, usr.y+1, usr.z)
							flick("smoke2",BAN)
							BAN.max_exp = 2
							BAN.exp = 2
							BAN.tai = usr.tai/2
							BAN.health = 1

						if(BAO)
							BAO.name = "Puppet"
							BAO.original = usr
							BAO.icon = 'Aka Higi Puppet3.dmi'
							BAO.loc = locate(usr.x+3, usr.y+1, usr.z)
							flick("smoke2",BAO)
							BAO.max_exp = 2
							BAO.exp = 2
							BAO.tai = usr.tai/2
							BAO.health = 1

						if(BAP)
							BAP.name = "Puppet"
							BAP.original = usr
							BAP.icon = 'Aka Higi Puppet4.dmi'
							BAP.loc = locate(usr.x-3, usr.y+1, usr.z)
							flick("smoke2",BAP)
							BAP.max_exp = 2
							BAP.exp = 2
							BAP.tai = usr.tai/2
							BAP.health = 1

						if(BAQ)
							BAQ.name = "Puppet"
							BAQ.original = usr
							BAQ.icon = 'Aka Higi Puppet5.dmi'
							BAQ.loc = locate(usr.x+4, usr.y+1, usr.z)
							flick("smoke2",BAQ)
							BAQ.max_exp = 2
							BAQ.exp = 2
							BAQ.tai = usr.tai/2
							BAQ.health = 1

						if(BAR)
							BAR.name = "Puppet"
							BAR.original = usr
							BAR.icon = 'Aka Higi Puppet6.dmi'
							BAR.loc = locate(usr.x-4, usr.y+1, usr.z)
							flick("smoke2",BAR)
							BAR.max_exp = 2
							BAR.exp = 2
							BAR.tai = usr.tai/2
							BAR.health = 1

						if(BAS)
							BAS.name = "Puppet"
							BAS.original = usr
							BAS.icon = 'Aka Higi Puppet1.dmi'
							BAS.loc = locate(usr.x+5, usr.y+1, usr.z)
							flick("smoke2",BAS)
							BAS.max_exp = 2
							BAS.exp = 2
							BAS.tai = usr.tai/2
							BAS.health = 1

						if(BAT)
							BAT.name = "Puppet"
							BAT.original = usr
							BAT.icon = 'Aka Higi Puppet2.dmi'
							BAT.loc = locate(usr.x-5, usr.y+1, usr.z)
							flick("smoke2",BAT)
							BAT.max_exp = 2
							BAT.exp = 2
							BAT.tai = usr.tai/2
							BAT.health = 1

						if(BAU)
							BAU.name = "Puppet"
							BAU.original = usr
							BAU.icon = 'Aka Higi Puppet3.dmi'
							BAU.loc = locate(usr.x, usr.y+1, usr.z)
							flick("smoke2",BAU)
							BAU.max_exp = 2
							BAU.exp = 2
							BAU.tai = usr.tai/2
							BAU.health = 1

						if(YF)
							YF.name = "Puppet"
							YF.original = usr
							YF.icon = 'Aka Higi Puppet6.dmi'
							YF.loc = locate(usr.x-3, usr.y, usr.z)
							flick("smoke2",YF)
							YF.max_exp = 2
							YF.exp = 2
							YF.tai = usr.tai/2
							YF.health = 1

						if(YG)
							YG.name = "Puppet"
							YG.original = usr
							YG.icon = 'Aka Higi Puppet1.dmi'
							YG.loc = locate(usr.x+4, usr.y, usr.z)
							flick("smoke2",YG)
							YG.max_exp = 2
							YG.exp = 2
							YG.tai = usr.tai/2
							YG.health = 1

						if(YH)
							YH.name = "Puppet"
							YH.original = usr
							YH.icon = 'Aka Higi Puppet2.dmi'
							YH.loc = locate(usr.x-4, usr.y, usr.z)
							flick("smoke2",YH)
							YH.max_exp = 2
							YH.exp = 2
							YH.tai = usr.tai/2
							YH.health = 1

						if(YI)
							YI.name = "Puppet"
							YI.original = usr
							YI.icon = 'Aka Higi Puppet3.dmi'
							YI.loc = locate(usr.x+5, usr.y, usr.z)
							flick("smoke2",YI)
							YI.max_exp = 2
							YI.exp = 2
							YI.tai = usr.tai/2
							YI.health = 1

						if(YJ)
							YJ.name = "Puppet"
							YJ.original = usr
							YJ.icon = 'Aka Higi Puppet4.dmi'
							YJ.loc = locate(usr.x-5, usr.y, usr.z)
							flick("smoke2",YJ)
							YJ.max_exp = 2
							YJ.exp = 2
							YJ.tai = usr.tai/2
							YJ.health = 1

						if(YK)
							YK.name = "Puppet"
							YK.original = usr
							YK.icon = 'Aka Higi Puppet5.dmi'
							YK.loc = locate(usr.x+1, usr.y+1, usr.z)
							flick("smoke2",YK)
							YK.max_exp = 2
							YK.exp = 2
							YK.tai = usr.tai/2
							YK.health = 1

						if(YL)
							YL.name = "Puppet"
							YL.original = usr
							YL.icon = 'Aka Higi Puppet6.dmi'
							YL.loc = locate(usr.x-1, usr.y+1, usr.z)
							flick("smoke2",YL)
							YL.max_exp = 2
							YL.exp = 2
							YL.tai = usr.tai/2
							YL.health = 1

						if(YM)
							YM.name = "Puppet"
							YM.original = usr
							YM.icon = 'Aka Higi Puppet1.dmi'
							YM.loc = locate(usr.x+2, usr.y+1, usr.z)
							flick("smoke2",YM)
							YM.max_exp = 2
							YM.exp = 2
							YM.tai = usr.tai/2
							YM.health = 1

						if(YN)
							YN.name = "Puppet"
							YN.original = usr
							YN.icon = 'Aka Higi Puppet2.dmi'
							YN.loc = locate(usr.x-2, usr.y+1, usr.z)
							flick("smoke2",YN)
							YN.max_exp = 2
							YN.exp = 2
							YN.tai = usr.tai/2
							YN.health = 1

						if(YO)
							YO.name = "Puppet"
							YO.original = usr
							YO.icon = 'Aka Higi Puppet3.dmi'
							YO.loc = locate(usr.x+3, usr.y+1, usr.z)
							flick("smoke2",YO)
							YO.max_exp = 2
							YO.exp = 2
							YO.tai = usr.tai/2
							YO.health = 1

						usr.firing=0
						usr.chakra -= 5000000
						if(usr.Mnin<usr.cap)
							usr.Mnin+=rand(10,50)
							usr.nin=usr.Mnin
							usr.Skills()
							usr.ninup()
							usr<<"<font color = blue>Your ninjutsu increased!"

						else
							usr<<"You have reacher your Nin Cap."
						sleep(2900)
						usr.inspecialstate = 0
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(ET)
						del(EU)
						del(EA)
						del(BET)
						del(BEU)
						del(BEA)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(K)
						del(L)
						del(M)
						del(N)
						del(O)
						del(YF)
						del(YG)
						del(YH)
						del(YI)
						del(YJ)
						del(YK)
						del(YL)
						del(YM)
						del(YN)
						del(YO)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(U)
						del(AA)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(BA)
						del(BB)
						del(BC)
						del(BD)
						del(BE)
						del(BF)
						del(BG)
						del(BH)
						del(BI)
						del(BJ)
						del(BK)
						del(BL)
						del(BM)
						del(BN)
						del(BO)
						del(BP)
						del(BQ)
						del(BR)
						del(BS)
						del(BT)
						del(BU)
						del(BAA)
						del(BAB)
						del(BAC)
						del(BAD)
						del(BAE)
						del(BAF)
						del(BAG)
						del(BAH)
						del(BAI)
						del(BAJ)
						del(BAK)
						del(BAL)
						del(BAM)
						del(BAN)
						del(BAO)
						del(BAP)
						del(BAQ)
						del(BAR)
						del(BAS)
						del(BAT)
						del(BAU)
					else
						usr.random = rand (1,4)
						if(usr.random == 1||usr.random == 4)
							view() << "<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Aka Higi: Hyakki no Soen (Red Secret Technique: Performance of a Hundred Puppets)!</FONT>"
							usr.firing = 1
							usr.KillBunshin()
							usr.hasAkaHigiHyakkinoSoen += 1
							var/mob/npcs/Bunshin/K = new /mob/npcs/KBunshin
							var/mob/npcs/Bunshin/L = new /mob/npcs/KBunshin
							var/mob/npcs/Bunshin/M = new /mob/npcs/KBunshin
							var/mob/npcs/Bunshin/N = new /mob/npcs/KBunshin
							usr.AkaHigi += 1
							usr.bunshin += 4
							usr.Chakragain()
							if(K)
								K.name = "Puppet"
								K.original = usr
								K.icon = 'Aka Higi Puppet1.dmi'
								K.loc = locate(usr.x-1, usr.y, usr.z)
								flick("smoke2",K)
								K.max_exp = 2
								K.exp = 2
								K.tai = usr.tai/2
								K.health = 1
							sleep(5)
							if(L)
								L.name = "Puppet"
								L.original = usr
								L.icon = 'Aka Higi Puppet2.dmi'
								L.loc = locate(usr.x-2, usr.y, usr.z)
								flick("smoke2",L)
								L.max_exp = 2
								L.exp = 2
								L.tai = usr.tai/2
								L.health = 1
							sleep(5)
							if(M)
								M.name = "Puppet"
								M.original = usr
								M.icon = 'Aka Higi Puppet3.dmi'
								M.loc = locate(usr.x+1, usr.y, usr.z)
								flick("smoke2",M)
								M.max_exp = 2
								M.exp = 2
								M.tai = usr.tai/2
								M.health = 1
							sleep(5)
							if(N)
								N.name = "Puppet"
								N.original = usr
								N.icon = 'Aka Higi Puppet4.dmi'
								N.loc = locate(usr.x+2, usr.y, usr.z)
								flick("smoke2",N)
								N.max_exp = 2
								N.exp = 2
								N.tai = usr.tai/2
								N.health = 1
							sleep(14)
							usr.firing=0
							usr.chakra -= 150000
							if(usr.Mnin<usr.cap)
								usr.Mnin+=rand(10,50)
								usr.nin=usr.Mnin
								usr.Skills()
								usr.ninup()
								usr<<"<font color = blue>Your ninjutsu increased!"

							else
								usr<<"You have reacher your Nin Cap."
							sleep(500)
							del(K)
							del(L)
							del(M)
							del(N)

mob/katon
	verb
		KatonGoukakyuu() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Katon Goukakyuu No Jutsu"
			usr.Handseals()
			if(usr.firing||usr.Kaiten) // If the mob's firing var is one...

				return
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)
				return
			else
				usr.random = rand (1,4)
				if(usr.random == 1||usr.random == 4)
					usr.chakra -= 15
					usr.firing = 1
					var/obj/GoukakyuuHead/K = new /obj/GoukakyuuHead
					var/obj/GoukakyuuTail/T = new /obj/GoukakyuuTail
					usr.Katon1N += 1
					usr.Frozen=1
					usr.haskatongoukakyuunojutsu += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ffffff>K</FONT><FONT COLOR=#f6ebeb>a</FONT><FONT COLOR=#edd5d5>t</FONT><FONT COLOR=#e3c0c0>o</FONT><FONT COLOR=#d9abab>n</FONT><FONT COLOR=#cf9595>:</FONT><FONT COLOR=#c68080> </FONT><FONT COLOR=#bc6b6b>G</FONT><FONT COLOR=#b25555>o</FONT><FONT COLOR=#a84040>u</FONT><FONT COLOR=#9f2b2b>k</FONT><FONT COLOR=#951515>a</FONT><FONT COLOR=#8b0000>k</FONT><FONT COLOR=#910205>y</FONT><FONT COLOR=#980309>u</FONT><FONT COLOR=#9e050e>u</FONT><FONT COLOR=#a40613> </FONT><FONT COLOR=#ab0817>N</FONT><FONT COLOR=#b10a1c>o</FONT><FONT COLOR=#b70b21> </FONT><FONT COLOR=#bd0d26>J</FONT><FONT COLOR=#c40f2a>u</FONT><FONT COLOR=#ca102f>t</FONT><FONT COLOR=#d01234>s</FONT><FONT COLOR=#d71338>u</FONT><FONT COLOR=#dc143c>!</FONT></FONT>","chat")
					K.Gowner=usr
					K.nin=usr.nin
					if(usr.dir==NORTH)
						if(K)
							K.loc = usr.loc
							K.y+=2
						if(T)
							T.dir = usr.dir
							T.loc = usr.loc
							T.y+=1
					if(usr.dir==SOUTH)
						if(K)
							K.loc = usr.loc
							K.y-=2
						if(T)
							T.dir = usr.dir
							T.loc = usr.loc
							T.y-=1
					if(usr.dir==WEST)
						if(K)
							K.loc = usr.loc
							K.x-=2
						if(T)
							T.dir = usr.dir
							T.loc = usr.loc
							T.x-=1
					if(usr.dir==EAST)
						if(K)
							K.loc = usr.loc
							K.x+=2
						if(T)
							T.dir = usr.dir
							T.loc = usr.loc
							T.x+=1
					for(var/mob/M in oview(4,usr))
						if(K)
							if(M.loc==K.loc)
								if(M.Kaiten)
									usr<<output("Your attack doesn't harm [M].","chat")
									M<<"You block [usr]'s Goukakyuu."
									return
								var/damage=usr.nin*6
								view()<<output("[M] has taken [damage] Damage from [usr]'s Katon Goukakyuu","chat")
								M.health-=damage
								if(M.health<=0)
									M.Death(usr)
					for(var/mob/M in oview(4,usr))
						if(T)
							if(M.loc==T.loc)
								if(M.Kaiten)
									usr<<output("Your attack doesn't harm [M].","chat")
									M<<"You block [usr]'s Goukakyuu."
									return
								var/damage=usr.nin*6
								view()<<output("[M] has taken [damage] Damage from [usr]'s Katon Goukakyuu","chat")
								M.health-=damage
								if(M.health<=0)
									M.Death(usr)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					sleep(10)
					usr.firing = 0
					usr.Frozen=0
					sleep(45)
					del(K)
					del(T)
				else
					if(usr.Katon1N >= 300)
						usr.chakra -= 15
						usr.Chakragain()
						usr.firing = 1
						var/obj/middle/K = new /obj/middle
						var/obj/topmiddle/L = new /obj/topmiddle
						var/obj/bottommiddle/M1 = new /obj/bottommiddle
						var/obj/middleleft/N = new /obj/middleleft
						var/obj/middleright/O = new /obj/middleright
						var/obj/topright/TR = new /obj/topright
						var/obj/bottomright/BR = new /obj/bottomright
						var/obj/topleft/TL = new /obj/topleft
						var/obj/bottomleft/BL = new /obj/bottomleft
						usr.Katon1N += 1
						usr.handseals=0
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ffffff>K</FONT><FONT COLOR=#f6ebeb>a</FONT><FONT COLOR=#edd5d5>t</FONT><FONT COLOR=#e3c0c0>o</FONT><FONT COLOR=#d9abab>n</FONT><FONT COLOR=#cf9595>:</FONT><FONT COLOR=#c68080> </FONT><FONT COLOR=#bc6b6b>G</FONT><FONT COLOR=#b25555>o</FONT><FONT COLOR=#a84040>u</FONT><FONT COLOR=#9f2b2b>k</FONT><FONT COLOR=#951515>a</FONT><FONT COLOR=#8b0000>k</FONT><FONT COLOR=#910205>y</FONT><FONT COLOR=#980309>u</FONT><FONT COLOR=#9e050e>u</FONT><FONT COLOR=#a40613> </FONT><FONT COLOR=#ab0817>N</FONT><FONT COLOR=#b10a1c>o</FONT><FONT COLOR=#b70b21> </FONT><FONT COLOR=#bd0d26>J</FONT><FONT COLOR=#c40f2a>u</FONT><FONT COLOR=#ca102f>t</FONT><FONT COLOR=#d01234>s</FONT><FONT COLOR=#d71338>u</FONT><FONT COLOR=#dc143c>!</FONT></FONT>","chat")
						K.Gowner=usr
						K.nin=usr.nin
						usr.haskatongoukakyuunojutsu += 1
						usr.Frozen=0
						if(usr.dir==NORTH)
							if(K)
								K.loc = usr.loc
								K.nin=usr.nin
								K.dir = usr.dir
								K.Move_Delay=1.4
								K.name="[usr]"
								K.Gowner=usr
								walk(K,usr.dir)
								K.y+=2
								if (target == null)
									del(K)
							if(L)
								L.loc = usr.loc
								L.nin=usr.nin
								L.name="[usr]"
								L.dir = usr.dir
								L.Move_Delay=1.4
								L.Gowner=usr
								walk(L,usr.dir)
								L.y+=3
								if (target == null)
									del(L)
							if(M1)
								M1.loc = usr.loc
								M1.dir = usr.dir
								M1.nin=usr.nin
								M1.name="[usr]"
								M1.Move_Delay=1.4
								M1.Gowner=usr
								walk(M1,usr.dir)
								M1.y+=1
								if (target == null)
									del(M1)
							if(O)
								O.loc = usr.loc
								O.dir = usr.dir
								O.nin=usr.nin
								O.name="[usr]"
								O.Move_Delay=1.4
								O.Gowner=usr
								walk(O,usr.dir)
								O.y+=2
								O.x+=1
								if (target == null)
									del(O)
							if(N)
								N.loc = usr.loc
								N.nin=usr.nin
								N.name="[usr]"
								N.dir = usr.dir
								N.Move_Delay=1.4
								N.Gowner=usr
								walk(N,usr.dir)
								N.y+=2
								N.x-=1
								if (target == null)
									del(N)
							if(TR)
								TR.loc = usr.loc
								TR.nin=usr.nin
								TR.name="[usr]"
								TR.Move_Delay=1.4
								TR.dir = usr.dir
								TR.Gowner=usr
								walk(TR,usr.dir)
								TR.y+=3
								TR.x+=1
								if (target == null)
									del(TR)
							if(TL)
								TL.loc = usr.loc
								TL.nin=usr.nin
								TL.name="[usr]"
								TL.dir = usr.dir
								TL.Move_Delay=1.4
								TL.Gowner=usr
								walk(TL,usr.dir)
								TL.y+=3
								TL.x-=1
								if (target == null)
									del(TL)
							if(BR)
								BR.loc = usr.loc
								BR.nin=usr.nin
								BR.name="[usr]"
								BR.dir = usr.dir
								BR.Move_Delay=1.4
								BR.Gowner=usr
								walk(BR,usr.dir)
								BR.y+=1
								BR.x+=1
								if (target == null)
									del(BR)
							if(BL)
								BL.loc = usr.loc
								BL.nin=usr.nin
								BL.name="[usr]"
								BL.dir = usr.dir
								BL.Move_Delay=1.4
								BL.Gowner=usr
								walk(BL,usr.dir)
								BL.y+=1
								BL.x-=1
								if (target == null)
									del(BL)
						if(usr.dir==SOUTH)
							if(K)
								K.loc = usr.loc
								K.nin=usr.nin
								K.name="[usr]"
								K.Move_Delay=1.4
								K.Gowner=usr
								walk(K,usr.dir)
								K.y-=2
								if (target == null)
									del(K)
							if(L)
								L.loc = usr.loc
								L.nin=usr.nin
								L.name="[usr]"
								L.Move_Delay=1.4
								L.Gowner=usr
								walk(L,usr.dir)
								L.y-=1
								if (target == null)
									del(L)
							if(M1)
								M1.loc = usr.loc
								M1.nin=usr.nin
								M1.name="[usr]"
								M1.Move_Delay=1.4
								M1.Gowner=usr
								walk(M1,usr.dir)
								M1.y-=3
								if (target == null)
									del(M1)
							if(O)
								O.loc = usr.loc
								O.nin=usr.nin
								O.name="[usr]"
								O.Move_Delay=1.4
								O.Gowner=usr
								walk(O,usr.dir)
								O.y-=2
								O.x+=1
								if (target == null)
									del(O)
							if(N)
								N.loc = usr.loc
								N.nin=usr.nin
								N.name="[usr]"
								N.Move_Delay=1.4
								N.Gowner=usr
								walk(N,usr.dir)
								N.y-=2
								N.x-=1
								if (target == null)
									del(N)
							if(TR)
								TR.loc = usr.loc
								TR.nin=usr.nin
								TR.name="[usr]"
								TR.Move_Delay=1.4
								TR.Gowner=usr
								walk(TR,usr.dir)
								TR.y-=1
								TR.x+=1
								if (target == null)
									del(TR)
							if(TL)
								TL.loc = usr.loc
								TL.nin=usr.nin
								TL.name="[usr]"
								TL.Move_Delay=1.4
								TL.Gowner=usr
								walk(TL,usr.dir)
								TL.y-=1
								TL.x-=1
								if (target == null)
									del(TL)
							if(BR)
								BR.loc = usr.loc
								BR.nin=usr.nin
								BR.name="[usr]"
								BR.Move_Delay=1.4
								BR.Gowner=usr
								walk(BR,usr.dir)
								BR.y-=3
								BR.x+=1
								if (target == null)
									del(BR)
							if(BL)
								BL.loc = usr.loc
								BL.nin=usr.nin
								BL.name="[usr]"
								BL.Move_Delay=1.4
								BL.Gowner=usr
								walk(BL,usr.dir)
								BL.y-=3
								BL.x-=1
								if (target == null)
									del(BL)
						if(usr.dir==WEST)
							if(K)
								K.loc = usr.loc
								K.nin=usr.nin
								K.name="[usr]"
								K.Move_Delay=1.4
								K.Gowner=usr
								walk(K,usr.dir)
								K.x-=2
								if (target == null)
									del(K)
							if(L)
								L.loc = usr.loc
								L.nin=usr.nin
								L.name="[usr]"
								L.Move_Delay=1.4
								L.Gowner=usr
								walk(L,usr.dir)
								L.x-=3
								if (target == null)
									del(L)
							if(M1)
								M1.loc = usr.loc
								M1.nin=usr.nin
								M1.name="[usr]"
								M1.Move_Delay=1.4
								M1.Gowner=usr
								walk(M1,usr.dir)
								M1.x-=1
								if (target == null)
									del(M1)
							if(O)
								O.loc = usr.loc
								O.nin=usr.nin
								O.name="[usr]"
								O.Move_Delay=1.4
								O.Gowner=usr
								walk(O,usr.dir)
								O.x-=1
								if (target == null)
									del(O)
							if(N)
								N.loc = usr.loc
								N.nin=usr.nin
								N.name="[usr]"
								N.Move_Delay=1.4
								N.Gowner=usr
								walk(N,usr.dir)
								N.x-=3
								if (target == null)
									del(N)
							if(TR)
								TR.loc = usr.loc
								TR.nin=usr.nin
								TR.name="[usr]"
								TR.Move_Delay=1.4
								TR.Gowner=usr
								walk(TR,usr.dir)
								TR.x-=1
								TR.y+=1
								if (target == null)
									del(TR)
							if(TL)
								TL.loc = usr.loc
								TL.nin=usr.nin
								TL.name="[usr]"
								TL.Move_Delay=1.4
								TL.Gowner=usr
								walk(TL,usr.dir)
								TL.x-=3
								TL.y+=1
								if (target == null)
									del(TL)
							if(BR)
								BR.loc = usr.loc
								BR.nin=usr.nin
								BR.name="[usr]"
								BR.Move_Delay=1.4
								BR.Gowner=usr
								walk(BR,usr.dir)
								BR.x-=1
								BR.y-=1
								if (target == null)
									del(BR)
							if(BL)
								BL.loc = usr.loc
								BL.nin=usr.nin
								BL.name="[usr]"
								BL.Move_Delay=1.4
								BL.Gowner=usr
								walk(BL,usr.dir)
								BL.x-=3
								BL.y-=1
								if (target == null)
									del(BL)
						if(usr.dir==EAST)
							if(K)
								K.loc = usr.loc
								K.nin=usr.nin
								K.name="[usr]"
								K.Move_Delay=1.4
								K.Gowner=usr
								walk(K,usr.dir)
								K.x+=2
								if (target == null)
									del(K)
							if(L)
								L.loc = usr.loc
								L.nin=usr.nin
								L.name="[usr]"
								L.Move_Delay=1.4
								L.Gowner=usr
								walk(L,usr.dir)
								L.x+=3
								if (target == null)
									del(L)
							if(M1)
								M1.loc = usr.loc
								M1.nin=usr.nin
								M1.name="[usr]"
								M1.Move_Delay=1.4
								M1.Gowner=usr
								walk(M1,usr.dir)
								M1.x+=1
								if (target == null)
									del(M1)
							if(O)
								O.loc = usr.loc
								O.nin=usr.nin
								O.name="[usr]"
								O.Move_Delay=1.4
								O.Gowner=usr
								walk(O,usr.dir)
								O.x+=3
								if (target == null)
									del(O)
							if(N)
								N.loc = usr.loc
								N.nin=usr.nin
								N.name="[usr]"
								N.Move_Delay=1.4
								N.Gowner=usr
								walk(N,usr.dir)
								N.x+=1
								if (target == null)
									del(N)
							if(TR)
								TR.loc = usr.loc
								TR.nin=usr.nin
								TR.name="[usr]"
								TR.Move_Delay=1.4
								TR.Gowner=usr
								walk(TR,usr.dir)
								TR.x+=3
								TR.y+=1
								if (target == null)
									del(TR)
							if(TL)
								TL.loc = usr.loc
								TL.nin=usr.nin
								TL.name="[usr]"
								TL.Move_Delay=1.4
								TL.Gowner=usr
								walk(TL,usr.dir)
								TL.x+=1
								TL.y+=1
								if (target == null)
									del(TL)
							if(BR)
								BR.loc = usr.loc
								BR.nin=usr.nin
								BR.name="[usr]"
								BR.Move_Delay=1.4
								BR.Gowner=usr
								walk(BR,usr.dir)
								BR.x+=3
								BR.y-=1
								if (target == null)
									del(BR)
							if(BL)
								BL.loc = usr.loc
								BL.nin=usr.nin
								BL.name="[usr]"
								BL.Move_Delay=1.4
								BL.Gowner=usr
								walk(BL,usr.dir)
								BL.x+=1
								BL.y-=1
								if (target == null)
									del(BL)
						for(var/mob/M in oview())
							if(K)
								if(M.loc==K.loc)
									if(M.Kaiten)
										usr<<output("Your attack doesn't harm [M].","chat")
										M<<output("You block [usr]'s Goukakyuu.","chat")
										return
									var/damage=usr.nin*6
									view()<<output("[M] has taken [damage] Damage from [usr]'s Katon Goukakyuu","chat")
									M.health-=damage
									if(M.health<=0)
										M.Death(usr)
						for(var/mob/M in oview())
							if(L)
								if(M.loc==L.loc)
									if(M.Kaiten)
										usr<<output("Your attack doesn't harm [M].","chat")
										M<<"You block [usr]'s Goukakyuu."
										return
									var/damage=usr.nin*6
									view()<<output("[M] has taken [damage] Damage from [usr]'s Katon Goukakyuu","chat")
									M.health-=damage
									if(M.health<=0)
										M.Death(usr)
						for(var/mob/M in oview())
							if(M1)
								if(M.loc==M1.loc)
									if(M.Kaiten)
										usr<<output("Your attack doesn't harm [M].","chat")
										M<<"You block [usr]'s Goukakyuu."
										return
									var/damage=usr.nin*6
									view()<<output("[M] has taken [damage] Damage from [usr]'s Katon Goukakyuu","chat")
									M.health-=damage
									if(M.health<=0)
										M.Death(usr)
						for(var/mob/M in oview())
							if(N)
								if(M.loc==N.loc)
									if(M.Kaiten)
										usr<<output("Your attack doesn't harm [M].","chat")
										M<<"You block [usr]'s Goukakyuu."
										return
									var/damage=usr.nin*6
									view()<<output("[M] has taken [damage] Damage from [usr]'s Katon Goukakyuu","chat")
									M.health-=damage
									if(M.health<=0)
										M.Death(usr)
						for(var/mob/M in oview())
							if(O)
								if(M.loc==O.loc)
									if(M.Kaiten)
										usr<<output("Your attack doesn't harm [M].","chat")
										M<<"You block [usr]'s Goukakyuu."
										return
									var/damage=usr.nin*6
									view()<<output("[M] has taken [damage] Damage from [usr]'s Katon Goukakyuu","chat")
									M.health-=damage
									if(M.health<=0)
										M.Death(usr)
						for(var/mob/M in oview())
							if(BL)
								if(M.loc==BL.loc)
									if(M.Kaiten)
										usr<<output("Your attack doesn't harm [M].","chat")
										M<<"You block [usr]'s Goukakyuu."
										return
									var/damage=usr.nin*6
									view()<<output("[M] has taken [damage] Damage from [usr]'s Katon Goukakyuu","chat")
									M.health-=damage
									if(M.health<=0)
										M.Death(usr)
						for(var/mob/M in oview())
							if(BR)
								if(M.loc==BR.loc)
									if(M.Kaiten)
										usr<<output("Your attack doesn't harm [M].","chat")
										M<<"You block [usr]'s Goukakyuu."
										return
									var/damage=usr.nin*6
									view()<<output("[M] has taken [damage] Damage from [usr]'s Katon Goukakyuu","chat")
									M.health-=damage
									if(M.health<=0)
										M.Death(usr)
						for(var/mob/M in oview())
							if(TR)
								if(M.loc==TR.loc)
									if(M.Kaiten)
										usr<<output("Your attack doesn't harm [M].","chat")
										M<<"You block [usr]'s Goukakyuu."
										return
									var/damage=usr.nin*6
									view()<<output("[M] has taken [damage] Damage from [usr]'s Katon Goukakyuu","chat")
									M.health-=damage
									if(M.health<=0)
										M.Death(usr)
						for(var/mob/M in oview())
							if(TL)
								if(M.loc==TL.loc)
									if(M.Kaiten)
										usr<<output("Your attack doesn't harm [M].","chat")
										M<<"You block [usr]'s Goukakyuu."
										return
									var/damage=usr.nin*6
									view()<<output("[M] has taken [damage] Damage from [usr]'s Katon Goukakyuu","chat")
									M.health-=damage
									if(M.health<=0)
										M.Death(usr)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,8)
							if(random == 5||random==1)
								usr.Mnin += rand(1,2)
								usr.nin = usr.Mnin
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								usr.random = rand(1,10)
								if(random == 5||random==1)
									usr.ninexp += rand(1,20)
									usr.ninup()
									usr.Skills()
									var/ccrandom=rand(1,15)
									if(ccrandom==4||ccrandom==10)
										var/ccgain=rand(1,3)
										if(usr.ChakraC>=100)
											usr.ChakraC=100
										else
											usr.ChakraC+=ccgain
											usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							sleep(30)
							usr.firing = 0
							usr.Frozen=0
							sleep(45)
							del(K)
							del(L)
							del(M1)
							del(N)
							del(O)
							del(TR)
							del(BR)
							del(TL)
							del(BL)
mob/jutsu
	verb
		ShushinNoJutsu(mob/M in oview(10))
			set category = "Ninjutsu"
			set name = "Shushin No Jutsu"
			usr.Handseals()
			if(usr.firing)
				return
			if(usr.caught)
				return
			if(usr.hyoushou)
				return
			if(usr.chakra <= 100)
				usr<<output("Not enough Chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1.
				usr.chakra -= 100
				usr.hasshushinnojutsu += 1
				usr.loc = locate(M.x,M.y-1,M.z)
				usr.Chakragain()
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>S</FONT><FONT COLOR=#bebebe>h</FONT><FONT COLOR=#bbbbbb>u</FONT><FONT COLOR=#b8b8b8>s</FONT><FONT COLOR=#b5b5b5>h</FONT><FONT COLOR=#b2b2b2>i</FONT><FONT COLOR=#afafaf>n</FONT><FONT COLOR=#acacac> </FONT><FONT COLOR=#a9a9a9>N</FONT><FONT COLOR=#a2a2a2>o</FONT><FONT COLOR=#9a9a9a> </FONT><FONT COLOR=#929292>J</FONT><FONT COLOR=#8a8a8a>u</FONT><FONT COLOR=#818181>t</FONT><FONT COLOR=#797979>s</FONT><FONT COLOR=#717171>u</FONT><FONT COLOR=#696969>!</FONT>","chat")
mob/jutsu
	verb
		MieMie()
			set category = "Ninjutsu"
			set name = "Mei Mei no Jutsu"
			usr.Handseals()
			if (usr.ingat)
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if(usr.firing)
				return
			if (usr.sphere)
				usr<<output("Not while useing sand of sphere","chat")
				return
			if(usr.inso)
				usr<<output("Not while in Soutourou!","chat")
				return
			if (usr.inMei)
				usr<<output("You cant use Mei Mei no jutsu right now!","chat")
				return
			if(usr.chakra <= 20)
				usr<<output("Not enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				var/list/O = usr.overlays.Copy()
				view()<<output("<font color=silver><b><font face=verdana>[usr]: Mei Mei no jutsu!!","chat")
				usr.icon = null
				usr.firing=1
				usr.hasmeimeinojutsu += 1
				usr.overlays = usr.overlays.Remove(usr.overlays)
				usr.inMei = 1
				usr.chakra -= 20
				usr.Chakragain()
				sleep(100)
				usr.icon = usr.Oicon
				usr.overlays = O.Copy()
				sleep(600)
				usr.inMei = 0
				usr.firing=0

mob/Kidomaru
	verb
		GoldenBow()
			set category = "Ninjutsu"
			set name = "Golden Bow"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.ingoldenbow)
				view()<<"<font color = red>[usr]: Golden Bow!"
				usr.overlays += 'golden bow.dmi'
				usr.ingoldenbow = 1
				usr.inspecialstate = 1
				usr.nin = usr.nin*2
			else if(usr.ingoldenbow)
				usr.overlays -= 'golden bow.dmi'
				usr.ingoldenbow = 0
				usr.inspecialstate = 0
				usr.nin = usr.Mnin

/*
dance of the camellia
dance of the willows
dance of the pines
dance of the clematis
dance of the seedling ferns
*/

mob/kaguyajutsu
	verb
		ClematisFlower()
			set category = "Taijutsu"
			set name = "Dance of the Clematis(Flower)"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Clan=="Kaguya (Diseased)")
				usr.health -= usr.tai*2
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.intessenka)
				view()<<"<font color = red>[usr]: Dance of the Clematis(Flower)!"
				usr.overlays += 'tessenka.dmi'
				usr.intessenka = 1
				usr.inspecialstate = 1
				usr.swordD = 150
				usr.spinesword = 1
				usr.tai = usr.tai*2
			else if(usr.intessenka)
				usr.overlays -= 'tessenka.dmi'
				usr.intessenka = 0
				usr.inspecialstate = 0
				usr.swordD = 0
				usr.spinesword = 0
				usr.tai = usr.Mtai

mob/kaguyajutsu
	verb
		ClematisFlower2()
			set category = "Taijutsu"
			set name = "Dance of the Clematis(Flower)"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.Clan=="Kaguya (Diseased)")
				usr.health -= usr.tai*2
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.intessenka)
				view()<<"<font color = red>[usr]: Dance of the Clematis(Flower)!"
				usr.overlays += 'tessenka2.dmi'
				usr.intessenka = 1
				usr.inspecialstate = 1
				usr.swordD = 150
				usr.spinesword = 1
				usr.tai = usr.tai*2
			else if(usr.intessenka)
				usr.overlays -= 'tessenka2.dmi'
				usr.intessenka = 0
				usr.inspecialstate = 0
				usr.tai = usr.Mtai
				usr.swordD = 0
				usr.spinesword = 0

mob/kaguyajutsu
	verb
		ClematisWhip()
			set category = "Taijutsu"
			set name = "Dance of the Clematis(Whip)"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Clan=="Kaguya (Diseased)")
				usr.health -= usr.tai*2
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.inyanagi)
				view()<<"<font color = red>[usr]: Dance of the Clematis(Whip)!"
				usr.overlays += 'yanagi.dmi'
				usr.inyanagi = 1
				usr.inspecialstate = 1
				usr.tai = usr.tai*2
				usr.swordD = 100
				usr.bonesword = 1
			else if(usr.inyanagi)
				usr.overlays -= 'yanagi.dmi'
				usr.inyanagi = 0
				usr.inspecialstate = 0
				usr.swordD = 0
				usr.bonesword = 0
				usr.tai = usr.Mtai

mob/kaguyajutsu
	verb
		Larch()
			set category = "Taijutsu"
			set name = "Dance of the Larch"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.Clan=="Kaguya (Diseased)")
				usr.health -= usr.tai*2
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.inlarch)
				view()<<"<font color = red>[usr]: Dance of the Larch!"
				usr.overlays += 'DanceoftheLarch.dmi'
				usr.verbs += new /mob/kaguyajutsu/verb/DanceofLarchSpine()
				usr.inlarch = 1
				usr.inspecialstate = 1
				usr.tai = usr.tai*2
			else if(usr.inlarch)
				usr.overlays -= 'DanceoftheLarch.dmi'
				usr.verbs -= new /mob/kaguyajutsu/verb/DanceofLarchSpine()
				usr.inlarch = 0
				usr.inspecialstate = 0
				usr.tai = usr.Mtai

mob/kaguyajutsu
	verb
		DanceofLarchSpine() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Dance of the Larch Spin"
			set desc = "Dance of the Larch Spin"
			if(usr.chakra <= 500)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.Clan=="Kaguya (Diseased)")
				usr.health -= usr.tai*2
			if(usr.resting)
				return
			if(!usr.Kaiten)
				var/list/O = usr.overlays.Copy()
				usr.icon = null
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#0000ff>Dance of the Larch Spin</FONT><FONT COLOR=#2c969a>!</FONT><FONT COLOR=#008080>!</FONT>","chat")
				usr.Frozen=1
				usr.firing = 1
				usr.Kaiten =1
				usr.overlays = usr.overlays.Remove(usr.overlays)
				usr.icon = 'spin.dmi'
				sleep(pick(100,150,200))
				usr.icon = usr.Oicon
				usr.overlays = O.Copy()
				usr.Frozen=0
				usr.firing = 0
				usr.icon = usr.Oicon
				usr.Kaiten =0
				usr<<output("You release Dance of the Larch Spin.","chat")

mob/kaguyajutsu
	verb
		TessenkaNoMai()//dance 4
			set name = "Tessenka No Mai"
			set desc = ""
			set category = "Taijutsu"
			for(var/mob/M in oview(4,usr))
				if(usr.firing)
					return
				if(M.drunk&&M.NonClan)
					view()<<output("[M] dodges [usr]'s attack","chat")
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				if (!usr.spinesword)
					usr<<output("You must have a spinal whip equiped to use this!","chat")
					return
				if(usr.Clan=="Kaguya (Diseased)")
					usr.health -= usr.tai*2
				if (M.sphere)
					usr<<output("Your attack bounces off of the sand!","chat")
					return
				if (M.Kaiten)
					var/damage = round(usr.tai+swordD*5)
					usr.firing = 1
					usr <<"You attack [M] but their kaiten reflects the damage back at you."
					M <<"You reflect [usr]'s attack causing them to hurt themself."
					usr.health -= damage
					usr.Death(M)
				else
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#d8bfd8>T</FONT><FONT COLOR=#dea5de>e</FONT><FONT COLOR=#e389e3>s</FONT><FONT COLOR=#e96ee9>s</FONT><FONT COLOR=#ef52ef>e</FONT><FONT COLOR=#f537f5>n</FONT><FONT COLOR=#fa1bfa>k</FONT><FONT COLOR=#ff00ff>a</FONT><FONT COLOR=#ed0ded> </FONT><FONT COLOR=#da1bda>N</FONT><FONT COLOR=#c728c7>o</FONT><FONT COLOR=#b535b5> </FONT><FONT COLOR=#a242a2>M</FONT><FONT COLOR=#8f508f>a</FONT><FONT COLOR=#7c5d7c>i</FONT><FONT COLOR=#696969>!</FONT>","chat")
					usr.firing = 1
					usr << output("You attack [M] with Tessenka No Mai!","chat")
					var/damage = round(usr.tai+swordD*5)
					view() <<output("[usr] hits [M] with Tessenka No Mai for [damage] damage!","chat")
					usr.Savedspeed = usr.Move_Delay
					usr.haskaguyatessenkanomai += 1
					usr.Move_Delay = usr.Speed4
					M.health -= damage
					M.Death(usr)
					sleep(20)
					usr.firing = 0
					if(usr.Mtai <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.taiexp += rand(1,10)
							usr.taiup()
							usr.Skills()
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.taiexp += rand(1,10)
							usr.taiup()
							usr.Skills()
						else
							return
mob/kaguyajutsu
	verb
		KaramatsuNoMai()//dance 3
			set name = "Karamatsu No Mai"
			set desc = ""
			set category = "Taijutsu"
			for(var/mob/M in oview(1,usr))
				if(!usr.bonesword)
					usr<<output("You must have a bone sword equiped to use this!","chat")
					return
				if(M.drunk&&M.NonClan)
					view()<<output("[M] dodges [usr]'s attack","chat")
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(usr.Clan=="Kaguya (Diseased)")
					usr.health -= usr.tai*2
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				if(usr.firing)
					return
				if(M.sphere)
					usr<<output("Your attack bounces off of the sand!","chat")
					return
				if (M.Kaiten)
					var/damage = round(usr.tai*2.5+swordD)
					usr.firing =1
					usr <<"You attack [M] but their kaiten reflects the damage back at you."
					M <<"You reflect [usr]'s attack causing them to hurt themself."
					usr.health -= damage
					usr.Death(M)
				else					//otherwise...
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Karamatsu No Mai!","chat")
					usr << output("You attack [M] with Karamatsu No Mai!","chat")
					usr.firing=1
					var/damage = round(usr.tai*2.5+swordD)
					view() <<output("[usr] hits [M] with Karamatsu No Mai for [damage] damage!","chat")
					M.health -= damage
					usr.haskaguyakaramatsunomai += 1
					M.Death(usr)
					sleep(50)
					usr.firing = 0
					if(usr.Mtai <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.taiexp += rand(1,10)
							usr.taiup()
							usr.Skills()
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.taiexp += rand(1,10)
							usr.taiup()
							usr.Skills()

obj/var/tmp
	tai=0
	gen=0
	Rowner=""
	Jowner=""
	Zowner=""
	GownerB=""
mob/doton
	verb
		DotonDoryoDango() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Doton Doryo Dango"
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.chakra <= 15)
				usr<<output("You dont have enough rocks!","chat")
				return
			else // If the firing var isn't 1...
				if(usr.DDD >= 25)
					usr.chakra -= 15
					usr.hasdotondoryodango += 1
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
					usr.DDD += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f0e68c>D</FONT><FONT COLOR=#e8cf81>o</FONT><FONT COLOR=#deb874>t</FONT><FONT COLOR=#d5a068>o</FONT><FONT COLOR=#cb895c>n</FONT><FONT COLOR=#c2714f> </FONT><FONT COLOR=#b85943>D</FONT><FONT COLOR=#af4236>o</FONT><FONT COLOR=#a52a2a>r</FONT><FONT COLOR=#a23233>y</FONT><FONT COLOR=#9e3b3c>o</FONT><FONT COLOR=#994345> </FONT><FONT COLOR=#954b4e>D</FONT><FONT COLOR=#915458>a</FONT><FONT COLOR=#8d5c61>n</FONT><FONT COLOR=#88646a>g</FONT><FONT COLOR=#846d73>o</FONT><FONT COLOR=#80747b>!</FONT>","chat")
					var/obj/DotonDD/K = new /obj/DotonDD
					K.loc = usr.loc
					K.tai=usr.tai
					K.dir = usr.dir
					K.name="[usr]"
					usr.Chakragain()
					K.Gowner=usr
					K.Move_Delay=2
					walk(K,usr.dir)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.taiexp += rand(1,10)
							usr.taiup()
							usr.Skills()
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.taiexp += rand(1,10)
							usr.taiup()
							usr.Skills()
					sleep(45)
					del(K)
					sleep(10)
					usr.firing = 0
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 15
						usr.DDD += 1
						usr.hasdotondoryodango += 1
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f0e68c>D</FONT><FONT COLOR=#e8cf81>o</FONT><FONT COLOR=#deb874>t</FONT><FONT COLOR=#d5a068>o</FONT><FONT COLOR=#cb895c>n</FONT><FONT COLOR=#c2714f> </FONT><FONT COLOR=#b85943>D</FONT><FONT COLOR=#af4236>o</FONT><FONT COLOR=#a52a2a>r</FONT><FONT COLOR=#a23233>y</FONT><FONT COLOR=#9e3b3c>o</FONT><FONT COLOR=#994345> </FONT><FONT COLOR=#954b4e>D</FONT><FONT COLOR=#915458>a</FONT><FONT COLOR=#8d5c61>n</FONT><FONT COLOR=#88646a>g</FONT><FONT COLOR=#846d73>o</FONT><FONT COLOR=#80747b>!</FONT>","chat")
						var/obj/DotonDD/K = new /obj/DotonDD
						K.loc = usr.loc
						K.nin=usr.nin
						K.dir = usr.dir
						K.name="[usr]"
						K.Gowner=usr
						K.Move_Delay=2
						walk(K,usr.dir)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.taiexp += rand(1,10)
								usr.taiup()
								usr.Skills()
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.taiexp += rand(1,10)
								usr.taiup()
								usr.Skills()
						sleep(45)
						del(K)
						sleep(10)
						usr.firing = 0
					else
						usr<<output("You failed to use Doton Doryo Dango","chat")

mob/kaguyajutsu
	verb
		YanagiNoMai()//dance 1
			set name = "Yanagi No Mai"
			set desc = ""
			set category = "Taijutsu"
			for(var/mob/M in oview(1,usr))
				if(usr.firing)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				if(M.drunk&&M.NonClan)
					view()<<output("[M] dodges [usr]'s attack","chat")
					return
				if (!usr.bonesword)
					usr<<output("You must have a sword bone equiped to use this!","chat")
					return
				if(usr.Clan=="Kaguya (Diseased)")
					usr.health -= usr.tai*2
				if (M.sphere)
					usr<<output("Your attack bounces off of the sand!","chat")
					return
				if (M.Kaiten)
					var/damage = round(usr.tai*1.5+swordD)
					usr <<output("You attack [M] but their kaiten reflects the damage back at you.","chat")
					M <<output("You reflect [usr]'s attack causing them to hurt themself.","chat")
					usr.health -= damage
					usr.Death(M)
				else
					view()<<output("<font color = blue>[usr]:Yanagi No Mai!!","chat")
					usr.firing = 1
					usr.haskaguyayanaginomai += 1
					usr <<output( "You attack [M] with Yanagi No Mai!","chat")
					var/damage = round(usr.tai*1.5+swordD)
					view() <<output("[usr] hits [M] with Yanagi No Mai for [damage] damage!","chat")
					M.health -= damage
					M.Death(usr)
					sleep(15)
					usr.firing = 0
					if(usr.Mtai <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.taiexp += rand(1,10)
							usr.taiup()
							usr.Skills()
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.taiexp += rand(1,10)
							usr.taiup()
							usr.Skills()
						else
							return

mob/kaguyajutsu
	verb
		TsubakiNoMai(mob/M in oview(1))//dance 2
			set name = "Tsubaki No Mai"
			set desc = ""
			set category = "Taijutsu"
			if(usr.firing)
				return
			if(M.drunk&&M.NonClan)
				view()<<output("[M] dodges [usr]'s attack","chat")
				return
			if(M.immortal)
				return
			if(usr.Clan=="Kaguya (Diseased)")
				usr.health -= usr.tai*2
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if (!usr.bonesword)
				usr<<output("You must have a sword bone equiped to use this!","chat")
				return
			if (M.sphere)
				usr<<output("Your attack bounces off of the sand!","chat")
				return
			if (M.Kaiten)
				var/damage = round(usr.tai*2+swordD)
				usr <<output("You attack [M] but their kaiten reflects the damage back at you.","chat")
				M <<output("You reflect [usr]'s attack causing them to hurt themself.","chat")
				usr.health -= damage
				usr.Death(M)
			else
				view()<<output("<font color = blue>[usr]:Tsubaki No Mai!!","chat")
				usr.firing = 1
				usr.haskaguyatsubakinomai += 1
				usr <<output("You attack [M] with Tsubaki No Mai!","chat")
				var/damage = round(usr.tai*2+swordD)
				view() <<output("[usr] hits [M] with Tsubaki No Mai for [damage] damage!","chat")
				M.health -= damage
				M.Death(usr)
				sleep(30)
				usr.firing = 0
				if(usr.Mtai <= usr.cap)
					usr.random = rand(1,6)
					if(random == 5||random==1)
						usr.taiexp += rand(1,10)
						usr.taiup()
						usr.Skills()
					else
						return
				else
					usr.random = rand(1,20)
					if(random == 5||random==1)
						usr.taiexp += rand(1,10)
						usr.taiup()
						usr.Skills()
					else
						return

obj/var/tmp/sunashower=0
obj
	SunaShower
		icon='suna shower.dmi'
		layer = MOB_LAYER+1
		layer = 999999
mob/gaara
	verb
		SunaShower()
			set category = "Ninjutsu"
			set name = "Suna Shigure"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.chakra <= 99999)
				usr<<"You dont have enough chakra!"
				return
			else // If the firing var isn't 1...
				usr.hassunashower += 1
				usr.firing = 1
				view()<<"[usr]: Suna Shigure!"
				var/obj/SunaShower/F = new /obj/SunaShower/
				var/obj/SunaShower/G = new /obj/SunaShower/
				var/obj/SunaShower/H = new /obj/SunaShower/
				var/obj/SunaShower/I = new /obj/SunaShower/
				var/obj/SunaShower/J = new /obj/SunaShower/
				var/obj/SunaShower/L = new /obj/SunaShower/
				var/obj/SunaShower/A = new /obj/SunaShower/
				var/obj/SunaShower/B = new /obj/SunaShower/
				var/obj/SunaShower/M2 = new /obj/SunaShower/
				var/obj/SunaShower/N = new /obj/SunaShower/
				var/obj/SunaShower/O = new /obj/SunaShower/
				var/obj/SunaShower/P = new /obj/SunaShower/
				var/obj/SunaShower/D = new /obj/SunaShower/
				var/obj/SunaShower/E = new /obj/SunaShower/
				var/obj/SunaShower/C = new /obj/SunaShower/
				var/obj/SunaShower/K = new /obj/SunaShower/
				var/obj/SunaShower/Q = new /obj/SunaShower/
				var/obj/SunaShower/R = new /obj/SunaShower/
				var/obj/SunaShower/S = new /obj/SunaShower/
				var/obj/SunaShower/T = new /obj/SunaShower/
				var/obj/SunaShower/W = new /obj/SunaShower/
				var/obj/SunaShower/X = new /obj/SunaShower/
				var/obj/SunaShower/Y = new /obj/SunaShower/
				var/obj/SunaShower/Z = new /obj/SunaShower/
				var/obj/SunaShower/AB = new /obj/SunaShower/
				var/obj/SunaShower/AC = new /obj/SunaShower/
				var/obj/SunaShower/AD = new /obj/SunaShower/
				var/obj/SunaShower/AE = new /obj/SunaShower/
				var/obj/SunaShower/AF = new /obj/SunaShower/
				var/obj/SunaShower/AG = new /obj/SunaShower/
				var/obj/SunaShower/AH = new /obj/SunaShower/
				var/obj/SunaShower/AI = new /obj/SunaShower/
				var/obj/SunaShower/AJ = new /obj/SunaShower/
				var/obj/SunaShower/AK = new /obj/SunaShower/
				var/obj/SunaShower/AL = new /obj/SunaShower/
				var/obj/SunaShower/AM = new /obj/SunaShower/
				var/obj/SunaShower/AN = new /obj/SunaShower/
				var/obj/SunaShower/AO = new /obj/SunaShower/
				var/obj/SunaShower/AP = new /obj/SunaShower/
				var/obj/SunaShower/AQ = new /obj/SunaShower/
				var/obj/SunaShower/AR = new /obj/SunaShower/
				var/obj/SunaShower/AS = new /obj/SunaShower/
				var/obj/SunaShower/AT = new /obj/SunaShower/
				var/obj/SunaShower/AU = new /obj/SunaShower/
				var/obj/SunaShower/AV = new /obj/SunaShower/
				var/obj/SunaShower/AW = new /obj/SunaShower/
				var/obj/SunaShower/AX= new /obj/SunaShower/
				var/obj/SunaShower/AY = new /obj/SunaShower/
				var/obj/SunaShower/AZ = new /obj/SunaShower/
				usr.chakra -= 99998
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.sunashower=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.sunashower=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.sunashower=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.sunashower=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.sunashower=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.sunashower=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.sunashower=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.sunashower=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.sunashower=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.sunashower=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.sunashower=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.sunashower=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.sunashower=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.sunashower=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.sunashower=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.sunashower=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.sunashower=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.sunashower=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.sunashower=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.sunashower=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.sunashower=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.sunashower=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.sunashower=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.sunashower=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.sunashower=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.sunashower=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.sunashower=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.sunashower=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.sunashower=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.sunashower=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.sunashower=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.sunashower=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.sunashower=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.sunashower=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.sunashower=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.sunashower=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.sunashower=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.sunashower=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.sunashower=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.sunashower=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.sunashower=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.sunashower=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.sunashower=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.sunashower=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.sunashower=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.sunashower=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.sunashower=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.sunashower=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.sunashower=1
				flick("rise",A)
				flick("rise",B)
				flick("rise",C)
				flick("rise",D)
				flick("rise",E)
				flick("rise",F)
				flick("rise",G)
				flick("rise",H)
				flick("rise",I)
				flick("rise",J)
				flick("rise",K)
				flick("rise",L)
				flick("rise",M2)
				flick("rise",N)
				flick("rise",O)
				flick("rise",P)
				flick("rise",Q)
				flick("rise",R)
				flick("rise",S)
				flick("rise",T)
				flick("rise",W)
				flick("rise",X)
				flick("rise",Y)
				flick("rise",Z)
				flick("rise",AB)
				flick("rise",AC)
				flick("rise",AD)
				flick("rise",AE)
				flick("rise",AF)
				flick("rise",AG)
				flick("rise",AH)
				flick("rise",AI)
				flick("rise",AJ)
				flick("rise",AK)
				flick("rise",AL)
				flick("rise",AM)
				flick("rise",AN)
				flick("rise",AO)
				flick("rise",AP)
				flick("rise",AQ)
				flick("rise",AR)
				flick("rise",AS)
				flick("rise",AT)
				flick("rise",AU)
				flick("rise",AV)
				flick("rise",AW)
				flick("rise",AX)
				flick("rise",AY)
				flick("rise",AZ)
				for(var/mob/M in oview(3,usr))
					if(M.immortal)
						view()<<"[M] was captured by [usr]'s Suna Shigure"
						M.overlays+='kyuu.dmi'
						M.captured=1
						M.Frozen=1
						sleep(50)
						M.overlays-='kyuu.dmi'
						M.captured=0
						M.Frozen=0
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						return
					if(M.Parmor)
						M.armorhitrate += 7
						view()<<"[M] was captured by [usr]'s Suna Shigure"
						M.overlays+='kyuu.dmi'
						M.captured=1
						M.Frozen=1
						sleep(50)
						M.overlays-='kyuu.dmi'
						M.captured=0
						M.Frozen=0
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						return
					if(M.Sarmor)
						M.armorhitrate += 7
						view()<<"[M] was captured by [usr]'s Suna Shigure"
						M.overlays+='kyuu.dmi'
						M.captured=1
						M.Frozen=1
						sleep(50)
						M.overlays-='kyuu.dmi'
						M.captured=0
						M.Frozen=0
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						return
					view()<<"[M] was captured by [usr]'s Suna Shigure"
					M.overlays+='kyuu.dmi'
					M.captured=1
					M.Frozen=1
					sleep(50)
					var/damage=usr.nin*6
					view()<<"[usr]: Suna Taisou"
					flick("kyuu sousou",M)
					M.overlays-='kyuu.dmi'
					M.overlays-='kyuu.dmi'
					usr.Chakragain()
					M.overlays-='kyuu.dmi'
					M.health-=damage
					M.captured=0
					M.Frozen=0
					usr.firing=0
					if(M.health<=0)
						M.Death(usr)
				sleep(100)
				usr.firing = 0
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)


obj/var/tmp/swamp=0
obj
	Swamp
		icon='swamp yomi numa.dmi'
mob/ToadSage
	verb
		YomiNuma()
			set category = "Ninjutsu"
			set name = "Yomi Numa"
			set desc = "Doton: Yomi Numa (Earth Release: Swamp of the Underworld)"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.chakra <= 99999)
				usr<<"You dont have enough chakra!"
				return
			else // If the firing var isn't 1...
				usr.firing = 1
				view()<<"[usr]: Doton: Yomi Numa (Earth Release: Swamp of the Underworld)!"
				var/obj/Swamp/F = new /obj/Swamp/
				var/obj/Swamp/G = new /obj/Swamp/
				var/obj/Swamp/H = new /obj/Swamp/
				var/obj/Swamp/I = new /obj/Swamp/
				var/obj/Swamp/J = new /obj/Swamp/
				var/obj/Swamp/L = new /obj/Swamp/
				var/obj/Swamp/A = new /obj/Swamp/
				var/obj/Swamp/B = new /obj/Swamp/
				var/obj/Swamp/M2 = new /obj/Swamp/
				var/obj/Swamp/N = new /obj/Swamp/
				var/obj/Swamp/O = new /obj/Swamp/
				var/obj/Swamp/P = new /obj/Swamp/
				var/obj/Swamp/D = new /obj/Swamp/
				var/obj/Swamp/E = new /obj/Swamp/
				var/obj/Swamp/C = new /obj/Swamp/
				var/obj/Swamp/K = new /obj/Swamp/
				var/obj/Swamp/Q = new /obj/Swamp/
				var/obj/Swamp/R = new /obj/Swamp/
				var/obj/Swamp/S = new /obj/Swamp/
				var/obj/Swamp/T = new /obj/Swamp/
				var/obj/Swamp/W = new /obj/Swamp/
				var/obj/Swamp/X = new /obj/Swamp/
				var/obj/Swamp/Y = new /obj/Swamp/
				var/obj/Swamp/Z = new /obj/Swamp/
				var/obj/Swamp/AB = new /obj/Swamp/
				var/obj/Swamp/AC = new /obj/Swamp/
				var/obj/Swamp/AD = new /obj/Swamp/
				var/obj/Swamp/AE = new /obj/Swamp/
				var/obj/Swamp/AF = new /obj/Swamp/
				var/obj/Swamp/AG = new /obj/Swamp/
				var/obj/Swamp/AH = new /obj/Swamp/
				var/obj/Swamp/AI = new /obj/Swamp/
				var/obj/Swamp/AJ = new /obj/Swamp/
				var/obj/Swamp/AK = new /obj/Swamp/
				var/obj/Swamp/AL = new /obj/Swamp/
				var/obj/Swamp/AM = new /obj/Swamp/
				var/obj/Swamp/AN = new /obj/Swamp/
				var/obj/Swamp/AO = new /obj/Swamp/
				var/obj/Swamp/AP = new /obj/Swamp/
				var/obj/Swamp/AQ = new /obj/Swamp/
				var/obj/Swamp/AR = new /obj/Swamp/
				var/obj/Swamp/AS = new /obj/Swamp/
				var/obj/Swamp/AT = new /obj/Swamp/
				var/obj/Swamp/AU = new /obj/Swamp/
				var/obj/Swamp/AV = new /obj/Swamp/
				var/obj/Swamp/AW = new /obj/Swamp/
				var/obj/Swamp/AX= new /obj/Swamp/
				var/obj/Swamp/AY = new /obj/Swamp/
				var/obj/Swamp/AZ = new /obj/Swamp/
				usr.chakra -= 99998
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.swamp=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.swamp=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.swamp=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.swamp=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.swamp=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.swamp=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.swamp=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.swamp=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.swamp=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.swamp=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.swamp=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.swamp=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.swamp=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.swamp=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.swamp=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.swamp=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.swamp=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.swamp=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.swamp=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.swamp=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.swamp=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.swamp=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.swamp=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.swamp=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.swamp=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.swamp=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.swamp=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.swamp=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.swamp=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.swamp=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.swamp=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.swamp=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.swamp=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.swamp=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.swamp=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.swamp=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.swamp=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.swamp=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.swamp=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.swamp=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.swamp=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.swamp=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.swamp=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.swamp=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.swamp=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.swamp=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.swamp=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.swamp=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.swamp=1
				flick("rise",A)
				flick("rise",B)
				flick("rise",C)
				flick("rise",D)
				flick("rise",E)
				flick("rise",F)
				flick("rise",G)
				flick("rise",H)
				flick("rise",I)
				flick("rise",J)
				flick("rise",K)
				flick("rise",L)
				flick("rise",M2)
				flick("rise",N)
				flick("rise",O)
				flick("rise",P)
				flick("rise",Q)
				flick("rise",R)
				flick("rise",S)
				flick("rise",T)
				flick("rise",W)
				flick("rise",X)
				flick("rise",Y)
				flick("rise",Z)
				flick("rise",AB)
				flick("rise",AC)
				flick("rise",AD)
				flick("rise",AE)
				flick("rise",AF)
				flick("rise",AG)
				flick("rise",AH)
				flick("rise",AI)
				flick("rise",AJ)
				flick("rise",AK)
				flick("rise",AL)
				flick("rise",AM)
				flick("rise",AN)
				flick("rise",AO)
				flick("rise",AP)
				flick("rise",AQ)
				flick("rise",AR)
				flick("rise",AS)
				flick("rise",AT)
				flick("rise",AU)
				flick("rise",AV)
				flick("rise",AW)
				flick("rise",AX)
				flick("rise",AY)
				flick("rise",AZ)
				for(var/mob/M in oview(3,usr))
					view()<<"[M] was caught in [usr]'s Doton: Yomi Numa (Earth Release: Swamp of the Underworld)"
					M.Move_Delay = 5.5
					sleep(300)
					M.Move_Delay = M.Savedspeed
				sleep(5)
				usr.firing = 0
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)
				sleep(100)
				usr.firing=0


obj/var/tmp/sandsawarabi=0
obj
	SandSawarabi
		icon='sand sawarabi.dmi'
		layer = MOB_LAYER+1
mob/gaara
	verb
		SandSawarabi()
			set category = "Ninjutsu"
			set name = "Sand Sawarabi No Mai"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.chakra <= 99999)
				usr<<"You dont have enough chakra!"
				return
			else // If the firing var isn't 1...
				usr.hassandsawarabinomai += 1
				usr.firing = 1
				view()<<"[usr]: Sand Sawarabi No Mai!"
				var/obj/SandSawarabi/F = new /obj/SandSawarabi/
				var/obj/SandSawarabi/G = new /obj/SandSawarabi/
				var/obj/SandSawarabi/H = new /obj/SandSawarabi/
				var/obj/SandSawarabi/I = new /obj/SandSawarabi/
				var/obj/SandSawarabi/J = new /obj/SandSawarabi/
				var/obj/SandSawarabi/L = new /obj/SandSawarabi/
				var/obj/SandSawarabi/A = new /obj/SandSawarabi/
				var/obj/SandSawarabi/B = new /obj/SandSawarabi/
				var/obj/SandSawarabi/M2 = new /obj/SandSawarabi/
				var/obj/SandSawarabi/N = new /obj/SandSawarabi/
				var/obj/SandSawarabi/O = new /obj/SandSawarabi/
				var/obj/SandSawarabi/P = new /obj/SandSawarabi/
				var/obj/SandSawarabi/D = new /obj/SandSawarabi/
				var/obj/SandSawarabi/E = new /obj/SandSawarabi/
				var/obj/SandSawarabi/C = new /obj/SandSawarabi/
				var/obj/SandSawarabi/K = new /obj/SandSawarabi/
				var/obj/SandSawarabi/Q = new /obj/SandSawarabi/
				var/obj/SandSawarabi/R = new /obj/SandSawarabi/
				var/obj/SandSawarabi/S = new /obj/SandSawarabi/
				var/obj/SandSawarabi/T = new /obj/SandSawarabi/
				var/obj/SandSawarabi/W = new /obj/SandSawarabi/
				var/obj/SandSawarabi/X = new /obj/SandSawarabi/
				var/obj/SandSawarabi/Y = new /obj/SandSawarabi/
				var/obj/SandSawarabi/Z = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AB = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AC = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AD = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AE = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AF = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AG = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AH = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AI = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AJ = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AK = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AL = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AM = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AN = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AO = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AP = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AQ = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AR = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AS = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AT = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AU = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AV = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AW = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AX= new /obj/SandSawarabi/
				var/obj/SandSawarabi/AY = new /obj/SandSawarabi/
				var/obj/SandSawarabi/AZ = new /obj/SandSawarabi/
				usr.chakra -= 99998
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.sandsawarabi=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.sandsawarabi=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.sandsawarabi=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.sandsawarabi=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.sandsawarabi=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.sandsawarabi=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.sandsawarabi=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.sandsawarabi=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.sandsawarabi=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.sandsawarabi=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.sandsawarabi=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.sandsawarabi=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.sandsawarabi=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.sandsawarabi=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.sandsawarabi=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.sandsawarabi=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.sandsawarabi=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.sandsawarabi=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.sandsawarabi=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.sandsawarabi=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.sandsawarabi=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.sandsawarabi=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.sandsawarabi=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.sandsawarabi=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.sandsawarabi=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.sandsawarabi=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.sandsawarabi=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.sandsawarabi=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.sandsawarabi=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.sandsawarabi=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.sandsawarabi=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.sandsawarabi=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.sandsawarabi=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.sandsawarabi=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.sandsawarabi=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.sandsawarabi=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.sandsawarabi=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.sandsawarabi=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.sandsawarabi=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.sandsawarabi=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.sandsawarabi=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.sandsawarabi=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.sandsawarabi=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.sandsawarabi=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.sandsawarabi=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.sandsawarabi=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.sandsawarabi=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.sandsawarabi=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.sandsawarabi=1
				flick("rise",A)
				flick("rise",B)
				flick("rise",C)
				flick("rise",D)
				flick("rise",E)
				flick("rise",F)
				flick("rise",G)
				flick("rise",H)
				flick("rise",I)
				flick("rise",J)
				flick("rise",K)
				flick("rise",L)
				flick("rise",M2)
				flick("rise",N)
				flick("rise",O)
				flick("rise",P)
				flick("rise",Q)
				flick("rise",R)
				flick("rise",S)
				flick("rise",T)
				flick("rise",W)
				flick("rise",X)
				flick("rise",Y)
				flick("rise",Z)
				flick("rise",AB)
				flick("rise",AC)
				flick("rise",AD)
				flick("rise",AE)
				flick("rise",AF)
				flick("rise",AG)
				flick("rise",AH)
				flick("rise",AI)
				flick("rise",AJ)
				flick("rise",AK)
				flick("rise",AL)
				flick("rise",AM)
				flick("rise",AN)
				flick("rise",AO)
				flick("rise",AP)
				flick("rise",AQ)
				flick("rise",AR)
				flick("rise",AS)
				flick("rise",AT)
				flick("rise",AU)
				flick("rise",AV)
				flick("rise",AW)
				flick("rise",AX)
				flick("rise",AY)
				flick("rise",AZ)
				for(var/mob/M in oview(3,usr))
					if(M.immortal)
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					if(M.Parmor)
						M.armorhitrate += 6
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					if(M.Sarmor)
						M.armorhitrate += 6
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					var/damage=round(usr.tai*5)
					view()<<"[M] has taken [damage] damage from [usr]'s Sand Sawarabi No Mai"
					M.health-=damage
					if(M.health<=0)
						M.Death(usr)
				sleep(100)
				usr.firing = 0
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)
				sleep(100)
				usr.firing=0

obj/var/tmp/SuitonSummmoning=0
obj
	SuitonSummmoning
		icon='suiton summoning.dmi'
		density = 0
mob/suiton
	verb
		SuitonSummmoning()
			set category = "Ninjutsu"
			set name = "Suiton Summoning"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.usedwatersummoning)
				usr<<"Your must wait the cooldown time to use again"
				return
			if(usr.chakra <= 99999)
				usr<<"You dont have enough chakra!"
				return
			else // If the firing var isn't 1...
				usr.usedwatersummoning = 1
				usr.onwater=1
				view()<<"[usr]: Suiton Summoning!"
				var/obj/SuitonSummmoning/F = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/G = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/H = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/I = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/J = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/L = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/A = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/B = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/M2 = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/N = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/O = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/P = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/D = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/E = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/C = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/K = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/Q = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/R = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/S = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/T = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/W = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/X = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/Y = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/Z = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AB = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AC = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AD = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AE = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AF = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AG = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AH = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AI = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AJ = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AK = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AL = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AM = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AN = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AO = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AP = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AQ = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AR = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AS = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AT = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AU = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AV = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AW = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AX= new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AY = new /obj/SuitonSummmoning/
				var/obj/SuitonSummmoning/AZ = new /obj/SuitonSummmoning/
				usr.chakra -= 99998
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.SuitonSummmoning=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.SuitonSummmoning=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.SuitonSummmoning=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.SuitonSummmoning=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.SuitonSummmoning=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.SuitonSummmoning=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.SuitonSummmoning=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.SuitonSummmoning=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.SuitonSummmoning=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.SuitonSummmoning=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.SuitonSummmoning=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.SuitonSummmoning=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.SuitonSummmoning=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.SuitonSummmoning=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.SuitonSummmoning=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.SuitonSummmoning=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.SuitonSummmoning=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.SuitonSummmoning=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.SuitonSummmoning=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.SuitonSummmoning=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.SuitonSummmoning=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.SuitonSummmoning=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.SuitonSummmoning=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.SuitonSummmoning=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.SuitonSummmoning=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.SuitonSummmoning=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.SuitonSummmoning=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.SuitonSummmoning=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.SuitonSummmoning=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.SuitonSummmoning=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.SuitonSummmoning=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.SuitonSummmoning=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.SuitonSummmoning=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.SuitonSummmoning=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.SuitonSummmoning=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.SuitonSummmoning=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.SuitonSummmoning=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.SuitonSummmoning=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.SuitonSummmoning=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.SuitonSummmoning=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.SuitonSummmoning=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.SuitonSummmoning=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.SuitonSummmoning=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.SuitonSummmoning=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.SuitonSummmoning=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.SuitonSummmoning=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.SuitonSummmoning=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.SuitonSummmoning=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.SuitonSummmoning=1
				flick("rise",A)
				flick("rise",B)
				flick("rise",C)
				flick("rise",D)
				flick("rise",E)
				flick("rise",F)
				flick("rise",G)
				flick("rise",H)
				flick("rise",I)
				flick("rise",J)
				flick("rise",K)
				flick("rise",L)
				flick("rise",M2)
				flick("rise",N)
				flick("rise",O)
				flick("rise",P)
				flick("rise",Q)
				flick("rise",R)
				flick("rise",S)
				flick("rise",T)
				flick("rise",W)
				flick("rise",X)
				flick("rise",Y)
				flick("rise",Z)
				flick("rise",AB)
				flick("rise",AC)
				flick("rise",AD)
				flick("rise",AE)
				flick("rise",AF)
				flick("rise",AG)
				flick("rise",AH)
				flick("rise",AI)
				flick("rise",AJ)
				flick("rise",AK)
				flick("rise",AL)
				flick("rise",AM)
				flick("rise",AN)
				flick("rise",AO)
				flick("rise",AP)
				flick("rise",AQ)
				flick("rise",AR)
				flick("rise",AS)
				flick("rise",AT)
				flick("rise",AU)
				flick("rise",AV)
				flick("rise",AW)
				flick("rise",AX)
				flick("rise",AY)
				flick("rise",AZ)
				sleep(600)
				usr.onwater=0
				usr.firing = 0
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)
				sleep(200)
				usr.usedwatersummoning=0


obj/var/tmp/sawarabi=0
obj
	Sawarabi
		icon='sawarabi.dmi'
		icon_state="1"
		layer = MOB_LAYER+1
obj
	Sawarabi2
		icon='sawarabi.dmi'
		icon_state="2"
		layer = MOB_LAYER+1
obj
	Sawarabi3
		icon='sawarabi.dmi'
		icon_state="3"
		layer = MOB_LAYER+1
obj
	Sawarabi4
		icon='sawarabi.dmi'
		icon_state="4"
		layer = MOB_LAYER+1
obj
	Sawarabi5
		icon='sawarabi.dmi'
		icon_state="5"
		layer = MOB_LAYER+1
obj
	Sawarabi6
		icon='sawarabi.dmi'
		icon_state="6"
		layer = MOB_LAYER+1
obj
	Sawarabi7
		icon='sawarabi.dmi'
		icon_state="7"
		layer = MOB_LAYER+1
obj
	Sawarabi8
		icon='sawarabi.dmi'
		icon_state="8"
		layer = MOB_LAYER+1
mob/kaguyajutsu
	verb
		Sawarabi()
			set category = "Taijutsu"
			set name = "Dance of the Pines(Sawarabi)"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.Clan=="Kaguya (Diseased)")
				usr.health -= usr.tai*2
			if(usr.chakra <= 9999)
				usr<<output("You dont have enough chakra!","chat")
				return
			else // If the firing var isn't 1...
				usr.haskaguyasawarabi += 1
				usr.firing = 1
				view()<<output("[usr]: Sawarabi No Mai!","chat")
				var/obj/Sawarabi/F = new /obj/Sawarabi/
				var/obj/Sawarabi2/G = new /obj/Sawarabi2/
				var/obj/Sawarabi3/H = new /obj/Sawarabi3/
				var/obj/Sawarabi4/I = new /obj/Sawarabi4/
				var/obj/Sawarabi5/J = new /obj/Sawarabi5/
				var/obj/Sawarabi6/L = new /obj/Sawarabi6/
				var/obj/Sawarabi7/A = new /obj/Sawarabi7/
				var/obj/Sawarabi8/B = new /obj/Sawarabi8/
				var/obj/Sawarabi/M2 = new /obj/Sawarabi/
				var/obj/Sawarabi2/N = new /obj/Sawarabi2/
				var/obj/Sawarabi3/O = new /obj/Sawarabi3/
				var/obj/Sawarabi4/P = new /obj/Sawarabi4/
				var/obj/Sawarabi5/D = new /obj/Sawarabi5/
				var/obj/Sawarabi6/E = new /obj/Sawarabi6/
				var/obj/Sawarabi7/C = new /obj/Sawarabi7/
				var/obj/Sawarabi8/K = new /obj/Sawarabi8/
				var/obj/Sawarabi/Q = new /obj/Sawarabi/
				var/obj/Sawarabi2/R = new /obj/Sawarabi2/
				var/obj/Sawarabi3/S = new /obj/Sawarabi3/
				var/obj/Sawarabi4/T = new /obj/Sawarabi4/
				var/obj/Sawarabi5/W = new /obj/Sawarabi5/
				var/obj/Sawarabi6/X = new /obj/Sawarabi6/
				var/obj/Sawarabi7/Y = new /obj/Sawarabi7/
				var/obj/Sawarabi8/Z = new /obj/Sawarabi8/
				var/obj/Sawarabi/AB = new /obj/Sawarabi/
				var/obj/Sawarabi2/AC = new /obj/Sawarabi2/
				var/obj/Sawarabi3/AD = new /obj/Sawarabi3/
				var/obj/Sawarabi4/AE = new /obj/Sawarabi4/
				var/obj/Sawarabi5/AF = new /obj/Sawarabi5/
				var/obj/Sawarabi6/AG = new /obj/Sawarabi6/
				var/obj/Sawarabi7/AH = new /obj/Sawarabi7/
				var/obj/Sawarabi8/AI = new /obj/Sawarabi8/
				var/obj/Sawarabi/AJ = new /obj/Sawarabi/
				var/obj/Sawarabi2/AK = new /obj/Sawarabi2/
				var/obj/Sawarabi3/AL = new /obj/Sawarabi3/
				var/obj/Sawarabi4/AM = new /obj/Sawarabi4/
				var/obj/Sawarabi5/AN = new /obj/Sawarabi5/
				var/obj/Sawarabi6/AO = new /obj/Sawarabi6/
				var/obj/Sawarabi7/AP = new /obj/Sawarabi7/
				var/obj/Sawarabi8/AQ = new /obj/Sawarabi8/
				var/obj/Sawarabi/AR = new /obj/Sawarabi/
				var/obj/Sawarabi2/AS = new /obj/Sawarabi2/
				var/obj/Sawarabi3/AT = new /obj/Sawarabi3/
				var/obj/Sawarabi4/AU = new /obj/Sawarabi4/
				var/obj/Sawarabi5/AV = new /obj/Sawarabi5/
				var/obj/Sawarabi6/AW = new /obj/Sawarabi6/
				var/obj/Sawarabi7/AX= new /obj/Sawarabi7/
				var/obj/Sawarabi8/AY = new /obj/Sawarabi8/
				var/obj/Sawarabi/AZ = new /obj/Sawarabi/
				usr.chakra -= 10000
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.sawarabi=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.sawarabi=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.sawarabi=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.sawarabi=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.sawarabi=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.sawarabi=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.sawarabi=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.sawarabi=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.sawarabi=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.sawarabi=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.sawarabi=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.sawarabi=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.sawarabi=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.sawarabi=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.sawarabi=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.sawarabi=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.sawarabi=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.sawarabi=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.sawarabi=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.sawarabi=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.sawarabi=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.sawarabi=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.sawarabi=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.sawarabi=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.sawarabi=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.sawarabi=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.sawarabi=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.sawarabi=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.sawarabi=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.sawarabi=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.sawarabi=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.sawarabi=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.sawarabi=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.sawarabi=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.sawarabi=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.sawarabi=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.sawarabi=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.sawarabi=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.sawarabi=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.sawarabi=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.sawarabi=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.sawarabi=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.sawarabi=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.sawarabi=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.sawarabi=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.sawarabi=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.sawarabi=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.sawarabi=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.sawarabi=1
				flick("rise",A)
				flick("rise",B)
				flick("rise",C)
				flick("rise",D)
				flick("rise",E)
				flick("rise",F)
				flick("rise",G)
				flick("rise",H)
				flick("rise",I)
				flick("rise",J)
				flick("rise",K)
				flick("rise",L)
				flick("rise",M2)
				flick("rise",N)
				flick("rise",O)
				flick("rise",P)
				flick("rise",Q)
				flick("rise",R)
				flick("rise",S)
				flick("rise",T)
				flick("rise",W)
				flick("rise",X)
				flick("rise",Y)
				flick("rise",Z)
				flick("rise",AB)
				flick("rise",AC)
				flick("rise",AD)
				flick("rise",AE)
				flick("rise",AF)
				flick("rise",AG)
				flick("rise",AH)
				flick("rise",AI)
				flick("rise",AJ)
				flick("rise",AK)
				flick("rise",AL)
				flick("rise",AM)
				flick("rise",AN)
				flick("rise",AO)
				flick("rise",AP)
				flick("rise",AQ)
				flick("rise",AR)
				flick("rise",AS)
				flick("rise",AT)
				flick("rise",AU)
				flick("rise",AV)
				flick("rise",AW)
				flick("rise",AX)
				flick("rise",AY)
				flick("rise",AZ)
				for(var/mob/M in oview(3,usr))
					if(M.immortal)
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					if(M.Parmor)
						M.armorhitrate += 7
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					if(M.Sarmor)
						M.armorhitrate += 7
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					var/damage=round(usr.tai*15)
					view()<<output("[M] has taken [damage] damage from [usr]'s Sawarabi No Mai","chat")
					M.health-=damage
					if(M.health<=0)
						M.Death(usr)
				sleep(100)
				usr.firing = 0
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)
				sleep(100)
				usr.firing=0

obj/var/tmp/kirin=0
obj
	Kirin
		icon='kirin.dmi'
		layer = MOB_LAYER+1
mob/uchiha
	verb
		Kirin()
			set category = "Ninjutsu"
			set name = "Chidori Nagashi"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.chakra <= 99999)
				usr<<"You dont have enough chakra!"
				return
			else // If the firing var isn't 1...
				usr.hasuchihakirin += 1
				usr.firing = 1
				view()<<"[usr]: Chidori Nagashi!"
				var/obj/Kirin/F = new /obj/Kirin/
				var/obj/Kirin/G = new /obj/Kirin/
				var/obj/Kirin/H = new /obj/Kirin/
				var/obj/Kirin/I = new /obj/Kirin/
				var/obj/Kirin/J = new /obj/Kirin/
				var/obj/Kirin/L = new /obj/Kirin/
				var/obj/Kirin/A = new /obj/Kirin/
				var/obj/Kirin/B = new /obj/Kirin/
				var/obj/Kirin/M2 = new /obj/Kirin/
				var/obj/Kirin/N = new /obj/Kirin/
				var/obj/Kirin/O = new /obj/Kirin/
				var/obj/Kirin/P = new /obj/Kirin/
				var/obj/Kirin/D = new /obj/Kirin/
				var/obj/Kirin/E = new /obj/Kirin/
				var/obj/Kirin/C = new /obj/Kirin/
				var/obj/Kirin/K = new /obj/Kirin/
				var/obj/Kirin/Q = new /obj/Kirin/
				var/obj/Kirin/R = new /obj/Kirin/
				var/obj/Kirin/S = new /obj/Kirin/
				var/obj/Kirin/T = new /obj/Kirin/
				var/obj/Kirin/W = new /obj/Kirin/
				var/obj/Kirin/X = new /obj/Kirin/
				var/obj/Kirin/Y = new /obj/Kirin/
				var/obj/Kirin/Z = new /obj/Kirin/
				var/obj/Kirin/AB = new /obj/Kirin/
				var/obj/Kirin/AC = new /obj/Kirin/
				var/obj/Kirin/AD = new /obj/Kirin/
				var/obj/Kirin/AE = new /obj/Kirin/
				var/obj/Kirin/AF = new /obj/Kirin/
				var/obj/Kirin/AG = new /obj/Kirin/
				var/obj/Kirin/AH = new /obj/Kirin/
				var/obj/Kirin/AI = new /obj/Kirin/
				var/obj/Kirin/AJ = new /obj/Kirin/
				var/obj/Kirin/AK = new /obj/Kirin/
				var/obj/Kirin/AL = new /obj/Kirin/
				var/obj/Kirin/AM = new /obj/Kirin/
				var/obj/Kirin/AN = new /obj/Kirin/
				var/obj/Kirin/AO = new /obj/Kirin/
				var/obj/Kirin/AP = new /obj/Kirin/
				var/obj/Kirin/AQ = new /obj/Kirin/
				var/obj/Kirin/AR = new /obj/Kirin/
				var/obj/Kirin/AS = new /obj/Kirin/
				var/obj/Kirin/AT = new /obj/Kirin/
				var/obj/Kirin/AU = new /obj/Kirin/
				var/obj/Kirin/AV = new /obj/Kirin/
				var/obj/Kirin/AW = new /obj/Kirin/
				var/obj/Kirin/AX= new /obj/Kirin/
				var/obj/Kirin/AY = new /obj/Kirin/
				var/obj/Kirin/AZ = new /obj/Kirin/
				usr.chakra -= 99998
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.kirin=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.kirin=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.kirin=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.kirin=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.kirin=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.kirin=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.kirin=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.kirin=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.kirin=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.kirin=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.kirin=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.kirin=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.kirin=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.kirin=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.kirin=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.kirin=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.kirin=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.kirin=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.kirin=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.kirin=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.kirin=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.kirin=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.kirin=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.kirin=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.kirin=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.kirin=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.kirin=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.kirin=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.kirin=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.kirin=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.kirin=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.kirin=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.kirin=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.kirin=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.kirin=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.kirin=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.kirin=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.kirin=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.kirin=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.kirin=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.kirin=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.kirin=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.kirin=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.kirin=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.kirin=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.kirin=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.kirin=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.kirin=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.kirin=1
				for(var/mob/M in oview(3,usr))
					if(M.immortal)
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					if(M.Parmor)
						M.armorhitrate += 5
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					if(M.Sarmor)
						M.armorhitrate += 5
						sleep(100)
						usr.firing = 0
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						sleep(100)
						usr.firing=0
						return
					var/damage=round(usr.tai*5)
					view()<<"[M] has taken [damage] damage from [usr]'s Chidori Nagashi"
					M.health-=damage
					if(M.health<=0)
						M.Death(usr)
				sleep(100)
				usr.firing = 0
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)
				sleep(100)
				usr.firing=0

mob/kaguyajutsu
	verb
		TeshiSendan()
			set category = "Taijutsu"
			set name = "Dance of the Willows(Teshi Sendan)"
			if (usr.ingat)
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if(usr.Clan=="Kaguya (Diseased)")
				usr.health -= usr.tai*2
			if(usr.firing)
				return
			if(usr.chakra <= 15)
				usr<<output("You dont have enough rocks!","chat")
				return
			else // If the firing var isn't 1...
				usr.chakra -= 15
				usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
				usr.DDD += 1
				usr.haskaguyateshisendan += 1
				view()<<output("<font color = blue>[usr]:Teshi Sendan","chat")
				var/obj/TeshiSendan/K = new /obj/TeshiSendan
				K.loc = usr.loc
				K.tai=usr.tai
				K.dir = usr.dir
				K.Move_Delay=2
				K.name="[usr]"
				K.Gowner=usr
				walk(K,usr.dir)
				if (target == null)
					del(K)
				if(usr.Mnin <= usr.cap)
					usr.random = rand(1,6)
					if(random == 5||random==1)
						usr.taiexp += rand(1,10)
						usr.taiup()
						usr.Skills()
				else
					usr.random = rand(1,20)
					if(random == 5||random==1)
						usr.taiexp += rand(1,10)
						usr.taiup()
						usr.Skills()
				sleep(45)
				del(K)
				sleep(10)
				usr.firing = 0

mob/jutsu
	verb
		Chidori()
			set category = "Ninjutsu"
			set name = "Chidori"
			set desc = "One Thousand Birds"
			usr.Handseals()
			if (usr.ingat)
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if (usr.sphere)
				return
			if(usr.inso)
				return
			if (usr.firing)
				return
			if(Chidorion)
				usr <<output("Your already using Chidori!","chat")
				return
			if(!usr.handseals)

				return
			else
				var/damage = input("How much chakra would you like to put in?")as num
				if(usr.ChidoriU >= 30)
					if(damage <= 4999)
						usr<<output("You must put at least 5000 chakra into it!!","chat")
						return
					if(damage >= usr.chakra)
						usr<<output("You must put less then your current chakra!!","chat")
						return
					else
						view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#4682b4>C</FONT><FONT COLOR=#6f97b8>h</FONT><FONT COLOR=#98acbd>i</FONT><FONT COLOR=#c0c0c0>d</FONT><FONT COLOR=#a1abc9>o</FONT><FONT COLOR=#8195d1>r</FONT><FONT COLOR=#617fda>i</FONT><FONT COLOR=#4169e1>!</FONT>","chat")
						usr.ChidoriU += 1
						usr.hasuchihachidori += 1
						usr.chakra -= damage
						usr.ChidoriD = damage*1.4
						usr.Chakragain()
						usr.Chidorion = 1
						usr.firing = 1
						usr.overlays += 'Chidori.dmi'
						usr.icon_state = "run"
						RD
							if(!usr.battlingRC)
								ChidoriD -= rand(1000,2000)
							if(usr.ChidoriD <= 1)
								usr << "Your Chidori runs out of energy"
								usr.ChidoriD = 0
								usr.overlays -= 'Chidori.dmi'
								usr.overlays -= 'Chidori.dmi'
								usr.overlays -= 'Chidori.dmi'
								usr.overlays -= 'Chidori.dmi'
								usr.Chidorion = 0
								usr.firing = 0
								return
							else
								sleep(6)
								goto RD
				else
					usr.random = rand (1,3)
					if(usr.random == 1||usr.random == 2)
						if(damage <= 4999)
							usr<<output("You must put at least 5000 chakra into it!!","chat")
							return
						if(damage >= usr.chakra)
							usr<<output("You must put less then your current chakra!!","chat")
							return
						else
							view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#4682b4>C</FONT><FONT COLOR=#6f97b8>h</FONT><FONT COLOR=#98acbd>i</FONT><FONT COLOR=#c0c0c0>d</FONT><FONT COLOR=#a1abc9>o</FONT><FONT COLOR=#8195d1>r</FONT><FONT COLOR=#617fda>i</FONT><FONT COLOR=#4169e1>!</FONT>","chat")
							usr.Chidorion = 1
							usr.ChidoriU += 1
							usr.hasuchihachidori += 1
							usr.chakra -= damage
							usr.Chakragain()
							usr.ChidoriD = damage*1.5
							usr.firing = 1
							usr.overlays += 'Chidori.dmi'
							usr.icon_state = "run"
							RD
								if(!usr.battlingRC)
									ChidoriD -= rand(1000,2000)
								if(usr.ChidoriD <= 1&&!usr.battlingRC)
									usr << "Your Chidori runs out of energy"
									usr.ChidoriD = 0
									usr.Chidorion = 0
									usr.overlays -= 'Chidori.dmi'
									usr.overlays -= 'Chidori.dmi'
									usr.overlays -= 'Chidori.dmi'
									usr.overlays -= 'Chidori.dmi'
									usr.overlays -= 'Chidori.dmi'
									usr.firing = 0
									return
								else
									sleep(6)
									goto RD
					else
						usr<<output("You fail to use Chidori!","chat")
						usr.chakra -= damage
						return
mob/jutsu
	verb
		Dark_Chidori()
			set category = "Ninjutsu"
			set name = "Dark Chidori"
			usr.Handseals()
			if (usr.ingat)
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if (usr.sphere)
				return
			if(usr.inso)
				return
			if (usr.firing)
				return
			if(Dark_Chidorion)
				usr <<"Your already using Dark Chidori!"
				return
			if(!usr.handseals)

				return
			else
				var/damage = input("How much chakra would you like to put in?")as num
				if(usr.Dark_ChidoriU >= 30)
					if(damage <= 4999)
						usr<<output("You must put at least 5000 chakra into it!!","chat")
						return
					if(damage >= usr.chakra)
						usr<<output("You must put less then your current chakra!!","chat")
						return
					else
						view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#4682b4>C</FONT><FONT COLOR=#6f97b8>h</FONT><FONT COLOR=#98acbd>i</FONT><FONT COLOR=#c0c0c0>d</FONT><FONT COLOR=#a1abc9>o</FONT><FONT COLOR=#8195d1>r</FONT><FONT COLOR=#617fda>i</FONT><FONT COLOR=#4169e1>!</FONT>","chat")
						usr.Dark_ChidoriU += 1
						usr.chakra -= damage
						usr.hasuchihadarkchidori += 1
						usr.ChidoriD = damage*3.4
						usr.Chakragain()
						usr.Chidorion = 1
						usr.firing = 1
						usr.overlays += 'Dark Chidori.dmi'
						usr.icon_state = "run"
						RD
							if(!usr.battlingRC)
								ChidoriD -= rand(1000,2000)
							if(usr.ChidoriD <= 1)
								usr << output("Your Dark Chidori runs out of energy","chat")
								usr.ChidoriD = 0
								usr.overlays -= 'Dark Chidori.dmi'
								usr.overlays -= 'Dark Chidori.dmi'
								usr.overlays -= 'Dark Chidori.dmi'
								usr.overlays -= 'Dark Chidori.dmi'
								usr.Chidorion = 0
								usr.firing = 0
								return
							else
								sleep(6)
								goto RD
				else
					usr.random = rand (1,3)
					if(usr.random == 1||usr.random == 2)
						if(damage <= 4999)
							usr<<output("You must put at least 5000 chakra into it!!","chat")
							return
						if(damage >= usr.chakra)
							usr<<output("You must put less then your current chakra!!","chat")
							return
						else
							view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#4682b4>Dark C</FONT><FONT COLOR=#6f97b8>h</FONT><FONT COLOR=#98acbd>i</FONT><FONT COLOR=#c0c0c0>d</FONT><FONT COLOR=#a1abc9>o</FONT><FONT COLOR=#8195d1>r</FONT><FONT COLOR=#617fda>i</FONT><FONT COLOR=#4169e1>!</FONT>","chat")
							usr.Chidorion = 1
							usr.Dark_ChidoriU += 1
							usr.hasuchihadarkchidori += 1
							usr.chakra -= damage
							usr.Chakragain()
							usr.ChidoriD = damage*3.5
							usr.firing = 1
							usr.overlays += 'Dark Chidori.dmi'
							usr.icon_state = "run"
							RD
								if(!usr.battlingRC)
									ChidoriD -= rand(1000,2000)
								if(usr.ChidoriD <= 1&&!usr.battlingRC)
									usr << "Your Dark Chidori runs out of energy"
									usr.ChidoriD = 0
									usr.Chidorion = 0
									usr.overlays -= 'Dark Chidori.dmi'
									usr.overlays -= 'Dark Chidori.dmi'
									usr.overlays -= 'Dark Chidori.dmi'
									usr.overlays -= 'Dark Chidori.dmi'
									usr.overlays -= 'Dark Chidori.dmi'
									usr.firing = 0
									return
								else
									sleep(6)
									goto RD
					else
						usr<<output("You fail to use Dark Chidori!","chat")
						usr.chakra -= damage
						return

mob/jutsu
	verb
		Raikiri()
			set category = "Ninjutsu"
			set name = "Raikiri"
			set desc = "Raikiri:One Thousand Birds"
			usr.Handseals()
			if (usr.ingat)
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if (usr.sphere)
				return
			if(usr.inso)
				return
			if (usr.firing)
				return
			if(Chidorion)
				usr <<output("Your already using Chidori!","chat")
				return
			if(!usr.handseals)

				return
			else
				var/damage = input("How much chakra would you like to put in?")as num
				if(usr.RaikiriU >= 30)
					if(damage <= 4999)
						usr<<output("You must put at least 5000 chakra into it!!","chat")
						return
					if(damage >= usr.chakra)
						usr<<output("You must put less then your current chakra!!","chat")
						return
					else
						view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#4682b4>R</FONT><FONT COLOR=#6f97b8>a</FONT><FONT COLOR=#98acbd>i</FONT><FONT COLOR=#c0c0c0>k</FONT><FONT COLOR=#a1abc9>i</FONT><FONT COLOR=#8195d1>r</FONT><FONT COLOR=#617fda>i</FONT><FONT COLOR=#4169e1>!</FONT>","chat")
						usr.RaikiriU += 1
						usr.hasuchihachidori += 1
						usr.chakra -= damage
						usr.ChidoriD = damage*1.9
						usr.Chakragain()
						usr.Chidorion = 1
						usr.firing = 1
						usr.overlays += 'Raikiri.dmi'
						usr.icon_state = "run"
						RD
							if(!usr.battlingRC)
								ChidoriD -= rand(1000,2000)
							if(usr.ChidoriD <= 1)
								usr << "Your Chidori runs out of energy"
								usr.ChidoriD = 0
								usr.overlays -= 'Raikiri.dmi'
								usr.overlays -= 'Raikiri.dmi'
								usr.overlays -= 'Raikiri.dmi'
								usr.overlays -= 'Raikiri.dmi'
								usr.Chidorion = 0
								usr.firing = 0
								return
							else
								sleep(6)
								goto RD
				else
					usr.random = rand (1,3)
					if(usr.random == 1||usr.random == 2)
						if(damage <= 4999)
							usr<<output("You must put at least 5000 chakra into it!!","chat")
							return
						if(damage >= usr.chakra)
							usr<<output("You must put less then your current chakra!!","chat")
							return
						else
							view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#4682b4>R</FONT><FONT COLOR=#6f97b8>a</FONT><FONT COLOR=#98acbd>i</FONT><FONT COLOR=#c0c0c0>k</FONT><FONT COLOR=#a1abc9>i</FONT><FONT COLOR=#8195d1>r</FONT><FONT COLOR=#617fda>i</FONT><FONT COLOR=#4169e1>!</FONT>","chat")
							usr.Chidorion = 1
							usr.RaikiriU += 1
							usr.hasuchihachidori += 1
							usr.chakra -= damage
							usr.Chakragain()
							usr.ChidoriD = damage*2.2
							usr.firing = 1
							usr.overlays += 'Raikiri.dmi'
							usr.icon_state = "run"
							RD
								if(!usr.battlingRC)
									ChidoriD -= rand(1000,2000)
								if(usr.ChidoriD <= 1&&!usr.battlingRC)
									usr << "Your Chidori runs out of energy"
									usr.ChidoriD = 0
									usr.Chidorion = 0
									usr.overlays -= 'Raikiri.dmi'
									usr.overlays -= 'Raikiri.dmi'
									usr.overlays -= 'Raikiri.dmi'
									usr.overlays -= 'Raikiri.dmi'
									usr.overlays -= 'Raikiri.dmi'
									usr.firing = 0
									return
								else
									sleep(6)
									goto RD
					else
						usr<<output("You fail to use Raikiri!","chat")
						usr.chakra -= damage
						return

mob/jutsu
	verb
		DoubleRaikiri()
			set category = "Ninjutsu"
			set name = "Double Hit Thrust"
			set desc = "Raikiri:Double Hit Thrust"
			usr.Handseals()
			if (usr.ingat)
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if (usr.sphere)
				return
			if(usr.inso)
				return
			if (usr.firing)
				return
			if(Chidorion)
				usr <<output("Your already using Chidori!","chat")
				return
			if(!usr.handseals)

				return
			else
				var/damage = input("How much chakra would you like to put in?")as num
				if(usr.DoubleHitThrustU >= 30)
					if(damage <= 4999)
						usr<<output("You must put at least 5000 chakra into it!!","chat")
						return
					if(damage >= usr.chakra)
						usr<<output("You must put less then your current chakra!!","chat")
						return
					else
						view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#4682b4>R</FONT><FONT COLOR=#6f97b8>a</FONT><FONT COLOR=#98acbd>i</FONT><FONT COLOR=#c0c0c0>k</FONT><FONT COLOR=#a1abc9>i</FONT><FONT COLOR=#8195d1>r</FONT><FONT COLOR=#617fda>i: Double Hit Thrust</FONT><FONT COLOR=#4169e1>!</FONT>","chat")
						usr.DoubleHitThrustU += 1
						usr.hasuchihachidori += 1
						usr.chakra -= damage
						usr.ChidoriD = damage*3.9
						usr.Chakragain()
						usr.Chidorion = 1
						usr.firing = 1
						usr.overlays += 'Double Hit Thrust.dmi'
						usr.icon_state = "run"
						RD
							if(!usr.battlingRC)
								ChidoriD -= rand(1000,2000)
							if(usr.ChidoriD <= 1)
								usr << "Your Chidori runs out of energy"
								usr.ChidoriD = 0
								usr.overlays -= 'Double Hit Thrust.dmi'
								usr.overlays -= 'Double Hit Thrust.dmi'
								usr.overlays -= 'Double Hit Thrust.dmi'
								usr.overlays -= 'Double Hit Thrust.dmi'
								usr.Chidorion = 0
								usr.firing = 0
								return
							else
								sleep(6)
								goto RD
				else
					usr.random = rand (1,3)
					if(usr.random == 1||usr.random == 2)
						if(damage <= 4999)
							usr<<output("You must put at least 5000 chakra into it!!","chat")
							return
						if(damage >= usr.chakra)
							usr<<output("You must put less then your current chakra!!","chat")
							return
						else
							view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#4682b4>R</FONT><FONT COLOR=#6f97b8>a</FONT><FONT COLOR=#98acbd>i</FONT><FONT COLOR=#c0c0c0>k</FONT><FONT COLOR=#a1abc9>i</FONT><FONT COLOR=#8195d1>r</FONT><FONT COLOR=#617fda>i: Double Hit Thrust</FONT><FONT COLOR=#4169e1>!</FONT>","chat")
							usr.Chidorion = 1
							usr.DoubleHitThrustU += 1
							usr.hasuchihachidori += 1
							usr.chakra -= damage
							usr.Chakragain()
							usr.ChidoriD = damage*3.2
							usr.firing = 1
							usr.overlays += 'Double Hit Thrust.dmi'
							usr.icon_state = "run"
							RD
								if(!usr.battlingRC)
									ChidoriD -= rand(1000,2000)
								if(usr.ChidoriD <= 1&&!usr.battlingRC)
									usr << "Your Chidori runs out of energy"
									usr.ChidoriD = 0
									usr.Chidorion = 0
									usr.overlays -= 'Double Hit Thrust.dmi'
									usr.overlays -= 'Double Hit Thrust.dmi'
									usr.overlays -= 'Double Hit Thrust.dmi'
									usr.overlays -= 'Double Hit Thrust.dmi'
									usr.overlays -= 'Double Hit Thrust.dmi'
									usr.firing = 0
									return
								else
									sleep(6)
									goto RD
					else
						usr<<output("You fail to use Double Hit Thrust!","chat")
						usr.chakra -= damage
						return

mob/jutsu
	verb
		Rasengan()
			set category = "Ninjutsu"
			set name = "Rasengan"
			if (usr.ingat)
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if (usr.sphere)
				return
			if(usr.inso)
				return
			if (usr.firing)
				return
			if(Rasenganon)
				usr <<output("Your already using Rasengan!","chat")
				return
			else
				if(usr.RasenganU >= 30)
					if(chakra <= 10000)
						usr<<output("You don't got enough chakra!!","chat")
						return
					else
						view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#00bfff>R</FONT><FONT COLOR=#30c0f0>a</FONT><FONT COLOR=#61c0e0>s</FONT><FONT COLOR=#91c0d0>e</FONT><FONT COLOR=#c0c0c0>n</FONT><FONT COLOR=#bdc1c8>g</FONT><FONT COLOR=#b9c3d0>a</FONT><FONT COLOR=#b4c4d7>n</FONT><FONT COLOR=#b0c4de>!</FONT>","chat")
						usr.RasenganU += 1
						usr.hasuzumakirasengan += 1
						usr.RasenganD = usr.chakra
						usr.chakra -= usr.chakra/3
						usr.Rasenganon = 1
						usr.firing = 1
						usr.Chakragain()
						usr.overlays += 'Rasengan.dmi'
						usr.icon_state = "run"
						RD
							if(!usr.battlingRC)
								RasenganD -= rand(1000,2000)
							if(usr.RasenganD <= 1&&!usr.battlingRC)
								usr << "Your Rasengan runs out of energy"
								usr.RasenganD = 0
								usr.Rasenganon = 0
								usr.overlays -= 'Rasengan.dmi'
								usr.overlays -= 'Rasengan.dmi'
								usr.overlays -= 'Rasengan.dmi'
								usr.overlays -= 'Rasengan.dmi'
								usr.overlays -= 'Rasengan.dmi'
								usr.firing = 0
								return
							else
								sleep(6)
								goto RD
				else
					usr.random = rand (1,3)
					if(usr.random == 1||usr.random == 2)
						if(chakra <= 10000)
							usr<<output("You don't got enough chakra!!","chat")
							return
						else
							view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#00bfff>R</FONT><FONT COLOR=#30c0f0>a</FONT><FONT COLOR=#61c0e0>s</FONT><FONT COLOR=#91c0d0>e</FONT><FONT COLOR=#c0c0c0>n</FONT><FONT COLOR=#bdc1c8>g</FONT><FONT COLOR=#b9c3d0>a</FONT><FONT COLOR=#b4c4d7>n</FONT><FONT COLOR=#b0c4de>!</FONT>","chat")
							usr.Rasenganon = 1
							usr.RasenganU += 1
							usr.hasuzumakirasengan += 1
							usr.RasenganD = usr.chakra
							usr.chakra -= usr.chakra/3
							usr.Chakragain()
							usr.firing = 1
							usr.overlays += 'Rasengan.dmi'
							usr.icon_state = "run"
							RD
								if(!usr.battlingRC)
									RasenganD -= rand(1000,2000)
								if(usr.RasenganD <= 1)
									usr << "Your Rasengan runs out of energy"
									usr.RasenganD = 0
									usr.overlays -= 'Rasengan.dmi'
									usr.overlays -= 'Rasengan.dmi'
									usr.overlays -= 'Rasengan.dmi'
									usr.overlays -= 'Rasengan.dmi'
									usr.overlays -= 'Rasengan.dmi'
									usr.Rasenganon = 0
									return
								else
									sleep(6)
									goto RD
					else
						usr<<output("You fail to use rasengan!","chat")
						return

mob/jutsu
	verb
		FuutonRasengan()
			set category = "Ninjutsu"
			set name = "Fuuton Rasengan"
			if (usr.ingat)
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if (usr.sphere)
				return
			if(usr.inso)
				return
			if (usr.firing)
				return
			if(Rasenganon)
				usr <<output("Your already using Rasengan!","chat")
				return
			else
				if(usr.FRasenganU >= 30)
					if(chakra <= 10000)
						usr<<output("You don't got enough chakra!!","chat")
						return
					else
						view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#00bfff>Fuuton R</FONT><FONT COLOR=#30c0f0>a</FONT><FONT COLOR=#61c0e0>s</FONT><FONT COLOR=#91c0d0>e</FONT><FONT COLOR=#c0c0c0>n</FONT><FONT COLOR=#bdc1c8>g</FONT><FONT COLOR=#b9c3d0>a</FONT><FONT COLOR=#b4c4d7>n</FONT><FONT COLOR=#b0c4de>!</FONT>","chat")
						usr.FRasenganU += 1
						usr.hasuzumakirasengan += 1
						usr.RasenganD = usr.chakra*4
						usr.chakra -= usr.chakra/3
						usr.Rasenganon = 1
						usr.firing = 1
						usr.Chakragain()
						usr.overlays += 'fuuton rasengan.dmi'
						usr.icon_state = "run"
						RD
							if(!usr.battlingRC)
								RasenganD -= rand(1000,2000)
							if(usr.RasenganD <= 1&&!usr.battlingRC)
								usr << "Your Fuuton Rasengan runs out of energy"
								usr.RasenganD = 0
								usr.Rasenganon = 0
								usr.overlays -= 'fuuton rasengan.dmi'
								usr.overlays -= 'fuuton rasengan.dmi'
								usr.overlays -= 'fuuton rasengan.dmi'
								usr.overlays -= 'fuuton rasengan.dmi'
								usr.overlays -= 'fuuton rasengan.dmi'
								usr.firing = 0
								return
							else
								sleep(6)
								goto RD
				else
					usr.random = rand (1,3)
					if(usr.random == 1||usr.random == 2)
						if(chakra <= 10000)
							usr<<output("You don't got enough chakra!!","chat")
							return
						else
							view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#00bfff>Fuuton R</FONT><FONT COLOR=#30c0f0>a</FONT><FONT COLOR=#61c0e0>s</FONT><FONT COLOR=#91c0d0>e</FONT><FONT COLOR=#c0c0c0>n</FONT><FONT COLOR=#bdc1c8>g</FONT><FONT COLOR=#b9c3d0>a</FONT><FONT COLOR=#b4c4d7>n</FONT><FONT COLOR=#b0c4de>!</FONT>","chat")
							usr.Rasenganon = 1
							usr.FRasenganU += 1
							usr.hasuzumakirasengan += 1
							usr.RasenganD = usr.chakra*4
							usr.chakra -= usr.chakra/3
							usr.Chakragain()
							usr.firing = 1
							usr.overlays += 'fuuton rasengan.dmi'
							usr.icon_state = "run"
							RD
								if(!usr.battlingRC)
									RasenganD -= rand(1000,2000)
								if(usr.RasenganD <= 1)
									usr << "Your Fuuton Rasengan runs out of energy"
									usr.RasenganD = 0
									usr.overlays -= 'fuuton rasengan.dmi'
									usr.overlays -= 'fuuton rasengan.dmi'
									usr.overlays -= 'fuuton rasengan.dmi'
									usr.overlays -= 'fuuton rasengan.dmi'
									usr.overlays -= 'fuuton rasengan.dmi'
									usr.Rasenganon = 0
									return
								else
									sleep(6)
									goto RD
					else
						usr<<output("You fail to use Fuuton Rasengan!","chat")
						return

mob/jutsu
	verb
		KyuubiRasengan()
			set category = "Ninjutsu"
			set name = "Kyuubi Rasengan"
			if (usr.ingat)
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if (usr.sphere)
				return
			if(usr.inso)
				return
			if (usr.firing)
				return
			if(Rasenganon)
				usr <<output("Your already using Rasengan!","chat")
				return
			else
				if(usr.FRasenganU >= 30)
					if(chakra <= 10000)
						usr<<output("You don't got enough chakra!!","chat")
						return
					else
						view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#00bfff>Kyuubi R</FONT><FONT COLOR=#30c0f0>a</FONT><FONT COLOR=#61c0e0>s</FONT><FONT COLOR=#91c0d0>e</FONT><FONT COLOR=#c0c0c0>n</FONT><FONT COLOR=#bdc1c8>g</FONT><FONT COLOR=#b9c3d0>a</FONT><FONT COLOR=#b4c4d7>n</FONT><FONT COLOR=#b0c4de>!</FONT>","chat")
						usr.KyuubiRasenganU += 1
						usr.hasuzumakirasengan += 1
						usr.RasenganD = usr.chakra*4
						usr.chakra -= usr.chakra/3
						usr.Rasenganon = 1
						usr.firing = 1
						usr.Chakragain()
						usr.overlays += 'kyuubi rasengan.dmi'
						usr.icon_state = "run"
						RD
							if(!usr.battlingRC)
								RasenganD -= rand(1000,2000)
							if(usr.RasenganD <= 1&&!usr.battlingRC)
								usr << "Your Kyuubi Rasengan runs out of energy"
								usr.RasenganD = 0
								usr.Rasenganon = 0
								usr.overlays -= 'kyuubi rasengan.dmi'
								usr.overlays -= 'kyuubi rasengan.dmi'
								usr.overlays -= 'kyuubi rasengan.dmi'
								usr.overlays -= 'kyuubi rasengan.dmi'
								usr.overlays -= 'kyuubi rasengan.dmi'
								usr.firing = 0
								return
							else
								sleep(6)
								goto RD
				else
					usr.random = rand (1,3)
					if(usr.random == 1||usr.random == 2)
						if(chakra <= 10000)
							usr<<output("You don't got enough chakra!!","chat")
							return
						else
							view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#00bfff>Kyuubi R</FONT><FONT COLOR=#30c0f0>a</FONT><FONT COLOR=#61c0e0>s</FONT><FONT COLOR=#91c0d0>e</FONT><FONT COLOR=#c0c0c0>n</FONT><FONT COLOR=#bdc1c8>g</FONT><FONT COLOR=#b9c3d0>a</FONT><FONT COLOR=#b4c4d7>n</FONT><FONT COLOR=#b0c4de>!</FONT>","chat")
							usr.Rasenganon = 1
							usr.KyuubiRasenganU += 1
							usr.hasuzumakirasengan += 1
							usr.RasenganD = usr.chakra*4
							usr.chakra -= usr.chakra/3
							usr.Chakragain()
							usr.firing = 1
							usr.overlays += 'kyuubi rasengan.dmi'
							usr.icon_state = "run"
							RD
								if(!usr.battlingRC)
									RasenganD -= rand(1000,2000)
								if(usr.RasenganD <= 1)
									usr << "Your Kyuubi Rasengan runs out of energy"
									usr.RasenganD = 0
									usr.overlays -= 'kyuubi rasengan.dmi'
									usr.overlays -= 'kyuubi rasengan.dmi'
									usr.overlays -= 'kyuubi rasengan.dmi'
									usr.overlays -= 'kyuubi rasengan.dmi'
									usr.overlays -= 'kyuubi rasengan.dmi'
									usr.Rasenganon = 0
									return
								else
									sleep(6)
									goto RD
					else
						usr<<output("You fail to use Kyuubi Rasengan!","chat")
						return

mob/jutsu
	verb
		RasenRengan()
			set category = "Ninjutsu"
			set name = "Rasen Rengan"
			if (usr.ingat)
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if (usr.sphere)
				return
			if(usr.inso)
				return
			if (usr.firing)
				return
			if(Rasenganon)
				usr <<output("Your already using Rasen Rengan!","chat")
				return
			else
				if(usr.RasenganU >= 30)
					if(chakra <= 10000)
						usr<<output("You don't got enough chakra!!","chat")
						return
					else
						view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#00bfff>R</FONT><FONT COLOR=#30c0f0>a</FONT><FONT COLOR=#61c0e0>s</FONT><FONT COLOR=#91c0d0>e</FONT><FONT COLOR=#c0c0c0>n</FONT><FONT COLOR=#bdc1c8> </FONT><FONT COLOR=#b9c3d0>Ren</FONT><FONT COLOR=#b4c4d7>gan</FONT><FONT COLOR=#b0c4de>!</FONT>","chat")
						usr.RasenRenganU += 1
						usr.hasuzumakirasengan += 1
						usr.RasenganD = usr.chakra*2
						usr.chakra -= usr.chakra/3
						usr.Rasenganon = 1
						usr.firing = 1
						usr.Chakragain()
						usr.overlays += 'Rasen Rengan.dmi'
						usr.icon_state = "run"
						RD
							if(!usr.battlingRC)
								RasenganD -= rand(1000,2000)
							if(usr.RasenganD <= 1&&!usr.battlingRC)
								usr << "Your Rasen Rengan runs out of energy"
								usr.RasenganD = 0
								usr.Rasenganon = 0
								usr.overlays -= 'Rasen Rengan.dmi'
								usr.overlays -= 'Rasen Rengan.dmi'
								usr.overlays -= 'Rasen Rengan.dmi'
								usr.overlays -= 'Rasen Rengan.dmi'
								usr.overlays -= 'Rasen Rengan.dmi'
								usr.firing = 0
								return
							else
								sleep(6)
								goto RD
				else
					usr.random = rand (1,3)
					if(usr.random == 1||usr.random == 2)
						if(chakra <= 10000)
							usr<<output("You don't got enough chakra!!","chat")
							return
						else
							view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#00bfff>R</FONT><FONT COLOR=#30c0f0>a</FONT><FONT COLOR=#61c0e0>s</FONT><FONT COLOR=#91c0d0>e</FONT><FONT COLOR=#c0c0c0>n</FONT><FONT COLOR=#bdc1c8> </FONT><FONT COLOR=#b9c3d0>Ren</FONT><FONT COLOR=#b4c4d7>gan</FONT><FONT COLOR=#b0c4de>!</FONT>","chat")
							usr.Rasenganon = 1
							usr.RasenRenganU += 1
							usr.hasuzumakirasengan += 1
							usr.RasenganD = usr.chakra*2
							usr.chakra -= usr.chakra/3
							usr.Chakragain()
							usr.firing = 1
							usr.overlays += 'Rasen Rengan.dmi'
							usr.icon_state = "run"
							RD
								if(!usr.battlingRC)
									RasenganD -= rand(1000,2000)
								if(usr.RasenganD <= 1)
									usr << "Your Rasen Rengan runs out of energy"
									usr.RasenganD = 0
									usr.overlays -= 'Rasen Rengan.dmi'
									usr.overlays -= 'Rasen Rengan.dmi'
									usr.overlays -= 'Rasen Rengan.dmi'
									usr.overlays -= 'Rasen Rengan.dmi'
									usr.overlays -= 'Rasen Rengan.dmi'
									usr.Rasenganon = 0
									return
								else
									sleep(6)
									goto RD
					else
						usr<<output("You fail to use Rasen Rengan!","chat")
						return

mob/jutsu
	verb
		Oodama_Rasengan()
			set category = "Ninjutsu"
			set name = "Oodama Rasengan"
			if (usr.ingat)
				return
			if (usr.intank)
				return
			if (usr.Kaiten)
				return
			if (usr.sphere)
				return
			if(usr.inso)
				return
			if (usr.firing)
				return
			if(Rasenganon)
				usr <<output("Your already using Oodama Rasengan!","chat")
				return
			else
				if(usr.Oodama_RasenganU >= 30)
					if(chakra <= 10000)
						usr<<output("You don't got enough chakra!!","chat")
						return
					else
						view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#00bfff>Oodama R</FONT><FONT COLOR=#30c0f0>a</FONT><FONT COLOR=#61c0e0>s</FONT><FONT COLOR=#91c0d0>e</FONT><FONT COLOR=#c0c0c0>n</FONT><FONT COLOR=#bdc1c8>g</FONT><FONT COLOR=#b9c3d0>a</FONT><FONT COLOR=#b4c4d7>n</FONT><FONT COLOR=#b0c4de>!</FONT>","chat")
						usr.Oodama_RasenganU += 1
						usr.hasuzumakioodamarasengan += 1
						usr.RasenganD = usr.chakra*3
						usr.chakra -= usr.chakra/3
						usr.Rasenganon = 1
						usr.firing = 1
						usr.Chakragain()
						usr.overlays += 'Oodama Rasengan.dmi'
						usr.icon_state = "run"
						RD
							if(!usr.battlingRC)
								RasenganD -= rand(1000,2000)
							if(usr.RasenganD <= 1&&!usr.battlingRC)
								usr << "Your Oodama Rasengan runs out of energy"
								usr.RasenganD = 0
								usr.Rasenganon = 0
								usr.overlays -= 'Oodama Rasengan.dmi'
								usr.overlays -= 'Oodama Rasengan.dmi'
								usr.overlays -= 'Oodama Rasengan.dmi'
								usr.overlays -= 'Oodama Rasengan.dmi'
								usr.overlays -= 'Oodama Rasengan.dmi'
								usr.firing = 0
								return
							else
								sleep(6)
								goto RD
				else
					usr.random = rand (1,3)
					if(usr.random == 1||usr.random == 2)
						if(chakra <= 10000)
							usr<<output("You don't got enough chakra!!","chat")
							return
						else
							view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#00bfff>Oodama R</FONT><FONT COLOR=#30c0f0>a</FONT><FONT COLOR=#61c0e0>s</FONT><FONT COLOR=#91c0d0>e</FONT><FONT COLOR=#c0c0c0>n</FONT><FONT COLOR=#bdc1c8>g</FONT><FONT COLOR=#b9c3d0>a</FONT><FONT COLOR=#b4c4d7>n</FONT><FONT COLOR=#b0c4de>!</FONT>","chat")
							usr.Rasenganon = 1
							usr.Oodama_RasenganU += 1
							usr.hasuzumakioodamarasengan += 1
							usr.RasenganD = usr.chakra*3
							usr.chakra -= usr.chakra/3
							usr.Chakragain()
							usr.firing = 1
							usr.overlays += 'Oodama Rasengan.dmi'
							usr.icon_state = "run"
							RD
								if(!usr.battlingRC)
									RasenganD -= rand(1000,2000)
								if(usr.RasenganD <= 1)
									usr << "Your Oodama Rasengan runs out of energy"
									usr.RasenganD = 0
									usr.overlays -= 'Oodama Rasengan.dmi'
									usr.overlays -= 'Oodama Rasengan.dmi'
									usr.overlays -= 'Oodama Rasengan.dmi'
									usr.overlays -= 'Oodama Rasengan.dmi'
									usr.overlays -= 'Oodama Rasengan.dmi'
									usr.Rasenganon = 0
									return
								else
									sleep(6)
									goto RD
					else
						usr<<output("You fail to use Oodama Rasengan!","chat")
						return

mob/Suiton
	verb
		SuitonSuikoudannoJutsu(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Suiton Suikoudan No Jutsu"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.onwater == 0)
				usr<<output("You must be on water to do this!","chat")
				return
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.SS3 >= 52)
					usr.chakra -= 15
					usr.hassuitonsuikoudannojutsu += 1
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
					usr.SS3 += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#87ceeb>S</FONT><FONT COLOR=#90d1ec>u</FONT><FONT COLOR=#98d4ed>i</FONT><FONT COLOR=#a1d7ee>t</FONT><FONT COLOR=#a9daee>o</FONT><FONT COLOR=#b2ddef>n</FONT><FONT COLOR=#bae0f0>:</FONT><FONT COLOR=#c3e4f1> </FONT><FONT COLOR=#cbe7f2>Su</FONT><FONT COLOR=#d4eaf3>i</FONT><FONT COLOR=#dcedf3>r</FONT><FONT COLOR=#e5f0f4>y</FONT><FONT COLOR=#edf3f5>u</FONT><FONT COLOR=#f5f5f5>u</FONT><FONT COLOR=#e3f6f6>d</FONT><FONT COLOR=#d0f7f7>a</FONT><FONT COLOR=#bdf8f8>n</FONT><FONT COLOR=#aaf8f8> </FONT><FONT COLOR=#97f9f9>N</FONT><FONT COLOR=#84fafa>o</FONT><FONT COLOR=#72fbfb> </FONT><FONT COLOR=#5ffcfc>J</FONT><FONT COLOR=#4cfdfd>u</FONT><FONT COLOR=#39fdfd>t</FONT><FONT COLOR=#26fefe>s</FONT><FONT COLOR=#13ffff>u</FONT><FONT COLOR=#00ffff>!</FONT>","chat")
					var/obj/SuitonSuikoudan/K = new /obj/SuitonSuikoudan
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					usr.Chakragain()
					K.Move_Delay=2
					K.Gowner=usr
					walk_towards(K,m)
					sleep(8)
					usr.firing = 0
					sleep(21)
					del(K)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 15
						usr.hassuitonsuikoudannojutsu += 1
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.SS3 += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: SUIKOUDAN","chat")
						var/obj/SuitonSuikoudan/K = new /obj/SuitonSuikoudan
						usr.target=m
						K.loc = usr.loc
						K.nin=usr.nin
						K.Move_Delay=2
						K.name="[usr]"
						usr.Chakragain()
						K.Gowner=usr
						walk_towards(K,m)
						sleep(8)
						usr.firing = 0
						sleep(21)
						del(K)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
mob/medical
	verb
		Shousen_Jutsu(mob/M in oview(1))
			set category = "Ninjutsu"
			set name = "Shousen Jutsu"
			usr.Handseals()
			if(usr.firing)
				usr<<output("This cannot be done","chat")
				return
			if(M.health >= M.maxhealth)

				return
			if(!usr.handseals)

				return
			else
				M<<"[usr] begins to use his chakra to heal you."
				usr<<output("You begin to heal [M]","chat")
				sleep(200)
				usr.hasshousenjutsu += 1
				if(M)
					M.health += M.maxhealth/4
					if(M.health > M.maxhealth)
						M.health = M.maxhealth
		ChakraNoMesu()
			set category = "Ninjutsu"
			set name = "Chakra No Mesu"
			if(usr.firing)
				return
			if(!usr.scalpel)
				usr<<output("You concentrate the chakra to your hands to develop chakra scalpels.","chat")
				usr.verbs += new /mob/medical/verb/SliceTendons()
				usr.scalpel =1
				usr.haschakranomesu += 1
				mesu
				if(usr.scalpel)
					usr.chakra -=3.5
					if(usr.chakra <= 4)
						usr<<output("You stop using Chakra No Mesu.","chat")
						usr.scalpel = 0
						usr.verbs -= new /mob/medical/verb/SliceTendons()
						return
					else
						sleep(4)
						goto mesu
			else if(usr.scalpel)
				usr.scalpel=0
				usr<<output("You stop using Chakra No Mesu.","chat")
				usr.verbs -= new /mob/medical/verb/SliceTendons()
				usr.verbs -= new /mob/medical/verb/ScrewNerves()
		SliceTendons(mob/M in get_step(src,src.dir))
			set category = "Ninjutsu"
			set name = "Slice Tendons"
			if(usr.firing)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				usr<<output("You slice [M]'s Tendons slowing their movement!","chat")
				M.Savedspeed = M.Move_Delay
				M.Move_Delay = 10
				usr.hasslicetendons += 1
				sleep(1200)
				M.Move_Delay = usr.Savedspeed
				M<<output("Your tendons miraculously heal!","chat")
				usr<<output("[M]'s Tendons heal","chat")
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				usr<<output("You slice [M]'s Tendons slowing their movement!","chat")
				M.Savedspeed = M.Move_Delay
				M.Move_Delay = 10
				usr.hasslicetendons += 1
				sleep(1200)
				M.Move_Delay = usr.Savedspeed
				M<<output("Your tendons miraculously heal!","chat")
				usr<<output("[M]'s Tendons heal","chat")
				return
			else
				usr<<output("You slice [M]'s Tendons slowing their movement!","chat")
				M.Savedspeed = M.Move_Delay
				M.Move_Delay = 10
				usr.hasslicetendons += 1
				sleep(1200)
				M.Move_Delay = usr.Savedspeed
				M<<output("Your tendons miraculously heal!","chat")
				usr<<output("[M]'s Tendons heal","chat")
		ScrewNerves(mob/M in get_step(src,src.dir))
			set category = "Ninjutsu"
			set name = "Screw Nerves"
			if(usr.firing==1)
				usr<<output("Not now","chat")
			if(M.Parmor)
				M.armorhitrate += 1
				usr<<output("You screw [M]'s nerves messing their movement!","chat")
				M.screwed = 1
				usr.hasscrewnerves += 1
				sleep(1200)
				if(M)
					M.screwed = 0
					M<<output("Your nerves miraculously heal!","chat")
					usr<<output("[M]'s nerves heal","chat")
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				usr<<output("You screw [M]'s nerves messing their movement!","chat")
				M.screwed = 1
				usr.hasscrewnerves += 1
				sleep(1200)
				if(M)
					M.screwed = 0
					M<<output("Your nerves miraculously heal!","chat")
					usr<<output("[M]'s nerves heal","chat")
				return
			else
				usr<<output("You screw [M]'s nerves messing their movement!","chat")
				M.screwed = 1
				usr.hasscrewnerves += 1
				sleep(1200)
				if(M)
					M.screwed = 0
					M<<output("Your nerves miraculously heal!","chat")
					usr<<output("[M]'s nerves heal","chat")

mob/sound
	verb
		Kyoumeisen(mob/M in get_step(src,src.dir))
			set category = "Ninjutsu"
			set name = "Kyoumeisen"
			usr.Handseals()
			if(usr.firing)
				usr<<output("Not now","chat")
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(!usr.handseals)

				return
			else
				usr<<output("You send Vibrating sound waves through [M]'s body slowing their movement!","chat")
				M.Move_Delay = 10
				sleep(600)
				if(M)
					M.Move_Delay = 1
					usr.haskyoumeisen += 1
					M<<output("Your body recovers from the Kyoumeisen!","chat")
					usr<<output("[M]'s Kyoumeisen ends","chat")
mob/sound
	verb
		Zankyokukuuha(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Zankyokukuuha"
			usr.Handseals()
			if(usr.firing||usr.Kaiten) // If the mob's firing var is one...

				return
			if(usr.inso)
				usr<<output("Not while in Soutourou!","chat")
			if(m.immortal)
				return
			if(m.Parmor)
				m.armorhitrate += 1
				return
			if(m.Sarmor)
				m.armorhitrate += 1
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				usr.random = rand (1,4)
				if(usr.random == 1||usr.random == 4)
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
					usr.move = 0 // Disables the mob's movement
					usr.chakra -= 20
					usr.haszankyokukuuha += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Zankyokukuuha!","chat")
					var/obj/Zanyokukuuha/D = new /obj/Zanyokukuuha
					var/obj/Zanyokukuuha/S = new /obj/Zanyokukuuha
					var/obj/Zanyokukuuha/K = new /obj/Zanyokukuuha
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					usr.Chakragain()
					K.Move_Delay=2
					K.Zowner=usr
					walk_towards(K,m)
					sleep(5)
					D.loc = usr.loc
					D.nin=usr.nin
					D.name="[usr]"
					D.Move_Delay=2
					D.Zowner=usr
					walk_towards(D,m)
					sleep(5)
					S.loc = usr.loc
					S.nin=usr.nin
					S.Move_Delay=2
					S.name="[usr]"
					S.Zowner=usr
					walk_towards(S,m)
					sleep(1)
					usr.move = 1
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(D)
					del(S)
					del(K)
					if (target == null)
						del(D)
						del(S)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				usr<<output("You failed to use Zankyokukuuha","chat")

mob/sound
	verb
		Zankuuha() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Zankuuha"
			usr.Handseals()
			if(usr.firing||usr.Kaiten) // If the mob's firing var is one...

				return
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				usr.chakra -= 15
				usr.haszankuuha += 1
				usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Zankuuha!","chat")
				var/obj/Zankuuha/K = new /obj/Zankuuha
				K.loc = usr.loc
				K.nin=usr.nin
				K.dir = usr.dir
				K.Move_Delay=2
				usr.Chakragain()
				K.name="[usr]"
				K.Zowner=usr
				walk(K,usr.dir)
				if (target == null)
					del(K)
				if(usr.Mnin <= usr.cap)
					usr.random = rand(1,6)
					if(random == 5||random==1)
						usr.ninexp += rand(1,10)
						usr.ninup()
						usr.Skills()
						var/ccrandom=rand(1,15)
						if(ccrandom==4||ccrandom==10)
							var/ccgain=rand(1,3)
							if(usr.ChakraC>=100)
								usr.ChakraC=100
								return
							else
								usr.ChakraC+=ccgain
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
				else
					usr.random = rand(1,20)
					if(random == 5||random==1)
						usr.ninexp += rand(1,10)
						usr.ninup()
						usr.Skills()
						var/ccrandom=rand(1,15)
						if(ccrandom==4||ccrandom==10)
							var/ccgain=rand(1,3)
							if(usr.ChakraC>=100)
								usr.ChakraC=100
								return
							else
								usr.ChakraC+=ccgain
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
				sleep(10)
				usr.firing = 0
				sleep(45)
				del(K)
mob
	verb
		Rest()
			set category="Taijutsu"
			if(usr.Kaiten)
				usr<<output("You nuts? You're spinning deflecting attacks. How do you Rest? o_O","chat")
				return
			if(usr.battlingRC)
				return
			if(usr.firing)
				return
			if(usr.hyoushou)
				return
			if(src.inkyuubi)
				return
			if(src.incs)
				return
			if(src.cantrest)
				usr<<"You must wait for a side effect to were off!"
				return
			if(src.inspecialstate)
				src<<"Revert from what ever state your in first!!!"
				return
			if(usr.resting)
				sleep(100)
				usr.resting=0
				usr<<output("You stop resting...","chat")
				usr.Frozen = 0
				usr.overlays -= 'rest.dmi'
				usr.overlays -= 'rest.dmi'
				usr.overlays -= 'rest.dmi'
				return
			else
				if(usr.chakra == usr.Mchakra)
					usr<<output("You don´t need to Rest...","chat")
					return
				if(usr.meditating||usr.onwater)
					return
				usr<<output("You begin to Rest...","chat")
				usr.resting=1
				usr.Frozen = 1
				usr.overlays += 'rest.dmi'
				sleep(5)
				usr.rest()
				return
/*
mob/var/tmp/canmed=0
mob
	verb
		Meditate()
			set category ="Taijutsu"
			if(usr.firing)
				return
			if(usr.resting)
				return
			if(usr.canmed)
				return
			if(usr.meditating)
				usr.meditating=0
				usr.move=1
				usr.icon_state=null
				usr.canmed=1
				usr <<output("You Stop Meditating.","Chat")
				spawn(100)
					usr.canmed=0
			else
				usr.meditating=1
				usr.move=0
				usr << output("You Meditate.","chat")
				usr.icon_state="rest"
				while(usr.meditating)
					sleep(pick(30,50,70))
					if(prob(80))
						if(usr.chakra > 50000000)
							usr.random=rand(1,8)
							if(usr.random==4)
								usr<<output("<font size = 2><b><font color = blue>You leveled up!!","Chat")
								usr.level+=14
								usr.exp = 0
								usr.max_exp+=rand(20,50)
								usr.Mchakra+=rand(10,100)
								usr.taiexp+=rand(50,200)
								usr.ninexp+=rand(50,200)
								usr.genexp+=rand(50,200)
								usr.chakra-=rand(10000,50000)
								usr.maxhealth+=rand(50,200)
								usr.taiup()
								usr.ninup()
								usr.genup()
								usr.AutoGenin()
								usr.AutoJounin()
								usr.ClanL()
								usr.FirstElementCheck()
								usr.SecondElementCheck()
								usr.JutsuCheck()
								usr.AutoMissingRankD()
								usr.AutoMissingRankC()
								usr.AutoMissingRankB()
								usr.AutoMissingRankA()
								usr.AutoMissingRankS()
								usr.nin=usr.Mnin
								usr.tai=usr.Mtai
								usr.gen=usr.Mgen
							if(usr.random==8)
								usr<<output("<font size = 2><b><font color = blue>You leveled up!!","Chat")
								usr.level+=14
								usr.exp = 0
								usr.max_exp+=rand(200,500)
								usr.Mchakra+=rand(100,1000)
								usr.taiexp+=rand(500,2000)
								usr.ninexp+=rand(500,2000)
								usr.genexp+=rand(500,2000)
								usr.chakra-=rand(10000,50000)
								usr.maxhealth+=rand(500,2000)
								usr.taiup()
								usr.ninup()
								usr.genup()
								usr.AutoGenin()
								usr.AutoJounin()
								usr.ClanL()
								usr.FirstElementCheck()
								usr.SecondElementCheck()
								usr.JutsuCheck()
								usr.AutoMissingRankD()
								usr.AutoMissingRankC()
								usr.AutoMissingRankB()
								usr.AutoMissingRankA()
								usr.AutoMissingRankS()
								usr.nin=usr.Mnin
								usr.tai=usr.Mtai
								usr.gen=usr.Mgen
					if(usr.chakra <= 50000)
						usr<<output("You Stop Meditating","Chat")
						usr.meditating=0
						usr.icon_state=null
						usr.canmed=1
						usr.move=1
						spawn(100)
							usr.canmed=0
*/


mob
	proc
		rest()
			rest
			if(usr.resting)
				if(usr.chakra < usr.Mchakra)
					usr.chakra = usr.Mchakra
					if(usr.chakra>usr.Mchakra)
						usr.chakra=usr.Mchakra
					if(usr.chakra==usr.Mchakra)
						sleep(90)
						usr.resting = 0
						usr.Frozen = 0
						usr.overlays -= 'rest.dmi'
						usr.overlays -= 'rest.dmi'
						usr.overlays -= 'rest.dmi'
						usr<<output("You have finish resting...","Chat")
						return
					usr.Frozen = 1
					sleep(15)
					goto rest
				else
					sleep(90)
					usr.resting = 0
					usr.Frozen = 0
					usr.overlays -= 'rest.dmi'
					usr.overlays -= 'rest.dmi'
					usr.overlays -= 'rest.dmi'
					usr<<output("You have finish resting...","Chat")
					if(usr.chakra>usr.Mchakra)
						usr.chakra=usr.Mchakra

obj
	doryuuheki
		icon = 'doryuuheki.dmi'
		layer = 999999999999
		density = 1
obj
	doryuudan
		icon = 'doryuudan.dmi'
		layer = 999999999999
		density = 0
mob/doton
	verb
		DotonDoryuuheki() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Doton Doryuuheki"
			usr.Handseals()
			if(usr.firing) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 40)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				usr.DoryuuN += 1
				usr.chakra -= 39
				usr.hasdotondoryuuheki += 1
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#deb887>D</FONT><FONT COLOR=#d8b78b>o</FONT><FONT COLOR=#d2b590>t</FONT><FONT COLOR=#cbb394>o</FONT><FONT COLOR=#c4b199>n</FONT><FONT COLOR=#bdaf9d> </FONT><FONT COLOR=#b7ada1>D</FONT><FONT COLOR=#b0aba6>o</FONT><FONT COLOR=#a9a9a9>r</FONT><FONT COLOR=#a69595>y</FONT><FONT COLOR=#a28080>u</FONT><FONT COLOR=#9e6a6a>u</FONT><FONT COLOR=#9b5555>h</FONT><FONT COLOR=#974040>e</FONT><FONT COLOR=#932b2b>k</FONT><FONT COLOR=#8f1515>i</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
				sleep(30)
				usr.Chakragain()
				if(usr.dir == NORTH)
					var/obj/doryuuheki/A = new /obj/doryuuheki/
					var/obj/doryuuheki/B = new /obj/doryuuheki/
					var/obj/doryuuheki/C = new /obj/doryuuheki/
					var/obj/doryuuheki/D = new /obj/doryuuheki/
					var/obj/doryuuheki/E = new /obj/doryuuheki/
					A.loc = locate(usr.x, usr.y+1, usr.z)
					C.loc = locate(usr.x+1, usr.y+1, usr.z)
					B.loc = locate(usr.x-1, usr.y+1, usr.z)
					D.loc = locate(usr.x-2, usr.y+1, usr.z)
					E.loc = locate(usr.x+2, usr.y+1, usr.z)
					A.dir = NORTH
					B.dir = NORTH
					C.dir = NORTH
					D.dir = NORTH
					E.dir = NORTH
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
				if(usr.dir == SOUTH)
					var/obj/doryuuheki/A = new /obj/doryuuheki/
					var/obj/doryuuheki/B = new /obj/doryuuheki/
					var/obj/doryuuheki/C = new /obj/doryuuheki/
					var/obj/doryuuheki/D = new /obj/doryuuheki/
					var/obj/doryuuheki/E = new /obj/doryuuheki/
					A.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					B.loc = locate(usr.x-1, usr.y-1, usr.z)
					D.loc = locate(usr.x-2, usr.y-1, usr.z)
					E.loc = locate(usr.x+2, usr.y-1, usr.z)
					A.dir = SOUTH
					B.dir = SOUTH
					C.dir = SOUTH
					D.dir = SOUTH
					E.dir = SOUTH
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
				if(usr.dir == WEST)
					var/obj/doryuuheki/A = new /obj/doryuuheki/
					var/obj/doryuuheki/B = new /obj/doryuuheki/
					var/obj/doryuuheki/C = new /obj/doryuuheki/
					var/obj/doryuuheki/D = new /obj/doryuuheki/
					var/obj/doryuuheki/E = new /obj/doryuuheki/
					A.loc = locate(usr.x-1, usr.y, usr.z)
					C.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x-1, usr.y-2, usr.z)
					D.loc = locate(usr.x-1, usr.y+1, usr.z)
					E.loc = locate(usr.x-1, usr.y+2, usr.z)
					A.dir = WEST
					B.dir = WEST
					C.dir = WEST
					D.dir = WEST
					E.dir = WEST
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
				if(usr.dir == EAST)
					var/obj/doryuuheki/A = new /obj/doryuuheki/
					var/obj/doryuuheki/B = new /obj/doryuuheki/
					var/obj/doryuuheki/C = new /obj/doryuuheki/
					var/obj/doryuuheki/D = new /obj/doryuuheki/
					var/obj/doryuuheki/E = new /obj/doryuuheki/
					A.loc = locate(usr.x+1, usr.y, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					B.loc = locate(usr.x+1, usr.y-2, usr.z)
					D.loc = locate(usr.x+1, usr.y+1, usr.z)
					E.loc = locate(usr.x+1, usr.y+2, usr.z)
					A.dir = EAST
					B.dir = EAST
					C.dir = EAST
					D.dir = EAST
					E.dir = EAST
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
					return
				return
mob/doton
	verb
		DotonDoryuudan() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Doton Doryuudan"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.chakra <= 99)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
				usr.move = 0 // Disables the mob's movement
				usr.DoryuudN += 1
				usr.hasdotondoryuudan += 1
				usr.chakra -= 100
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#deb887>D</FONT><FONT COLOR=#d8b78b>o</FONT><FONT COLOR=#d2b590>t</FONT><FONT COLOR=#cbb394>o</FONT><FONT COLOR=#c4b199>n</FONT><FONT COLOR=#bdaf9d> </FONT><FONT COLOR=#b7ada1>D</FONT><FONT COLOR=#b0aba6>o</FONT><FONT COLOR=#a9a9a9>r</FONT><FONT COLOR=#a69595>y</FONT><FONT COLOR=#a28080>u</FONT><FONT COLOR=#9e6a6a>u</FONT><FONT COLOR=#9b5555>d</FONT><FONT COLOR=#974040>a</FONT><FONT COLOR=#932b2b>n</FONT><FONT COLOR=#8f1515></FONT><FONT COLOR=#8b0000>!</FONT>","chat")
				var/obj/Doryuudan5/D = new /obj/Doryuudan5
				var/obj/doryuudan/A = new /obj/doryuudan/
				D.loc = usr.loc
				A.loc = usr.loc
				D.nin=usr.nin
				D.dir = usr.dir
				usr.Chakragain()
				A.dir = usr.dir
				D.Move_Delay=2
				A.Move_Delay=2
				D.name="[usr]"
				D.GownerB=usr
				walk(D,usr.dir)
				sleep(1)
				usr.move = 1
				sleep(10)
				usr.firing = 0
				sleep(21)
				del(D)
				sleep(7)
				del(A)
				if (target == null)
					del(D)
					sleep(7)
					del(A)
/*				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.move = 0 // Disables the mob's movement
						usr.chakra -= 100
						usr.DoryuudN += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Doryuudan"
						var/mob/obj/doton/dotonmissle1/D = new /mob/obj/doton/dotonmissle1
						var/mob/obj/doton/dotonmissle2/S = new /mob/obj/doton/dotonmissle2
						var/mob/obj/doton/dotonmissle1/K = new /mob/obj/doton/dotonmissle1
						K.loc = usr.loc
						K.nin=usr.nin
						K.dir = usr.dir
						K.name="[usr]"
						K.Move_Delay=1
						K.GownerA=usr
						K.Move()
						walk(K,usr.dir)
						sleep(5)
						D.loc = usr.loc
						D.nin=usr.nin
						D.dir = usr.dir
						D.name="[usr]"
						D.Move_Delay=1
						D.GownerB=usr
						D.Move()
						walk(D,usr.dir)
						sleep(5)
						S.loc = usr.loc
						S.nin=usr.nin
						S.dir = usr.dir
						S.name="[usr]"
						S.Move_Delay=1
						S.GownerC=usr
						S.Move()
						walk(S,usr.dir)
						sleep(1)
						usr.move = 1
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(D)
						del(S)
						del(K)
						if (target == null)
							del(D)
							del(S)
							del(K)*/

mob/wind
	verb
		KazeNoYaiba()//dance 3
			set name = "Kaze No Yaiba"
			set desc = ""
			set category = "Ninjutsu"
			usr.Handseals()
			if(!usr.handseals)

				return
			for(var/mob/M in oview(2))
				if (M.ingat == 1||M.intank == 1||usr.Kaiten == 1)				.
					return
				if (M.sphere == 1)
					usr<<output("Your attack bounces off of the sand!","chat")
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				if (usr.firing == 1)
					usr<<output("Not right now!","chat")
				if(usr.inso == 1)
					usr<<output("Not while in Soutourou!","chat")
				if(M.hit == 1)
					..()
				if (M.Kaiten == 1)
					var/damage = round(usr.tai/4)
					usr <<"You attack [M] but their kaiten reflects the damage back at you."
					M <<"You reflect [usr]'s attack causing them to hurt themself."
					usr.health -= damage
					usr.Death(M)
				else					//otherwise...
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Kaze No Yaiba!","chat")
					usr << output("You attack [M] with Kaze No Yaiba!","chat")
					var/damage = round(usr.tai)
					view() <<output("[usr] hits [M] with Kaze No Yaiba for [damage] damage!","chat")
					M.health -= damage
					usr.haskazenoyaiba += 1
					M.Death(usr)
					M.hit = 1
					if(usr.Mtai <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
//RENKUUDAN IS THE SECOND OF THE FUUTON JUTSUS
mob/fuuton
	verb
		FuutonRenkuudan() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Fuuton Renkuudan No Jutsu"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.Fuuton2N >= 25)
					usr.chakra -= 15
					usr.hasfuutonrenkuudannojutsu += 1
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
					usr.Fuuton2N += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Fuuton: Renkuudan No Jutsu!","chat")
					var/obj/FuutonRenkuudan/K = new /obj/FuutonRenkuudan
					K.loc = usr.loc
					K.nin=usr.nin
					K.dir = usr.dir
					K.Move_Delay=2
					usr.Chakragain()
					K.name="[usr]"
					K.Gowner=usr
					walk(K,usr.dir)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					sleep(10)
					usr.firing = 0
					sleep(45)
					del(K)
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 15
						usr.Fuuton2N += 1
						usr.hasfuutonrenkuudannojutsu += 1
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Fuuton: Renkuudan No Jutsu!","chat")
						var/obj/FuutonRenkuudan/K = new /obj/FuutonRenkuudan
						K.loc = usr.loc
						K.nin=usr.nin
						K.Move_Delay=2
						K.dir = usr.dir
						K.name="[usr]"
						K.Gowner=usr
						walk(K,usr.dir)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						sleep(10)
						usr.firing = 0
						sleep(45)
						del(K)
mob/fuuton
	verb
		Fuuton_Daitoppa(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Fuuton Daitoppa No Jutsu"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(!usr.handseals)

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			else // If the firing var isn't 1...
				if(usr.Fuuton3N >= 40)
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
					usr.move = 0 // Disables the mob's movement
					usr.Fuuton3N += 1
					usr.hasfuutondaitoppanojutsu += 1
					usr.chakra -= 20
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Fuuton Daitoppa No Jutsu!","chat")
					var/obj/Fdaitoppa/D = new /obj/Fdaitoppa
					var/obj/Fdaitoppa/S = new /obj/Fdaitoppa
					var/obj/Fdaitoppa/K = new /obj/Fdaitoppa
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					usr.Chakragain()
					K.Move_Delay=2
					K.Gowner=usr
					walk_towards(K,m)
					sleep(5)
					D.loc = usr.loc
					D.nin=usr.nin
					D.Move_Delay=2
					D.name="[usr]"
					D.Gowner=usr
					walk_towards(D,m)
					sleep(5)
					S.loc = usr.loc
					S.nin=usr.nin
					S.Move_Delay=2
					S.name="[usr]"
					S.Gowner=usr
					walk_towards(S,m)
					sleep(1)
					usr.move = 1
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(D)
					del(S)
					del(K)
					if (target == null)
						del(D)
						del(S)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.move = 0 // Disables the mob's movement
						usr.chakra -= 20
						usr.Fuuton3N += 1
						usr.hasfuutondaitoppanojutsu += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Fuuton Daitoppa No Jutsu!","chat")
						var/obj/Fdaitoppa/D = new /obj/Fdaitoppa
						var/obj/Fdaitoppa/S = new /obj/Fdaitoppa
						var/obj/Fdaitoppa/K = new /obj/Fdaitoppa
						usr.target=m
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=2
						K.Gowner=usr
						walk_towards(K,m)
						sleep(5)
						D.loc = usr.loc
						usr.Chakragain()
						D.nin=usr.nin
						D.Move_Delay=2
						D.name="[usr]"
						D.Gowner=usr
						walk_towards(D,m)
						sleep(5)
						S.loc = usr.loc
						S.nin=usr.nin
						S.Move_Delay=2
						S.name="[usr]"
						S.Gowner=usr
						walk_towards(S,m)
						sleep(1)
						usr.move = 1
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(D)
						del(S)
						del(K)
						if (target == null)
							del(D)
							del(S)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Fuuton Daitoppa","chat")
mob/fuuton
	verb
		FuutonKazeDangan() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Fuuton Kaze Dangan No Jutsu"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.Fuuton1N >= 25)
					usr.chakra -= 15
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
					usr.Fuuton1N += 1
					usr.hasfuutonkazedangannojutsu += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Fuuton: Kaze Dangan No Jutsu!","chat")
					var/obj/kazedangan/K = new /obj/kazedangan
					K.loc = usr.loc
					K.nin=usr.nin
					K.dir = usr.dir
					usr.Chakragain()
					K.name="[usr]"
					K.Move_Delay=2
					K.Gowner=usr
					walk(K,usr.dir)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					sleep(10)
					usr.firing = 0
					sleep(45)
					del(K)
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 15
						usr.Fuuton1N += 1
						usr.hasfuutonkazedangannojutsu += 1
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Fuuton: Kaze Dangan No Jutsu!","chat")
						var/obj/kazedangan/K = new /obj/kazedangan
						K.loc = usr.loc
						K.nin=usr.nin
						usr.Chakragain()
						K.Move_Delay=2
						K.dir = usr.dir
						K.name="[usr]"
						K.Gowner=usr
						walk(K,usr.dir)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						sleep(10)
						usr.firing = 0
						sleep(45)
						del(K)




//RAIKYUU IS THE FIRST OF THE RAI JUTSUS
mob/rai
	verb
		Raikyuu() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Raikyuu No Jutsu"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(!usr.handseals)

				return
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			else // If the firing var isn't 1...
				if(usr.Rai1N >= 25)
					usr.chakra -= 15
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
					usr.Rai1N += 1
					usr.hasraikyuunojutsu += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Raikyuu!","chat")
					var/obj/Raikyuu/K = new /obj/Raikyuu
					K.loc = usr.loc
					K.nin=usr.nin
					K.dir = usr.dir
					K.Move_Delay=2
					K.name="[usr]"
					K.Gowner=usr
					usr.Chakragain()
					walk(K,usr.dir)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					sleep(10)
					usr.firing = 0
					sleep(45)
					del(K)
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 15
						usr.Rai1N += 1
						usr.hasraikyuunojutsu += 1
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Raikyuu!","chat")
						var/obj/Raikyuu/K = new /obj/Raikyuu
						K.loc = usr.loc
						K.nin=usr.nin
						K.dir = usr.dir
						K.name="[usr]"
						usr.Chakragain()
						K.Move_Delay=2
						K.Gowner=usr
						walk(K,usr.dir)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						sleep(10)
						usr.firing = 0
						sleep(45)
						del(K)

mob/rai
	verb
		Ikazuchi_No_Kiba() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Ikazuchi No Kiba"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.Rai3N >= 25)
					usr.chakra -= 15
					usr.hasikazuchinokiba += 1
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
					usr.Rai3N += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Ikazuchi No Kiba!","chat")
					var/obj/Ikazuchi/K = new /obj/Ikazuchi
					K.loc = usr.loc
					usr.Chakragain()
					K.nin=usr.nin
					K.dir = usr.dir
					K.name="[usr]"
					K.Gowner=usr
					walk(K,usr.dir)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					sleep(10)
					usr.firing = 0
					sleep(45)
					del(K)
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 15
						usr.Rai3N += 1
						usr.hasikazuchinokiba += 1
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Ikazuchi No Kiba!","chat")
						var/obj/Ikazuchi/K = new /obj/Ikazuchi
						K.loc = usr.loc
						K.nin=usr.nin
						K.dir = usr.dir
						usr.Chakragain()
						K.name="[usr]"
						K.Gowner=usr
						walk(K,usr.dir)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						sleep(10)
						usr.firing = 0
						sleep(45)
						del(K)
mob/rai
	verb
		RairyuuNoTatsumaki(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Rairyuu No Tatsumaki"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.Rai2N >= 52)
					usr.chakra -= 15
					usr.hasrairyuunotatsumaki += 1
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
					usr.move = 0 // Disables the mob's movement
					usr.Rai2N += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Rairyuu No Tatsumaki!","chat")
					var/obj/RairyuuTatsumaki/R = new /obj/RairyuuTatsumaki
					usr.target=m
					R.loc = usr.loc
					R.nin=usr.nin
					R.name="[usr]"
					usr.Chakragain()
					R.Gowner=usr
					walk_towards(R,m)
					sleep(1)
					usr.move = 1
					sleep(8)
					usr.firing = 0
					sleep(21)
					del(R)
					if (target == null)
						del(R)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 15
						usr.hasrairyuunotatsumaki += 1
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.move = 0 // Disables the mob's movement
						usr.Rai2N += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Rairyuu No Tatsumaki!","chat")
						var/obj/RairyuuTatsumaki/R = new /obj/RairyuuTatsumaki
						usr.target=m
						R.loc = usr.loc
						R.nin=usr.nin
						R.name="[usr]"
						usr.Chakragain()
						R.Gowner=usr
						walk_towards(R,m)
						sleep(1)
						usr.move = 1
						sleep(8)
						usr.firing = 0
						sleep(21)
						del(R)
						if (target == null)
							del(R)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return

mob/marionet
	verb
		GyroShield() // Verb used for firing the beam
			set category = "Marionet"
			set name = "Gyro Shield"
			if(usr.chakra <= 500)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.resting)
				return
			if(!usr.Sarmor)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#0000ff>G</FONT><FONT COLOR=#3a48f7>y</FONT><FONT COLOR=#7491ef>ro</FONT><FONT COLOR=#add8e6> </FONT><FONT COLOR=#83c3cd>S</FONT><FONT COLOR=#57adb4>hield</FONT><FONT COLOR=#2c969a>!</FONT><FONT COLOR=#008080>!</FONT>","chat")
				usr.Frozen=1
				usr.firing = 1
				usr.overlays += 'gyro shield.dmi'
				usr.Sarmor = 1
				INGYROSHIELD
				if(usr.Sarmor)
					if(usr.armorhitrate >= 13)
						view()<<"[usr]'s gyro shield is destroyed"
						usr.overlays -= 'gyro shield.dmi'
						flick('gyro shield shatter.dmi',usr)
						usr.Frozen=0
						usr.firing = 0
						usr.armorhitrate = 0
						usr.overlays -= 'gyro shield.dmi'
						usr.Sarmor = 0
					else
						sleep(10)
						goto INGYROSHIELD
			else if(usr.Sarmor)
				usr.Frozen=0
				usr.firing = 0
				usr.armorhitrate = 0
				usr.overlays -= 'gyro shield.dmi'
				usr.Sarmor = 0
				usr<<output("You release Gyro Shield.","chat")

obj
	HakkeshouKaiten1
		icon = 'hakkeshou.dmi'
		icon_state = "1"
		layer = 999999999999
		density = 1
obj
	HakkeshouKaiten2
		icon = 'hakkeshou.dmi'
		icon_state = "2"
		layer = 999999999999
		density = 1
obj
	HakkeshouKaiten3
		icon = 'hakkeshou.dmi'
		icon_state = "3"
		layer = 999999999999
		density = 1
obj
	HakkeshouKaiten4
		icon = 'hakkeshou.dmi'
		icon_state = "4"
		layer = 999999999999
		density = 1

mob/Hyuuga
	verb
		HakkeshouKaiten() // Verb used for firing the beam
			set category = "Taijutsu"
			set name = "Hakkeshou Kaiten"
			if(usr.chakra <= 5)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.resting)
				return
			if(!usr.Kaiten&&!usr.firing)
				var/list/O = usr.overlays.Copy()
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#0000ff>K</FONT><FONT COLOR=#3a48f7>a</FONT><FONT COLOR=#7491ef>i</FONT><FONT COLOR=#add8e6>t</FONT><FONT COLOR=#83c3cd>e</FONT><FONT COLOR=#57adb4>n</FONT><FONT COLOR=#2c969a>!</FONT><FONT COLOR=#008080>!</FONT>","chat")
				usr.Frozen=1
				usr.firing = 1
				usr.hashyugahakkeshoukaiten += 1
				usr.overlays = usr.overlays.Remove(usr.overlays)
				usr.icon = null
				var/obj/HakkeshouKaiten1/A = new /obj/HakkeshouKaiten1/
				var/obj/HakkeshouKaiten2/B = new /obj/HakkeshouKaiten2/
				var/obj/HakkeshouKaiten3/C = new /obj/HakkeshouKaiten3/
				var/obj/HakkeshouKaiten4/D = new /obj/HakkeshouKaiten4/
				A.loc = locate(usr.x-1, usr.y+1, usr.z)
				B.loc = locate(usr.x, usr.y+1, usr.z)
				C.loc = locate(usr.x-1, usr.y, usr.z)
				D.loc = locate(usr.x, usr.y, usr.z)
				usr.inspecialstate = 1
				usr.Kaiten =1
				sleep(pick(150,200,250))
				usr.Frozen=0
				usr.firing = 0
				usr.overlays -= 'hakkeshou.dmi'
				usr.inspecialstate = 0
				usr.Kaiten =0
				del(A)
				del(B)
				del(C)
				del(D)
				usr.icon = usr.Oicon
				usr.overlays = O.Copy()
				usr<<output("You release Hakkeshou Kaiten.","chat")
obj
	hyuugaeyes
		icon='byakuganthing.dmi'
mob/var/bya1=1
mob/var/bya2=0
mob/hyuuga
	verb
		Byakugan()
			set category = "Doujutsu"
			set name = "Byakugan"
			if(!usr.bya&&usr.bya1) // If the mob's firing var is one...
				var/obj/hyuugaeyes/B = new /obj/hyuugaeyes
				usr.dir=SOUTH
				B.loc = usr.loc
				usr.Frozen=1
				sleep(5)
				usr.icon = 'byakugan.dmi'
				flick("1",B)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>B</FONT><FONT COLOR=#e4eff2>y</FONT><FONT COLOR=#d2e7ee>a</FONT><FONT COLOR=#bfe0ea>k</FONT><FONT COLOR=#add8e6>u</FONT><FONT COLOR=#b1d4df>g</FONT><FONT COLOR=#b5cfd7>a</FONT><FONT COLOR=#b9cad0>n</FONT><FONT COLOR=#bdc5c8>!</FONT><FONT COLOR=#c0c0c0>!</FONT>","chat")
				view()<<output("[usr]'s eyes grow brighter","chat")
				usr.bya=1
				usr.byaU += 1
				usr.client.view = 9
				usr.hashyugabyakugan += 1
				usr.inspecialstate = 1
				usr.verbs += /mob/hyuuga/verb/HakkeRokujuuYonshou
				usr.verbs += /mob/hyuuga/verb/ByakuganSearch
				sleep(13)
				del(B)
				usr.Frozen=0
				if(usr.Mnin>=500&&usr.Mtai>=500)
					usr.bya1=0
					usr.bya2=1
				return
			if(!usr.bya&&usr.bya2) // If the firing var isn't 1...
				var/obj/hyuugaeyes/B = new /obj/hyuugaeyes
				usr.dir=SOUTH
				B.loc = usr.loc
				usr.Frozen=1
				usr.client.view = 12
				usr.hashyugabyakugan += 1
				usr.inspecialstate = 1
				sleep(5)
				usr.icon = 'byakugan.dmi'
				flick("1",B)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>B</FONT><FONT COLOR=#e4eff2>y</FONT><FONT COLOR=#d2e7ee>a</FONT><FONT COLOR=#bfe0ea>k</FONT><FONT COLOR=#add8e6>u</FONT><FONT COLOR=#b1d4df>g</FONT><FONT COLOR=#b5cfd7>a</FONT><FONT COLOR=#b9cad0>n</FONT><FONT COLOR=#bdc5c8>!</FONT><FONT COLOR=#c0c0c0>!</FONT>","chat")
				view()<<output("[usr]'s eyes grow brighter with more intensity","chat")
				usr.bya=1
				usr.byaU += 1
				usr.verbs += /mob/hyuuga/verb/HakkeRokujuuYonshou
				usr.verbs += /mob/hyuuga/verb/ByakuganSearch
				usr.verbs += /mob/hyuuga/verb/HakkeHyakuNijuhaSho
				sleep(13)
				del(B)
				usr.Frozen=0
				return
			else
				if(usr.bya)
					usr<<output("You release Byakugan.","chat")
					usr.icon = usr.Oicon
					usr.inspecialstate = 0
					usr.client.view = 6
					usr.verbs -= /mob/hyuuga/verb/HakkeRokujuuYonshou
					usr.verbs -= /mob/hyuuga/verb/ByakuganSearch
					usr.verbs -= /mob/hyuuga/verb/HakkeHyakuNijuhaSho
					usr.bya = 0
					usr.icon_state=""
					return

		ByakuganSearch()
			set category = "Doujutsu"
			set name = "Search"
			for(var/mob/M in world)
				if(M.client&&M.z==usr.z)
					usr.hashyugasearch += 1
					usr<<output("{\icon[M][M.name],Rank;[rank],[M] health;[M.health],Chakra;[M.chakra],[M] location; [M.x],[M.y]","chat")
					usr<<output("[M] health;[M.health],Chakra;[M.chakra]","chat")
					usr<<output("[M] location; [M.x],[M.y]","chat")


mob/hyuuga
	verb
		HakkeRokujuuYonshou()
			set name ="Hakke Rokujuu Yonshou"
			set category = "Taijutsu"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.bya)
				usr.hakkeRU += 1
				usr.firing = 1
				usr.health -= 190
				usr.hashyugahakkerokujuuuyonshou += 1
				usr.underlays+='hyuugacircle.dmi'
				var/damage1 = round(usr.tai + rand(1,5))
				var/damage = round(usr.tai + rand(1,5))
				var/damage2 = round(usr.tai + rand(1,6))
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<font color=silver><center><b><font face=verdana>[usr] says: <FONT COLOR=#00bfff>H</FONT><FONT COLOR=#07b7fd>a</FONT><FONT COLOR=#0daffa>k</FONT><FONT COLOR=#14a6f7>k</FONT><FONT COLOR=#1a9df4>e</FONT><FONT COLOR=#2195f1> </FONT><FONT COLOR=#288ced>R</FONT><FONT COLOR=#2e83ea>o</FONT><FONT COLOR=#357ae7>k</FONT><FONT COLOR=#3b72e4>u</FONT><FONT COLOR=#4169e1>j</FONT><FONT COLOR=#4d71df>u</FONT><FONT COLOR=#5879dc>u</FONT><FONT COLOR=#6481d9> </FONT><FONT COLOR=#7089d6>Y</FONT><FONT COLOR=#7b91d3>o</FONT><FONT COLOR=#8799cf>n</FONT><FONT COLOR=#92a1cc>s</FONT><FONT COLOR=#9ea9c9>h</FONT><FONT COLOR=#aab1c6>o</FONT><FONT COLOR=#b5b9c3>u</FONT><FONT COLOR=#c0c0c0>!</FONT>","chat")
					view()<<output("<center><B><font size=2><font color=blue>[usr]:2 strikes!","chat")
					view()<<output("<center><B><font size=2><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.health -= damage
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<B><center><font size=2><font color=blue>[usr]:4 strikes!","chat")
					M.health -= damage1
					view()<<output("<B><center><font size=2><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<B><font size=2><center><font color=blue>[usr]:8 strikes!","chat")
					M.health -= damage2
					view()<<output("<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<B><font size=2><center><font color=blue>[usr]:16 strikes!","chat")
					M.health -= damage2
					view()<<output("<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<B><font size=2><center><font color=blue>[usr]:32 strikes!","chat")
					M.health -= damage2
					view()<<output("<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<B><font size=2><center><font color=blue>[usr]:64 strikes!","chat")
					M.health -= damage2
					view()<<output("<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.Death(usr)
					usr.firing = 0
					usr.icon_state = ""
				usr.underlays-='hyuugacircle.dmi'
				usr.underlays-='hyuugacircle.dmi'
				usr.underlays-='hyuugacircle.dmi'
				usr.underlays-='hyuugacircle.dmi'
				usr.underlays-='hyuugacircle.dmi'
				usr.firing = 0
			else
				usr<<output("You failed to use Hakke Rokujuu Yonshou","chat")

mob/hyuuga
	verb
		HakkeHyakuNijuhaSho()
			set name ="Hakke Hyaku Nijuha Sho"
			set category = "Taijutsu"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.bya)
				usr.firing = 1
				usr.underlays+='hyuugacircle.dmi'
				usr.health -= 190
				usr.hashyugahakkehyakunijuhasho += 1
				var/damage1 = round(usr.tai*1.5)
				var/damage = round(usr.tai)
				var/damage2 = round(usr.tai*2)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<font color=silver><center><b><font face=verdana>[usr] says: <FONT COLOR=#b0e0e6>H</FONT><FONT COLOR=#a7d6e6>a</FONT><FONT COLOR=#9dcbe6>k</FONT><FONT COLOR=#92c0e5>k</FONT><FONT COLOR=#88b5e5>e</FONT><FONT COLOR=#7eaae4> </FONT><FONT COLOR=#74a0e4>H</FONT><FONT COLOR=#6a95e3>y</FONT><FONT COLOR=#608ae3>a</FONT><FONT COLOR=#557fe2>k</FONT><FONT COLOR=#4b74e2>u</FONT><FONT COLOR=#4169e1> </FONT><FONT COLOR=#4d71df>N</FONT><FONT COLOR=#5879dc>i</FONT><FONT COLOR=#6481d9>j</FONT><FONT COLOR=#7089d6>u</FONT><FONT COLOR=#7b91d3>h</FONT><FONT COLOR=#8799cf>a</FONT><FONT COLOR=#92a1cc> </FONT><FONT COLOR=#9ea9c9>S</FONT><FONT COLOR=#aab1c6>h</FONT><FONT COLOR=#b5b9c3>o</FONT><FONT COLOR=#c0c0c0>!</FONT> ","chat")
					view()<<output("<B><center><font size=2><font color=blue>[usr]:2 strikes!","chat")
					view()<<output("<B><center><font size=2><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.health -= damage
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<B><center><font size=2><font color=blue>[usr]:4 strikes!","chat")
					M.health -= damage1
					view()<<output("<B><center><font size=2><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<B><font size=2><center><font color=blue>[usr]:8 strikes!","chat")
					M.health -= damage2
					view()<<output("<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<B><font size=2><center><font color=blue>[usr]:16 strikes!","chat")
					M.health -= damage2
					view()<<output("<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<B><font size=2><center><font color=blue>[usr]:32 strikes!","chat")
					M.health -= damage2
					view()<<output("<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<B><font size=2><center><font color=blue>[usr]:64 strikes!","chat")
					M.health -= damage2
					view()<<output("<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.Death(usr)
				sleep(5)
				for(var/mob/M in oview(1))
					if(M.Kaiten||M.sphere)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.immortal)
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Parmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.Sarmor)
						M.armorhitrate += 1
						usr.underlays-='hyuugacircle.dmi'
						return
					if(M.drunk&&M.NonClan)
						view()<<output("[M] dodges [usr]'s attack","chat")
						usr.underlays-='hyuugacircle.dmi'
						return
					view()<<output("<B><font size=2><center><font color=blue>[usr]:128 strikes!","chat")
					M.health -= damage2
					view()<<output("<B><font size=2><center><font color=blue>[usr] hit [M] for [damage] damage!","chat")
					M.Death(usr)
					usr.firing = 0
				usr.firing = 0
				usr.underlays-='hyuugacircle.dmi'
				usr.underlays-='hyuugacircle.dmi'
				usr.underlays-='hyuugacircle.dmi'
				usr.underlays-='hyuugacircle.dmi'
				usr.underlays-='hyuugacircle.dmi'
			else
				usr<<output("You failed to use Hakke Hyaku Nijuha Sho","chat")
mob/hyuuga
	verb
		HakkeKuusho(mob/M in oview(3))
			set name = "Hakke Kuushou"
			set category = "Taijutsu"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(M.drunk&&M.NonClan)
				view()<<output("[M] dodges [usr]'s attack","chat")
				return
			if (M.ingat == 1||M.intank == 1||usr.Kaiten == 1)				.
				return
			if(usr.chakra <= 10)
				usr<<output("Not enough chakra!","chat")
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if (M.inspike)
				usr<<output("Your attack bounces off of [usr]!","chat")
			if(usr.inso)
				usr<<output("Not while in Soutourou!","chat")
			if (M.sphere)
				usr<<output("Your attack bounces off of the sand!","chat")
			if (M.Kaiten)
				var/damage = round(usr.tai)
				usr <<"<B><font size=2><font color=blue>You attack [M] but their kaiten reflects the damage back at you."
				M <<"<B><font size=2><font color=blue>You reflect [usr]'s attack causing them to hurt themself."
				usr.health -= damage
				usr.Death(M)
			else
				if(usr.hakkeK >= 25)
					usr.hakkeK += 1
					usr.firing=1
					usr.hashyugahakkekuushou += 1
					usr.chakra -= 10
					var/damage = round(usr.tai*1.6)
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#87ceeb>H</FONT><FONT COLOR=#83bce7>a</FONT><FONT COLOR=#7ea8e2>k</FONT><FONT COLOR=#7995dd>k</FONT><FONT COLOR=#7481d7>e</FONT><FONT COLOR=#6f6ed2> </FONT><FONT COLOR=#6a5acd>K</FONT><FONT COLOR=#7469d0>u</FONT><FONT COLOR=#7e79d2>u</FONT><FONT COLOR=#8888d5>s</FONT><FONT COLOR=#9397d7>h</FONT><FONT COLOR=#9da6da>o</FONT><FONT COLOR=#a7b6dc>u</FONT><FONT COLOR=#b0c4de>!</FONT>","chat")
					M.health -= damage
					M.Death(usr)
					step(M,usr.dir)
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.hakkeK += 1
						usr.chakra -= 10
						usr.hashyugahakkekuushou += 1
						usr.firing=1
						var/damage = round(usr.tai*1.6)
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#87ceeb>H</FONT><FONT COLOR=#83bce7>a</FONT><FONT COLOR=#7ea8e2>k</FONT><FONT COLOR=#7995dd>k</FONT><FONT COLOR=#7481d7>e</FONT><FONT COLOR=#6f6ed2> </FONT><FONT COLOR=#6a5acd>K</FONT><FONT COLOR=#7469d0>u</FONT><FONT COLOR=#7e79d2>u</FONT><FONT COLOR=#8888d5>s</FONT><FONT COLOR=#9397d7>h</FONT><FONT COLOR=#9da6da>o</FONT><FONT COLOR=#a7b6dc>u</FONT><FONT COLOR=#b0c4de>!</FONT>","chat")
						M.health -= damage
						M.Death(usr)
						step(M,usr.dir)
				sleep(17)
				usr.firing=0
obj
	DemonMirror
		icon='mirror.dmi'
		icon_state=""
		density=1
obj
	DenseThing
		density=1
mob/var/tmp/hyoushou=0
mob/haku
	verb
		MakyouHyoushou(mob/M in oview(11))
			set category = "Ninjutsu"
			set name = "Makyou Hyoushou"
			usr.Handseals()
			if(usr.firing)
				return
			if(usr.chakra<=9999)
				return
			if(!usr.handseals)

				return
			if(!usr.hyoushou)
				usr<<output("To throw needles use Sensatsu, When you are using Hyoushou, Sensatsu Suishou changes to fit your need","chat")
				usr.hyoushou=1
				usr.hashakumakyouhyoushou += 1
				usr.Chakragain()
				usr.chakra-=5000
				M.hyoushou=1
				var/obj/DemonMirror/A = new /obj/DemonMirror
				var/obj/DemonMirror/B = new /obj/DemonMirror
				var/obj/DemonMirror/C = new /obj/DemonMirror
				var/obj/DemonMirror/D = new /obj/DemonMirror
				var/obj/DemonMirror/E = new /obj/DemonMirror
				var/obj/DemonMirror/F = new /obj/DemonMirror
				var/obj/DemonMirror/G = new /obj/DemonMirror
				var/obj/DemonMirror/H = new /obj/DemonMirror
				var/obj/DenseThing/A1 = new /obj/DenseThing
				var/obj/DenseThing/B2 = new /obj/DenseThing
				var/obj/DenseThing/C3 = new /obj/DenseThing
				var/obj/DenseThing/D4 = new /obj/DenseThing
				var/obj/DenseThing/E5 = new /obj/DenseThing
				var/obj/DenseThing/F6 = new /obj/DenseThing
				var/obj/DenseThing/G7 = new /obj/DenseThing
				var/obj/DenseThing/H8 = new /obj/DenseThing
				var/obj/DenseThing/I9 = new /obj/DenseThing
				var/obj/DenseThing/J10 = new /obj/DenseThing
				var/obj/DenseThing/K11 = new /obj/DenseThing
				var/obj/DenseThing/L12 = new /obj/DenseThing
				var/obj/DenseThing/M13 = new /obj/DenseThing
				var/obj/DenseThing/N14 = new /obj/DenseThing
				var/obj/DenseThing/O15 = new /obj/DenseThing
				var/obj/DenseThing/P16 = new /obj/DenseThing
				var/obj/DenseThing/Q17 = new /obj/DenseThing
				var/obj/DenseThing/R18 = new /obj/DenseThing
				var/obj/DenseThing/S19 = new /obj/DenseThing
				var/obj/DenseThing/T20 = new /obj/DenseThing
				var/obj/DenseThing/U21 = new /obj/DenseThing
				var/obj/DenseThing/V22 = new /obj/DenseThing
				var/obj/DenseThing/W23 = new /obj/DenseThing
				var/obj/DenseThing/X24 = new /obj/DenseThing
				A1.owner=usr
				B2.owner=usr
				C3.owner=usr
				D4.owner=usr
				E5.owner=usr
				F6.owner=usr
				G7.owner=usr
				H8.owner=usr
				I9.owner=usr
				J10.owner=usr
				K11.owner=usr
				L12.owner=usr
				M13.owner=usr
				N14.owner=usr
				O15.owner=usr
				P16.owner=usr
				Q17.owner=usr
				R18.owner=usr
				S19.owner=usr
				T20.owner=usr
				U21.owner=usr
				V22.owner=usr
				W23.owner=usr
				X24.owner=usr
				A1.loc = locate(M.x-3,M.y+4,M.z)//Tops
				B2.loc = locate(M.x-2,M.y+4,M.z)//Tops
				C3.loc = locate(M.x-1,M.y+4,M.z)//Tops
				D4.loc = locate(M.x+1,M.y+4,M.z)//Tops
				E5.loc = locate(M.x+2,M.y+4,M.z)//Tops
				F6.loc = locate(M.x+3,M.y+4,M.z)//Tops
				G7.loc = locate(M.x-3,M.y-4,M.z)//Bottoms
				H8.loc = locate(M.x-2,M.y-4,M.z)//Bottoms
				I9.loc = locate(M.x-1,M.y-4,M.z)//Bottoms
				J10.loc = locate(M.x+1,M.y-4,M.z)//Bottoms
				K11.loc = locate(M.x+2,M.y-4,M.z)//Bottoms
				L12.loc = locate(M.x+3,M.y-4,M.z)//Bottoms
				M13.loc = locate(M.x-4,M.y+1,M.z)//Lefts
				N14.loc = locate(M.x-4,M.y+2,M.z)//Lefts
				O15.loc = locate(M.x-4,M.y+3,M.z)//Lefts
				P16.loc = locate(M.x-4,M.y-1,M.z)//Lefts
				Q17.loc = locate(M.x-4,M.y-2,M.z)//Lefts
				R18.loc = locate(M.x-4,M.y-3,M.z)//Lefts
				S19.loc = locate(M.x+4,M.y+1,M.z)//Rights
				T20.loc = locate(M.x+4,M.y+2,M.z)//Rights
				U21.loc = locate(M.x+4,M.y+3,M.z)//Rights
				V22.loc = locate(M.x+4,M.y-1,M.z)//Rights
				W23.loc = locate(M.x+4,M.y-2,M.z)//Rights
				X24.loc = locate(M.x+4,M.y-3,M.z)//Rights
				A.loc = locate(M.x-4,M.y,M.z)
				A.owner=usr
				B.loc = locate(M.x,M.y-4,M.z)
				B.owner=usr
				C.loc = locate(M.x-4,M.y-4,M.z)
				C.owner=usr
				D.loc = locate(M.x+4,M.y,M.z)
				D.owner=usr
				E.loc = locate(M.x+4,M.y+4,M.z)
				E.owner=usr
				F.loc = locate(M.x,M.y+4,M.z)
				F.owner=usr
				G.loc = locate(M.x+4,M.y-4,M.z)
				G.owner=usr
				H.loc = locate(M.x-4,M.y+4,M.z)
				H.owner=usr
				Gotcha
					if(usr.chakra>=5)
						if(usr.hyoushou)
							if(A)
								usr.loc = A.loc
								usr.chakra-=100
							sleep(13)
							if(B)
								usr.loc = B.loc
								usr.chakra-=100
							sleep(13)
							if(C)
								usr.loc = C.loc
								usr.chakra-=100
							sleep(13)
							if(D)
								usr.loc = D.loc
								usr.chakra-=100
							sleep(13)
							if(E)
								usr.loc = E.loc
								usr.chakra-=100
							sleep(13)
							if(F)
								usr.loc = F.loc
								usr.chakra-=100
							sleep(13)
							if(G)
								usr.loc = G.loc
								usr.chakra-=100
							sleep(13)
							if(H)
								usr.loc = H.loc
								usr.chakra-=100
							goto Gotcha
						else
							del(A)
							del(B)
							del(C)
							del(D)
							del(E)
							del(F)
							del(G)
							del(H)
							del(A1)
							del(B2)
							del(C3)
							del(D4)
							del(E5)
							del(F6)
							del(G7)
							del(H8)
							del(I9)
							del(J10)
							del(K11)
							del(L12)
							del(M13)
							del(N14)
							del(O15)
							del(P16)
							del(Q17)
							del(R18)
							del(S19)
							del(T20)
							del(U21)
							del(V22)
							del(W23)
							del(X24)
							sleep(600)
							usr.hyoushou=0
							M.hyoushou=0
							return
					else
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(A1)
						del(B2)
						del(C3)
						del(D4)
						del(E5)
						del(F6)
						del(G7)
						del(H8)
						del(I9)
						del(J10)
						del(K11)
						del(L12)
						del(M13)
						del(N14)
						del(O15)
						del(P16)
						del(Q17)
						del(R18)
						del(S19)
						del(T20)
						del(U21)
						del(V22)
						del(W23)
						del(X24)
						sleep(600)
						usr.hyoushou=0
						M.hyoushou=0
						return
			else
				for(var/obj/DemonMirror/S in world)
					if(S.owner==usr)
						del(S)
				for(var/obj/DenseThing/T in world)
					if(T.owner==usr)
						del(T)
				sleep(600)
				usr.hyoushou=0
				M.hyoushou=0

mob/haku
	verb
		SensatsuSuishou() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Sensatsu Suishou"
			if(usr.firing)
				return
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			else // If the firing var isn't 1...
				if(!usr.hyoushou)
					usr.chakra -= 10
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
					usr.SensatsuN += 1
					usr.hashakusensatsusuishou += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>S</FONT><FONT COLOR=#c4c8c8>e</FONT><FONT COLOR=#c8d0d0>n</FONT><FONT COLOR=#ccd8d8>s</FONT><FONT COLOR=#d1e0e0>a</FONT><FONT COLOR=#d5e8e8>t</FONT><FONT COLOR=#d9f0f0>s</FONT><FONT COLOR=#ddf8f8>u</FONT><FONT COLOR=#e0ffff> </FONT><FONT COLOR=#dbfbfd>S</FONT><FONT COLOR=#d4f6fa>u</FONT><FONT COLOR=#cef1f6>i</FONT><FONT COLOR=#c7ecf3>s</FONT><FONT COLOR=#c1e7f0>h</FONT><FONT COLOR=#bae2ed>o</FONT><FONT COLOR=#b4dde9>u</FONT><FONT COLOR=#add8e6>!</FONT>","chat")
					var/obj/Sensatsu/S1 = new /obj/Sensatsu
					var/obj/Sensatsu/S2 = new /obj/Sensatsu
					var/obj/Sensatsu/S3 = new /obj/Sensatsu
					var/obj/Sensatsu/S4 = new /obj/Sensatsu
					usr.Chakragain()
					S1.loc = usr.loc
					S1.tai=usr.tai
					S1.dir = NORTH
					S1.name="[usr]"
					usr.Savedspeed = usr.Move_Delay
					usr.Move_Delay = usr.Speed2
					S1.Gowner=usr
					walk(S1,NORTH)
					S2.loc = usr.loc
					S2.tai=usr.tai
					S2.dir = SOUTH
					S2.name="[usr]"
					usr.Savedspeed = usr.Move_Delay
					usr.Move_Delay = usr.Speed2
					S2.Gowner=usr
					walk(S2,SOUTH)
					S3.loc = usr.loc
					S3.tai=usr.tai
					S3.dir = WEST
					S3.name="[usr]"
					usr.Savedspeed = usr.Move_Delay
					usr.Move_Delay = usr.Speed2
					S3.Gowner=usr
					walk(S3,WEST)
					S4.loc = usr.loc
					S4.tai=usr.tai
					S4.dir = EAST
					S4.name="[usr]"
					usr.Savedspeed = usr.Move_Delay
					usr.Move_Delay = usr.Speed2
					S4.Gowner=usr
					walk(S4,EAST)
					sleep(10)
					usr.firing = 0
					sleep(45)
					del(S1)
					del(S2)
					del(S3)
					del(S4)
					return
				else
					for(var/mob/M in oview(6,usr))
						if(M.hyoushou)
							usr.chakra -= 20
							usr.SensatsuN += 1
							usr.firing = 1
							usr.hashakusensatsusuishou += 1
							var/obj/Sensatsu/S1 = new /obj/Sensatsu
							var/obj/Sensatsu/S2 = new /obj/Sensatsu
							var/obj/Sensatsu/S3 = new /obj/Sensatsu
							var/obj/Sensatsu/S4 = new /obj/Sensatsu
							S1.loc = usr.loc
							S1.tai=usr.tai
							S1.name="[usr]"
							S1.Gowner=usr
							walk_towards(S1,M)
							sleep(5)
							S2.loc = usr.loc
							S2.tai=usr.tai
							S2.name="[usr]"
							S2.Gowner=usr
							walk_towards(S2,M)
							sleep(5)
							S3.loc = usr.loc
							S3.tai=usr.tai
							S3.name="[usr]"
							S3.Gowner=usr
							walk_towards(S3,M)
							sleep(5)
							S4.loc = usr.loc
							S4.tai=usr.tai
							S4.name="[usr]"
							S4.Gowner=usr
							walk_towards(S4,M)
							sleep(10)
							usr.firing = 0
							sleep(40)
							del(S1)
							del(S2)
							del(S3)
							del(S4)
							return
mob/var
	KyuuN=0
	tmp/captured=0
mob/gaara
	verb
		SabakuSousou()
			set category = "Ninjutsu"
			set name = "Sabaku Sousou"
			for(var/mob/M in oview(10,usr))
				if(usr.sphere)
					return
				if(usr.chakra<=10000)
					usr<<output("Not Enough Chakra","chat")
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 10
					return
				if(M.Sarmor)
					M.armorhitrate += 10
					return
				if(M.captured)
					usr.random=rand(1,3)
					if(usr.random==2)
						usr.firing=1
						usr.hasgaarasabakusousou += 1
						var/damage=usr.nin*20
						view(usr)<<output("Sabaku Sousou!","chat")
						flick("kyuu sousou",M)
						M.overlays-='kyuu.dmi'
						M.overlays-='kyuu.dmi'
						M.overlays-='Gokusamaiso.dmi'
						usr.Chakragain()
						M.overlays-='kyuu.dmi'
						M.overlays-='Gokusamaiso.dmi'
						M.overlays-='Gokusamaiso.dmi'
						M.health-=damage
						M.captured=0
						usr.firing=0
						if(M.health<=0)
							M.Death(usr)
					else
						usr<<output("You fail to use Sabaku Sousou","chat")
						usr.firing=1
						sleep(10)
						usr.firing=0
						return
				else
					return

mob/gaara
	verb
		SabakuKyuu(mob/M in oview(10))
			set category = "Ninjutsu"
			set name = "Sabaku Kyuu"
			usr.Handseals()
			if(!usr.handseals)
				return
			if(usr.firing)
				return
			if(usr.sphere)
				return
			if(usr.Kaiten)
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.chakra<=10000)
				usr<<"Not Enough Chakra"
				return
			if(M.Kaiten)
				return
			if(M.captured)
				usr<<"He is already caught!"
				return
			else
				if(usr.KyuuN>=100)
					usr.chakra -= 10000
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
					usr.KyuuN += 1
					view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Sabaku Kyuu!"
					M.overlays+='kyuu.dmi'
					M.captured=1
					usr.Chakragain()
					M.Frozen=1
					sleep(100)
					if(M)
						M.captured=0
						M.Frozen=0
						M.overlays-='kyuu.dmi'
						M.overlays-='kyuu.dmi'
						M.overlays-='kyuu.dmi'
						M.overlays-='kyuu.dmi'
						usr.firing=0
					return
				else
					usr.random=rand(1,5)
					if(usr.random==1)
						usr.chakra -= 10000
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.KyuuN += 1
						view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Sabaku Kyuu!"
						M.overlays+='kyuu.dmi'
						M.captured=1
						M.Frozen=1
						sleep(100)
						if(M)
							M.captured=0
							M.Frozen=0
							M.overlays-='kyuu.dmi'
							M.overlays-='kyuu.dmi'
							M.overlays-='kyuu.dmi'
							M.overlays-='kyuu.dmi'
							usr.firing=0
						return
					if(usr.random==2)
						usr.chakra -= 10000
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.KyuuN += 1
						view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Sabaku Kyuu!"
						M.overlays+='kyuu.dmi'
						M.captured=1
						M.Frozen=1
						sleep(100)
						if(M)
							M.captured=0
							M.Frozen=0
							M.overlays-='kyuu.dmi'
							M.overlays-='kyuu.dmi'
							M.overlays-='kyuu.dmi'
							M.overlays-='kyuu.dmi'
						usr.firing=0
						return
					if(usr.random==3)
						usr<<"You fail to use Sabaku Kyuu"
						usr.firing=1
						sleep(40)
						usr.firing=0
						return
					if(usr.random==4)
						usr<<"You fail to use Sabaku Kyuu"
						usr.firing=1
						sleep(40)
						usr.firing=0
						return
					if(usr.random==5)
						usr<<"You fail to use Sabaku Kyuu"
						usr.firing=1
						sleep(40)
						usr.firing=0
						return
					sleep(100)
					usr.firing=0
					if(M)
						M.captured=0
mob/medical
	verb
		ChakraScalpals()
			set category = "Ninjutsu"
			set name = "Mystical Palms"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.chakrascapals)
				view()<<"<font color = red>[usr]: Mystical Palms!"
				usr.overlays += 'chakra scalpals.dmi'
				usr.chakrascapals =1
				usr.haschakrascalpel += 1
				usr.nin = usr.nin*2
				usr.tai = usr.tai*2
				usr.gen = usr.gen*2
				usr.verbs += new /mob/medical/verb/SliceTendons()
				usr.verbs += new /mob/medical/verb/ScrewNerves()
				usr.verbs += new /mob/medic/verb/MedicalStyle()
			else if(usr.chakrascapals)
				usr.overlays -= 'chakra scalpals.dmi'
				usr.chakrascapals =0
				usr.nin = usr.Mnin
				usr.tai = usr.Mtai
				usr.gen = usr.Mgen
				usr.verbs -= new /mob/medical/verb/SliceTendons()
				usr.verbs -= new /mob/medical/verb/ScrewNerves()
				usr.verbs -= new /mob/medic/verb/MedicalStyle()
				usr.medicalstyle = 0
				usr.Basic = 1
				usr<<"You revert the Mystical Palms."

obj
	Susanoo1
		icon = 'susanoo.dmi'
		icon_state = "0,0"
		pixel_x = -32
		layer = 999999999999
		density = 0
obj
	Susanoo2
		icon = 'susanoo.dmi'
		icon_state = "1,0"
		density = 0
obj
	Susanoo3
		icon = 'susanoo.dmi'
		icon_state = "2,0"
		pixel_x = 32
		layer = 999999999999
		density = 0
obj
	Susanoo4
		icon = 'susanoo.dmi'
		icon_state = "0,1"
		pixel_x = -32
		pixel_y = 32
		layer = 999999999999
		density = 0
obj
	Susanoo5
		icon = 'susanoo.dmi'
		icon_state = "1,1"
		pixel_y = 32
		layer = 999999999999
		density = 0
obj
	Susanoo6
		icon = 'susanoo.dmi'
		icon_state = "2,1"
		pixel_x = 32
		pixel_y = 32
		layer = 999999999999
		density = 0
obj
	Susanoo7
		icon = 'susanoo.dmi'
		icon_state = "0,2"
		pixel_x = -32
		pixel_y = 64
		layer = 999999999999
		density = 0
obj
	Susanoo8
		icon = 'susanoo.dmi'
		icon_state = "1,2"
		pixel_y = 64
		layer = 999999999999
		density = 0
obj
	Susanoo9
		icon = 'susanoo.dmi'
		icon_state = "2,2"
		pixel_x = 32
		pixel_y = 64
		layer = 999999999999
		density = 0
mob/uchiha
	verb
		Susanoo()
			set category = "Doujutsu"
			set name = "Susanoo"
			set desc = "God of the Storm: Susanoo"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.insusanoo)
				view()<<"<font color = red>[usr]: God of the Storm.........."
				view()<<"<font color = red>[usr]: Susanoo!"
				usr.overlays += new /obj/Susanoo1/
				usr.overlays += new /obj/Susanoo2/
				usr.overlays += new /obj/Susanoo3/
				usr.overlays += new /obj/Susanoo4/
				usr.overlays += new /obj/Susanoo5/
				usr.overlays += new /obj/Susanoo6/
				usr.overlays += new /obj/Susanoo7/
				usr.overlays += new /obj/Susanoo8/
				usr.overlays += new /obj/Susanoo9/
				usr.verbs += /mob/uchiha/verb/Yata
				usr.verbs += /mob/uchiha/verb/SwordOfTotsuka
				usr.nin = usr.nin*2
				usr.tai = usr.tai*2
				usr.gen = usr.gen*2
				usr.inspecialstate = 1
				usr.insusanoo = 1
				usr.blindnessing += 1
			else if(usr.insusanoo)
				usr.nin = usr.Mnin
				usr.tai = usr.Mtai
				usr.gen = usr.Mgen
				usr.verbs -= /mob/uchiha/verb/Yata
				usr.verbs -= /mob/uchiha/verb/SwordOfTotsuka
				usr.inspecialstate = 0
				usr.insusanoo = 0
				usr.overlays -= new /obj/Susanoo1/
				usr.overlays -= new /obj/Susanoo2/
				usr.overlays -= new /obj/Susanoo3/
				usr.overlays -= new /obj/Susanoo4/
				usr.overlays -= new /obj/Susanoo5/
				usr.overlays -= new /obj/Susanoo6/
				usr.overlays -= new /obj/Susanoo7/
				usr.overlays -= new /obj/Susanoo8/
				usr.overlays -= new /obj/Susanoo9/
				usr<<"You revert Susanoo."

obj
	SwordOfTotsuka1
		icon = 'susanoo sword.dmi'
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 8
					return
				if(M.Sarmor)
					M.armorhitrate += 8
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Sword Of Totsuka for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					src.loc = locate(M.x,M.y,M.z)
					M.Death(O)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	SwordOfTotsuka2
		icon = 'susanoo sword.dmi'
		icon_state = "tip"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 8
					return
				if(M.Sarmor)
					M.armorhitrate += 8
					return
				var/damage = round(src.nin*6)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Sword Of Totsuka for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					src.loc = locate(M.x,M.y,M.z)
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/uchiha
	verb
		SwordOfTotsuka()
			set category = "Doujutsu"
			set name = "Sword Of Totsuka"
			set desc = "Sword of the Storm: Sword Of Totsuka"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.insusanoo)
				usr.firing = 1
				usr.Frozen = 1
				var/obj/SwordOfTotsuka1/K = new /obj/SwordOfTotsuka1
				var/obj/SwordOfTotsuka2/J = new /obj/SwordOfTotsuka2
				if(K)
					K.loc = usr.loc
					if(usr.dir==NORTH)
						K.x+=2
						K.y+=1
						walk(K,WEST)
					if(usr.dir==SOUTH)
						K.x-=2
						K.y-=1
						walk(K,EAST)
					if(usr.dir==WEST)
						K.y-=2
						K.x-=1
						walk(K,NORTH)
					if(usr.dir==EAST)
						K.y+=2
						K.x+=1
						walk(K,SOUTH)
					K.nin=src.nin
					K.name="Sword Of Totsuka"
					K.Move_Delay=1.4
					K.Gowner=src
				if(J)
					J.loc = usr.loc
					if(usr.dir==NORTH)
						J.x+=2
						J.y+=2
						walk(J,WEST)
					if(usr.dir==SOUTH)
						J.x-=2
						J.y-=2
						walk(J,EAST)
					if(usr.dir==WEST)
						J.y-=2
						J.x-=2
						walk(J,NORTH)
					if(usr.dir==EAST)
						J.y+=2
						J.x+=2
						walk(J,SOUTH)
					J.nin=src.nin
					J.name="Sword Of Totsuka"
					J.Move_Delay=1.4
					J.Gowner=src
				sleep(9)
				usr.firing = 0
				usr.Frozen = 0
				del(K)
				del(J)

obj
	Yata1
		icon = 'susanoo yata.dmi'
		icon_state = "0,0"
		layer = 999999999999
		density = 1
obj
	Yata2
		icon = 'susanoo yata.dmi'
		icon_state = "1,0"
		layer = 999999999999
		density = 1
obj
	Yata3
		icon = 'susanoo yata.dmi'
		icon_state = "2,0"
		layer = 999999999999
		density = 1
obj
	Yata4
		icon = 'susanoo yata.dmi'
		icon_state = "0,1"
		layer = 999999999999
		density = 1
obj
	Yata5
		icon = 'susanoo yata.dmi'
		icon_state = "1,1"
		layer = 999999999999
		density = 1
obj
	Yata6
		icon = 'susanoo yata.dmi'
		icon_state = "2,1"
		layer = 999999999999
		density = 1
obj
	Yata7
		icon = 'susanoo yata.dmi'
		icon_state = "0,2"
		layer = 999999999999
		density = 1
obj
	Yata8
		icon = 'susanoo yata.dmi'
		icon_state = "1,2"
		layer = 999999999999
		density = 1
obj
	Yata9
		icon = 'susanoo yata.dmi'
		icon_state = "2,2"
		layer = 999999999999
		density = 1
mob/uchiha
	verb
		Yata()
			set category = "Doujutsu"
			set name = "Yata Shield"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.firing)
				view()<<"<font color = red>[usr]: Yata Shield!"
				usr.Frozen = 1
				usr.firing = 1
				var/obj/Yata1/A = new /obj/Yata1/
				var/obj/Yata2/B = new /obj/Yata2/
				var/obj/Yata3/C = new /obj/Yata3/
				var/obj/Yata4/D = new /obj/Yata4/
				var/obj/Yata5/E = new /obj/Yata5/
				var/obj/Yata6/F = new /obj/Yata6/
				var/obj/Yata7/G = new /obj/Yata7/
				var/obj/Yata8/H = new /obj/Yata8/
				var/obj/Yata9/I = new /obj/Yata9/
				A.loc = locate(usr.x-1, usr.y-1, usr.z)
				B.loc = locate(usr.x, usr.y-1, usr.z)
				C.loc = locate(usr.x+1, usr.y-1, usr.z)
				D.loc = locate(usr.x-1, usr.y, usr.z)
				E.loc = locate(usr.x, usr.y, usr.z)
				F.loc = locate(usr.x+1, usr.y, usr.z)
				G.loc = locate(usr.x-1, usr.y+1, usr.z)
				H.loc = locate(usr.x, usr.y+1, usr.z)
				I.loc = locate(usr.x+1, usr.y+1, usr.z)
				sleep(150)
				usr.Frozen = 0
				usr.firing = 0
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
mob/hidan
	verb
		JujutsuShijihyouketsu()
			set category = "Ninjutsu"
			set name = "Jujutsu-Shijihyouketsu"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.immortalcooldown)
				for(var/obj/Religion/jashinsymbol1/L)
					if(L.owner==usr)
						del(L)
				for(var/obj/Religion/jashinsymbol2/R)
					if(R.owner==usr)
						del(R)
				view()<<"<font color = red>[usr]: I drew a Jashin Symbol on the ground from my own blood!"
				usr.immortalcooldown = 1
				var/obj/Religion/jashinsymbol1/A=new(usr.loc)
				var/obj/Religion/jashinsymbol2/B=new(usr.loc)
				A.owner=usr
				B.owner=usr
				usr.immortalcooldown = 0
obj
	Religion
		jashinsymbol1
			icon = 'hidan ritual symbol.dmi'
			icon_state = "top"
			layer=TURF_LAYER+1
			density=0
obj
	Religion
		jashinsymbol2
			icon = 'hidan ritual symbol.dmi'
			icon_state = "bottom"
			pixel_y = -32
			layer=TURF_LAYER+1
			density=0

mob/gaara
	verb
		SunaArmor()
			set category = "Ninjutsu"
			set name = "Suna Armor"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.Sarmor)
				view()<<"<font color = red>[usr]: Suna Armor!"
				usr.hassunaarmor += 1
				usr.icon = 'suna armor.dmi'
				usr.Sarmor = 1
				INSUNAARMOR
				if(usr.Sarmor)
					if(usr.armorhitrate >= 9)
						view()<<"[usr]'s sand armor falls off"
						usr.armorhitrate=0
						usr.icon = usr.Oicon
						usr.Sarmor = 0
					else
						sleep(10)
						goto INSUNAARMOR
			else if(usr.Sarmor)
				view()<<"[usr]'s sand armor falls off"
				usr.armorhitrate=0
				usr.icon = usr.Oicon
				usr.Sarmor = 0

mob/Kidomaru
	verb
		GoldenArmor()
			set category = "Ninjutsu"
			set name = "Golden Armor"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.Sarmor)
				view()<<"<font color = red>[usr]: Golden Armor!"
				usr.hassunaarmor += 1
				usr.overlays += 'golden armor.dmi'
				usr.Sarmor = 1
				INGOLDENARMOR
				if(usr.Sarmor)
					if(usr.armorhitrate >= 13)
						view()<<"[usr]'s golden armor falls off"
						usr.armorhitrate=0
						usr.overlays -= 'golden armor.dmi'
						usr.overlays -= 'golden armor.dmi'
						usr.overlays -= 'golden armor.dmi'
						usr.overlays -= 'golden armor.dmi'
						usr.Sarmor = 0
					else
						sleep(10)
						goto INGOLDENARMOR

mob/konan
	verb
		PaperShrowd()
			set category = "Ninjutsu"
			set name = "Paper Shrowd"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.Parmor)
				view()<<"<font color = red>[usr]: Paper Shrowd!"
				usr.overlays += 'paper shrowd.dmi'
				usr.Parmor = 1
				INPAPERARMOR
				if(usr.Parmor)
					if(usr.armorhitrate >= 16)
						view()<<"[usr]'s paper vanishes"
						usr.armorhitrate=0
						usr.overlays -= 'paper shrowd.dmi'
						usr.Parmor = 0
					else
						sleep(10)
						goto INPAPERARMOR
			else if(usr.Parmor)
				view()<<"[usr]'s paper vanishes"
				usr.armorhitrate=0
				usr.overlays -= 'paper shrowd.dmi'
				usr.Parmor = 0


mob/gaara
	verb
		SunaShuriken()
			set category = "Ninjutsu"
			set name = "Suna Shuriken"
			usr.Handseals()
			if(!usr.handseals)

				return
			if(usr.firing||usr.Kaiten == 1)

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			else // If the firing var isn't 1...
				if(usr.SSU >= 25)
					usr.chakra -= 15
					usr.firing = 1
					usr.SSU += 1
					usr.hasgaarasunashuriken += 1
					view()<<output("[usr] Suna Shuriken!!!","chat")
					var/obj/Sshuriken/K = new /obj/Sshuriken
					K.loc = usr.loc
					K.nin=usr.nin
					usr.Chakragain()
					K.dir = usr.dir
					K.name="[usr]"
					K.Gowner=usr
					walk(K,usr.dir)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					sleep(10)
					usr.firing = 0
					sleep(45)
					del(K)
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 15
						usr.firing = 1
						usr.SSU += 1
						usr.hasgaarasunashuriken += 1
						view()<<output("[usr] Suna Shuriken!!!","chat")
						var/obj/Sshuriken/K = new /obj/Sshuriken
						K.loc = usr.loc
						K.nin=usr.nin
						K.dir = usr.dir
						usr.Chakragain()
						K.name="[usr]"
						K.Gowner=usr
						walk(K,usr.dir)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						sleep(10)
						usr.firing = 0
						sleep(45)
						del(K)
mob/gaara
	verb
		SunaShushinNoJutsu(mob/M in oview(10))
			set category = "Ninjutsu"
			set name = "Suna Shushin No Jutsu"
			if(usr.firing||usr.Kaiten == 1||usr.sphere == 1)

				return
			if(usr.chakra <= 17)
				usr<<output("Not enough Chakra!","chat")
			else
				usr.overlays += 'Sshushin.dmi'
				usr.chakra -= 17
				usr.hasgaarasunashushinnojutsu += 1
				usr.loc = locate(M.x,M.y-1,M.z)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Suna Shushin No Jutsu!!","chat")
				sleep(8)
				usr.overlays -= 'Sshushin.dmi'
				usr.overlays -= 'Sshushin.dmi'
				usr.overlays -= 'Sshushin.dmi'
				usr.overlays -= 'Sshushin.dmi'

obj
	SandSphere1
		icon = 'SandSphere.dmi'
		icon_state = "1"
		layer = 999999999999
		density = 1
obj
	SandSphere2
		icon = 'SandSphere.dmi'
		icon_state = "2"
		layer = 999999999999
		density = 1
obj
	SandSphere3
		icon = 'SandSphere.dmi'
		icon_state = "3"
		layer = 999999999999
		density = 1
obj
	SandSphere4
		icon = 'SandSphere.dmi'
		icon_state = "4"
		layer = 999999999999
		density = 1

mob/gaara
	verb
		SandSphere()
			set category = "Ninjutsu"
			set name = "Suna no Muya"
			if(usr.chakra <= 50)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.indaisannome)
				usr<<"Revert your Daisan no Me(Third Eye)"
				return
			if(usr.resting)
				return
			if(!usr.sphere)
				var/list/O = usr.overlays.Copy()
				view()<<output("<font color = blue>[usr]: Suna no Muya!","chat")
				usr.Frozen=1
				usr.hasgaarasandsphere += 1
				usr.firing = 1
				usr.verbs += new /mob/gaara2/verb/AttackNorth()
				usr.verbs += new /mob/gaara2/verb/AttackSouth()
				usr.verbs += new /mob/gaara2/verb/AttackEast()
				usr.verbs += new /mob/gaara2/verb/AttackWest()
				usr.verbs += new /mob/gaara/verb/DaisannoMe()
				usr.overlays = usr.overlays.Remove(usr.overlays)
				usr.icon = null
				var/obj/SandSphere1/A = new /obj/SandSphere1/
				var/obj/SandSphere2/B = new /obj/SandSphere2/
				var/obj/SandSphere3/C = new /obj/SandSphere3/
				var/obj/SandSphere4/D = new /obj/SandSphere4/
				A.loc = locate(usr.x-1, usr.y+1, usr.z)
				B.loc = locate(usr.x, usr.y+1, usr.z)
				C.loc = locate(usr.x-1, usr.y, usr.z)
				D.loc = locate(usr.x, usr.y, usr.z)
				usr.inspecialstate = 1
				usr.sphere =1
				sleep(pick(150,200,250))
				usr.Frozen=0
				usr.firing = 0
				usr.overlays -= /obj/Sphere
				usr.sphere =0
				usr<<output("You take down the Suna no Muya.","chat")
				usr.DaisannoMeRevert2()
				usr.verbs -= new /mob/gaara/verb/DaisannoMeRevert()
				usr.inspecialstate = 0
				usr.verbs -= new /mob/gaara2/verb/AttackNorth()
				usr.verbs -= new /mob/gaara2/verb/AttackSouth()
				usr.verbs -= new /mob/gaara2/verb/AttackEast()
				usr.verbs -= new /mob/gaara2/verb/AttackWest()
				usr.verbs -= new /mob/gaara/verb/DaisannoMe()
				del(A)
				del(B)
				del(C)
				del(D)
				usr.icon = usr.Oicon
				usr.overlays = O.Copy()

mob/gaara
	verb
		DaisannoMe()
			set name = "Daisan no Me"
			set desc = "Third Eye"
			set category = "Sand Sphere"
			if(!usr.sphere)
				return
			else
				if(usr.indaisannome <= 0)
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Daisan no Me: Third Eye<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.indaisannome = 1
					var/mob/thirdeye/DaisannoMe/A = new /mob/thirdeye/DaisannoMe
					usr.verbs += new /mob/gaara/verb/DaisannoMeRevert()
					usr.client.eye = A
					usr.client.perspective = 255
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'DaisanNoMe.dmi'
						A.name = "[usr]'s Third Eye"
						A.original = usr
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("third eye form",A)
						A.chakra = 99999999999
						A.waterwalk = 1
					return


mob/gaara
	verb
		DaisannoMeRevert()		//like in MJ
			set name = "Daisan no Me Revert"
			set desc = "Third Eye Revert"
			set category = "Sand Sphere"
			for(var/mob/thirdeye/B in world)
				if(B.original == usr)
					if(B.Frozen)
						usr.indaisannome = 0
						usr.firing = 0
						usr.client.eye = usr
						usr.verbs -= new /mob/gaara/verb/DaisannoMeRevert()
						del(B)
					else
						usr.indaisannome = 0
						usr.firing = 0
						usr.client.eye = usr
						usr.verbs -= new /mob/gaara/verb/DaisannoMeRevert()
						del(B)

mob
	proc
		DaisannoMeRevert2()		//like in MJ
			set name = "Daisan no Me Revert"
			set desc = "Third Eye Revert"
			set category = "Sand Sphere"
			for(var/mob/thirdeye/B in world)
				if(B.original == usr)
					if(B.Frozen)
						usr.indaisannome = 0
						usr.firing = 0
						usr.client.eye = usr
						usr.verbs -= new /mob/gaara/verb/DaisannoMeRevert()
						del(B)
					else
						usr.indaisannome = 0
						usr.firing = 0
						usr.client.eye = usr
						usr.verbs -= new /mob/gaara/verb/DaisannoMeRevert()
						del(B)

mob/gaara2
	verb
		AttackNorth()
			set category = "Sand Sphere"
			set name = "Attack North"
			for(var/mob/M in get_step(usr,NORTH))
				if(M.ingat||M.intank)				.
					return
				if(M.Kaiten)
					return
				if(M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = usr.tai*2
				usr.chakra -= 10
				M.overlays += 'up.dmi'
				M.health -= damage
				sleep(3)
				M.overlays -= 'up.dmi'
				if(M.health <=0)
					M.Death(usr)

		AttackSouth()
			set category = "Sand Sphere"
			set name = "Attack South"
			for(var/mob/M in get_step(usr,SOUTH))
				if(M.ingat||M.intank)				.
					return
				if(M.Kaiten)
					return
				if(M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = usr.tai*2
				usr.chakra -= 10
				M.overlays += 'up.dmi'
				M.health -= damage
				sleep(3)
				M.overlays -= 'up.dmi'
				if(M.health <=0)
					M.Death(usr)
		AttackWest()
			set category = "Sand Sphere"
			set name = "Attack West"
			for(var/mob/M in get_step(usr,WEST))
				if(M.ingat||M.intank)				.
					return
				if(M.Kaiten)
					return
				if(M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = usr.tai*2
				usr.chakra -= 10
				M.overlays += 'up.dmi'
				M.health -= damage
				sleep(3)
				M.overlays -= 'up.dmi'
				if(M.health <=0)
					M.Death(usr)
		AttackEast()
			set category = "Sand Sphere"
			set name = "Attack East"
			for(var/mob/M in get_step(usr,EAST))
				if(M.ingat||M.intank)				.
					return
				if(M.Kaiten)
					return
				if(M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = usr.tai*2
				usr.chakra -= 10
				M.overlays += 'up.dmi'
				M.health -= damage
				sleep(3)
				M.overlays -= 'up.dmi'
				if(M.health <=0)
					M.Death(usr)

mob/gaara
	verb
		SunaBunshinNoJutsu()
			set name = "Suna Bunshin no jutsu"
			set desc = "Create a clone of sand that can attack"
			set category = "Ninjutsu"
			usr.Handseals()
			if(usr.chakra <= 17)
				usr << output("Not enough chakra!","chat")
				return
			if (usr.firing)
				return
			if(!usr.handseals)
				return
			else
				usr.KillBunshin()
				usr.firing=1
				usr.hasgaarasunabunshinnojutsu += 1
				view() <<output("<font color=silver><b><font face=verdana>[usr] says:Suna Bunshin No Jutsu!!","chat")
				var/mob/npcs/KBunshin/S = new /mob/npcs/KBunshin
				usr.sunaU += 1
				usr.Chakragain()
				usr.Sbunshin += 1
				if(S)
					S.original = usr
					S.name = "[usr.name]"
					S.icon = usr.icon
					S.overlays += usr.overlays
					S.loc = locate(usr.x, usr.y - 1, usr.z)
					S.tai = usr:tai/8
					S.health = 1
					usr.chakra -= 17
				sleep(20)
				usr.firing=0
				if(usr.Mnin <= usr.cap)
					usr.random = rand(1,6)
					if(random == 5||random==1)
						usr.ninexp += rand(1,10)
						usr.ninup()
						usr.Skills()
						var/ccrandom=rand(1,15)
						if(ccrandom==4||ccrandom==10)
							var/ccgain=rand(1,3)
							if(usr.ChakraC>=100)
								usr.ChakraC=100
							else
								usr.ChakraC+=ccgain
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
				else
					usr.random = rand(1,20)
					if(random == 5||random==1)
						usr.ninexp += rand(1,10)
						usr.ninup()
						usr.Skills()
						var/ccrandom=rand(1,15)
						if(ccrandom==4||ccrandom==10)
							var/ccgain=rand(1,3)
							if(usr.ChakraC>=100)
								usr.ChakraC=100
							else
								usr.ChakraC+=ccgain
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
//Baika no Jutsu    Bubun Baika no Jutsu
mob/Akimichi
	verb
		BaikaNoJutsu() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Baika No Jutsu"
			usr.Handseals()
			if(usr.Henge)
				return
			if(usr.firing)
				return
			if(usr.intank)
				return
			if(usr.chakra <= 11)
				return
			if(usr.calories <= 200)
				return
			if(!usr.handseals)

				return
			else
				view()<<output("<font color=silver><b><font face=verdana>[usr]: Baika No Jutsu!!","chat")
				usr.chakra -= 11
				usr.hasakimichibaikanojutsu += 1
				usr.calories -= 200
				usr.inbaika = 1
				usr.Chakragain()
				sleep(200)
				usr.inbaika = 0
obj
	babunarm
		density=1
		icon='babun.dmi'
		icon_state="arm"
		New()
			..()
			spawn()
				src.delete()
		proc/delete()
			spawn(15)
				del(src)
obj
	babunfist
		density=1
		icon='babun.dmi'
		icon_state="fist"
		Move()
			..()
			var/obj/babunarm/T = new /obj/babunarm
			if(src.dir == NORTH)
				T.loc = src.loc
				T.y = src.y-1
				T.dir = src.dir
			if(src.dir == SOUTH)
				T.loc = src.loc
				T.y = src.y+1
				T.dir = src.dir
			if(src.dir == WEST)
				T.loc = src.loc
				T.x = src.x+1
				T.dir = src.dir
			if(src.dir == EAST)
				T.loc = src.loc
				T.x = src.x-1
				T.dir = src.dir
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.tai*10)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Babun Baika No Jutsu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
mob/Akimichi
	verb
		BabunBaikaNoJutsu()
			set category = "Ninjutsu"
			set name = "Bubun Baika No Jutsu"
			usr.Handseals()
			if(usr.Henge)
				return
			if(usr.firing)
				return
			if(!usr.handseals)

				return
			if(usr.intank)
				return
			if(usr.chakra <= 500)
				return
			if(usr.calories <= 200)
				return
			else
				usr.firing=1
				view()<<output("<font color=silver><b><font face=verdana>[usr]: Bubun Baika No Jutsu!!","chat")
				usr.chakra -= 500
				usr.calories -= 200
				usr.hasakimichibubunbaikanojutsu += 1
				var/obj/babunfist/B = new /obj/babunfist
				B.Gowner=usr
				B.tai = usr.tai
				B.loc = usr.loc
				B.Move_Delay=1.5
				usr.Chakragain()
				walk(B,usr.dir)
				sleep(10)
				usr.firing=0
				sleep(15)
				del(B)
mob/Akimichi
	verb
		NikudanHariSensha()
			set category = "Ninjutsu"
			set name = "Nikudan Hari Sensha"
			usr.kunai=0
			for(var/obj/kunai in usr.contents)
				usr.kunai+=1
			if(usr.kunai < 5)
				usr<<output("<font color=silver><b><font face=verdana>You must have atleast 5 kunais!","chat")
				if(usr.kunai<=0)
					usr.kunai=0
				return
			if(!usr.inbaika)
				usr<<output("<font color=silver><b><font face=verdana>You must first use baika no jutsu!","chat")
				return
			if(usr.firing)
				return
			else .
				if(usr.SpikeN >= 34)
					var/list/O = usr.overlays.Copy()
					view()<<output("<font color=blue><b><font face=verdana>[usr]:Nikudan Hari Sensha!","chat")
					usr.SpikeN += 1
					usr.hasakimichinikudanharisensha += 1
					usr.inspike = 1
					usr.overlays = usr.overlays.Remove(usr.overlays)
					usr.icon='meattank.dmi'
					usr.Savedspeed = usr.Move_Delay
					usr.Move_Delay = usr.Speed2
					usr.firing = 1
					sleep(100)
					usr.icon = usr.Oicon
					usr.overlays = O.Copy()
					usr.inspike = 0
					usr.Move_Delay = usr.Savedspeed
					usr.firing = 0
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						view()<<output("<font color=blue><b><font face=verdana>[usr]:Nikudan Hari Sensha","chat")
						usr.MN += 1
						usr.inspike= 1
						usr.hasakimichinikudanharisensha += 1
						usr.icon='meattank.dmi'
						usr.Savedspeed = usr.Move_Delay
						usr.Move_Delay = usr.Speed2
						usr.firing = 1
						usr.overlays += 'meattank.dmi'
						sleep(100)
						usr.icon = usr.Oicon
						usr.inspike = 0
						usr.overlays -= 'meattank.dmi'
						usr.Move_Delay = usr.Savedspeed
						usr.firing = 0
mob/Akimichi
	verb
		NikudanSensha()
			set category = "Ninjutsu"
			set name = "Nikudan Sensha"
			if(usr.inbaika == 0)
				usr<<output("<font color=silver><b><font face=verdana>You must first use baika no jutsu!","chat")
			if(usr.ingat == 1||usr.Kaiten == 1||usr.intank == 1||usr.firing)

				return
			else .
				if(usr.MN >= 34)
					var/list/O = usr.overlays.Copy()
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Nikudan Sensha!","chat")
					usr.MN += 1
					usr.intank = 1
					usr.hasakimichinikudansensha += 1
					usr.overlays = usr.overlays.Remove(usr.overlays)
					usr.icon='MTS.dmi'
					usr.Savedspeed = usr.Move_Delay
					usr.Move_Delay = usr.Speed3
					usr.firing = 1
					sleep(100)
					usr.icon = usr.Oicon
					usr.overlays = O.Copy()
					usr.intank = 0
					usr.Move_Delay = usr.Savedspeed
					usr.firing = 0
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Nikudan Sensha!","chat")
						usr.MN += 1
						usr.intank = 1
						usr.icon='MTS.dmi'
						usr.hasakimichinikudansensha += 1
						usr.Savedspeed = usr.Move_Delay
						usr.Move_Delay = usr.Speed3
						usr.firing = 1
						usr.overlays += 'MTS.dmi'
						sleep(100)
						usr.icon = usr.Oicon
						usr.intank = 0
						usr.overlays -= 'MTS.dmi'
						usr.Move_Delay = usr.Savedspeed
						usr.firing = 0
mob/aburame
	verb
		DestroyKonchuu()
			set category = "Ninjutsu"
			set name = "Destroy Konchuu"
			for(var/mob/M in world)
				if(M.havekonchuu)
					M.havekonchuu=0
					M<<"A Konchuu has fallen off"
					usr<<output("A Konchuu has fallen off [M]'s shoulder","chat")

mob/aburame
	verb
		summonkonchuu()
			set category = "Ninjutsu"
			set name = "Summon Konchuu"
			if(usr.firing)
				return
			if(usr.chakra <= 10)
				usr<<output("Not enough Chakra!","chat")
			else
				usr.chakra -= 15
				usr.Konchuu = 15
				usr<<output("You now have 15 Konchuu","chat")
mob/var/tmp/konchuuperson
mob/aburame
	verb
		Placekonchuu(mob/M in oview(2))
			set category = "Ninjutsu"
			set name = "Place Konchuu"
//			if(M)
//				if(M.havekonchuu)
//					usr<<output("Only one bug at a time.","chat")
//					return
			if(usr.firing)
				return
			if(M.Kaiten||M.sphere)
				usr << output("Your Konchuu would be killed if you put it on them right now!","chat")
				return
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(usr.Konchuu <= 0)
				usr<<output("You dont have any konchuu bugs to place!","chat")
				return
			if(usr.chakra <= 12)
				usr<<output("Not enough Chakra!","chat")
				return
			else
				usr<<output("You place a chakra draining Konchuu on [M]!","chat")
				usr.chakra -= 12
				usr.Konchuu -= 1
				M.havekonchuu = 1
				M.konchuuperson="[usr]"
				M.placebug()
				sleep(600)
				if(M)
					M.havekonchuu=0
					M.konchuuperson=""
					M<<"[usr]'s bug has fallen off your shoulder."
					usr<<output("A bug has fallen off of [M]'s shoulder.","chat")
mob/proc/placebug()
	if(!src.havekonchuu)
		return
	else
		src.chakra -= 100
		if(src.chakra<=0)
			src.chakra = 0
		sleep(10)
		src.placebug()
mob/var/tmp/konchdelay=0
mob/aburame
	verb
		ExplodeKonchuu()
			set category = "Ninjutsu"
			set name = "Explode Konchuu"
			usr.Handseals()
			if(usr.konchdelay)
				return
			if(!usr.handseals)

				return
			for(var/mob/M in world)
				if(M.havekonchuu&&M.konchuuperson=="[usr]")
					usr.konchdelay=1
					usr.hasaburameexplodekonchuu += 1
					flick("boom",M)
					var/damage = round(usr.nin*4)
					M<<output("[usr]'s Konchuu explodes on your shoulder giving you [damage] damage!","chat")
					usr<<output("A Konchuu explodes on [M]'s shoulder giving them [damage] damage!","chat")
					M.havekonchuu=0
					M.konchuuperson=null
					usr.Chakragain()
					M.health -= damage
					M.Death(usr)
			sleep(30)
			usr.konchdelay=0
obj
	bunshins
		KekkaiKonchuuBunshinnoJutsu
			verb/KekkaiKonchuuBunshinnoJutsu()
				set name = "Kekkai Konchuu Bunshin no jutsu"
				set desc = "Create a clone out of bugs"
				set category = "Ninjutsu"
				usr.Handseals()
				if(usr.Konchuu <= 10)
					usr << output("Not enough bugs!","chat")
					return
				if(usr.chakra <= 25)
					usr << output("Not enough chakra!","chat")
					return
				if (usr.firing)
					return
				if(!usr.handseals)

					return
				else
					usr.KillBunshin()
					view() <<output("<font color=silver><b><font face=verdana>[usr] says:Kekkai Konchuu Bunshin No Jutsu!!","chat")
					usr.firing = 1
					usr.hasaburamekekkaikonchuubunshinnojutsu += 1
					var/mob/npcs/KBunshin/S = new /mob/npcs/KBunshin
					usr.KKbunshin += 1
					usr.Chakragain()
					usr.Konchuu -= 5
					if(S)
						S.original = usr
						S.name = "[usr.name]"
						S.icon = usr.icon
						S.overlays += usr.overlays
						S.loc = locate(usr.x, usr.y - 1, usr.z)
						S.tai = usr.Mtai/2
						S.health = usr.maxhealth/2
						usr.chakra -= 17
					sleep(30)
					usr.firing = 0
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,5)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,7)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
mob/var/tmp/jourou=0
mob/Hunternin
	verb
		JourouSenbon(mob/M in oview(3))
			set category="Ninjutsu"
			set name="Jourou Senbon"
			if(usr.firing)
				return
			if(M.Kaiten)
				return
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(M.sphere)
				return
			if(M.jourou)
				usr<<output("He is vulnerable (Hes already under the effects of a Senbon)","chat")
				return
			if(usr.chakra>=50)
				usr.firing=1
				sleep(10)
				usr.random=rand(1,8)
				if(usr.random==1)
					var/damage=usr.tai
					usr<<output("You hit [M]'s leg with Jourou Senbon ([damage] damage)","chat")
					M<<output("Your leg has been hit by [usr]'s Jourou Senbon slowing your movements ([damage] damage)!","chat")
					M.Move_Delay=10
					M.jourou=1
					M.health-=damage
					if(M.health<=0)
						M.Death(usr)
						usr.firing=0
						return
					usr.firing=0
					sleep(300)
					M.jourou=0
					M.Move_Delay=0
					return
				if(usr.random==6)
					var/damage=usr.tai*2
					usr<<output("You hit [M]'s torso with Jourou Senbon causing significant damage ([damage] damage)!","chat")
					M<<output("Your torso has been hit by [usr]'s Jourou Senbon causing significant damage ([damage] damage)!","chat")
					M.jourou=1
					M.health-=damage
					if(M.health<=0)
						M.Death(usr)
						usr.firing=0
						return
					usr.firing=0
					sleep(300)
					M.jourou=0
					return
				if(usr.random==8)
					var/damage=usr.tai
					usr<<output("You hit [M]'s eyes with Jourou Senbon causing coordination loss ([damage] damage)!","chat")
					M<<output("Your eyes have been hit by [usr]'s Jourou Senbon causing coordination loss ([damage] damage)!","chat")
					M.jourou=1
					M.screwed=1
					M.health-=damage
					if(M.health<=0)
						M.Death(usr)
						usr.firing=0
						return
					usr.firing=0
					sleep(300)
					M.jourou=0
					M.screwed=0
					return
				else
					usr.firing=1
					usr<<output("You missed!","chat")
					sleep(20)
					usr.firing=0
					return
			else
				usr<<output("Not enough Chakra","chat")
				return
mob/var
	bakuretsuN=0
	bakuretsuuse=0
mob/Missingnin
	verb
		BakuretsuBunshin()
			set category = "Ninjutsu"
			set name="Bakuretsu Kage Bunshin"
			usr.Handseals()
			if(usr.firing)
				return
			if(!usr.handseals)

				return
			if(usr.bakuretsuuse)
				return
			for(var/mob/npcs/Bunshin/B in world)
				if(B.original == usr)
					usr.bakuretsuuse=1
					flick("smoke2",B)
					view(B)<<output("[usr]'s Bunshin explodes!","chat")
					var/damage=usr.nin*5
					for(var/mob/M in oview(2,B))
						M<<output("You have taken [damage] damage!","chat")
						del(B)
						usr<<output("You have given [damage] damage to [M]!","chat")
						M.health-=damage
						if(M.health<=0)
							M.Death(usr)
					sleep(300)
					usr.bakuretsuuse=0
					return

mob/Lee
	verb
		Lotus()
			set category = "Taijutsu"
			set name = "Lotus"
			if(usr.firing||usr.Kaiten||usr.rank=="Student")

				return
			else
				switch(input("What gate would you like to open?","Gates") in list ("Initial Gate","Heal Gate","Life Gate","Harm Gate","Limit Gate","View Gate","Wonder Gate","Death Gate","Close gates","Close Window"))
					if("Initial Gate")
						if(usr.gate1 == 0)
							if(usr.lotusS >= 10)
								view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Initial gate open!!","chat")
								usr.lotusS += 1
								usr.health -= usr.health/2
								usr.tai = usr.Mtai*1.3
								usr.Move_Delay =Speed2
								usr.hasgate += 1
								usr.overlays += 'lotus.dmi'
								usr.Ldamage()
								usr.gate1 = 1
								return
							else
								usr.random = rand (1,4)
								if(usr.random == 1||usr.random == 4)
									view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Initial gate open!!","chat")
									usr.lotusS += 1
									usr.hasgate += 1
									usr.health -= usr.health/2
									usr.tai = usr.Mtai*1.3
									usr.Move_Delay =Speed2
									usr.overlays += 'lotus.dmi'
									usr.Ldamage()
									usr.gate1 = 1
									return
								else
									usr<<output("<B><font color = blue>You failed to open the initial gate!","chat")
									usr.gate8 = 0
									usr.gate7 = 0
									usr.gate6 = 0
									usr.gate5 = 0
									usr.gate4 = 0
									usr.gate3 = 0
									usr.gate2 = 0
									usr.gate1 = 0
									usr.tai = usr.Mtai
									usr.overlays -= 'lotus.dmi'
									usr.overlays -= 'lotus2.dmi'
									usr.overlays -= 'lotus3.dmi'
									usr.overlays -= 'lotus4.dmi'
									usr.overlays -= 'lotus5.dmi'
									usr.overlays -= 'lotus6.dmi'
									usr.overlays -= 'lotus7.dmi'
									usr.overlays -= 'lotus8.dmi'
									usr.Move_Delay = Speed1
									return
						else
							view()<<output("The initial gate is already open!","chat")
					if("Heal Gate")
						if(usr.gate2 == 0)
							if(usr.gate1 == 1)
								if(usr.lotusS >= 17)
									usr.lotusS += 1
									view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Heal gate open!!","chat")
									usr.health = usr.maxhealth
									usr.tai = usr.Mtai*1.5
									usr.Move_Delay =Speed3
									usr.overlays -= 'lotus.dmi'
									usr.overlays += 'lotus2.dmi'
									usr.Ldamage()
									usr.hasgate += 1
									usr.gate2 = 1
									return
								else
									usr.random = rand (1,4)
									if(usr.random == 1||usr.random == 4)
										view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Heal gate open!!","chat")
										usr.lotusS += 1
										usr.hasgate += 1
										usr.health = usr.maxhealth
										usr.tai = usr.Mtai*1.5
										usr.Move_Delay =Speed3
										usr.overlays -= 'lotus.dmi'
										usr.overlays += 'lotus2.dmi'
										usr.Ldamage()
										usr.gate2 = 1
										return
									else
										usr<<output("<B><font color = blue>You failed to open the heal gate!","chat")
										usr.gate8 = 0
										usr.gate7 = 0
										usr.gate6 = 0
										usr.gate5 = 0
										usr.gate4 = 0
										usr.gate3 = 0
										usr.gate2 = 0
										usr.gate1 = 0
										usr.tai = usr.Mtai
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays -= 'lotus3.dmi'
										usr.overlays -= 'lotus4.dmi'
										usr.overlays -= 'lotus5.dmi'
										usr.overlays -= 'lotus6.dmi'
										usr.overlays -= 'lotus7.dmi'
										usr.overlays -= 'lotus8.dmi'
										usr.Move_Delay = Speed1
										return
							else
								view()<<output("The Initial gate must be open first!","chat")
						else
							view()<<output("The Heal gate is already open!","chat")
					if("Life Gate")
						if(usr.gate3 == 0)
							if(usr.gate2 == 1)
								if(usr.lotusS >= 27)
									view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Life gate open!!","chat")
									usr.lotusS += 1
									usr.tai = usr.Mtai*1.8
									usr.overlays -= 'lotus.dmi'
									usr.overlays -= 'lotus2.dmi'
									usr.overlays += 'lotus3.dmi'
									usr.Move_Delay =Speed3
									usr.gate3 = 1
									usr.hasgate += 1
									usr.Ldamage()
									return
								else
									usr.random = rand (1,4)
									if(usr.random == 1||usr.random == 4)
										view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Life gate open!!","chat")
										usr.lotusS += 1
										usr.hasgate += 1
										usr.tai = usr.Mtai*1.8
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays += 'lotus3.dmi'
										usr.Move_Delay =Speed3
										usr.gate3 = 1
										usr.Ldamage()
										return
									else
										usr<<output("<B><font color = blue>You failed to open the life gate!","chat")
										usr.gate8 = 0
										usr.gate7 = 0
										usr.gate6 = 0
										usr.gate5 = 0
										usr.gate4 = 0
										usr.gate3 = 0
										usr.gate2 = 0
										usr.gate1 = 0
										usr.tai = usr.Mtai
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays -= 'lotus3.dmi'
										usr.overlays -= 'lotus4.dmi'
										usr.overlays -= 'lotus5.dmi'
										usr.overlays -= 'lotus6.dmi'
										usr.overlays -= 'lotus7.dmi'
										usr.overlays -= 'lotus8.dmi'
										usr.Move_Delay = Speed1
										return
							else
								view()<<output("The heal gate must be open first!","chat")
						else
							view()<<output("The Life gate is already open!","chat")
					if("Harm Gate")
						if(usr.gate4 == 0)
							if(usr.gate3 == 1)
								if(usr.lotusS >= 40)
									view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Harm gate open!!","chat")
									usr.lotusS += 1
									usr.tai = usr.Mtai*2
									usr.health += 1000
									usr.overlays -= 'lotus.dmi'
									usr.overlays -= 'lotus2.dmi'
									usr.overlays -= 'lotus3.dmi'
									usr.overlays += 'lotus4.dmi'
									usr.Move_Delay =Speed4
									usr.gate4 = 1
									usr.hasgate += 1
									usr.Ldamage()
									return
								else
									usr.random = rand (1,6)
									if(usr.random == 1||usr.random == 4)
										view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Harm gate open!!","chat")
										usr.lotusS += 1
										usr.hasgate += 1
										usr.tai = usr.Mtai*2
										usr.health += 1000
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays -= 'lotus3.dmi'
										usr.overlays += 'lotus4.dmi'
										usr.Move_Delay =Speed4
										usr.gate4 = 1
										usr.Ldamage()
										return
									else
										usr<<output("<B><font color = blue>You failed to open the harm gate!","chat")
										usr.gate8 = 0
										usr.gate7 = 0
										usr.gate6 = 0
										usr.gate5 = 0
										usr.gate4 = 0
										usr.gate3 = 0
										usr.gate2 = 0
										usr.gate1 = 0
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays -= 'lotus3.dmi'
										usr.overlays -= 'lotus4.dmi'
										usr.overlays -= 'lotus5.dmi'
										usr.overlays -= 'lotus6.dmi'
										usr.overlays -= 'lotus7.dmi'
										usr.overlays -= 'lotus8.dmi'
										usr.tai = usr.Mtai
										usr.Move_Delay = Speed1
										return
							else
								usr<<output("You must first open the life gate.","chat")
						else
							view()<<output("The Harm gate is already open!","chat")
					if("Limit Gate")
						if(usr.gate5 == 0)
							if(usr.gate4 == 1)
								if(usr.lotusS >= 65)
									view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Limit gate open!!","chat")
									usr.lotusS += 1
									usr.tai = usr.Mtai*2.2
									usr.overlays -= 'lotus.dmi'
									usr.overlays -= 'lotus2.dmi'
									usr.overlays -= 'lotus3.dmi'
									usr.overlays -= 'lotus4.dmi'
									usr.overlays += 'lotus5.dmi'
									usr.Move_Delay =Speed5
									usr.gate5 = 1
									usr.hasgate += 1
									usr.Ldamage()
									return
								else
									usr.random = rand (1,10)
									if(usr.random == 1||usr.random == 4)
										view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Limit gate open!!","chat")
										usr.lotusS += 1
										usr.hasgate += 1
										usr.tai = usr.Mtai*2.2
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays -= 'lotus3.dmi'
										usr.overlays -= 'lotus4.dmi'
										usr.overlays += 'lotus5.dmi'
										usr.Move_Delay =Speed5
										usr.gate5 = 1
										usr.Ldamage()
										return
									else
										usr<<output("<B><font color = blue>You failed to open the limit gate!","chat")
										usr.gate8 = 0
										usr.gate7 = 0
										usr.gate6 = 0
										usr.gate5 = 0
										usr.gate4 = 0
										usr.gate3 = 0
										usr.gate2 = 0
										usr.gate1 = 0
										usr.tai = usr.Mtai
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays -= 'lotus3.dmi'
										usr.overlays -= 'lotus4.dmi'
										usr.overlays -= 'lotus5.dmi'
										usr.overlays -= 'lotus6.dmi'
										usr.overlays -= 'lotus7.dmi'
										usr.overlays -= 'lotus8.dmi'
										usr.Move_Delay = Speed1
										return
							else
								usr<<output("You must first open the harm gate.","chat")
						else
							usr<<output("The Limit gate is already open!","chat")
							return
					if("View Gate")
						if(usr.gate6 == 0)
							if(usr.gate5 == 1)
								if(usr.lotusS >= 100)
									view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: View gate open!!","chat")
									usr.lotusS += 1
									usr.tai = usr.Mtai*2.6
									usr.overlays -= 'lotus.dmi'
									usr.overlays -= 'lotus2.dmi'
									usr.overlays -= 'lotus3.dmi'
									usr.overlays -= 'lotus4.dmi'
									usr.overlays -= 'lotus5.dmi'
									usr.overlays += 'lotus6.dmi'
									usr.Move_Delay =0
									usr.gate6 = 1
									usr.hasgate += 1
									usr.Ldamage()
									return
								else
									usr.random = rand (1,10)
									if(usr.random == 1||usr.random == 4)
										view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: View gate open!!","chat")
										usr.lotusS += 1
										usr.hasgate += 1
										usr.tai = usr.Mtai*2.5
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays -= 'lotus3.dmi'
										usr.overlays -= 'lotus4.dmi'
										usr.overlays -= 'lotus5.dmi'
										usr.overlays += 'lotus6.dmi'
										usr.Move_Delay =0
										usr.gate7 = 1
										usr.Ldamage()
										return
									else
										usr<<output("<B><font color = blue>You failed to open the View gate!","chat")
										usr.gate8 = 0
										usr.gate7 = 0
										usr.gate6 = 0
										usr.gate5 = 0
										usr.gate4 = 0
										usr.gate3 = 0
										usr.gate2 = 0
										usr.gate1 = 0
										usr.tai = usr.Mtai
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays -= 'lotus3.dmi'
										usr.overlays -= 'lotus4.dmi'
										usr.overlays -= 'lotus5.dmi'
										usr.overlays -= 'lotus6.dmi'
										usr.overlays -= 'lotus7.dmi'
										usr.overlays -= 'lotus8.dmi'
										usr.Move_Delay = Speed1
										return
							else
								usr<<output("You must first open the limit gate.","chat")
						else
							usr<<output("The View gate is already open!","chat")
							return
					if("Wonder Gate")
						if(usr.gate7 == 0)
							if(usr.gate6 == 1)
								if(usr.lotusS >= 300)
									view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Wonder gate open!!","chat")
									usr.lotusS += 1
									usr.tai = usr.Mtai*4
									usr.overlays -= 'lotus.dmi'
									usr.overlays -= 'lotus2.dmi'
									usr.overlays -= 'lotus3.dmi'
									usr.overlays -= 'lotus4.dmi'
									usr.overlays -= 'lotus5.dmi'
									usr.overlays -= 'lotus6.dmi'
									usr.overlays += 'lotus7.dmi'
									usr.Move_Delay =0
									usr.gate7 = 1
									usr.hasgate += 1
									usr.Ldamage()
									return
								else
									usr.random = rand (1,10)
									if(usr.random == 1||usr.random == 4)
										view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Wonder gate open!!","chat")
										usr.lotusS += 1
										usr.hasgate += 1
										usr.tai = usr.Mtai*4
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays -= 'lotus3.dmi'
										usr.overlays -= 'lotus4.dmi'
										usr.overlays -= 'lotus5.dmi'
										usr.overlays -= 'lotus6.dmi'
										usr.overlays += 'lotus7.dmi'
										usr.Move_Delay =0
										usr.gate7 = 1
										usr.Ldamage()
										return
									else
										usr<<output("<B><font color = blue>You failed to open the Wonder gate!","chat")
										usr.gate8 = 0
										usr.gate7 = 0
										usr.gate6 = 0
										usr.gate5 = 0
										usr.gate4 = 0
										usr.gate3 = 0
										usr.gate2 = 0
										usr.gate1 = 0
										usr.tai = usr.Mtai
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays -= 'lotus3.dmi'
										usr.overlays -= 'lotus4.dmi'
										usr.overlays -= 'lotus5.dmi'
										usr.overlays -= 'lotus6.dmi'
										usr.overlays -= 'lotus7.dmi'
										usr.overlays -= 'lotus8.dmi'
										usr.Move_Delay = 0
										return
							else
								usr<<output("You must first open the view gate.","chat")
						else
							usr<<output("The Wonder gate is already open!","chat")
							return
					if("Death Gate")
						if(usr.gate8 == 0)
							if(usr.gate7 == 1)
								if(usr.lotusS >= 500)
									view()<<output("<B><font color = blue>Death gate open!!","chat")
									usr.lotusS += 1
									usr.tai = usr.Mtai*3000
									usr.overlays -= 'lotus.dmi'
									usr.overlays -= 'lotus2.dmi'
									usr.overlays -= 'lotus3.dmi'
									usr.overlays -= 'lotus4.dmi'
									usr.overlays -= 'lotus5.dmi'
									usr.overlays -= 'lotus6.dmi'
									usr.overlays -= 'lotus7.dmi'
									usr.overlays += 'lotus8.dmi'
									usr.Move_Delay =0
									usr.gate8 = 1
									usr.hasgate += 1
									usr.Ldamage()
									return
								else
									usr.random = rand (1,10)
									if(usr.random == 1||usr.random == 4)
										view()<<output("<B><font color = blue>Death gate open!!","chat")
										usr.lotusS += 1
										usr.hasgate += 1
										usr.tai = usr.tai*6000
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays -= 'lotus3.dmi'
										usr.overlays -= 'lotus4.dmi'
										usr.overlays -= 'lotus5.dmi'
										usr.overlays -= 'lotus6.dmi'
										usr.overlays -= 'lotus7.dmi'
										usr.overlays += 'lotus8.dmi'
										usr.Move_Delay =0
										usr.gate8 = 1
										usr.Ldamage()
										return
									else
										usr<<output("<B><font color = blue>You failed to open the Death gate!","chat")
										usr.gate8 = 0
										usr.gate7 = 0
										usr.gate6 = 0
										usr.gate5 = 0
										usr.gate4 = 0
										usr.gate3 = 0
										usr.gate2 = 0
										usr.gate1 = 0
										usr.tai = usr.Mtai
										usr.overlays -= 'lotus.dmi'
										usr.overlays -= 'lotus2.dmi'
										usr.overlays -= 'lotus3.dmi'
										usr.overlays -= 'lotus4.dmi'
										usr.overlays -= 'lotus5.dmi'
										usr.overlays -= 'lotus6.dmi'
										usr.overlays -= 'lotus7.dmi'
										usr.overlays -= 'lotus8.dmi'
										usr.Move_Delay = 0
										return
							else
								usr<<output("You must first open the view gate.","chat")
						else
							usr<<output("The Wonder gate is already open!","chat")
							return
					if("Close gates")
						usr<<output("<B><font color = blue>You stop using lotus.","chat")
						usr.gate8 = 0
						usr.gate7 = 0
						usr.gate6 = 0
						usr.gate5 = 0
						usr.gate4 = 0
						usr.gate3 = 0
						usr.gate2 = 0
						usr.gate1 = 0
						usr.tai = usr.Mtai
						usr.Move_Delay = Speed1
						usr.overlays -= 'lotus.dmi'
						usr.overlays -= 'lotus2.dmi'
						usr.overlays -= 'lotus3.dmi'
						usr.overlays -= 'lotus4.dmi'
						usr.overlays -= 'lotus5.dmi'
						usr.overlays -= 'lotus6.dmi'
						usr.overlays -= 'lotus7.dmi'
						usr.overlays -= 'lotus8.dmi'
mob
	proc
		lotusoff()
			if(src.health <= 1)
				src.gate8 = 0
				src.gate7 = 0
				src.gate6 = 0
				src.gate5 = 0
				src.gate4 = 0
				src.gate3 = 0
				src.gate2 = 0
				src.gate1 = 0
				src.tai = usr.Mtai
				src.overlays -= 'lotus.dmi'
				src.Move_Delay = 2
mob
	proc
		Ldamage()
			if(src.gate2 == 1&&src.gate3 == 0)
				src.health -= 100
				src.lotusoff()
				if(src.health<=0)
					src.Death(usr)
					usr.dead=1
				sleep(30)
				src.Ldamage()
			if(src.gate3 == 1&&src.gate4 == 0)
				src.health -= 151
				src.lotusoff()
				if(src.health<=0)
					src.Death(usr)
					usr.dead=1
				sleep(25)
				src.Ldamage()
			if(src.gate4 == 1&&src.gate5 == 0)
				src.health -= 200
				src.lotusoff()
				if(src.health<=0)
					src.Death(usr)
					usr.dead=1
				sleep(22)
				src.Ldamage()
			if(src.gate5 == 1)
				src.health -= 250
				src.lotusoff()
				if(src.health<=0)
					src.Death(usr)
					usr.dead=1
				sleep(20)
				src.Ldamage()
			if(src.gate8 == 1)
				src.health -= 25000
				src.lotusoff()
				if(src.health<=0)
					src.Death(usr)
					usr.dead=1
				sleep(20)
				src.Ldamage()
			else
				return

mob/Lee
	verb
		KonohaReppu(mob/M in get_step(src,src.dir))
			set category = "Taijutsu"
			set name = "Konoha Renpuu"
			if (M.inspike)
				return
			if(usr.firing)
				return
			if (M.sphere)
				return
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(M.drunk&&M.NonClan)
				view()<<output("[M] dodges [usr]'s attack","chat")
				return
			if (M.Kaiten)
				usr <<output("You attack [M] but their kaiten reflects the damage back at you.","chat")
				M <<output("You reflect [usr]'s attack causing them to hurt themself.","chat")
				usr.health -= 10
				if(src.health<=0)
					usr.Death(M)
					usr.dead=1
				return
			if (M.ingat == 1)
				usr <<output( "Your attack bounces off of [M] because they are in gatsuuga..","chat")
				return
			else
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#6495ed>K</FONT><FONT COLOR=#549cf0>o</FONT><FONT COLOR=#43a3f3>n</FONT><FONT COLOR=#33abf7>o</FONT><FONT COLOR=#22b2fa>h</FONT><FONT COLOR=#11b9fd>a</FONT><FONT COLOR=#00bfff> </FONT><FONT COLOR=#20c3fb>R</FONT><FONT COLOR=#3fc8f6>e</FONT><FONT COLOR=#5fccf1>n</FONT><FONT COLOR=#7ed0eb>p</FONT><FONT COLOR=#9ed4e6>u</FONT><FONT COLOR=#bdd9e1>u</FONT><FONT COLOR=#dcdcdc>!</FONT>","chat")
				var/damage=usr.tai*5
				M.health -= damage
				M.Death(usr)
				usr.hasleekonoharenpuu += 1
				usr.firing=1
				view()<<output("[M] takes [damage] damage from Konoha Renpuu!","chat")
				if(M)
					if(usr.dir==NORTH)
						M.dir=NORTH
					if(usr.dir==WEST)
						M.dir=WEST
					if(usr.dir==SOUTH)
						M.dir=SOUTH
					if(usr.dir==EAST)
						M.dir=EAST
				sleep(14)
				usr.firing=0
mob/Lee
	verb
		KonohaGenkurikiSenpuu()
			set category = "Taijutsu"
			set name = "Konoha Genuriki Senpuu"
			for(var/mob/M in oview(1,usr))
				if(M.drunk&&M.NonClan)
					view()<<output("[M] dodges [usr]'s attack","chat")
					return
				if (M.sphere)
					usr<<output("Your attack bounces off of the sand!","chat")
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				if (M.inspike)
					usr<<output("Your attack bounces off of [usr]!","chat")
					return
				if(usr.firing)
					return
				if (M.Kaiten)
					var/damage = round(usr.tai)
					if(damage <= 1)
						damage = 1
						usr <<"You attack [M] but their kaiten hakkeshou reflects the damage back at you."
						M <<"You reflect [usr]'s attack causing them to hurt themselfs."
						usr.health -= damage/2
					if(usr.health<=0)
						usr.Death(M)
						return
					else
						usr <<"You attack [M] but their kaiten hakkeshou reflects the damage back at you."
						M <<"You reflect [usr]'s attack causing them to hurt themselfs."
						usr.health -= damage
						if(usr.health<=0)
							usr.Death(M)

						return
				if (M.ingat)
					usr << output("Your attack bounces off of [M] because they are in gatsuuga..","chat")
					return
				else
					var/damage = round(usr.tai*14)
					usr.firing=1
					usr.hasleekonohagenurikisenpuu += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Konoha Genuriki Senpuu!","chat")
					view()<<output("[M] has been hit by Konoha Genuriki Senpuu for [damage] Damage","chat")
					M.health -= damage
					if(M.health<=0)
						M.Death(usr)
					step(M,usr.dir)
					sleep(20)
					usr.firing=0
mob/Lee
	verb
		KonohaSenpuu()
			set category = "Taijutsu"
			set name = "Konoha Senpuu"
			for(var/mob/M in oview(1,usr))
				if(M.drunk&&M.NonClan)
					view()<<output("[M] dodges [usr]'s attack","chat")
					return
				if (M.sphere)
					usr<<output("Your attack bounces off of the sand!","chat")
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				if (M.inspike)
					usr<<output("Your attack bounces off of [usr]!","chat")
					return
				if(usr.firing)
					return
				if (M.Kaiten)
					var/damage = round(usr.tai)
					if(damage <= 1)
						damage = 1
						usr <<output("You attack [M] but their kaiten hakkeshou reflects the damage back at you.","chat")
						M <<output("You reflect [usr]'s attack causing them to hurt themselfs.","chat")
						usr.health -= damage/2
					if(usr.health<=0)
						usr.Death(M)
						return
					else
						usr <<output("You attack [M] but their kaiten hakkeshou reflects the damage back at you.","chat")
						M <<output("You reflect [usr]'s attack causing them to hurt themselfs.","chat")
						usr.health -= damage
						if(usr.health<=0)
							usr.Death(M)

						return
				if (M.ingat)
					usr << output("Your attack bounces off of [M] because they are in gatsuuga..","chat")
					return
				else
					var/damage = round(usr.tai*8)
					usr.firing=1
					usr.hasleekonohasenpuu += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#6495ed>K</FONT><FONT COLOR=#549cf0>o</FONT><FONT COLOR=#43a3f3>n</FONT><FONT COLOR=#33abf7>o</FONT><FONT COLOR=#22b2fa>h</FONT><FONT COLOR=#11b9fd>a</FONT><FONT COLOR=#00bfff> </FONT><FONT COLOR=#20c3fb>S</FONT><FONT COLOR=#3fc8f6>e</FONT><FONT COLOR=#5fccf1>n</FONT><FONT COLOR=#7ed0eb>p</FONT><FONT COLOR=#9ed4e6>u</FONT><FONT COLOR=#bdd9e1>u</FONT><FONT COLOR=#dcdcdc>!</FONT>","chat")
					view()<<output("[M] has been hit by Konoha Senpuu for [damage] Damage","chat")
					M.health -= damage
					if(M.health<=0)
						M.Death(usr)
					step(M,usr.dir)
					sleep(20)
					usr.firing=0

obj
	GanGeki
		icon = 'GanGeki.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by GanGeki Boulder Attack for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/GanGekitrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 GanGekitrail
  icon = 'GanGeki.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/Jiroubou
	verb
		GanGeki() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "GanGeki"
			set desc = "Boulder Attack"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.GanGekiuses >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.GanGekiuses += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>GanGeki Boulder Attack</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/GanGeki/K = new /obj/GanGeki
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.GanGekiuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>GanGeki Boulder Attack</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/GanGeki/K = new /obj/GanGeki
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use GanGeki Boulder Attack","chat")

mob/Jiroubou
	verb
		HouShou(mob/M in get_step(src,NORTH))
			set name = "HouShou"
			set category = "Taijutsu"
			set desc = "Demolishing Palm"
			if (M.ingat||M.intank)
				return
			if (M.sphere)
				return
			if (M.Kaiten)
				return
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(usr.health <= 1000)
				usr<<output("Not enough health","chat")
				return
			if (M.inspike)
				return
			if(usr.firing)
				return
			else
				usr.firing=1
				var/damage = round(usr.tai*20)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#90ee90>HouShou</FONT><FONT COLOR=#9ae69a> </FONT><FONT COLOR=#b2b2b2>Demolishing Palm</FONT><FONT COLOR=#696969>!</FONT>","chat")
				usr.health -= usr.health/3
				if(M)
					step(M,NORTH)
					sleep(5)
					step(M,NORTH)
					sleep(5)
					step(M,NORTH)
					sleep(5)
					step(M,NORTH)
					sleep(5)
					step(M,NORTH)
					sleep(5)
					step(M,NORTH)
					sleep(5)
					step(M,NORTH)
					sleep(5)
					step(M,NORTH)
					M.health -= damage
				view()<<output("[usr] does [damage] to [M] with HouShou Demolishing Palm!","chat")
				M.Death(usr)
				usr.firing=0

mob/Jiroubou
	verb
		ShouGekiShou(mob/M in get_step(src,SOUTH))
			set name = "ShouGekiShou"
			set category = "Taijutsu"
			set desc = "Rising Palm Attack"
			if (M.ingat||M.intank)
				return
			if (M.sphere)
				return
			if (M.Kaiten)
				return
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(usr.health <= 1000)
				usr<<output("Not enough health","chat")
				return
			if (M.inspike)
				return
			if(usr.firing)
				return
			else
				usr.firing=1
				var/damage = round(usr.tai*5)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#90ee90>ShouGekiShou</FONT><FONT COLOR=#9ae69a> </FONT><FONT COLOR=#b2b2b2>Rising Palm Attack</FONT><FONT COLOR=#696969>!</FONT>","chat")
				usr.health -= usr.health/3
				if(M)
					step(M,SOUTH)
					sleep(5)
					step(M,SOUTH)
					sleep(5)
					step(M,SOUTH)
					sleep(5)
					step(M,SOUTH)
					sleep(5)
					step(M,SOUTH)
					sleep(5)
					step(M,SOUTH)
					sleep(5)
					step(M,SOUTH)
					sleep(5)
					step(M,SOUTH)
					M.health -= damage
				view()<<output("[usr] does [damage] to [M] with ShouGekiShou Rising Palm Attack!","chat")
				M.Death(usr)
				usr.firing=0

mob/Jiroubou
	verb
		AtsuShou(mob/M in get_step(src,EAST))
			set name = "AtsuShou"
			set category = "Taijutsu"
			set desc = "Pressure Palm"
			if (M.ingat||M.intank)
				return
			if (M.sphere)
				return
			if (M.Kaiten)
				return
			if(M.immortal)
				return
			if(M.Parmor)
				M.armorhitrate += 1
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				return
			if(usr.health <= 1000)
				usr<<output("Not enough health","chat")
				return
			if (M.inspike)
				return
			if(usr.firing)
				return
			else
				usr.firing=1
				var/damage = round(usr.tai*10)
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#90ee90>AtsuShou</FONT><FONT COLOR=#9ae69a> </FONT><FONT COLOR=#b2b2b2>Pressure Palm</FONT><FONT COLOR=#696969>!</FONT>","chat")
				usr.health -= usr.health/3
				if(M)
					step(M,EAST)
					sleep(5)
					step(M,EAST)
					sleep(5)
					step(M,EAST)
					sleep(5)
					step(M,EAST)
					sleep(5)
					step(M,EAST)
					sleep(5)
					step(M,EAST)
					sleep(5)
					step(M,EAST)
					sleep(5)
					step(M,EAST)
					M.health -= damage
				view()<<output("[usr] does [damage] to [M] with AtsuShou Pressure Palm!","chat")
				M.Death(usr)
				usr.firing=0

mob/Lee
	verb
		OmoteRenge(mob/M in get_step(src,NORTH))
			set name = "Omote Renge"
			set category = "Taijutsu"
			if (M.ingat||M.intank)
				return
			if (M.sphere)
				return
			if (M.Kaiten)
				return
			if(M.immortal)
				usr.firing=1
				M.Frozen = 0
				usr.hasleeomoterenge += 1
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#90ee90>O</FONT><FONT COLOR=#9ae69a>m</FONT><FONT COLOR=#a4dca4>o</FONT><FONT COLOR=#add3ad>t</FONT><FONT COLOR=#b7c9b7>e</FONT><FONT COLOR=#c0c0c0> </FONT><FONT COLOR=#b2b2b2>R</FONT><FONT COLOR=#a4a4a4>e</FONT><FONT COLOR=#959595>n</FONT><FONT COLOR=#868686>g</FONT><FONT COLOR=#787878>e</FONT><FONT COLOR=#696969>!</FONT>","chat")
				usr.health -= usr.health/3
				flick('omote form.dmi',M)
				usr.overlays += 'omote.dmi'
				if(M)
					step(M,NORTH)
					step(M,NORTH)
					step(M,NORTH)
					sleep(8)
					usr.loc=M.loc
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(6)
					usr.loc=M.loc
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
				usr.Move_Delay = 5
				usr.overlays-='omote.dmi'
				usr.overlays-='omote.dmi'
				usr.overlays-='omote.dmi'
				usr.overlays-='omote.dmi'
				usr.firing=0
				sleep(90)
				usr.Move_Delay = 0
				return
			if(M.Parmor)
				M.armorhitrate += 1
				usr.firing=1
				M.Frozen = 0
				usr.hasleeomoterenge += 1
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#90ee90>O</FONT><FONT COLOR=#9ae69a>m</FONT><FONT COLOR=#a4dca4>o</FONT><FONT COLOR=#add3ad>t</FONT><FONT COLOR=#b7c9b7>e</FONT><FONT COLOR=#c0c0c0> </FONT><FONT COLOR=#b2b2b2>R</FONT><FONT COLOR=#a4a4a4>e</FONT><FONT COLOR=#959595>n</FONT><FONT COLOR=#868686>g</FONT><FONT COLOR=#787878>e</FONT><FONT COLOR=#696969>!</FONT>","chat")
				usr.health -= usr.health/3
				flick('omote form.dmi',M)
				usr.overlays += 'omote.dmi'
				if(M)
					step(M,NORTH)
					step(M,NORTH)
					step(M,NORTH)
					sleep(8)
					usr.loc=M.loc
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(6)
					usr.loc=M.loc
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
				usr.Move_Delay = 5
				usr.overlays-='omote.dmi'
				usr.overlays-='omote.dmi'
				usr.overlays-='omote.dmi'
				usr.overlays-='omote.dmi'
				usr.firing=0
				sleep(90)
				usr.Move_Delay = 0
				return
			if(M.Sarmor)
				M.armorhitrate += 9
				usr.firing=1
				M.Frozen = 0
				usr.hasleeomoterenge += 1
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#90ee90>O</FONT><FONT COLOR=#9ae69a>m</FONT><FONT COLOR=#a4dca4>o</FONT><FONT COLOR=#add3ad>t</FONT><FONT COLOR=#b7c9b7>e</FONT><FONT COLOR=#c0c0c0> </FONT><FONT COLOR=#b2b2b2>R</FONT><FONT COLOR=#a4a4a4>e</FONT><FONT COLOR=#959595>n</FONT><FONT COLOR=#868686>g</FONT><FONT COLOR=#787878>e</FONT><FONT COLOR=#696969>!</FONT>","chat")
				usr.health -= usr.health/3
				flick('omote form.dmi',M)
				usr.overlays += 'omote.dmi'
				if(M)
					step(M,NORTH)
					step(M,NORTH)
					step(M,NORTH)
					sleep(8)
					usr.loc=M.loc
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(6)
					usr.loc=M.loc
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
				usr.Move_Delay = 5
				usr.overlays-='omote.dmi'
				usr.overlays-='omote.dmi'
				usr.overlays-='omote.dmi'
				usr.overlays-='omote.dmi'
				usr.firing=0
				sleep(90)
				usr.Move_Delay = 0
				return
			if(usr.health <= 1000)
				usr<<output("Not enough health","chat")
				return
			if (M.inspike)
				return
			if(!usr.gate1)
				usr<<output("You must have atleast the first gate open to use this!","chat")
				return
			if(usr.firing)
				return
			else
				usr.firing=1
				M.Frozen = 0
				var/damage = round(usr.tai*20)
				usr.hasleeomoterenge += 1
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#90ee90>O</FONT><FONT COLOR=#9ae69a>m</FONT><FONT COLOR=#a4dca4>o</FONT><FONT COLOR=#add3ad>t</FONT><FONT COLOR=#b7c9b7>e</FONT><FONT COLOR=#c0c0c0> </FONT><FONT COLOR=#b2b2b2>R</FONT><FONT COLOR=#a4a4a4>e</FONT><FONT COLOR=#959595>n</FONT><FONT COLOR=#868686>g</FONT><FONT COLOR=#787878>e</FONT><FONT COLOR=#696969>!</FONT>","chat")
				usr.health -= usr.health/3
				flick('omote form.dmi',M)
				usr.overlays += 'omote.dmi'
				if(M)
					step(M,NORTH)
					step(M,NORTH)
					step(M,NORTH)
					sleep(8)
					usr.loc=M.loc
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(3)
					step(M,NORTH)
					usr.loc=M.loc
					sleep(6)
					usr.loc=M.loc
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					sleep(3)
					step(M,SOUTH)
					usr.loc=M.loc
					M.health -= damage
				view()<<output("[usr] does [damage] to [M] with Omote Renge!","chat")
				M.Death(usr)
				usr.Move_Delay = 5
				usr.overlays-='omote.dmi'
				usr.overlays-='omote.dmi'
				usr.overlays-='omote.dmi'
				usr.overlays-='omote.dmi'
				usr.firing=0
				sleep(90)
				usr.Move_Delay = 0
obj
	Uratrail
		icon = 'ura.dmi'
		icon_state = "trail"
		density = 1
mob/Lee
	verb
		UraRenge(mob/M in get_step(src,SOUTH))
			set name = "Ura Renge"
			set category = "Taijutsu"
			if (M.ingat||M.intank)
				return
			if (M.inspike)
				return
			if(M.immortal)
				usr.firing=0
				M.Frozen = 0
				usr.health -= usr.health/7
				usr.hasleeurarenge += 1
				var/obj/Uratrail/K = new /obj/Uratrail
				var/obj/Uratrail/F = new /obj/Uratrail
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>U</FONT><FONT COLOR=#e9e9e9>r</FONT><FONT COLOR=#dbdbdb>a</FONT><FONT COLOR=#cecece> </FONT><FONT COLOR=#c0c0c0>R</FONT><FONT COLOR=#cbc6be>e</FONT><FONT COLOR=#d6ccbb>n</FONT><FONT COLOR=#e0d3b9>g</FONT><FONT COLOR=#ebd9b6>e</FONT><FONT COLOR=#f5deb3>!</FONT>","chat")
				var/damage = round(usr.tai*14)
				M.overlays += 'ura.dmi'
				M.health -= damage
				if(M.health <= 0)
					M.Death(usr)
					if(M)
						M.overlays -= 'ura.dmi'
					return
				M.Death(usr)
				sleep(3)
				K.loc = M.loc
				step(M,SOUTH)
				sleep(3)
				F.loc = M.loc
				step(M,SOUTH)
				sleep(5)
				del(F)
				step(M,NORTH)
				sleep(5)
				del(K)
				step(M,NORTH)
				if(M)
					M.overlays -= 'ura.dmi'
				usr.Move_Delay = 5
				usr.firing=0
				sleep(90)
				usr.Move_Delay=0
				return
				return
			if(M.Parmor)
				M.armorhitrate += 5
				usr.firing=0
				M.Frozen = 0
				usr.health -= usr.health/7
				usr.hasleeurarenge += 1
				var/obj/Uratrail/K = new /obj/Uratrail
				var/obj/Uratrail/F = new /obj/Uratrail
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>U</FONT><FONT COLOR=#e9e9e9>r</FONT><FONT COLOR=#dbdbdb>a</FONT><FONT COLOR=#cecece> </FONT><FONT COLOR=#c0c0c0>R</FONT><FONT COLOR=#cbc6be>e</FONT><FONT COLOR=#d6ccbb>n</FONT><FONT COLOR=#e0d3b9>g</FONT><FONT COLOR=#ebd9b6>e</FONT><FONT COLOR=#f5deb3>!</FONT>","chat")
				var/damage = round(usr.tai*14)
				M.overlays += 'ura.dmi'
				M.health -= damage
				if(M.health <= 0)
					M.Death(usr)
					if(M)
						M.overlays -= 'ura.dmi'
					return
				M.Death(usr)
				sleep(3)
				K.loc = M.loc
				step(M,SOUTH)
				sleep(3)
				F.loc = M.loc
				step(M,SOUTH)
				sleep(5)
				del(F)
				step(M,NORTH)
				sleep(5)
				del(K)
				step(M,NORTH)
				if(M)
					M.overlays -= 'ura.dmi'
				usr.Move_Delay = 5
				usr.firing=0
				sleep(90)
				usr.Move_Delay=0
				return
			if(M.Sarmor)
				M.armorhitrate += 5
				usr.firing=0
				M.Frozen = 0
				usr.health -= usr.health/7
				usr.hasleeurarenge += 1
				var/obj/Uratrail/K = new /obj/Uratrail
				var/obj/Uratrail/F = new /obj/Uratrail
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>U</FONT><FONT COLOR=#e9e9e9>r</FONT><FONT COLOR=#dbdbdb>a</FONT><FONT COLOR=#cecece> </FONT><FONT COLOR=#c0c0c0>R</FONT><FONT COLOR=#cbc6be>e</FONT><FONT COLOR=#d6ccbb>n</FONT><FONT COLOR=#e0d3b9>g</FONT><FONT COLOR=#ebd9b6>e</FONT><FONT COLOR=#f5deb3>!</FONT>","chat")
				var/damage = round(usr.tai*14)
				M.overlays += 'ura.dmi'
				M.health -= damage
				if(M.health <= 0)
					M.Death(usr)
					if(M)
						M.overlays -= 'ura.dmi'
					return
				M.Death(usr)
				sleep(3)
				K.loc = M.loc
				step(M,SOUTH)
				sleep(3)
				F.loc = M.loc
				step(M,SOUTH)
				sleep(5)
				del(F)
				step(M,NORTH)
				sleep(5)
				del(K)
				step(M,NORTH)
				if(M)
					M.overlays -= 'ura.dmi'
				usr.Move_Delay = 5
				usr.firing=0
				sleep(90)
				usr.Move_Delay=0
				return
			if(usr.health <= 1000)
				usr<<output("Not enough health","chat")
				return
			if (M.sphere == 1)
				return
			if (M.Kaiten == 1)
				return
			if(usr.gate3 == 0)
				usr<<output("You must have atleast the third gate open to use this!","chat")
			if(usr.firing)
				return
			else
				usr.firing=0
				M.Frozen = 0
				usr.health -= usr.health/7
				usr.hasleeurarenge += 1
				var/obj/Uratrail/K = new /obj/Uratrail
				var/obj/Uratrail/F = new /obj/Uratrail
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>U</FONT><FONT COLOR=#e9e9e9>r</FONT><FONT COLOR=#dbdbdb>a</FONT><FONT COLOR=#cecece> </FONT><FONT COLOR=#c0c0c0>R</FONT><FONT COLOR=#cbc6be>e</FONT><FONT COLOR=#d6ccbb>n</FONT><FONT COLOR=#e0d3b9>g</FONT><FONT COLOR=#ebd9b6>e</FONT><FONT COLOR=#f5deb3>!</FONT>","chat")
				var/damage = round(usr.tai*14)
				M.overlays += 'ura.dmi'
				M.health -= damage
				view()<<output("[usr] does [damage] to [M] with Ura Renge!","chat")
				if(M.health <= 0)
					M.Death(usr)
					if(M)
						M.overlays -= 'ura.dmi'
					return
				M.Death(usr)
				sleep(3)
				K.loc = M.loc
				step(M,SOUTH)
				sleep(3)
				F.loc = M.loc
				step(M,SOUTH)
				sleep(5)
				del(F)
				step(M,NORTH)
				sleep(5)
				del(K)
				step(M,NORTH)
				if(M)
					M.health -= damage
					view()<<output("[usr] does [damage] to [M] with Ura Renge!","chat")
					M.Death(usr)
					M.overlays -= 'ura.dmi'
				usr.Move_Delay = 5
				usr.firing=0
				sleep(90)
				usr.Move_Delay=0
obj
	shibari
		icon = 'kagemane.dmi'
		icon_state = "head"
		density=1
		Move()
			..()
			var/obj/shibaritrail/T = new /obj/shibaritrail
			if(src.dir == NORTH)
				T.loc = src.loc
				T.y = src.y-1
				T.dir = src.dir
				T.owner=src.owner
			if(src.dir == SOUTH)
				T.loc = src.loc
				T.y = src.y+1
				T.dir = src.dir
				T.owner=src.owner
			if(src.dir == WEST)
				T.loc = src.loc
				T.x = src.x+1
				T.dir = src.dir
				T.owner=src.owner
			if(src.dir == EAST)
				T.loc = src.loc
				T.x = src.x-1
				T.dir = src.dir
				T.owner=src.owner
			if(src.dir == NORTHWEST)
				T.loc = src.loc
				T.y = src.y-1
				T.x = src.x+1
				T.dir = src.dir
				T.owner=src.owner
			if(src.dir == NORTHEAST)
				T.loc = src.loc
				T.y = src.y-1
				T.x = src.x-1
				T.dir = src.dir
				T.owner=src.owner
			if(src.dir == SOUTHWEST)
				T.loc = src.loc
				T.x = src.x+1
				T.y = src.y+1
				T.dir = src.dir
				T.owner=src.owner
			if(src.dir == SOUTHEAST)
				T.loc = src.loc
				T.x = src.x-1
				T.y = src.y+1
				T.dir = src.dir
				T.owner=src.owner
		Bump(A)
			var/mob/O = src.owner
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.counter)
					usr<<"They copy and reflect it back at you."
					M<<"You copy and reflect it back at them."
					usr.health -= M.Mnin/5
					del(src)
					return
				src.loc=M.loc
				for(var/mob/C in src.loc)
					view(M)<<"[O]: Shadow Possesion Technique if a Success!!!"
					if(O.chakra<=O.chakra/2)
						src.move=0
					C.Frozen=1
					C.caught=1
					LOL
						if(O.chakra<=5000&&O.Kshibari)
							C.Frozen=0
							O.Frozen=0
							C.caught=0
							C.overlays-='kagekubi.dmi'
							C.overlays-='kagekubi.dmi'
							C.overlays-='kagekubi.dmi'
							C.kubi=0
							for(var/obj/shibaritrail/T in world)
								if(T.owner==O)
									del(T)
									O.Frozen=0
									C.caught=0
									C.overlays-='kagekubi.dmi'
									C.overlays-='kagekubi.dmi'
									C.overlays-='kagekubi.dmi'
									C.kubi=0
							del(src)
						else
							O.chakra-=170
							sleep(10)
							goto LOL
			if(O.chakra<=5000)
				del(src)
				O<<"You have run out of chakra"
				for(var/obj/shibaritrail/T in world)
					O.Frozen=0
					if(T.owner == O)
						O.Frozen=0
						del(T)
						return
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					for(var/obj/shibaritrail/B in world)
						if(B.owner==src.owner)
							del(B)
					del(src)
			if(istype(A,/obj/))
				for(var/obj/shibaritrail/B in world)
					if(B.owner==src.owner)
						del(B)
					del(src)
				del(src)
obj
	shibaritrail
		icon = 'kagemane.dmi'
		icon_state="trail"
obj/var
	delay = 0
mob/var/tmp
	caught = 0
	Kshibari = 0
	freeztime=0
	kubi=0
obj/var/tmp
	target=""
	move=1
mob/nara
	verb
		kageshibari(mob/M in oview(10))
			set category = "Ninjutsu"
			set name = "Kage Shibari no Jutsu"
			usr.Handseals()
			if(usr.resting)
				return
			if(usr.meditating)
				return
			if(usr.firing)
				return
			if(!usr.handseals)
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.chakra <= 1)
				usr<<"Not enough Chakra!"
				return
			if(!usr.meditatemode)
				usr<<output("You must be in Meditate mode!","chat")
				return
			else
				if(usr.Kshibari)
					for(var/obj/shibari/K in world)
						if(K.owner==usr)
							del(K)
							usr.Kshibari=0
							usr.Frozen=0
							M.Frozen=0
							M.caught=0
							usr.controlled = null
							usr.client.eye = src
							M.overlays-='kagekubi.dmi'
							M.overlays-='kagekubi.dmi'
							M.overlays-='kagekubi.dmi'
					for(var/obj/shibaritrail/T in world)
						if(T.owner==usr)
							del(T)
							usr.Kshibari=0
							usr.Frozen=0
							M.Frozen=0
							M.caught=0
							usr.controlled = null
							usr.client.eye = src
							M.overlays-='kagekubi.dmi'
							M.overlays-='kagekubi.dmi'
							M.overlays-='kagekubi.dmi'
				else
					view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#708090>K</FONT><FONT COLOR=#707f8d>a</FONT><FONT COLOR=#6f7c89>g</FONT><FONT COLOR=#6f7a85>e</FONT><FONT COLOR=#6e7781> </FONT><FONT COLOR=#6d757d>S</FONT><FONT COLOR=#6c7379>h</FONT><FONT COLOR=#6b7075>i</FONT><FONT COLOR=#6b6e71>b</FONT><FONT COLOR=#6a6b6d>a</FONT><FONT COLOR=#696969>r</FONT><FONT COLOR=#777777>i</FONT><FONT COLOR=#848484> </FONT><FONT COLOR=#929292>N</FONT><FONT COLOR=#a0a0a0>o</FONT><FONT COLOR=#aeaeae> </FONT><FONT COLOR=#bbbbbb>J</FONT><FONT COLOR=#c9c9c9>u</FONT><FONT COLOR=#d7d7d7>t</FONT><FONT COLOR=#e5e5e5>s</FONT><FONT COLOR=#f2f2f2>u</FONT><FONT COLOR=#ffffff>!</FONT>"
					var/obj/shibari/K = new /obj/shibari
					K.loc = usr.loc
					usr.Chakragain()
					K.Move_Delay = 2
					K.gen = usr.gen
					usr.Kshibari=1
					K.owner = usr
					K.target=M
					usr.Frozen=1
					usr.controlled = K
					usr.client.eye = K
					usr.client.perspective = 255

		ExtendShadow()
			set category = "Ninjutsu"
			set name = "Extend Shadow"
			usr.chakra -= 100
			for(var/obj/shibari/K in world)
				if(K.owner == usr)
					step_towards(K,K.target)
				if(usr.chakra<=5)
					del(K)
					usr.Kshibari=0
					usr<<output("You have run out of chakra","chat")
					for(var/obj/shibaritrail/T in world)
						usr.Frozen=0
						if(T.owner == usr)
							usr.Frozen=0
							del(T)
		RetractShadow()
			set category = "Ninjutsu"
			set name = "Retract Shadow"
			usr.chakra -= 50
			for(var/obj/shibari/K in world)
				K.move=1
				if(K.owner == usr)
					for(var/mob/M in K.loc)
						if(K.owner == M)
							if(K.loc == M.loc)
								del(K)
								usr.Frozen=0
								usr.Kshibari=0
								M.Frozen=0
								for(var/obj/shibaritrail/A in world)
									if(A.owner==usr)
										del(A)
								return
					for(var/obj/shibaritrail/T in oview(1,K))
						if(T.owner==usr)
							K.loc = T.loc
							K.dir=T.dir
							del(T)
						else
							del(K)
							for(var/obj/shibaritrail/L in world)
								if(L.owner==usr)
									del(L)
							usr.Frozen=0
							usr.kubi=0
							usr.Kshibari=0
							usr.firing=0
						for(var/mob/M in oview(11,K))
							if(M==K.target)
								if(K.loc==M.loc)
									M.Frozen=1
									M.caught=1
								else
									M.Frozen=0
									M.caught=0
									M.kubi=0
									M.overlays-='kagekubi.dmi'
									M.overlays-='kagekubi.dmi'
									M.overlays-='kagekubi.dmi'
		KageKubiShibaru()
			set category = "Ninjutsu"
			set name="Kage Kubi Shibaru"
			if(usr.firing)
				return
			for(var/obj/shibari/K in world)
				if(K.owner==usr)
					for(var/mob/M in world)
						if(M.caught&&!M.kubi)
							M.kubi=1
							usr.Chakragain()
							usr.chakra-=100
							usr.hasnarakagekubishibaru += 1
							M.overlays+='kagekubi.dmi'
							var/damage=round(usr.gen*2.5-M.gen)
							if(damage<=5)
								usr<<output("Your neck bind is too weak, [M] breaks out!","chat")
								return
							else
								ROFL
									if(usr.chakra<=5)
										M.Frozen=0
										usr.Frozen=0
										M.caught=0
										M.kubi=0
										M.overlays-='kagekubi.dmi'
										M.overlays-='kagekubi.dmi'
										M.overlays-='kagekubi.dmi'
										for(var/obj/shibaritrail/T in world)
											if(T.owner==usr)
												del(T)
												usr.Frozen=0
												M.caught=0
												M.caught=0
												M.Frozen=0
												usr.controlled = null
												usr.client.eye = src
												M.kubi=0
												M.overlays-='kagekubi.dmi'
												M.overlays-='kagekubi.dmi'
												M.overlays-='kagekubi.dmi'
												return
									if(!M.caught)
										M.Frozen=0
										usr.Frozen=0
										M.caught=0
										M.kubi=0
										M.overlays-='kagekubi.dmi'
										M.overlays-='kagekubi.dmi'
										M.overlays-='kagekubi.dmi'
										for(var/obj/shibaritrail/T in world)
											if(T.owner==usr)
												del(T)
												usr.Frozen=0
												M.caught=0
												M.caught=0
												M.Frozen=0
												usr.controlled = null
												usr.client.eye = src
												M.kubi=0
												M.overlays-='kagekubi.dmi'
												M.overlays-='kagekubi.dmi'
												M.overlays-='kagekubi.dmi'
												return
									if(!usr.Kshibari)
										M.Frozen=0
										usr.Frozen=0
										M.caught=0
										M.kubi=0
										M.overlays-='kagekubi.dmi'
										M.overlays-='kagekubi.dmi'
										M.overlays-='kagekubi.dmi'
										for(var/obj/shibaritrail/T in world)
											if(T.owner==usr)
												del(T)
												usr.Frozen=0
												M.caught=0
												M.caught=0
												usr.controlled = null
												usr.client.eye = src
												M.Frozen=0
												M.kubi=0
												M.overlays-='kagekubi.dmi'
												M.overlays-='kagekubi.dmi'
												M.overlays-='kagekubi.dmi'
									if(!M.kubi)
										M.Frozen=0
										usr.Frozen=0
										M.caught=0
										M.kubi=0
										M.overlays-='kagekubi.dmi'
										M.overlays-='kagekubi.dmi'
										M.overlays-='kagekubi.dmi'
										for(var/obj/shibaritrail/T in world)
											if(T.owner==usr)
												del(T)
												usr.Frozen=0
												M.caught=0
												usr.controlled = null
												usr.client.eye = src
												M.caught=0
												M.Frozen=0
												M.kubi=0
												M.overlays-='kagekubi.dmi'
												M.overlays-='kagekubi.dmi'
												M.overlays-='kagekubi.dmi'
												return
									else
										usr.chakra-=100
										view(usr)<<"[M] takes [damage] damage from Neck Bind"
										M.health-=damage
										if(M.health<=0)
											M.Death(usr)
											usr.Frozen=0
											usr.Kshibari=0
											usr.controlled = null
											usr.client.eye = src
											usr.kubi=0
											return
										sleep(40)
										goto ROFL

obj
	katonG
		icon = 'katons.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Housenka for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)


obj
	katonEndan
		icon = 'realendan.dmi'
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*3)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Karyuu Endan for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	SuitonDaib
		icon = 'suitons.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Suiton Daibakufu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	Suiryedan
		icon = 'suiryedan.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*1.7)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Suiton Suiryuudan for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	KRyuuka
		icon = 'Ryuuka.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*2.3)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Katon Ryuuka for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	AMA
		icon = 'ama.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*50)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Amaterasu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	DotonDD
		icon = 'dotons.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.tai*1.5)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Doton Doryo Dango for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	DotonBL
		icon = 'dotons.dmi'
		icon_state = "3"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.tai*1.5)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Doton Doryo Dango for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	DotonBR
		icon = 'dotons.dmi'
		icon_state = "4"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.tai*1.5)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Doton Doryo Dango for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	DotonTL
		icon = 'dotons.dmi'
		icon_state = "1"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.tai*1.5)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Doton Doryo Dango for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
	DotonTR
		icon = 'dotons.dmi'
		icon_state = "2"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.tai*1.5)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Doton Doryo Dango for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)


obj
	TeshiSendan
		icon = 'bonebullets.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.tai*3)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Bone Bullets for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	SuitonSuikoudan
		icon = 'suiryedan.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*2.8)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Suiton Suikoudan for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	Zanyokukuuha
		icon = 'daitoppa.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Zanyokukuuha for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	Zankuuha
		icon = 'daitoppa.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*1.5)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was by Zankuuha for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	Doryuudan5
		icon = 'doryuumissle.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*3)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was by Doryuudan for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	FuutonRenkuudan
		icon = 'fuuton.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*1.7)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Renkuudan for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	Fdaitoppa
		icon = 'daitoppa.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Daitoppa for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	kazedangan
		icon = 'kazedangan.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*1.5)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was by Kaze Dangan for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	Ikazuchi
		icon = 'ikazuchi.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*3)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Ikazuchi No Kiba for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	Raikyuu
		icon = 'rai.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*1.5)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Raikyuu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	RairyuuTatsumaki
		icon = 'rairyuu.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Rairyuu No Tatsumaki for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	Sensatsu
		icon = 'needles.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.tai/2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Sensatsu Suishou for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	Sshuriken
		icon = 'SShuriken.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Suna Shuriken for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	Ice1
		icon='juvenile ice.dmi'
		icon_state="Ice2"
		density=1

obj
	Ice2
		icon='juvenile ice.dmi'
		icon_state="Ice"
		density=1


obj
	FutagozaNoJutsu
		icon = 'juvenile ice.dmi'
		icon_state = "Ice3"
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*5)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Futagoza No Jutsu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
mob/Juvenile_Ice
	verb
		FutagozaNoJutsu() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Futagoza No Jutsu"
			usr.Handseals()
			if(usr.firing)
				return
			if(usr.inso)
				return
			if(!usr.handseals)

				return
			if(usr.chakra <= 100)
				usr<<output("You dont have enough chakra!","chat")
				return
			else // If the firing var isn't 1...
				if(SN >= 100)
					usr.chakra -= 100
					usr.firing = 1
					usr.hasfutagozanojutsu += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#0000ff>F</FONT><FONT COLOR=#0040ff>u</FONT><FONT COLOR=#0080ff>t</FONT><FONT COLOR=#00c0ff>a</FONT><FONT COLOR=#00ffff>g</FONT><FONT COLOR=#00c0ff>o</FONT><FONT COLOR=#0080ff>z</FONT><FONT COLOR=#0040ff>a</FONT><FONT COLOR=#0000ff> </FONT><FONT COLOR=#0033ff>N</FONT><FONT COLOR=#0066ff>o</FONT><FONT COLOR=#009aff> </FONT><FONT COLOR=#00cdff>J</FONT><FONT COLOR=#00ffff>u</FONT><FONT COLOR=#00c0ff>t</FONT><FONT COLOR=#0080ff>s</FONT><FONT COLOR=#0040ff>u</FONT><FONT COLOR=#0000ff>!</FONT></FONT>","chat")
					var/obj/FutagozaNoJutsu/K = new()
					var/obj/Ice1/A = new()
					var/obj/Ice2/B = new()
					A.dir=usr.dir
					B.dir=usr.dir
					usr.Chakragain()
					if(A.dir==NORTH)
						A.pixel_y=-32
					if(A.dir==SOUTH)
						A.pixel_y=32
					if(A.dir==WEST)
						A.pixel_x=32
					if(A.dir==EAST)
						A.pixel_x=-32
					if(B.dir==NORTH)
						B.pixel_y=-64
					if(B.dir==SOUTH)
						B.pixel_y=64
					if(B.dir==WEST)
						B.pixel_x=64
					if(B.dir==EAST)
						B.pixel_x=-64
					K.loc = usr.loc
					K.nin=usr.nin
					K.overlays+=A
					K.overlays+=B
					K.dir = usr.dir
					K.name="[usr]"
					K.Move_Delay=1.9
					K.Gowner=usr
					walk(K,usr.dir)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					sleep(10)
					usr.firing = 0
					usr.Move_Delay = usr.Savedspeed
					sleep(45)
					del(K)
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 100
						usr.firing = 1
						usr.hasfutagozanojutsu += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#0000ff>F</FONT><FONT COLOR=#0040ff>u</FONT><FONT COLOR=#0080ff>t</FONT><FONT COLOR=#00c0ff>a</FONT><FONT COLOR=#00ffff>g</FONT><FONT COLOR=#00c0ff>o</FONT><FONT COLOR=#0080ff>z</FONT><FONT COLOR=#0040ff>a</FONT><FONT COLOR=#0000ff> </FONT><FONT COLOR=#0033ff>N</FONT><FONT COLOR=#0066ff>o</FONT><FONT COLOR=#009aff> </FONT><FONT COLOR=#00cdff>J</FONT><FONT COLOR=#00ffff>u</FONT><FONT COLOR=#00c0ff>t</FONT><FONT COLOR=#0080ff>s</FONT><FONT COLOR=#0040ff>u</FONT><FONT COLOR=#0000ff>!</FONT></FONT>","chat")
						var/obj/FutagozaNoJutsu/K = new()
						var/obj/Ice1/A = new()
						var/obj/Ice2/B = new()
						usr.Chakragain()
						A.dir=usr.dir
						B.dir=usr.dir
						if(A.dir==NORTH)
							A.pixel_y=-32
						if(A.dir==SOUTH)
							A.pixel_y=32
						if(A.dir==WEST)
							A.pixel_x=32
						if(A.dir==EAST)
							A.pixel_x=-32
						if(B.dir==NORTH)
							B.pixel_y=-64
						if(B.dir==SOUTH)
							B.pixel_y=64
						if(B.dir==WEST)
							B.pixel_x=64
						if(B.dir==EAST)
							B.pixel_x=-64
						K.loc = usr.loc
						K.nin=usr.nin
						K.overlays+=A
						K.overlays+=B
						K.dir = usr.dir
						K.name="[usr]"
						K.Move_Delay=1.9
						K.Gowner=usr
						walk(K,usr.dir)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						sleep(20)
						usr.firing = 0
						sleep(45)
						del(K)



obj
	paperwing1
		icon = 'paper wings.dmi'
		icon_state = "1"
		pixel_x = -32
obj
	paperwing2
		icon = 'paper wings.dmi'
		icon_state = "2"
		pixel_x = 32


mob/konan
	verb
		PaperWings()
			set category = "Ninjutsu"
			set name = "Shikigami no Mai(Wings)"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.inpaperwings)
				view()<<"<font color = red>[usr]: Paper Wings!"
				usr.inpaperwings =1
				usr.nin = usr.nin*2
				usr.overlays += 'paper wings.dmi'
				usr.overlays += /obj/paperwing1
				usr.overlays += /obj/paperwing2
				usr.verbs += new /mob/konan/verb/PaperFeathers()
			else if(usr.inpaperwings)
				usr.inpaperwings =0
				usr.nin = usr.Mnin
				usr.overlays -= 'paper wings.dmi'
				usr.overlays -= /obj/paperwing1
				usr.overlays -= /obj/paperwing2
				usr.verbs -= new /mob/konan/verb/PaperFeathers()
				usr<<"You take down your Paper Wings."

obj
	Papershuriken
		icon = 'paper shuriken.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Paper Shuriken for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/konan
	verb
		PaperShuriken()
			set category = "Ninjutsu"
			set name = "Paper Shuriken"
			usr.Handseals()
			if(!usr.handseals)

				return
			if(usr.firing||usr.Kaiten == 1)

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			else // If the firing var isn't 1...
				if(usr.chakra >= 2501)
					usr.chakra -= 2500
					usr.firing = 1
					view()<<output("[usr] Paper Shuriken!!!","chat")
					var/obj/Papershuriken/K = new /obj/Papershuriken
					K.loc = usr.loc
					K.nin=usr.nin
					usr.Chakragain()
					K.dir = usr.dir
					K.name="[usr]"
					K.Gowner=usr
					walk(K,usr.dir)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					sleep(10)
					usr.firing = 0
					sleep(45)
					del(K)


obj
	Paperfeather
		icon = 'paper feathers.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 1
					return
				if(M.Sarmor)
					M.armorhitrate += 1
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Paper Feathers for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/konan
	verb
		PaperFeathers()
			set category = "Ninjutsu"
			set name = "Paper Feathers"
			usr.Handseals()
			if(!usr.handseals)

				return
			if(usr.firing||usr.Kaiten == 1)

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 15)
				usr<<output("You dont have enough chakra!","chat")
				return
			else // If the firing var isn't 1...
				if(usr.chakra >= 2501)
					usr.chakra -= 2500
					usr.firing = 1
					view()<<output("[usr] Paper Feathers!!!","chat")
					var/obj/Paperfeather/K = new /obj/Paperfeather
					K.loc = usr.loc
					K.nin=usr.nin
					usr.Chakragain()
					K.dir = usr.dir
					K.name="[usr]"
					K.Gowner=usr
					walk(K,usr.dir)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
					sleep(10)
					usr.firing = 0
					sleep(45)
					del(K)

mob
	paper
	 name = "Paper"
		icon = 'paper.dmi'
		icon_state = ""
		density = 1
		layer = 999
		Bump(atom/M)
			if(istype(M,/mob/)) // If they run into the player
				if(M == bowner||M == src.original||M.name==src.name)
					return
				else
					if(M == owner)
						src.loc=M.loc
						return
					if(src.firing)
						return
					if(src.Kaiten||src.sphere)
						return
					if(src.immortal)
						return
					if(src.Parmor)
						src.armorhitrate += 1
						return
					if(src.Sarmor)
						src.armorhitrate += 1
						return
					else
						var/mob/P = M
						var/damage = pick(281654,124634,242645)*2
						src.loc = M.loc
						P.health -= damage // Takes the players health
						view() << "The [src] hits [M] for [damage]!"
						P.Death(src)
						src.firing = 0



turf/Click()
	for(var/mob/paper/M in view())
		if(M.owner==usr)
			walk_towards(M,src)
	..()
mob/Click()
	for(var/mob/paper/M in view())
		if(M.owner==usr)
			walk_towards(M,src)
	..()

mob/konan
	verb
		ShikigamiNoMaiScatter()
			set category = "Ninjutsu"
			set name = "Shikigami no Mai(Scatter)"
			if(usr.chakra <= 100000)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.scatterOUT&&!usr.firing)
				usr.scatterOUT=1
				view()<<"<font color = Red>[usr] Shikigami no Mai(Scatter)!"
				var/T1 = new/mob/paper(usr.loc)
				var/T2 = new/mob/paper(usr.loc)
				var/T3 = new/mob/paper(usr.loc)
				var/T4 = new/mob/paper(usr.loc)
				var/T5 = new/mob/paper(usr.loc)
				var/T6 = new/mob/paper(usr.loc)
				T1:owner = usr
				T2:owner = usr
				T3:owner = usr
				T4:owner = usr
				T5:owner = usr
				T6:owner = usr
				fire
				if(usr.scatterOUT)
					usr.chakra -=5000
					if(usr.chakra <= 4000)
						for(var/mob/paper/M in world)
							if(M.owner == usr)
								del M
						usr.scatterOUT = 0
						return
					else
						sleep(4)
						goto fire
			else if(usr.scatterOUT)
				for(var/mob/paper/M in world)
					if(M.owner == usr)
						del M
				usr.icon = usr.Oicon
				usr.scatterOUT =0
				usr<<"You revert Shikigami no Mai(Scatter)."

mob/konan
	verb
		ShikigamiNoMaiFullScatter()
			set category = "Ninjutsu"
			set name = "Shikigami no Mai(Full Scatter)"
			if(usr.chakra <= 100000)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.scatterOUT&&!usr.firing)
				usr.scatterOUT=1
				var/list/O = usr.overlays.Copy()
				view()<<"<font color = Red>[usr] Shikigami no Mai(Full Scatter)!"
				var/T1 = new/mob/paper(usr.loc)
				var/T2 = new/mob/paper(usr.loc)
				var/T3 = new/mob/paper(usr.loc)
				var/T4 = new/mob/paper(usr.loc)
				var/T5 = new/mob/paper(usr.loc)
				var/T6 = new/mob/paper(usr.loc)
				var/T7 = new/mob/paper(usr.loc)
				var/T8 = new/mob/paper(usr.loc)
				T1:owner = usr
				T2:owner = usr
				T3:owner = usr
				T4:owner = usr
				T5:owner = usr
				T6:owner = usr
				T7:owner = usr
				T8:owner = usr
				usr.icon = 'paper.dmi'
				usr.inpaper = 1
				usr.cansave = 0
				usr.overlays = usr.overlays.Remove(usr.overlays)
				sleep(550)
				for(var/mob/paper/M in world)
					if(M.owner == usr)
						del M
				usr.icon = usr.Oicon
				usr.overlays = O.Copy()
				usr.scatterOUT =0
				usr.inpaper = 0
				usr.cansave = 1
				usr<<"You revert Shikigami no Mai(Full Scatter)."



mob/Momochi
	verb
		SuironoJutsu(mob/M in oview(1))
			set category = "Ninjutsu"
			set name = "Suiro no Jutsu"
			set desc = "Water Prison Technique"
			usr.Handseals()
			if(!usr.handseals)

				return
			if(usr.firing)
				return
			if(usr.sphere)
				return
			if(usr.chakra<=10000)
				usr<<output("Not Enough Chakra","chat")
				return
			if(M.Kaiten)
				return
			if(M.Frozen)
				usr<<output("He is already caught!","chat")
				return
			else
				usr.chakra -= 10000
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Suiro No Jutsu!","chat")
				M.overlays+='Water Prison.dmi'
				M.Frozen = 1
				usr.Chakragain()
				sleep(200)
				M.overlays-='Water Prison.dmi'
				M.Frozen = 0


obj
	DaibakufunoJutsu
		icon = 'Daibakufu No Jutsu.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Suiton: Daibakufu no Jutsu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/DaibakufunoJutsutrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 DaibakufunoJutsutrail
  icon = 'Daibakufu No Jutsu.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/Momochi
	verb
		DaibakufuNoJutsu() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Daibakufu no Jutsu"
			set desc = "Water Release: Great Waterfall Technique"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.Daibakufuuses >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.Daibakufuuses += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Daibakufu no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/DaibakufunoJutsu/K = new /obj/DaibakufunoJutsu
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.Daibakufuuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Daibakufu no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/DaibakufunoJutsu/K = new /obj/DaibakufunoJutsu
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Daibakufu no Jutsu","chat")


obj
	SuiryudannoJutsu
		icon = 'Suiryudan No Jutsu.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Suiton: Daibakufu no Jutsu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/SuiryudannoJutsutrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 SuiryudannoJutsutrail
  icon = 'Suiryudan No Jutsu.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/Momochi
	verb
		SuiryudanNoJutsu() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Suiryudan no Jutsu"
			set desc = "Water Dragon Bullet Technique"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.Suiryudanuses >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.Suiryudanuses += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Daibakufu no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/SuiryudannoJutsu/K = new /obj/SuiryudannoJutsu
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.Suiryudanuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Daibakufu no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/SuiryudannoJutsu/K = new /obj/SuiryudannoJutsu
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Suiryudan no Jutsu","chat")



obj
	BakusuiShoha
		icon = 'Bakusui Shoha.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Suiton: Bakusui Shoha for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/BakusuiShohatrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 BakusuiShohatrail
  icon = 'Bakusui Shoha.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/Hoshigaki
	verb
		BakusuiShoha() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Bakusui Shoha"
			set desc = "Water Release: Exploding Water Shockwave"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.Bakusuiuses >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.Bakusuiuses += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Bakusui Shoha</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/BakusuiShoha/K = new /obj/BakusuiShoha
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.Bakusuiuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Bakusui Shoha</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/BakusuiShoha/K = new /obj/BakusuiShoha
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Bakusui Shoha","chat")


obj
	SuikodannoJutsu
		icon = 'Suikodan no Jutsu.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Suiton: Suikodan no Jutsu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/Hoshigaki
	verb
		SuikodannoJutsu() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Suikodan no Jutsu"
			set desc = "Water Release: Water Shark Bullet Technique"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.Suikodanuses >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.Suikodanuses += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Suikodan no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/SuikodannoJutsu/K = new /obj/SuikodannoJutsu
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.Suikodanuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Suiton: Suikodan no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/SuikodannoJutsu/K = new /obj/SuikodannoJutsu
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Suikodan no Jutsu","chat")

obj
	KamaitachinoJutsu
		icon = 'Kamaitachi no Jutsu.dmi'
		icon_state = ""
		density = 1
		layer = 999
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 4
					return
				if(M.Sarmor)
					M.armorhitrate += 4
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Kamaitachi no Jutsu for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/kamaitachitrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 kamaitachitrail
  icon = 'Kamaitachi no Jutsu.dmi'
  icon_state = "trail"
  New()
   spawn(30)
   del src

mob/Temari
	verb
		KamaitachinoJutsu() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Kamaitachi no Jutsu"
			set desc = "Cutting Whirlwind Technique"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.Kamaitachiuses >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.Kamaitachiuses += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Kamaitachi no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/KamaitachinoJutsu/K = new /obj/KamaitachinoJutsu
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.Kamaitachiuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Kamaitachi no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/KamaitachinoJutsu/K = new /obj/KamaitachinoJutsu
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Kamaitachi no Jutsu","chat")

mob/Temari
	verb
		DaikamaitachinoJutsu() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Daikamaitachi no Jutsu"
			set desc = "Cutting Whirlwind Technique"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.Kamaitachiuses >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.Kamaitachiuses += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Daikamaitachi no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/KamaitachinoJutsu/K = new /obj/KamaitachinoJutsu
					var/obj/KamaitachinoJutsu/W = new /obj/KamaitachinoJutsu
					var/obj/KamaitachinoJutsu/E = new /obj/KamaitachinoJutsu
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					if(W)
						W.loc = usr.loc
						if(usr.dir==NORTH)
							W.x-=1
						if(usr.dir==SOUTH)
							W.x+=1
						if(usr.dir==WEST)
							W.y+=1
						if(usr.dir==EAST)
							W.y-=1
						W.nin=usr.nin
						W.name="[usr]"
						W.Move_Delay=1.4
						W.Gowner=usr
						walk(W,usr.dir)
					if(E)
						E.loc = usr.loc
						if(usr.dir==NORTH)
							E.x+=1
						if(usr.dir==SOUTH)
							E.x-=1
						if(usr.dir==WEST)
							E.y-=1
						if(usr.dir==EAST)
							E.y+=1
						E.nin=usr.nin
						E.name="[usr]"
						E.Move_Delay=1.4
						E.Gowner=usr
						walk(E,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(51)
					del(K)
					del(W)
					del(E)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.Kamaitachiuses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Daikamaitachi no Jutsu</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/KamaitachinoJutsu/K = new /obj/KamaitachinoJutsu
						var/obj/KamaitachinoJutsu/W = new /obj/KamaitachinoJutsu
						var/obj/KamaitachinoJutsu/E = new /obj/KamaitachinoJutsu
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						if(W)
							W.loc = usr.loc
							if(usr.dir==NORTH)
								W.x-=1
							if(usr.dir==SOUTH)
								W.x+=1
							if(usr.dir==WEST)
								W.y+=1
							if(usr.dir==EAST)
								W.y-=1
							W.nin=usr.nin
							W.name="[usr]"
							W.Move_Delay=1.4
							W.Gowner=usr
							walk(W,usr.dir)
						if(E)
							E.loc = usr.loc
							if(usr.dir==NORTH)
								E.x+=1
							if(usr.dir==SOUTH)
								E.x-=1
							if(usr.dir==WEST)
								E.y-=1
							if(usr.dir==EAST)
								E.y+=1
							E.nin=usr.nin
							E.name="[usr]"
							E.Move_Delay=1.4
							E.Gowner=usr
							walk(E,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(51)
						del(K)
						del(W)
						del(E)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Daikamaitachi no Jutsu","chat")

obj
	KirikiriMai
		icon = 'weasel.dmi'
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 2
					return
				if(M.Sarmor)
					M.armorhitrate += 2
					return
				var/damage = round(src.nin*3)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Kuchiyose: Kirikiri Mai for [damage] damage!!","chat")
					flick("explosion",M)
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/Temari
	verb
		KirikiriMai(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Kirikiri Mai"
			set desc = "Summoning: Quick Beheading Dance"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<output("Not while in Soutourou!","chat")
			if(usr.chakra <= 24)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.KMUses >= 100)
					usr.firing = 24 // Sets the firing var to 1, so he cant fire another beam
					usr.KMUses += 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#8b0000>Kirikiri Mai</FONT>","chat")
					var/obj/KirikiriMai/K = new /obj/KirikiriMai
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					K.Gowner=usr
					usr.Chakragain()
					K.Move_Delay=2
					walk_towards(K,m)
					sleep(1)
					usr.move = 1
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if (target == null)
						del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.firing = 24 // Sets the firing var to 1, so he cant fire another beam
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#8b0000>Kirikiri Mai</FONT>","chat")
						var/obj/KirikiriMai/K = new /obj/KirikiriMai
						usr.target=m
						usr.KMUses += 1
						K.loc = usr.loc
						K.nin=usr.nin
						usr.Chakragain()
						K.name="[usr]"
						K.Move_Delay=2
						K.Gowner=usr
						walk_towards(K,m)
						sleep(1)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						if (target == null)
							del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,6)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					else
						usr<<output("You failed to use Kirikiri Mai","chat")

obj
	FistBarrageHit
		icon = 'Fist Barrage Hit.dmi'
		density = 1
mob/SakonandUkon
	verb
		MultiFistBarrage(mob/M in oview(1))
			set name = "Multi Fist Barrage"
			set category = "Taijutsu"
			if (M.ingat||M.intank)
				return
			if (M.inspike)
				return
			if(M.immortal)
				usr.firing=0
				usr.health -= usr.health/7
				var/obj/FistBarrageHit/K = new /obj/FistBarrageHit
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>Multi Fist Barrage</FONT><FONT COLOR=#f5deb3>!</FONT>","chat")
				M.Death(usr)
				sleep(5)
				K.loc = M.loc
				step(M,SOUTH)
				sleep(5)
				K.loc = M.loc
				step(M,NORTH)
				sleep(5)
				K.loc = M.loc
				step(M,WEST)
				sleep(5)
				K.loc = M.loc
				step(M,EAST)
				del(K)
				usr.Move_Delay = 5
				usr.firing=0
				return
			if(M.Parmor)
				M.armorhitrate += 6
				usr.firing=0
				usr.health -= usr.health/7
				var/obj/FistBarrageHit/K = new /obj/FistBarrageHit
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>Multi Fist Barrage</FONT><FONT COLOR=#f5deb3>!</FONT>","chat")
				M.Death(usr)
				sleep(5)
				K.loc = M.loc
				step(M,SOUTH)
				sleep(5)
				K.loc = M.loc
				step(M,NORTH)
				sleep(5)
				K.loc = M.loc
				step(M,WEST)
				sleep(5)
				K.loc = M.loc
				step(M,EAST)
				del(K)
				usr.Move_Delay = 5
				usr.firing=0
				return
			if(M.Sarmor)
				M.armorhitrate += 6
				usr.firing=0
				usr.health -= usr.health/7
				var/obj/FistBarrageHit/K = new /obj/FistBarrageHit
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>Multi Fist Barrage</FONT><FONT COLOR=#f5deb3>!</FONT>","chat")
				M.Death(usr)
				sleep(5)
				K.loc = M.loc
				step(M,SOUTH)
				sleep(5)
				K.loc = M.loc
				step(M,NORTH)
				sleep(5)
				K.loc = M.loc
				step(M,WEST)
				sleep(5)
				K.loc = M.loc
				step(M,EAST)
				del(K)
				usr.Move_Delay = 5
				usr.firing=0
				return
			if(usr.health <= 1000)
				usr<<output("Not enough health","chat")
				return
			if (M.sphere == 1)
				return
			if (M.Kaiten == 1)
				return
			if(usr.firing)
				return
			else
				usr.firing=0
				usr.health -= usr.health/7
				var/obj/FistBarrageHit/K = new /obj/FistBarrageHit
				view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#f5f5f5>Multi Fist Barrage</FONT><FONT COLOR=#f5deb3>!</FONT>","chat")
				var/damage = round(usr.tai*14)
				M.health -= damage
				view()<<output("[usr] does [damage] to [M] with Multi Fist Barrage!","chat")
				if(M.health <= 0)
					M.Death(usr)
					return
				M.Death(usr)
				sleep(5)
				K.loc = M.loc
				step(M,SOUTH)
				sleep(5)
				K.loc = M.loc
				step(M,NORTH)
				sleep(5)
				K.loc = M.loc
				step(M,WEST)
				sleep(5)
				K.loc = M.loc
				step(M,EAST)
				del(K)
				if(M)
					M.health -= damage
					view()<<output("[usr] does [damage] to [M] with Multi Fist Barrage!","chat")
					M.Death(usr)
				usr.Move_Delay = 5
				usr.firing=0

mob/SakonandUkon
	verb
		Split()
			set name = "Cursed Seal Split"
			set desc = "Seperate your brother from you"
			set category = "Ninjutsu"
			usr.Handseals()
			if(usr.firing)
				return
			if(usr.chakra <= 10)
				usr << output("Not enough chakra!","chat")
				return
			if(usr.inso)
				return
			if(usr.Kaiten)
				return
			if(usr.meditating)
				return
			if(usr.resting)
				return
			if(!usr.handseals)
				return
			if(usr.usinginfected)
				usr<<"[usr.brothersname] is not currently in your body"
				return
			else
				if(usr.insplit == 0)
					view() <<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#c0c0c0>Cursed Seal Split<FONT COLOR=#708090>!</FONT>","chat")
					usr.firing = 1
					usr.insplit = 1
					usr.icon = 'sakon split form CS2.dmi'
					var/mob/twin/TwinBrother/A = new /mob/twin/TwinBrother
					usr.verbs += new /mob/SakonandUkon/verb/UnSplit()
					usr.Chakragain()
					if(A)
						A.original = usr
						A.icon = 'ukon split form CS2.dmi'
						A.name = "[usr.brothersname]"
						A.original = usr
						A.overlays += usr.overlays
						A.loc = locate(usr.x+1, usr.y, usr.z)
						flick("smoke2",A)
						A.max_exp = 2
						A.exp = 2
						A.health = usr.maxhealth*999999
						A.Mtai = usr.Mtai*3
						A.tai = usr.tai*3
					sleep(15)
					usr.firing=0
					usr.chakra -= 100000


mob/SakonandUkon
	verb
		UnSplit()		//like in MJ
			set name = "Cursed Seal Un-Split"
			set desc = "Rejoin your brother with you"
			set category = "Ninjutsu"
			for(var/mob/twin/B in world)
				if(B.original == usr)
					if(B.Frozen)
						usr.insplit = 0
						usr.icon = 'sakon cs stage 2.dmi'
						usr.verbs -= new /mob/SakonandUkon/verb/UnSplit()
						del(B)
					else
						usr.insplit = 0
						usr.icon = 'sakon cs stage 2.dmi'
						usr.verbs -= new /mob/SakonandUkon/verb/UnSplit()
						del(B)

obj
	Rashomon1
		icon = 'Rashomon.dmi'
		icon_state = "0,0"
		layer = 999999999999
		density = 1
obj
	Rashomon2
		icon = 'Rashomon.dmi'
		icon_state = "1,0"
		layer = 999999999999
		density = 1
obj
	Rashomon3
		icon = 'Rashomon.dmi'
		icon_state = "2,0"
		layer = 999999999999
		density = 1
obj
	Rashomon4
		icon = 'Rashomon.dmi'
		icon_state = "0,1"
		layer = 999999999999
		density = 1
obj
	Rashomon5
		icon = 'Rashomon.dmi'
		icon_state = "1,1"
		layer = 999999999999
		density = 1
obj
	Rashomon6
		icon = 'Rashomon.dmi'
		icon_state = "2,1"
		layer = 999999999999
		density = 1
obj
	Rashomon7
		icon = 'Rashomon.dmi'
		icon_state = "0,2"
		layer = 999999999999
		density = 1
obj
	Rashomon8
		icon = 'Rashomon.dmi'
		icon_state = "1,2"
		layer = 999999999999
		density = 1
obj
	Rashomon9
		icon = 'Rashomon.dmi'
		icon_state = "2,2"
		layer = 999999999999
		density = 1
obj
	Rashomon10
		icon = 'Rashomon.dmi'
		icon_state = "0,3"
		layer = 999999999999
		density = 1
obj
	Rashomon11
		icon = 'Rashomon.dmi'
		icon_state = "1,3"
		layer = 999999999999
		density = 1
obj
	Rashomon12
		icon = 'Rashomon.dmi'
		icon_state = "2,3"
		layer = 999999999999
		density = 1
mob/SakonandUkon
	verb
		Rashomon()
			set category = "Ninjutsu"
			set name = "Rashomon"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.usinginfected)
				usr<<"[usr.brothersname] is not currently in your body and you need 2 people to perform this jutsu"
				return
			if(usr.insplit)
				usr<<"[usr.brothersname] is not currently in your body and you need 2 people to perform this jutsu"
				return
			if(!usr.firing)
				view()<<"<font color = red>[usr]: Kuchiyose: Rashomon!"
				var/obj/Rashomon1/A = new /obj/Rashomon1/
				var/obj/Rashomon2/B = new /obj/Rashomon2/
				var/obj/Rashomon3/C = new /obj/Rashomon3/
				var/obj/Rashomon4/D = new /obj/Rashomon4/
				var/obj/Rashomon5/E = new /obj/Rashomon5/
				var/obj/Rashomon6/F = new /obj/Rashomon6/
				var/obj/Rashomon7/G = new /obj/Rashomon7/
				var/obj/Rashomon8/H = new /obj/Rashomon8/
				var/obj/Rashomon9/I = new /obj/Rashomon9/
				var/obj/Rashomon10/J = new /obj/Rashomon10/
				var/obj/Rashomon11/K = new /obj/Rashomon11/
				var/obj/Rashomon12/L = new /obj/Rashomon12/
				A.loc = locate(usr.x-1, usr.y-1, usr.z)
				B.loc = locate(usr.x, usr.y-1, usr.z)
				C.loc = locate(usr.x+1, usr.y-1, usr.z)
				D.loc = locate(usr.x-1, usr.y, usr.z)
				E.loc = locate(usr.x, usr.y, usr.z)
				F.loc = locate(usr.x+1, usr.y, usr.z)
				G.loc = locate(usr.x-1, usr.y+1, usr.z)
				H.loc = locate(usr.x, usr.y+1, usr.z)
				I.loc = locate(usr.x+1, usr.y+1, usr.z)
				J.loc = locate(usr.x-1, usr.y+2, usr.z)
				K.loc = locate(usr.x, usr.y+2, usr.z)
				L.loc = locate(usr.x+1, usr.y+2, usr.z)
				usr.Frozen = 1
				usr.firing = 1
				sleep(150)
				usr.Frozen = 0
				usr.firing = 0
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(K)
				del(L)

mob/SakonandUkon
	verb
		KiseiKikainoJutsu(mob/M in oview(5))
			set category = "Ninjutsu"
			set name = "Kisei Kikai no Jutsu"
			set desc = "Parasite Demon Demolition Technique"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(M.immortal)
				view()<<"<font color = red>[usr]: Kisei Kikai no Jutsu!"
				M.Frozen = 1
				usr.usinginfected = 1
				M.firing = 1
				usr.icon = 'Base white.dmi'
				M.overlays += 'Kisei Kikai no Jutsu.dmi'
				sleep(150)
				M.overlays -= 'Kisei Kikai no Jutsu.dmi'
				M.Frozen = 0
				M.firing = 0
				usr.icon = usr.Oicon
				usr.usinginfected = 0
				return
			if(M.Parmor)
				M.armorhitrate += 1
				view()<<"<font color = red>[usr]: Kisei Kikai no Jutsu!"
				M.Frozen = 1
				usr.usinginfected = 1
				M.firing = 1
				usr.icon = 'Base white.dmi'
				M.overlays += 'Kisei Kikai no Jutsu.dmi'
				sleep(150)
				M.overlays -= 'Kisei Kikai no Jutsu.dmi'
				M.Frozen = 0
				M.firing = 0
				usr.icon = usr.Oicon
				usr.usinginfected = 0
				return
			if(M.Sarmor)
				M.armorhitrate += 1
				view()<<"<font color = red>[usr]: Kisei Kikai no Jutsu!"
				M.Frozen = 1
				usr.usinginfected = 1
				M.firing = 1
				usr.icon = 'Base white.dmi'
				M.overlays += 'Kisei Kikai no Jutsu.dmi'
				sleep(150)
				M.overlays -= 'Kisei Kikai no Jutsu.dmi'
				M.Frozen = 0
				M.firing = 0
				usr.icon = usr.Oicon
				usr.usinginfected = 0
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.usinginfected)
				view()<<"<font color = red>[usr]: Kisei Kikai no Jutsu!"
				M.Frozen = 1
				usr.usinginfected = 1
				M.firing = 1
				usr.icon = 'Base white.dmi'
				M.overlays += 'Kisei Kikai no Jutsu.dmi'
				M.health -= M.health/2
				sleep(150)
				M.overlays -= 'Kisei Kikai no Jutsu.dmi'
				M.Frozen = 0
				M.firing = 0
				usr.icon = usr.Oicon
				usr.usinginfected = 0


obj
	KumoNento
		icon = 'Kumo Nento.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Parmor)
					M.armorhitrate += 2
					M.overlays += 'Spider Sticking Spit.dmi'
					M.Frozen = 1
					sleep(100)
					M.overlays -= 'Spider Sticking Spit.dmi'
					M.Frozen = 0
					return
				if(M.Sarmor)
					M.armorhitrate += 2
					M.overlays += 'Spider Sticking Spit.dmi'
					M.Frozen = 1
					sleep(100)
					M.overlays -= 'Spider Sticking Spit.dmi'
					M.Frozen = 0
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.overlays += 'Spider Sticking Spit.dmi'
					M.Frozen = 1
					sleep(100)
					M.overlays -= 'Spider Sticking Spit.dmi'
					M.Frozen = 0
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/KumoNentotrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 KumoNentotrail
  icon = 'Kumo Nento.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/Kidomaru
	verb
		KumoNento() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Kumo Nento"
			set desc = "Spider Sticking Spit"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.KumoNentouses >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.KumoNentouses += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Kumo Nento Spider Sticking Spit</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/KumoNento/K = new /obj/KumoNento
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(21)
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.KumoNentouses += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Kumo Nento Spider Sticking Spit</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/KumoNento/K = new /obj/KumoNento
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(21)
						del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Kumo Nento Spider Sticking Spit","chat")

obj
	KumoNenkin1
		icon = 'Kumo Nenkin.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 2
					return
				if(M.Sarmor)
					M.armorhitrate += 2
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Kumo Nenkin Spider Sticky Gold Style 1 for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	KumoNenkin2
		icon = 'Kumo Nenkin 2.dmi'
		icon_state = ""
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.immortal)
					return
				if(M.Parmor)
					M.armorhitrate += 2
					return
				if(M.Sarmor)
					M.armorhitrate += 2
					return
				var/damage = round(src.nin*2)
				if(damage >= 1)
					M.health -= damage
					view(M) << output("[M] was hit by Kumo Nenkin Spider Sticky Gold Style 2 for [damage] damage!!","chat")
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/KumoNenkin2trail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 KumoNenkin2trail
  icon = 'Kumo Nenkin 2.dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src

mob/Kidomaru
	verb
		KumoNenkin2() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Kumo Nenkin Style 2"
			set desc = "Spider Sticky Gold"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.KumoNenkinuses1 >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.KumoNenkinuses1 += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Kumo Nenkin Spider Sticky Gold Style 2</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/KumoNenkin2/K = new /obj/KumoNenkin2
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(51)
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.KumoNenkinuses1 += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Kumo Nenkin Spider Sticky Gold Style 2</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/KumoNenkin2/K = new /obj/KumoNenkin2
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(51)
						del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Kumo Nenkin Spider Sticky Gold Style 2","chat")

mob/Kidomaru
	verb
		KumoNenkin1() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Kumo Nenkin Style 1"
			set desc = "Spider Sticky Gold"
			usr.Handseals()
			if(usr.firing||usr.Kaiten)
				return
			if(usr.inso)
				return
			if(usr.chakra <= 20)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.KumoNenkinuses1 >= 40)
					if(usr.dir==NORTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHWEST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==NORTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					if(usr.dir==SOUTHEAST)
						usr<<output("You can't face a diagnol and use this move","chat")
						return
					usr.KumoNenkinuses1 += 1
					usr.chakra -= 100
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Kumo Nenkin Spider Sticky Gold Style 1</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/KumoNenkin1/K = new /obj/KumoNenkin1
					usr.Chakragain()
					if(K)
						K.loc = usr.loc
						K.nin=usr.nin
						K.name="[usr]"
						K.Move_Delay=1.4
						K.Gowner=usr
						walk(K,usr.dir)
					sleep(10)
					usr.firing = 0
					sleep(51)
					del(K)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						if(usr.dir==NORTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHWEST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==NORTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						if(usr.dir==SOUTHEAST)
							usr<<output("You can't face a diagnol and use this move","chat")
							return
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
						usr.chakra -= 20
						usr.KumoNenkinuses1 += 1
						view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Kumo Nenkin Spider Sticky Gold Style 1</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
						var/obj/KumoNenkin1/K = new /obj/KumoNenkin1
						usr.Chakragain()
						if(K)
							K.loc = usr.loc
							K.nin=usr.nin
							K.name="[usr]"
							K.Move_Delay=1.4
							K.Gowner=usr
							walk(K,usr.dir)
						sleep(10)
						usr.firing = 0
						sleep(51)
						del(K)
						if(usr.Mnin <= usr.cap)
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
						else
							usr.random = rand(1,5)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()
								usr.Skills()
								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<output("[usr] you gained [ccgain] Chakra control...","chat")
							else
								return
					usr<<output("You failed to use Kumo Nenkin Spider Sticky Gold Style 1","chat")


mob/Kidomaru
	verb
		KumoMayu()
			set category = "Ninjutsu"
			set name = "Kumo Mayu"
			set desc = "Kumo Mayu Spider Cocoon"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.immortal&&!usr.inKumoMayu)
				view()<<"<font color = red>[usr]: Kumo Mayu Spider Cocoon!"
				usr.immortal = 1
				usr.overlays += 'Kumo Mayu.dmi'
				usr.Frozen = 1
				usr.firing = 1
				usr.inKumoMayu = 1
			else if(usr.inKumoMayu)
				usr<<"You take down Kumo Mayu Spider Cocoon."
				usr.overlays -= 'Kumo Mayu.dmi'
				usr.immortal = 0
				usr.Frozen = 0
				usr.firing = 0
				usr.inKumoMayu = 0

mob/Kidomaru
	verb
		Amagumo(var/mob/M in oview(4))
			set category = "Ninjutsu"
			set name = "Amagumo"
			set desc = "Amagumo Rain of Spiders"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(M.caught)
				usr<<"They're already captured"
				return
			if(M.captured)
				usr<<"They're already captured"
				return
			if(!usr.firing)
				view()<<"<font color = red>[usr]: Amagumo Rain of Spiders!"
				M.overlays += 'Amagumo.dmi'
				M.Frozen = 1
				M.firing = 1
				sleep(200)
				view()<<"[M] breaks free of Amagumo Rain of Spiders."
				M.overlays -= 'Amagumo.dmi'
				M.Frozen = 0
				M.firing = 0

obj/var/tmp/kumosoiki=0
obj
	KumoSoiki
		icon='Kumo Soiki.dmi'
		layer = MOB_LAYER+1
		layer = 999999
mob/Kidomaru
	verb
		KumoSoiki(var/mob/M in oview(3,usr))
			set category = "Ninjutsu"
			set name = "Kumo Soiki"
			set desc = "Kumo Soiki - Spider Web Area"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.chakra <= 99999)
				usr<<"You dont have enough chakra!"
				return
			else // If the firing var isn't 1...
				view()<<"[usr]: Kumo Soiki - Spider Web Area!"
				var/obj/KumoSoiki/F = new /obj/KumoSoiki/
				var/obj/KumoSoiki/G = new /obj/KumoSoiki/
				var/obj/KumoSoiki/H = new /obj/KumoSoiki/
				var/obj/KumoSoiki/I = new /obj/KumoSoiki/
				var/obj/KumoSoiki/J = new /obj/KumoSoiki/
				var/obj/KumoSoiki/L = new /obj/KumoSoiki/
				var/obj/KumoSoiki/A = new /obj/KumoSoiki/
				var/obj/KumoSoiki/B = new /obj/KumoSoiki/
				var/obj/KumoSoiki/M2 = new /obj/KumoSoiki/
				var/obj/KumoSoiki/N = new /obj/KumoSoiki/
				var/obj/KumoSoiki/O = new /obj/KumoSoiki/
				var/obj/KumoSoiki/P = new /obj/KumoSoiki/
				var/obj/KumoSoiki/D = new /obj/KumoSoiki/
				var/obj/KumoSoiki/E = new /obj/KumoSoiki/
				var/obj/KumoSoiki/C = new /obj/KumoSoiki/
				var/obj/KumoSoiki/K = new /obj/KumoSoiki/
				var/obj/KumoSoiki/Q = new /obj/KumoSoiki/
				var/obj/KumoSoiki/R = new /obj/KumoSoiki/
				var/obj/KumoSoiki/S = new /obj/KumoSoiki/
				var/obj/KumoSoiki/T = new /obj/KumoSoiki/
				var/obj/KumoSoiki/W = new /obj/KumoSoiki/
				var/obj/KumoSoiki/X = new /obj/KumoSoiki/
				var/obj/KumoSoiki/Y = new /obj/KumoSoiki/
				var/obj/KumoSoiki/Z = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AB = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AC = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AD = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AE = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AF = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AG = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AH = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AI = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AJ = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AK = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AL = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AM = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AN = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AO = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AP = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AQ = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AR = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AS = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AT = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AU = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AV = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AW = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AX= new /obj/KumoSoiki/
				var/obj/KumoSoiki/AY = new /obj/KumoSoiki/
				var/obj/KumoSoiki/AZ = new /obj/KumoSoiki/
				usr.chakra -= 99998
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.kumosoiki=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.kumosoiki=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.kumosoiki=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.kumosoiki=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.kumosoiki=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.kumosoiki=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.kumosoiki=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.kumosoiki=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.kumosoiki=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.kumosoiki=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.kumosoiki=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.kumosoiki=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.kumosoiki=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.kumosoiki=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.kumosoiki=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.kumosoiki=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.kumosoiki=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.kumosoiki=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.kumosoiki=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.kumosoiki=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.kumosoiki=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.kumosoiki=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.kumosoiki=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.kumosoiki=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.kumosoiki=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.kumosoiki=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.kumosoiki=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.kumosoiki=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.kumosoiki=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.kumosoiki=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.kumosoiki=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.kumosoiki=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.kumosoiki=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.kumosoiki=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.kumosoiki=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.kumosoiki=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.kumosoiki=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.kumosoiki=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.kumosoiki=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.kumosoiki=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.kumosoiki=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.kumosoiki=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.kumosoiki=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.kumosoiki=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.kumosoiki=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.kumosoiki=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.kumosoiki=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.kumosoiki=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.kumosoiki=1
				flick("rise",A)
				flick("rise",B)
				flick("rise",C)
				flick("rise",D)
				flick("rise",E)
				flick("rise",F)
				flick("rise",G)
				flick("rise",H)
				flick("rise",I)
				flick("rise",J)
				flick("rise",K)
				flick("rise",L)
				flick("rise",M2)
				flick("rise",N)
				flick("rise",O)
				flick("rise",P)
				flick("rise",Q)
				flick("rise",R)
				flick("rise",S)
				flick("rise",T)
				flick("rise",W)
				flick("rise",X)
				flick("rise",Y)
				flick("rise",Z)
				flick("rise",AB)
				flick("rise",AC)
				flick("rise",AD)
				flick("rise",AE)
				flick("rise",AF)
				flick("rise",AG)
				flick("rise",AH)
				flick("rise",AI)
				flick("rise",AJ)
				flick("rise",AK)
				flick("rise",AL)
				flick("rise",AM)
				flick("rise",AN)
				flick("rise",AO)
				flick("rise",AP)
				flick("rise",AQ)
				flick("rise",AR)
				flick("rise",AS)
				flick("rise",AT)
				flick("rise",AU)
				flick("rise",AV)
				flick("rise",AW)
				flick("rise",AX)
				flick("rise",AY)
				flick("rise",AZ)
				view()<<"[M] was captured by [usr]'s Kumo Soiki - Spider Web Area"
				M.overlays+='Spider Sticking Spit.dmi'
				M.firing=1
				M.Frozen=1
				sleep(100)
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)
				usr.firing=0
				M.firing = 0
				M.overlays-='Spider Sticking Spit.dmi'
				M.Frozen = 0


obj/var/tmp/claybodybomb=0
obj
	ClayBodyBomb
		icon='Clay Boby Bomb.dmi'
		layer = MOB_LAYER+1
mob/Deidara
	verb
		ClayBodyBomb()
			set category = "Ninjutsu"
			set name = "Clay Body Bomb"
			if(usr.firing) // If the mob's firing var is one...
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.chakra <= 99999)
				usr<<"You dont have enough chakra!"
				return
			if(usr.clayamountheld <= 50000)
				usr<<"You dont have enough clay formed(50000)!"
				return
			else // If the firing var isn't 1...
				usr.clayamountheld = 0
				view()<<"[usr]: This is real art CLAY BODY EXPLOSION!"
				var/obj/ClayBodyBomb/F = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/G = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/H = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/I = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/J = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/L = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/A = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/B = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/M2 = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/N = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/O = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/P = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/D = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/E = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/C = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/K = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/Q = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/R = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/S = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/T = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/W = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/X = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/Y = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/Z = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AB = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AC = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AD = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AE = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AF = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AG = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AH = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AI = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AJ = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AK = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AL = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AM = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AN = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AO = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AP = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AQ = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AR = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AS = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AT = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AU = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AV = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AW = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AX= new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AY = new /obj/ClayBodyBomb/
				var/obj/ClayBodyBomb/AZ = new /obj/ClayBodyBomb/
				usr.chakra -= 99998
				A.owner=usr
				B.owner=usr
				C.owner=usr
				D.owner=usr
				E.owner=usr
				F.owner=usr
				G.owner=usr
				H.owner=usr
				I.owner=usr
				J.owner=usr
				K.owner=usr
				L.owner=usr
				M2.owner=usr
				N.owner=usr
				O.owner=usr
				P.owner=usr
				Q.owner=usr
				R.owner=usr
				S.owner=usr
				T.owner=usr
				W.owner=usr
				X.owner=usr
				Y.owner=usr
				Z.owner=usr
				AB.owner=usr
				AC.owner=usr
				AD.owner=usr
				AE.owner=usr
				AF.owner=usr
				AG.owner=usr
				AH.owner=usr
				AI.owner=usr
				AJ.owner=usr
				AK.owner=usr
				AL.owner=usr
				AM.owner=usr
				AN.owner=usr
				AO.owner=usr
				AP.owner=usr
				AQ.owner=usr
				AR.owner=usr
				AS.owner=usr
				AV.owner=usr
				AW.owner=usr
				AX.owner=usr
				AY.owner=usr
				AZ.owner=usr
				AU.owner=usr
				AV.owner=usr
				A.tai=usr.tai
				B.tai=usr.tai
				C.tai=usr.tai
				D.tai=usr.tai
				E.tai=usr.tai
				F.tai=usr.tai
				G.tai=usr.tai
				H.tai=usr.tai
				I.tai=usr.tai
				J.tai=usr.tai
				K.tai=usr.tai
				L.tai=usr.tai
				M2.tai=usr.tai
				N.tai=usr.tai
				O.tai=usr.tai
				P.tai=usr.tai
				Q.tai=usr.tai
				R.tai=usr.tai
				S.tai=usr.tai
				T.tai=usr.tai
				W.tai=usr.tai
				X.tai=usr.tai
				Y.tai=usr.tai
				Z.tai=usr.tai
				AB.tai=usr.tai
				AC.tai=usr.tai
				AD.tai=usr.tai
				AE.tai=usr.tai
				AF.tai=usr.tai
				AG.tai=usr.tai
				AH.tai=usr.tai
				AI.tai=usr.tai
				AJ.tai=usr.tai
				AK.tai=usr.tai
				AL.tai=usr.tai
				AM.tai=usr.tai
				AN.tai=usr.tai
				AO.tai=usr.tai
				AP.tai=usr.tai
				AQ.tai=usr.tai
				AR.tai=usr.tai
				AS.tai=usr.tai
				AV.tai=usr.tai
				AW.tai=usr.tai
				AX.tai=usr.tai
				AY.tai=usr.tai
				AZ.tai=usr.tai
				AU.tai=usr.tai
				AV.tai=usr.tai
				K.loc = locate(usr.x,usr.y,usr.z)
				K.claybodybomb=1
				A.loc = locate(usr.x+1,usr.y,usr.z)
				A.claybodybomb=1
				C.loc = locate(usr.x-1,usr.y,usr.z)
				C.claybodybomb=1
				B.loc = locate(usr.x,usr.y+1,usr.z)
				B.claybodybomb=1
				D.loc = locate(usr.x,usr.y-1,usr.z)
				D.claybodybomb=1
				E.loc = locate(usr.x+1,usr.y+1,usr.z)
				E.claybodybomb=1
				F.loc = locate(usr.x-1,usr.y-1,usr.z)
				F.claybodybomb=1
				G.loc = locate(usr.x-1,usr.y+1,usr.z)
				G.claybodybomb=1
				H.loc = locate(usr.x+1,usr.y-1,usr.z)
				H.claybodybomb=1
				I.loc = locate(usr.x+2,usr.y,usr.z)
				I.claybodybomb=1
				J.loc = locate(usr.x-2,usr.y,usr.z)
				J.claybodybomb=1
				L.loc = locate(usr.x,usr.y+2,usr.z)
				L.claybodybomb=1
				M2.loc = locate(usr.x,usr.y-2,usr.z)
				M2.claybodybomb=1
				N.loc = locate(usr.x+2,usr.y+2,usr.z)
				N.claybodybomb=1
				O.loc = locate(usr.x-2,usr.y-2,usr.z)
				O.claybodybomb=1
				P.loc = locate(usr.x-2,usr.y+2,usr.z)
				P.claybodybomb=1
				Q.loc = locate(usr.x+2,usr.y-2,usr.z)
				Q.claybodybomb=1
				R.loc = locate(usr.x+3,usr.y,usr.z)
				R.claybodybomb=1
				S.loc = locate(usr.x-3,usr.y,usr.z)
				S.claybodybomb=1
				T.loc = locate(usr.x,usr.y+3,usr.z)
				T.claybodybomb=1
				W.loc = locate(usr.x,usr.y-3,usr.z)
				W.claybodybomb=1
				X.loc = locate(usr.x+3,usr.y+3,usr.z)
				X.claybodybomb=1
				Y.loc = locate(usr.x-3,usr.y-3,usr.z)
				Y.claybodybomb=1
				Z.loc = locate(usr.x-3,usr.y+3,usr.z)
				Z.claybodybomb=1
				AB.loc = locate(usr.x-3,usr.y-2,usr.z)
				AB.claybodybomb=1
				AC.loc = locate(usr.x+3,usr.y+2,usr.z)
				AC.claybodybomb=1
				AD.loc = locate(usr.x+3,usr.y-2,usr.z)
				AD.claybodybomb=1
				AE.loc = locate(usr.x-3,usr.y+2,usr.z)
				AE.claybodybomb=1
				AF.loc = locate(usr.x+2,usr.y+3,usr.z)
				AF.claybodybomb=1
				AG.loc = locate(usr.x-2,usr.y-3,usr.z)
				AG.claybodybomb=1
				AH.loc = locate(usr.x-2,usr.y+3,usr.z)
				AH.claybodybomb=1
				AI.loc = locate(usr.x+2,usr.y-3,usr.z)
				AI.claybodybomb=1
				AJ.loc = locate(usr.x-1,usr.y-2,usr.z)
				AJ.claybodybomb=1
				AK.loc = locate(usr.x+1,usr.y+2,usr.z)
				AK.claybodybomb=1
				AL.loc = locate(usr.x+1,usr.y-2,usr.z)
				AL.claybodybomb=1
				AM.loc = locate(usr.x-1,usr.y+2,usr.z)
				AM.claybodybomb=1
				AN.loc = locate(usr.x+2,usr.y+1,usr.z)
				AN.claybodybomb=1
				AO.loc = locate(usr.x-2,usr.y-1,usr.z)
				AO.claybodybomb=1
				AP.loc = locate(usr.x-2,usr.y+1,usr.z)
				AP.claybodybomb=1
				AQ.loc = locate(usr.x+2,usr.y-1,usr.z)
				AQ.claybodybomb=1
				AR.loc = locate(usr.x-1,usr.y-3,usr.z)
				AR.claybodybomb=1
				AS.loc = locate(usr.x+1,usr.y+3,usr.z)
				AS.claybodybomb=1
				AT.loc = locate(usr.x+1,usr.y-3,usr.z)
				AT.claybodybomb=1
				AU.loc = locate(usr.x-1,usr.y+3,usr.z)
				AU.claybodybomb=1
				AV.loc = locate(usr.x+3,usr.y+1,usr.z)
				AV.claybodybomb=1
				AW.loc = locate(usr.x-3,usr.y-1,usr.z)
				AW.claybodybomb=1
				AX.loc = locate(usr.x-3,usr.y+1,usr.z)
				AX.claybodybomb=1
				AY.loc = locate(usr.x+3,usr.y-1,usr.z)
				AY.claybodybomb=1
				AZ.loc = locate(usr.x+3,usr.y-3,usr.z)
				AZ.claybodybomb=1
				for(var/mob/M in oview(3,usr))
					if(M.immortal)
						view()<<"[M] and [usr] had there life taken by [usr]'s Clay Body Bomb but [M] lived through it!"
						usr.health = 0
						usr.Death(usr)
						sleep(100)
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						return
					if(M.Parmor)
						M.armorhitrate += 700
						view()<<"[M] and [usr] had there life taken by [usr]'s Clay Body Bomb!"
						M.health = 0
						usr.health = 0
						usr.Death(usr)
						M.Death(usr)
						sleep(100)
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						return
					if(M.Sarmor)
						M.armorhitrate += 700
						view()<<"[M] and [usr] had there life taken by [usr]'s Clay Body Bomb!"
						M.health = 0
						usr.health = 0
						usr.Death(usr)
						M.Death(usr)
						sleep(100)
						del(K)
						del(A)
						del(B)
						del(C)
						del(D)
						del(E)
						del(F)
						del(G)
						del(H)
						del(I)
						del(J)
						del(L)
						del(M2)
						del(N)
						del(O)
						del(P)
						del(Q)
						del(R)
						del(S)
						del(T)
						del(W)
						del(X)
						del(Y)
						del(Z)
						del(AB)
						del(AC)
						del(AD)
						del(AE)
						del(AF)
						del(AG)
						del(AH)
						del(AI)
						del(AJ)
						del(AK)
						del(AL)
						del(AM)
						del(AN)
						del(AO)
						del(AP)
						del(AQ)
						del(AR)
						del(AS)
						del(AT)
						del(AU)
						del(AV)
						del(AW)
						del(AX)
						del(AY)
						del(AZ)
						return
					view()<<"[M] and [usr] had there life taken by [usr]'s Clay Body Bomb!"
					M.health = 0
					usr.health = 0
					usr.Death(usr)
					M.Death(usr)
				sleep(100)
				usr.health = 0
				usr.Death(usr)
				del(K)
				del(A)
				del(B)
				del(C)
				del(D)
				del(E)
				del(F)
				del(G)
				del(H)
				del(I)
				del(J)
				del(L)
				del(M2)
				del(N)
				del(O)
				del(P)
				del(Q)
				del(R)
				del(S)
				del(T)
				del(W)
				del(X)
				del(Y)
				del(Z)
				del(AB)
				del(AC)
				del(AD)
				del(AE)
				del(AF)
				del(AG)
				del(AH)
				del(AI)
				del(AJ)
				del(AK)
				del(AL)
				del(AM)
				del(AN)
				del(AO)
				del(AP)
				del(AQ)
				del(AR)
				del(AS)
				del(AT)
				del(AU)
				del(AV)
				del(AW)
				del(AX)
				del(AY)
				del(AZ)

obj
	ShieldofShukaku
		icon = 'shushield.dmi'
		layer = 999999999999
		density = 1
mob/gaara
	verb
		ShieldofShukaku()
			set category = "Ninjutsu"
			set name = "Shukaku no Tate"
			set desc = "Saiko Zettai Bogyo: Shukaku no Tate: Extreme Hard Ultimate Defense: Shield of Shukaku"
			if(usr.chakra <= 5000)
				usr<<"You dont have enough chakra!"
				return
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(!usr.firing)
				view()<<"<font color = red>[usr]: Saiko Zettai Bogyo: Shukaku no Tate!"
				var/obj/ShieldofShukaku/A = new /obj/ShieldofShukaku/
				if(usr.dir==NORTH)
					A.loc = locate(usr.x, usr.y+1, usr.z)
					A.dir = NORTH
				if(usr.dir==SOUTH)
					A.loc = locate(usr.x, usr.y-1, usr.z)
					A.dir = SOUTH
				if(usr.dir==WEST)
					A.loc = locate(usr.x-1, usr.y, usr.z)
					A.dir = WEST
				if(usr.dir==EAST)
					A.loc = locate(usr.x+1, usr.y, usr.z)
					A.dir = EAST
				sleep(150)
				usr.Frozen = 0
				usr.firing = 0
				del(A)


mob/medical
	verb
		Chikatsu()
			set category = "Ninjutsu"
			set name = "Chikatsu Saisei no Jutsu"
			set desc = "Healing Resuscitation Regeneration Technique"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(!usr.usingchikatsu)
				view()<<"<font color = red>[usr]: Chikatsu Saisei no Jutsu: Healing Resuscitation Regeneration Technique!"
				usr.usingchikatsu = 1
				usr.health += usr.health/2
				sleep(15)
				usr.health += usr.health/3
				sleep(15)
				usr.health = usr.maxhealth
				sleep(250)
				usr.usingchikatsu = 0
			else
				usr<<"Your already using Chikatsu Saisei no Jutsu"


mob/Yoroi
	verb
		ChakuraKyuinJutsu(var/mob/M in oview(1))
			set category = "Ninjutsu"
			set name = "Chakura Kyuin Jutsu"
			set desc = "Chakura Kyuin Jutsu: Chakra Absorption Technique"
			if(usr.chakra <= 50)
				usr<<"You dont have enough chakra!"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(M.caught)
				usr<<"They're already captured"
				return
			if(M.captured)
				usr<<"They're already captured"
				return
			if(!usr.firing)
				view()<<"<font color = red>[usr]: Chakura Kyuin Jutsu: Chakra Absorption Technique!"
				M.chakra = M.Mchakra/2
				usr.chakra += M.Mchakra/2
				M.Frozen = 1
				M.firing = 1
				usr.Frozen = 1
				usr.firing = 1
				OMFGCHAKRA
				sleep(20)
				random = rand(1,5)
				if(random==1)
					view()<<"[M] breaks free of Chakura Kyuin Jutsu: Chakra Absorption Technique."
					M.Frozen = 0
					M.firing = 0
					usr.Frozen = 0
					usr.firing = 0
					return
				if(random==2)
					view()<<"[M] breaks free of Chakura Kyuin Jutsu: Chakra Absorption Technique."
					M.Frozen = 0
					M.firing = 0
					usr.Frozen = 0
					usr.firing = 0
					return
				if(random==3)
					view()<<"[M] breaks free of Chakura Kyuin Jutsu: Chakra Absorption Technique."
					M.Frozen = 0
					M.firing = 0
					usr.Frozen = 0
					usr.firing = 0
					return
				if(random==4)
					usr.chakra += M.chakra/2
					M.chakra = M.chakra/2
					M.Frozen = 1
					M.firing = 1
					usr.Frozen = 1
					usr.firing = 1
				if(random==5)
					usr.chakra += M.chakra/2
					M.chakra = M.chakra/2
					M.Frozen = 1
					M.firing = 1
					usr.Frozen = 1
					usr.firing = 1
				goto OMFGCHAKRA

mob/Akimichi
	verb
		CurryPill()
			set category = "Ninjutsu"
			set name = "Eat Curry Pill"
			set desc = "Curry Pill"
			if(usr.caught)
				usr<<"You're captured"
				return
			if(usr.captured)
				usr<<"You're captured"
				return
			if(!usr.spicepill)
				view()<<"<font color = red>[usr] eats the Curry Pill *gulp*!"
				usr.gen = usr.gen*2
				usr.spicepill = 1
				sleep(2200)
				usr.gen = usr.Mgen
				usr.spicepill = 0
				usr<<"The Curry Pill wears off!"
			else
				usr<<"You already ate this pill!!!"

mob/Akimichi
	verb
		SpinachPill()
			set category = "Ninjutsu"
			set name = "Eat Spinach Pill"
			set desc = "Spinach Pill"
			if(usr.caught)
				usr<<"You're captured"
				return
			if(usr.captured)
				usr<<"You're captured"
				return
			if(usr.spicepill&&!usr.spinachpill)
				view()<<"<font color = red>[usr] eats the Spinach Pill *gulp*!"
				usr.nin = usr.nin*2
				usr.spinachpill = 1
				sleep(1200)
				usr.nin = usr.Mnin
				usr.spinachpill = 0
				usr<<"The Spinach Pill wears off!"
			else
				usr<<"You already ate this pill!!!"

mob/Akimichi
	verb
		ChillPepperPill()
			set category = "Ninjutsu"
			set name = "Eat Chill Pepper Pill"
			set desc = "Chill Pepper Pill"
			if(usr.caught)
				usr<<"You're captured"
				return
			if(usr.captured)
				usr<<"You're captured"
				return
			if(!usr.chillpepperpill&&usr.spinachpill)
				view()<<"<font color = red>[usr] eats the Chill Pepper Pill *gulp*!"
				usr.tai = usr.tai*2
				usr.chillpepperpill = 1
				usr.overlays += 'butterfly wings.dmi'
				sleep(32000)
				usr.tai = usr.Mtai
				usr.nin = usr.Mnin
				usr.gen = usr.Mgen
				usr.chillpepperpill = 0
				usr.health = 0
				usr.overlays -= 'butterfly wings.dmi'
				usr<<"The Chill Pepper Pill wears off!"
				usr.Death(usr)
			else
				usr<<"You already ate this pill!!!"



obj
	DokugiriTail
		icon='Dokugirithing.dmi'
		icon_state="tail"
		layer = MOB_LAYER+1
		New()
			..()
			spawn(34)
			del(src)
	Pmiddle
		icon='Dokugirithing.dmi'
		icon_state="1"
		layer = MOB_LAYER+1
		New()
			..()
			spawn(34)
			del(src)

	Ptopleft
		icon='Dokugirithing.dmi'
		icon_state="2"
		layer = MOB_LAYER+1
		New()
			..()
			spawn(34)
			del(src)
	Ptopright
		icon='Dokugirithing.dmi'
		icon_state="3"
		layer = MOB_LAYER+1
		New()
			..()
			spawn(34)
			del(src)

	Pbottomleft
		icon='Dokugirithing.dmi'
		icon_state="4"
		layer = MOB_LAYER+1
		New()
			..()
			spawn(34)
			del(src)
	Pbottomright
		icon='Dokugirithing.dmi'
		icon_state="5"
		layer = MOB_LAYER+1
		New()
			..()
			spawn(34)
			del(src)

mob/medical
	verb
		Dokugiri() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Dokugiri"
			set desc = "Dokugiri: Poison Mist"
			usr.Handseals()
			if(usr.chakra <= 550000)
				usr<<"You dont have enough chakra(Need 550000)!"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			else // If the firing var isn't 1...
				if(!usr.firing)
					usr.chakra -= 550000
					var/obj/Pmiddle/K = new /obj/Pmiddle
					var/obj/Pmiddle/L = new /obj/Pmiddle
					var/obj/Pmiddle/M1 = new /obj/Pmiddle
					var/obj/Pmiddle/N = new /obj/Pmiddle
					var/obj/Pmiddle/O = new /obj/Pmiddle
					var/obj/Ptopright/TR = new /obj/Ptopright
					var/obj/Pbottomright/BR = new /obj/Pbottomright
					var/obj/Ptopleft/TL = new /obj/Ptopleft
					var/obj/Pbottomleft/BL = new /obj/Pbottomleft
					var/obj/DokugiriTail/T = new /obj/DokugiriTail
					view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ffffff>Dokugiri: Poison Mist</FONT><FONT COLOR=#dc143c>!</FONT></FONT>"
					K.Gowner=usr
					K.nin=usr.nin
					if(usr.dir==NORTH)
						if(K)
							K.loc = usr.loc
							K.y+=2
						if(L)
							L.loc = usr.loc
							L.y+=3
						if(M1)
							M1.loc = usr.loc
							M1.y+=4
						if(O)
							O.loc = usr.loc
							O.y+=3
							O.x-=1
						if(N)
							N.loc = usr.loc
							N.y+=3
							N.x+=1
						if(TR)
							TR.loc = usr.loc
							TR.y+=4
							TR.x+=1
						if(TL)
							TL.loc = usr.loc
							TL.y+=4
							TL.x-=1
						if(BR)
							BR.loc = usr.loc
							BR.y+=2
							BR.x+=1
						if(BL)
							BL.loc = usr.loc
							BL.y+=2
							BL.x-=1
						if(T)
							T.dir = usr.dir
							T.loc = usr.loc
							T.y+=1
					if(usr.dir==SOUTH)
						if(K)
							K.loc = usr.loc
							K.y-=2
						if(L)
							L.loc = usr.loc
							L.y-=3
						if(M1)
							M1.loc = usr.loc
							M1.y-=4
						if(O)
							O.loc = usr.loc
							O.y-=3
							O.x-=1
						if(N)
							N.loc = usr.loc
							N.y-=3
							N.x+=1
						if(TR)
							TR.loc = usr.loc
							TR.y-=2
							TR.x+=1
						if(TL)
							TL.loc = usr.loc
							TL.y-=2
							TL.x-=1
						if(BR)
							BR.loc = usr.loc
							BR.y-=4
							BR.x+=1
						if(BL)
							BL.loc = usr.loc
							BL.y-=4
							BL.x-=1
						if(T)
							T.dir = usr.dir
							T.loc = usr.loc
							T.y-=1
					if(usr.dir==WEST)
						if(K)
							K.loc = usr.loc
							K.x-=2
						if(L)
							L.loc = usr.loc
							L.x-=3
						if(M1)
							M1.loc = usr.loc
							M1.x-=4
						if(O)
							O.loc = usr.loc
							O.y-=1
							O.x-=3
						if(N)
							N.loc = usr.loc
							N.y+=1
							N.x-=3
						if(TR)
							TR.loc = usr.loc
							TR.x-=2
							TR.y+=1
						if(TL)
							TL.loc = usr.loc
							TL.x-=4
							TL.y+=1
						if(BR)
							BR.loc = usr.loc
							BR.x-=2
							BR.y-=1
						if(BL)
							BL.loc = usr.loc
							BL.x-=4
							BL.y-=1
						if(T)
							T.dir = usr.dir
							T.loc = usr.loc
							T.x-=1
					if(usr.dir==EAST)
						if(K)
							K.loc = usr.loc
							K.x+=2
						if(L)
							L.loc = usr.loc
							L.x+=3
						if(M1)
							M1.loc = usr.loc
							M1.x+=4
						if(O)
							O.loc = usr.loc
							O.y-=1
							O.x+=3
						if(N)
							N.loc = usr.loc
							N.y+=1
							N.x+=3
						if(TR)
							TR.loc = usr.loc
							TR.x+=4
							TR.y+=1
						if(TL)
							TL.loc = usr.loc
							TL.x+=2
							TL.y+=1
						if(BR)
							BR.loc = usr.loc
							BR.x+=4
							BR.y-=1
						if(BL)
							BL.loc = usr.loc
							BL.x+=2
							BL.y-=1
						if(T)
							T.dir = usr.dir
							T.loc = usr.loc
							T.x+=1
					for(var/mob/M in oview(4,usr))
						if(K)
							if(M.loc==K.loc)
								if(M.Kaiten)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.sphere)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.counter)
									usr<<"They copy and reflect it back at you."
									M<<"You copy and reflect it back at them."
									usr.health -= M.Mnin/5
									Death(usr)
									return
								if(M.immortal)
									return
								if(M.Parmor)
									M.armorhitrate += 4
									return
								if(M.Sarmor)
									M.armorhitrate += 4
									return
								var/damage=usr.nin*6
								view()<<"[M] has taken [damage] Damage from the poison of [usr]'s Dokugiri: Poison Mist"
								M.health-=damage
								if(M.health<=0)
									M.Death(usr)
									return
					for(var/mob/M in oview(4,usr))
						if(T)
							if(M.loc==T.loc)
								if(M.Kaiten)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.sphere)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.counter)
									usr<<"They copy and reflect it back at you."
									M<<"You copy and reflect it back at them."
									usr.health -= M.Mnin/5
									Death(usr)
									return
								if(M.immortal)
									return
								if(M.Parmor)
									M.armorhitrate += 4
									return
								if(M.Sarmor)
									M.armorhitrate += 4
									return
								var/damage=usr.nin*6
								view()<<"[M] has taken [damage] Damage from the poison of [usr]'s Dokugiri: Poison Mist"
								M.health-=damage
								if(M.health<=0)
									M.Death(usr)
									return
					for(var/mob/M in oview(4,usr))
						if(L)
							if(M.loc==L.loc)
								if(M.Kaiten||M.counter)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.sphere)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.counter)
									usr<<"They copy and reflect it back at you."
									M<<"You copy and reflect it back at them."
									usr.health -= M.Mnin/5
									Death(usr)
									return
								if(M.immortal)
									return
								if(M.Parmor)
									M.armorhitrate += 4
									return
								if(M.Sarmor)
									M.armorhitrate += 4
									return
								var/damage=usr.nin*6
								view()<<"[M] has taken [damage] Damage from the poison of [usr]'s Dokugiri: Poison Mist"
								M.health-=damage
								if(M.health<=0)
									M.Death(usr)
									return
					for(var/mob/M in oview(4,usr))
						if(M1)
							if(M.loc==M1.loc)
								if(M.Kaiten)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.sphere)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.counter)
									usr<<"They copy and reflect it back at you."
									M<<"You copy and reflect it back at them."
									usr.health -= M.Mnin/5
									Death(usr)
									return
								if(M.immortal)
									return
								if(M.Parmor)
									M.armorhitrate += 4
									return
								if(M.Sarmor)
									M.armorhitrate += 4
									return
								var/damage=usr.nin*6
								view()<<"[M] has taken [damage] Damage from the poison of [usr]'s Dokugiri: Poison Mist"
								M.health-=damage
								if(M.health<=0)
									M.Death(usr)
									return
					for(var/mob/M in oview(4,usr))
						if(N)
							if(M.loc==N.loc)
								if(M.Kaiten)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.sphere)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.counter)
									usr<<"They copy and reflect it back at you."
									M<<"You copy and reflect it back at them."
									usr.health -= M.Mnin/5
									Death(usr)
									return
								if(M.immortal)
									return
								if(M.Parmor)
									M.armorhitrate += 4
									return
								if(M.Sarmor)
									M.armorhitrate += 4
									return
								var/damage=usr.nin*6
								view()<<"[M] has taken [damage] Damage from the poison of [usr]'s Dokugiri: Poison Mist"
								M.health-=damage
								if(M.health<=0)
									M.Death(usr)
									return
					for(var/mob/M in oview(4,usr))
						if(O)
							if(M.loc==O.loc)
								if(M.Kaiten)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.sphere)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.counter)
									usr<<"They copy and reflect it back at you."
									M<<"You copy and reflect it back at them."
									usr.health -= M.Mnin/5
									Death(usr)
									return
								if(M.immortal)
									return
								if(M.Parmor)
									M.armorhitrate += 4
									return
								if(M.Sarmor)
									M.armorhitrate += 4
									return
								var/damage=usr.nin*6
								view()<<"[M] has taken [damage] Damage from the poison of [usr]'s Dokugiri: Poison Mist"
								M.health-=damage
								if(M.health<=0)
									M.Death(usr)
									return
					for(var/mob/M in oview(4,usr))
						if(BL)
							if(M.loc==BL.loc)
								if(M.Kaiten||M.sphere)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.counter)
									usr<<"They copy and reflect it back at you."
									M<<"You copy and reflect it back at them."
									usr.health -= M.Mnin/5
									Death(usr)
									return
								if(M.immortal)
									return
								if(M.Parmor)
									M.armorhitrate += 4
									return
								if(M.Sarmor)
									M.armorhitrate += 4
									return
								var/damage=usr.nin*6
								view()<<"[M] has taken [damage] Damage from the poison of [usr]'s Dokugiri: Poison Mist"
								M.health-=damage
								if(M.health<=0)
									M.Death(usr)
									return
					for(var/mob/M in oview(4,usr))
						if(BR)
							if(M.loc==BR.loc)
								if(M.Kaiten||M.sphere)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.counter)
									usr<<"They copy and reflect it back at you."
									M<<"You copy and reflect it back at them."
									usr.health -= M.Mnin/5
									Death(usr)
									return
								if(M.immortal)
									return
								if(M.Parmor)
									M.armorhitrate += 4
									return
								if(M.Sarmor)
									M.armorhitrate += 4
									return
								var/damage=usr.nin*6
								view()<<"[M] has taken [damage] Damage from the poison of [usr]'s Dokugiri: Poison Mist"
								M.health-=damage
								if(M.health<=0)
									M.Death(usr)
									return
					for(var/mob/M in oview(4,usr))
						if(TR)
							if(M.loc==TR.loc)
								if(M.Kaiten||M.sphere)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.counter)
									usr<<"They copy and reflect it back at you."
									M<<"You copy and reflect it back at them."
									usr.health -= M.Mnin/5
									Death(usr)
									return
								if(M.immortal)
									return
								if(M.Parmor)
									M.armorhitrate += 4
									return
								if(M.Sarmor)
									M.armorhitrate += 4
									return
								var/damage=usr.nin*6
								view()<<"[M] has taken [damage] Damage from the poison of [usr]'s Dokugiri: Poison Mist"
								M.health-=damage
								if(M.health<=0)
									M.Death(usr)
									return
					for(var/mob/M in oview(4,usr))
						if(TL)
							if(M.loc==TL.loc)
								if(M.Kaiten||M.sphere)
									usr<<"Your attack doesn't harm [M]."
									M<<"You block [usr]'s Dokugiri: Poison Mist."
									return
								if(M.counter)
									usr<<"They copy and reflect it back at you."
									M<<"You copy and reflect it back at them."
									usr.health -= M.Mnin/5
									Death(usr)
									return
								if(M.immortal)
									return
								if(M.Parmor)
									M.armorhitrate += 4
									return
								if(M.Sarmor)
									M.armorhitrate += 4
									return
								var/damage=usr.nin*6
								view()<<"[M] has taken [damage] Damage from the poison of [usr]'s Dokugiri: Poison Mist"
								M.health-=damage
								if(M.health<=0)
									M.Death(usr)
									return
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,8)
						if(random == 5||random==1)
							usr.Mnin += rand(1,2)
							usr.nin = usr.Mnin
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
								else
									usr.ChakraC+=ccgain
									usr<<"[usr] you gained [ccgain] Chakra control..."
					else
						usr.random = rand(1,10)
						if(random == 5||random==1)
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
								else
									usr.ChakraC+=ccgain
									usr<<"[usr] you gained [ccgain] Chakra control..."
					sleep(45)
					del(K)
					del(T)



obj
	DorodomuTail
		icon='Dorodomu.dmi'
		icon_state="tail"
		layer = MOB_LAYER+1
		density = 1
		New()
			..()
			spawn(175)
			del(src)
	Dorodomumiddle
		icon='Dorodomu.dmi'
		icon_state="1"
		layer = MOB_LAYER+1
		density = 1
		New()
			..()
			spawn(175)
			del(src)

	Dorodomutopleft
		icon='Dorodomu.dmi'
		icon_state="2"
		layer = MOB_LAYER+1
		density = 1
		New()
			..()
			spawn(175)
			del(src)
	Dorodomutopright
		icon='Dorodomu.dmi'
		icon_state="3"
		layer = MOB_LAYER+1
		density = 1
		New()
			..()
			spawn(175)
			del(src)

	Dorodomubottomleft
		icon='Dorodomu.dmi'
		icon_state="4"
		layer = MOB_LAYER+1
		density = 1
		New()
			..()
			spawn(175)
			del(src)
	Dorodomubottomright
		icon='Dorodomu.dmi'
		icon_state="5"
		layer = MOB_LAYER+1
		density = 1
		New()
			..()
			spawn(175)
			del(src)

mob/Jiroubou
	verb
		Dorodomu() // Verb used for firing the beam
			set category = "Ninjutsu"
			set name = "Dorodomu"
			set desc = "Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
			usr.Handseals()
			if(usr.chakra <= 550000)
				usr<<"You dont have enough chakra(Need 550000)!"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			else // If the firing var isn't 1...
				if(!usr.firing)
					usr.chakra -= 550000
					var/obj/Dorodomumiddle/K = new /obj/Dorodomumiddle
					var/obj/Dorodomumiddle/L = new /obj/Dorodomumiddle
					var/obj/Dorodomumiddle/M1 = new /obj/Dorodomumiddle
					var/obj/Dorodomumiddle/N = new /obj/Dorodomumiddle
					var/obj/Dorodomumiddle/O = new /obj/Dorodomumiddle
					var/obj/Dorodomutopright/TR = new /obj/Dorodomutopright
					var/obj/Dorodomubottomright/BR = new /obj/Dorodomubottomright
					var/obj/Dorodomutopleft/TL = new /obj/Dorodomutopleft
					var/obj/Dorodomubottomleft/BL = new /obj/Dorodomubottomleft
					var/obj/DorodomuTail/T = new /obj/DorodomuTail
					view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ffffff>Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness</FONT><FONT COLOR=#dc143c>!</FONT></FONT>"
					K.Gowner=usr
					K.nin=usr.nin
					if(usr.dir==NORTH)
						if(K)
							K.loc = usr.loc
							K.y+=2
						if(L)
							L.loc = usr.loc
							L.y+=3
						if(M1)
							M1.loc = usr.loc
							M1.y+=4
						if(O)
							O.loc = usr.loc
							O.y+=3
							O.x-=1
						if(N)
							N.loc = usr.loc
							N.y+=3
							N.x+=1
						if(TR)
							TR.loc = usr.loc
							TR.y+=4
							TR.x+=1
						if(TL)
							TL.loc = usr.loc
							TL.y+=4
							TL.x-=1
						if(BR)
							BR.loc = usr.loc
							BR.y+=2
							BR.x+=1
						if(BL)
							BL.loc = usr.loc
							BL.y+=2
							BL.x-=1
						if(T)
							T.dir = usr.dir
							T.loc = usr.loc
							T.y+=1
					if(usr.dir==SOUTH)
						if(K)
							K.loc = usr.loc
							K.y-=2
						if(L)
							L.loc = usr.loc
							L.y-=3
						if(M1)
							M1.loc = usr.loc
							M1.y-=4
						if(O)
							O.loc = usr.loc
							O.y-=3
							O.x-=1
						if(N)
							N.loc = usr.loc
							N.y-=3
							N.x+=1
						if(TR)
							TR.loc = usr.loc
							TR.y-=2
							TR.x+=1
						if(TL)
							TL.loc = usr.loc
							TL.y-=2
							TL.x-=1
						if(BR)
							BR.loc = usr.loc
							BR.y-=4
							BR.x+=1
						if(BL)
							BL.loc = usr.loc
							BL.y-=4
							BL.x-=1
						if(T)
							T.dir = usr.dir
							T.loc = usr.loc
							T.y-=1
					if(usr.dir==WEST)
						if(K)
							K.loc = usr.loc
							K.x-=2
						if(L)
							L.loc = usr.loc
							L.x-=3
						if(M1)
							M1.loc = usr.loc
							M1.x-=4
						if(O)
							O.loc = usr.loc
							O.y-=1
							O.x-=3
						if(N)
							N.loc = usr.loc
							N.y+=1
							N.x-=3
						if(TR)
							TR.loc = usr.loc
							TR.x-=2
							TR.y+=1
						if(TL)
							TL.loc = usr.loc
							TL.x-=4
							TL.y+=1
						if(BR)
							BR.loc = usr.loc
							BR.x-=2
							BR.y-=1
						if(BL)
							BL.loc = usr.loc
							BL.x-=4
							BL.y-=1
						if(T)
							T.dir = usr.dir
							T.loc = usr.loc
							T.x-=1
					if(usr.dir==EAST)
						if(K)
							K.loc = usr.loc
							K.x+=2
						if(L)
							L.loc = usr.loc
							L.x+=3
						if(M1)
							M1.loc = usr.loc
							M1.x+=4
						if(O)
							O.loc = usr.loc
							O.y-=1
							O.x+=3
						if(N)
							N.loc = usr.loc
							N.y+=1
							N.x+=3
						if(TR)
							TR.loc = usr.loc
							TR.x+=4
							TR.y+=1
						if(TL)
							TL.loc = usr.loc
							TL.x+=2
							TL.y+=1
						if(BR)
							BR.loc = usr.loc
							BR.x+=4
							BR.y-=1
						if(BL)
							BL.loc = usr.loc
							BL.x+=2
							BL.y-=1
						if(T)
							T.dir = usr.dir
							T.loc = usr.loc
							T.x+=1
					for(var/mob/M in oview(4,usr))
						if(K)
							if(M.loc==K.loc)
								usr.firing = 1
								view()<<"[M] has taken been captured by [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								usr.chakra += M.chakra/2
								M.chakra = M.chakra/2
								M.xco = M.x
								M.yco = M.y
								M.zco = M.z
								sleep(2)
								M.loc = locate(339,144,3)
								sleep(pick(250,175,350,650,450))
								usr.Frozen = 0
								usr.firing = 0
								M.loc = locate(M.xco,M.yco,M.zco)
								view()<<"[M] has taken been free'd from [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								M.chakra = 0
								return
					for(var/mob/M in oview(4,usr))
						if(T)
							if(M.loc==T.loc)
								usr.firing = 1
								view()<<"[M] has taken been captured by [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								usr.chakra += M.chakra/2
								M.chakra = M.chakra/2
								M.xco = M.x
								M.yco = M.y
								M.zco = M.z
								sleep(2)
								M.loc = locate(339,144,3)
								sleep(pick(250,175,350,650,450))
								usr.Frozen = 0
								usr.firing = 0
								M.loc = locate(M.xco,M.yco,M.zco)
								view()<<"[M] has taken been free'd from [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								M.chakra = 0
								return
					for(var/mob/M in oview(4,usr))
						if(L)
							if(M.loc==L.loc)
								usr.firing = 1
								view()<<"[M] has taken been captured by [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								usr.chakra += M.chakra/2
								M.chakra = M.chakra/2
								M.xco = M.x
								M.yco = M.y
								M.zco = M.z
								sleep(2)
								M.loc = locate(339,144,3)
								sleep(pick(250,175,350,650,450))
								usr.Frozen = 0
								usr.firing = 0
								M.loc = locate(M.xco,M.yco,M.zco)
								view()<<"[M] has taken been free'd from [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								M.chakra = 0
								return
					for(var/mob/M in oview(4,usr))
						if(M1)
							if(M.loc==M1.loc)
								usr.firing = 1
								view()<<"[M] has taken been captured by [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								usr.chakra += M.chakra/2
								M.chakra = M.chakra/2
								M.xco = M.x
								M.yco = M.y
								M.zco = M.z
								sleep(2)
								M.loc = locate(339,144,3)
								sleep(pick(250,175,350,650,450))
								usr.Frozen = 0
								usr.firing = 0
								M.loc = locate(M.xco,M.yco,M.zco)
								view()<<"[M] has taken been free'd from [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								M.chakra = 0
								return
					for(var/mob/M in oview(4,usr))
						if(N)
							if(M.loc==N.loc)
								usr.firing = 1
								view()<<"[M] has taken been captured by [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								usr.chakra += M.chakra/2
								M.chakra = M.chakra/2
								M.xco = M.x
								M.yco = M.y
								M.zco = M.z
								sleep(2)
								M.loc = locate(339,144,3)
								sleep(pick(250,175,350,650,450))
								usr.Frozen = 0
								usr.firing = 0
								M.loc = locate(M.xco,M.yco,M.zco)
								view()<<"[M] has taken been free'd from [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								M.chakra = 0
								return
					for(var/mob/M in oview(4,usr))
						if(O)
							if(M.loc==O.loc)
								usr.firing = 1
								view()<<"[M] has taken been captured by [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								usr.chakra += M.chakra/2
								M.chakra = M.chakra/2
								M.xco = M.x
								M.yco = M.y
								M.zco = M.z
								sleep(2)
								M.loc = locate(339,144,3)
								sleep(pick(250,175,350,650,450))
								usr.Frozen = 0
								usr.firing = 0
								M.loc = locate(M.xco,M.yco,M.zco)
								view()<<"[M] has taken been free'd from [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								M.chakra = 0
								return
					for(var/mob/M in oview(4,usr))
						if(BL)
							if(M.loc==BL.loc)
								usr.firing = 1
								view()<<"[M] has taken been captured by [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								usr.chakra += M.chakra/2
								M.chakra = M.chakra/2
								M.xco = M.x
								M.yco = M.y
								M.zco = M.z
								sleep(2)
								M.loc = locate(339,144,3)
								sleep(pick(250,175,350,650,450))
								usr.Frozen = 0
								usr.firing = 0
								M.loc = locate(M.xco,M.yco,M.zco)
								view()<<"[M] has taken been free'd from [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								M.chakra = 0
								return
					for(var/mob/M in oview(4,usr))
						if(BR)
							if(M.loc==BR.loc)
								usr.firing = 1
								view()<<"[M] has taken been captured by [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								usr.chakra += M.chakra/2
								M.chakra = M.chakra/2
								M.xco = M.x
								M.yco = M.y
								M.zco = M.z
								sleep(2)
								M.loc = locate(339,144,3)
								sleep(pick(250,175,350,650,450))
								usr.Frozen = 0
								usr.firing = 0
								M.loc = locate(M.xco,M.yco,M.zco)
								view()<<"[M] has taken been free'd from [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								M.chakra = 0
								return
					for(var/mob/M in oview(4,usr))
						if(TR)
							if(M.loc==TR.loc)
								usr.firing = 1
								view()<<"[M] has taken been captured by [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								usr.chakra += M.chakra/2
								M.chakra = M.chakra/2
								M.xco = M.x
								M.yco = M.y
								M.zco = M.z
								sleep(2)
								M.loc = locate(339,144,3)
								sleep(pick(250,175,350,650,450))
								usr.Frozen = 0
								usr.firing = 0
								M.loc = locate(M.xco,M.yco,M.zco)
								view()<<"[M] has taken been free'd from [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								M.chakra = 0
								return
					for(var/mob/M in oview(4,usr))
						if(TL)
							if(M.loc==TL.loc)
								usr.firing = 1
								view()<<"[M] has taken been captured by [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								usr.chakra += M.chakra/2
								M.chakra = M.chakra/2
								M.xco = M.x
								M.yco = M.y
								M.zco = M.z
								sleep(2)
								M.loc = locate(339,144,3)
								sleep(pick(250,175,350,650,450))
								usr.Frozen = 0
								usr.firing = 0
								M.loc = locate(M.xco,M.yco,M.zco)
								view()<<"[M] has taken been free'd from [usr]'s Doton Kekkai: Dorodomu Earth Release Barrier: Dungeon Chamber of Nothingness"
								M.chakra = 0
								return
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,8)
						if(random == 5||random==1)
							usr.Mnin += rand(1,2)
							usr.nin = usr.Mnin
							usr.ninup()
							usr.Skills()
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
								else
									usr.ChakraC+=ccgain
									usr<<"[usr] you gained [ccgain] Chakra control..."
					else
						usr.random = rand(1,10)
						if(random == 5||random==1)
							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
								else
									usr.ChakraC+=ccgain
									usr<<"[usr] you gained [ccgain] Chakra control..."
					sleep(25)
					del(K)
					del(T)



