mob/owner
	verb
		giveizangai(mob/M in world)
			set name = "Give Izanagi"
			set category = "Owner"
			usr.verbs += new /mob/danzo/verb/Izanagi()
mob/var
	danzosharin=0
	iconv=""
	iconl=""
mob/danzo/verb
	Danzo_Sharingan()
		set category = "Doujutsu"
		set name = "10 arms Sharingan"
		if(usr.chakra <= 2000)
			usr<<"You LACK THE CHAKRA BITCH!"
			return
		if(usr.danzosharin==1)
			oview()<<"<b><font color=red> [usr] Releases the seal in his right arm so 10 sharingan activate now</font></b>"
			usr.icon=usr.icon
			usr.icon_state=usr.iconl
		else
			oview()<<"<b><font color=red< [usr] AAAah!! 10 Sharingans Appears! Run Away!</font</b>"
			danzosharin=0
			usr.iconv=usr.icon
			usr.iconl=usr.icon_state
			usr.icon='Base white.dmi'
			usr.icon_state="Danzo"
			usr.chakra+=900
			return

mob/danzo/verb
	Izanagi()
		set category = "Ninjutsu"
		set name = "Izanagi"
		usr.Handseals()
		if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...
			return
		if(usr.chakra <= 15)
			usr<<"You dont have enough chakra!"
			return
		if(!usr.handseals)
			return
		if(usr.Frozen)
			usr<<"Your frozen"
			return
		if(usr.caught)
			usr<<"Your captured"
			return
		if(usr.resting)
			usr<<"Not while resting"
			return
		if(usr.izanagi==1)
			src.izanagi=1
			usr<<"[usr] Says: Izanagi"
		else
			src.izanagi=0
			usr<<"You stopped useing Izanagi"
mob/var
	izanagi=0
mob/danzo
	verb
		vacsphere(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Jutsus"
			set name = "Vacuum Sphere Jutsu"
			usr.Handseals()
			if(usr.firing||usr.Kaiten) // If the mob's firing var is one...

				return
			if(usr.inso)
				usr<<"Not while in Soutourou!"
			if(usr.chakra <= 20)
				usr<<"You dont have enough chakra!"
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				usr.random = rand (1,4)
				if(usr.random == 1||usr.random == 4)
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam
					usr.move = 0 // Disables the mob's movement
					usr.chakra -= 20
					view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Wind Release: Vaccum Sphere!"
					var/obj/vacumsphere/D = new /obj/vacumsphere
					var/obj/vacumsphere/S = new /obj/vacumsphere
					var/obj/vacumsphere/K = new /obj/vacumsphere
					var/obj/vacumsphere/L = new /obj/vacumsphere
					var/obj/vacumsphere/N = new /obj/vacumsphere
					var/obj/vacumsphere/O = new /obj/vacumsphere
					var/obj/vacumsphere/P = new /obj/vacumsphere
					usr.target=m
					K.loc = usr.loc
					K.nin=usr.nin
					K.name="[usr]"
					usr.Chakragain()
					K.Move_Delay=2
					K.Zowner=usr
					walk_towards(K,m)
					sleep(5)
					L.loc = usr.loc
					L.nin=usr.nin
					L.name="[usr]"
					L.Move_Delay=2
					L.Zowner=usr
					walk_towards(D,m)
					sleep(5)
					N.loc = usr.loc
					N.nin=usr.nin
					N.name="[usr]"
					N.Move_Delay=2
					N.Zowner=usr
					walk_towards(D,m)
					sleep(5)
					O.loc = usr.loc
					O.nin=usr.nin
					O.name="[usr]"
					O.Move_Delay=2
					O.Zowner=usr
					walk_towards(D,m)
					sleep(5)
					P.loc = usr.loc
					P.nin=usr.nin
					P.name="[usr]"
					P.Move_Delay=2
					P.Zowner=usr
					walk_towards(D,m)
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
					del(L)
					del(N)
					del(O)
					del(P)
					if (target == null)
						del(D)
						del(S)
						del(K)
						del(L)
						del(N)
						del(O)
						del(P)
					if(usr.Mnin <= usr.cap)
						usr.random = rand(1,6)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()

							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<"[usr] you gained [ccgain] Chakra control..."
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()

							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<"[usr] you gained [ccgain] Chakra control..."
						else
							return
				usr<<"You failed to use Water Bomb Jutsu"

obj
	vacumsphere
		icon = 'vacsphere.dmi'
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.counter)
					del(src)
					return
				var/damage = round(src.nin*5)
				if(damage >= 1)
					M.health -= damage
					view(M) << "[M] was hit by Vaccum sphere for [damage] damage!!"
					M.Death(M)
					del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/danzo
	verb
		gsphere() // Verb used for firing the beam
			set category = "Jutsus"
			set name = "Great Sphere"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(!usr.handseals)

				return
			if(usr.chakra <= 15)
				usr<<"You dont have enough chakra!"
				return
			else // If the firing var isn't 1...
				if(usr.Rai1N >= 25)
					usr.chakra -= 15
					usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
					usr.Rai1N += 1
					view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Wind Release: Vaccum Great Sphere!"
					var/obj/bvs/K = new /obj/bvs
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

							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<"[usr] you gained [ccgain] Chakra control..."
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()

							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								if(usr.ChakraC>=100)
									usr.ChakraC=100
									return
								else
									usr.ChakraC+=ccgain
									usr<<"[usr] you gained [ccgain] Chakra control..."
					sleep(10)
					usr.firing = 0
					sleep(45)
					del(K)
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.chakra -= 15
						usr.Rai1N += 1
						usr.firing = 1 // Sets the firing var to 1, so he cant fire another beam // Disables the mob's movement
						view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Wind Release: Vacuum great sphere!"
						var/obj/bvs/K = new /obj/bvs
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

								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<"[usr] you gained [ccgain] Chakra control..."
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()

								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									if(usr.ChakraC>=100)
										usr.ChakraC=100
										return
									else
										usr.ChakraC+=ccgain
										usr<<"[usr] you gained [ccgain] Chakra control..."
						sleep(10)
						usr.firing = 0
						sleep(45)
						del(K)

obj
	bvs
		icon = 'Great Sphere.dmi'//dont have a base icon so cant make weights icon!lol
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.counter)
					del(src)
					return
				var/damage = round(src.nin*15)
				if(damage >= 1)
					M.health -= damage
					view(M) << "[M] was hit by Great Sphere for [damage] damage!!"
					M.Death(M)
					del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
mob/danzo
	verb
		serialwaves(mob/m in oview(usr)) // Verb used for firing the beam
			set category = "Jutsus"
			set name = "Serial Waves"
			usr.Handseals()
			if(usr.firing||usr.Kaiten == 1) // If the mob's firing var is one...

				return
			if(usr.inso == 1)
				usr<<"Not while in Soutourou!"
			if(usr.chakra <= 24)
				usr<<"You dont have enough chakra!"
				return
			if(!usr.handseals)

				return
			else // If the firing var isn't 1...
				if(usr.Katon3N >= 100)
					usr.firing = 24 // Sets the firing var to 1, so he cant fire another beam
					usr.Katon3N += 1
					view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Wind Release: Vacuum Serial Waves"
					var/obj/waves/K = new /obj/waves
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

							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<"[usr] you gained [ccgain] Chakra control..."
						else
							return
					else
						usr.random = rand(1,20)
						if(random == 5||random==1)
							usr.ninexp += rand(1,10)
							usr.ninup()

							var/ccrandom=rand(1,15)
							if(ccrandom==4||ccrandom==10)
								var/ccgain=rand(1,3)
								usr.ChakraC+=ccgain
								if(usr.ChakraC>100)
									usr.ChakraC=100
								usr<<"[usr] you gained [ccgain] Chakra control..."
						else
							return
				else
					usr.random = rand (1,4)
					if(usr.random == 1||usr.random == 4)
						usr.firing = 24 // Sets the firing var to 1, so he cant fire another beam
						usr.Katon3N += 1
						view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: Wind Release: Vacuum Serial Waves"
						var/obj/waves/K = new /obj/waves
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

								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<"[usr] you gained [ccgain] Chakra control..."
							else
								return
						else
							usr.random = rand(1,20)
							if(random == 5||random==1)
								usr.ninexp += rand(1,10)
								usr.ninup()

								var/ccrandom=rand(1,15)
								if(ccrandom==4||ccrandom==10)
									var/ccgain=rand(1,3)
									usr.ChakraC+=ccgain
									if(usr.ChakraC>100)
										usr.ChakraC=100
									usr<<"[usr] you gained [ccgain] Chakra control..."
							else
								return
					else
						usr<<"You failed to use serial waves"
obj
	waves
		icon = 'WindStrike.dmi'
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.counter)
					del(src)
					return
				var/damage = round(src.nin*3)
				if(damage >= 1)
					M.health -= damage
					view(M) << "[M] was hit by serial blades for [damage] damage!!"
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/danzo
	verb
		vacwave() // Verb used for firing the beam
			set category = "Jutsus"
			set name = "Vacuum Wave"
			usr.Handseals()
			if(usr.firing) // If the mob's firing var is one...
				return
				usr<<"NON PK ZONE!"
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
			if(usr.chakra <= 40)
				usr<<"You dont have enough chakra!"
				return
			if(!usr.handseals)
				return
			else // If the firing var isn't 1...
				usr.DoryuuN += 1
				usr.chakra -= 39
				view()<<"<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says:Wind Release: Vacuum Wave"
				sleep(30)
				usr.Chakragain()
				if(usr.dir == NORTH)
					var/obj/wave2/A = new /obj/wave2/
					var/obj/wave2/B = new /obj/wave2/
					var/obj/wave2/C = new /obj/wave2/
					var/obj/wave2/D = new /obj/wave2/
					var/obj/wave2/E = new /obj/wave2/
					A.loc = locate(usr.x, usr.y+1, usr.z)
					C.loc = locate(usr.x+1, usr.y+1, usr.z)
					B.loc = locate(usr.x-1, usr.y+1, usr.z)
					D.loc = locate(usr.x-2, usr.y+1, usr.z)
					E.loc = locate(usr.x+2, usr.y+1, usr.z)
					A.nin=usr.nin
					B.nin=usr.nin
					C.nin=usr.nin
					D.nin=usr.nin
					E.nin=usr.nin
					A.Gowner=usr
					B.Gowner=usr
					C.Gowner=usr
					D.Gowner=usr
					E.Gowner=usr
					A.dir = NORTH
					B.dir = NORTH
					C.dir = NORTH
					D.dir = NORTH
					E.dir = NORTH
					walk(A,usr.dir)
					walk(B,usr.dir)
					walk(C,usr.dir)
					walk(D,usr.dir)
					walk(E,usr.dir)
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
				if(usr.dir == SOUTH)
					var/obj/wave2/A = new /obj/wave2/
					var/obj/wave2/B = new /obj/wave2/
					var/obj/wave2/C = new /obj/wave2/
					var/obj/wave2/D = new /obj/wave2/
					var/obj/wave2/E = new /obj/wave2/
					A.loc = locate(usr.x, usr.y-1, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					B.loc = locate(usr.x-1, usr.y-1, usr.z)
					D.loc = locate(usr.x-2, usr.y-1, usr.z)
					E.loc = locate(usr.x+2, usr.y-1, usr.z)
					A.nin=usr.nin
					B.nin=usr.nin
					C.nin=usr.nin
					D.nin=usr.nin
					E.nin=usr.nin
					A.Gowner=usr
					B.Gowner=usr
					C.Gowner=usr
					D.Gowner=usr
					E.Gowner=usr
					A.dir = SOUTH
					B.dir = SOUTH
					C.dir = SOUTH
					D.dir = SOUTH
					E.dir = SOUTH
					walk(A,usr.dir)
					walk(B,usr.dir)
					walk(C,usr.dir)
					walk(D,usr.dir)
					walk(E,usr.dir)
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
				if(usr.dir == WEST)
					var/obj/wave2/A = new /obj/wave2/
					var/obj/wave2/B = new /obj/wave2/
					var/obj/wave2/C = new /obj/wave2/
					var/obj/wave2/D = new /obj/wave2/
					var/obj/wave2/E = new /obj/wave2/
					A.loc = locate(usr.x-1, usr.y, usr.z)
					C.loc = locate(usr.x-1, usr.y-1, usr.z)
					B.loc = locate(usr.x-1, usr.y-2, usr.z)
					D.loc = locate(usr.x-1, usr.y+1, usr.z)
					E.loc = locate(usr.x-1, usr.y+2, usr.z)
					A.nin=usr.nin
					B.nin=usr.nin
					C.nin=usr.nin
					D.nin=usr.nin
					E.nin=usr.nin
					A.Gowner=usr
					B.Gowner=usr
					C.Gowner=usr
					D.Gowner=usr
					E.Gowner=usr
					A.dir = WEST
					B.dir = WEST
					C.dir = WEST
					D.dir = WEST
					E.dir = WEST
					walk(A,usr.dir)
					walk(B,usr.dir)
					walk(C,usr.dir)
					walk(D,usr.dir)
					walk(E,usr.dir)
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
				if(usr.dir == EAST)
					var/obj/wave2/A = new /obj/wave2/
					var/obj/wave2/B = new /obj/wave2/
					var/obj/wave2/C = new /obj/wave2/
					var/obj/wave2/D = new /obj/wave2/
					var/obj/wave2/E = new /obj/wave2/
					A.loc = locate(usr.x+1, usr.y, usr.z)
					C.loc = locate(usr.x+1, usr.y-1, usr.z)
					B.loc = locate(usr.x+1, usr.y-2, usr.z)
					D.loc = locate(usr.x+1, usr.y+1, usr.z)
					E.loc = locate(usr.x+1, usr.y+2, usr.z)
					A.nin=usr.nin
					B.nin=usr.nin
					C.nin=usr.nin
					D.nin=usr.nin
					E.nin=usr.nin
					A.Gowner=usr
					B.Gowner=usr
					C.Gowner=usr
					D.Gowner=usr
					E.Gowner=usr
					A.dir = EAST
					B.dir = EAST
					C.dir = EAST
					D.dir = EAST
					E.dir = EAST
					walk(A,usr.dir)
					walk(B,usr.dir)
					walk(C,usr.dir)
					walk(D,usr.dir)
					walk(E,usr.dir)
					sleep(400)
					del(A)
					del(B)
					del(C)
					del(D)
					del(E)
					sleep(110)
					return
				return

obj
	wave2
		icon = 'WindStrike.dmi'//dont have a base icon so cant make weights icon!lol
		density = 1
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M.Kaiten||M.sphere)
					return
				if(M.counter)
					del(src)
					return
				var/damage = round(src.nin*5)
				if(damage >= 1)
					M.health -= damage
					view(M) << "[M] was hit by Vacuum wave for [damage] damage!!"
					M.Death(M)
					del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)