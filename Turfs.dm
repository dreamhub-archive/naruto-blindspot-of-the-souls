turf
	t1
		icon = 'menus.dmi'
		icon_state = "1"
	t2
		icon = 'menus.dmi'
		icon_state = "2"
	t3
		icon = 'menus.dmi'
		icon_state = "3"
	t4
		icon = 'menus.dmi'
		icon_state = "4"
	t5
		icon = 'menus.dmi'
		icon_state = "5"
	t6
		icon = 'menus.dmi'
		icon_state = "6"
	muddy
		icon = 'turf.dmi'
		icon_state = "muddy"
	sheets_of_paper_1
		icon = 'turfs.dmi'
		icon_state = "sheets of paper 1"
	sheets_of_paper_2
		icon = 'turfs.dmi'
		icon_state = "sheets of paper 2"
	sheets_of_paper_3
		icon = 'turfs.dmi'
		icon_state = "sheets of paper 3"
	redwall
		icon = 'Walls.dmi'
		density = 1
	white
		icon = 'white.dmi'
	deadtree
		icon = 'turf.dmi'
		icon_state = "deadtree"
		density = 1
	uchihagenjutsuitems
		icon = 'newbuildingstsuki.dmi'
		icon_state = "uchiha"
	statuebottomleft
		icon = 'statuebottomleft.dmi'
		icon_state = "1.1"
	statuebottomright
		icon = 'statuebottomright.dmi'
		icon_state = "1.1"
	statuemiddleleft
		icon = 'statuemiddleleft.dmi'
		icon_state = "1.1"
	statuemiddleright
		icon = 'statuemiddleright.dmi'
		icon_state = "1.1"
	statuetopleft
		icon = 'statuetopleft.dmi'
		icon_state = "1.1"
	statuetopright
		icon = 'statuetopright.dmi'
		icon_state = "1.1"
	throne
		icon = 'Throne.dmi'
		icon_state = "throne"
		density = 0
	waterfall1
		icon = 'waterfall.dmi'
		icon_state = "1"
		layer = MOB_LAYER+1
	waterfall2
		icon = 'waterfall.dmi'
		icon_state = "2"
		density = 0
	waterfall3
		icon = 'waterfall.dmi'
		icon_state = "3"
		density = 0
		layer = MOB_LAYER+1
	waterfall4
		icon = 'waterfall.dmi'
		icon_state = "4"
		density = 0
		layer = MOB_LAYER+1
	waterfall5
		icon = 'waterfall.dmi'
		icon_state = "5"
		density = 0
	waterfall6
		icon = 'waterfall.dmi'
		icon_state = "6"
		density = 0
	/*treee1
		icon = 'bigtree.dmi'
		icon_state = "1"
		density=1
	treee2
		icon = 'bigtree.dmi'
		icon_state = "2"
		density=1
	treee3
		icon = 'bigtree.dmi'
		density=1
		icon_state = "3"
	treee4
		icon = 'bigtree.dmi'
		density=1
		icon_state = "4"
	treee5
		icon = 'bigtree.dmi'
		density=1
		icon_state = "5"
	treee6
		icon = 'bigtree.dmi'
		density=1
		icon_state = "6"
	treee7
		icon = 'bigtree.dmi'
		density=1
		icon_state = "7"
	treee8
		icon = 'bigtree.dmi'
		layer = MOB_LAYER+1
		icon_state = "8"
	treee9
		icon = 'bigtree.dmi'
		layer = MOB_LAYER+1
		icon_state = "9"
	treee10
		icon = 'bigtree.dmi'
		layer = MOB_LAYER+1
		icon_state = "10"
	treee11
		icon = 'bigtree.dmi'
		layer = MOB_LAYER+1
		icon_state = "11"
	treee12
		icon = 'bigtree.dmi'
		layer = MOB_LAYER+1
		icon_state = "12"
	treee13
		icon = 'bigtree.dmi'
		layer = MOB_LAYER+1
		icon_state = "13"
	treee14
		icon = 'bigtree.dmi'
		layer = MOB_LAYER+1
		icon_state = "14"
	treee15
		icon = 'bigtree.dmi'
		layer = MOB_LAYER+1
		icon_state = "15"
	treee16
		icon = 'bigtree.dmi'
		layer = MOB_LAYER+1
		icon_state = "16"*/
	grass
		icon = 'Landscapes.dmi'
		icon_state = "grass"
	sand
		icon = 'Landscapes.dmi'
		icon_state = "sand"
	sand2
		icon = 'Landscapes.dmi'
		icon_state = "sand2"
	MD
		icon = 'furnature.dmi'
		density=1
		icon_state = "69"
	LD
		icon = 'furnature.dmi'
		density=1
		icon_state = "68"
	RD
		icon = 'furnature.dmi'
		density=1
		icon_state = "70"
	fence1
		icon = 'Landscapes.dmi'
		icon_state = "fence1"
		density = 1
	boulder
		icon = 'Mountain.dmi'
		icon_state = "boulder"
		density = 1
	fence2
		icon = 'Landscapes.dmi'
		icon_state = "fence2"
		density = 1
	HyuugaE//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(168,12,2)
			else
				if(istype(A,/obj/)) del(A)
	HyuugaEXIT//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(137,166,1)
			else
				if(istype(A,/obj/)) del(A)
	openwall
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 0
turf
	chuuninexit
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(178,150,1)
			else
				if(istype(A,/obj/)) del(A)
	chuuninin
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(326,312,2)
			else
				if(istype(A,/obj/)) del(A)


	chu1
		icon = 'menus.dmi'
		icon_state = "chu1"
		density=1
	chu2
		icon = 'menus.dmi'
		icon_state = "chu2"
		density=1

turf
	naralandexit
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(256,185,1)
			else
				if(istype(A,/obj/)) del(A)
	naralandentrance
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(177,91,3)
			else
				if(istype(A,/obj/)) del(A)

turf
	KageMeetingRoom
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(200,318,1)
			else
				if(istype(A,/obj/)) del(A)
turf
	ChuuninTowerEntrance
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.client)
					if(M.rank=="Genin"&&M.heavenscroll&&M.earthscroll)
						M.loc = locate(11,320,3)
						M.earthscroll=0
						M.heavenscroll=0
						world<<"[M] is now a <font color=Blue>Chuunin"
						M.rank = "Chuunin"
						M.SubElementCheck()
						M.hassubelement = 1
						if(M.Village =="Leaf")
							var/obj/ChuuninVest/B = new/obj/ChuuninVest
							B.loc = M
						if(M.Village =="Sand")
							var/obj/SChuuninVest/S = new/obj/SChuuninVest
							S.loc = M
						if(M.Village =="Rain")
							var/obj/WChuuninVest/K = new/obj/WChuuninVest
							K.loc = K
						if(M.Village =="Earth")
							var/obj/EChuuninVest/E = new/obj/EChuuninVest
							E.loc = M
						if(M.Village =="Mist")
							var/obj/WChuuninVest/W = new/obj/WChuuninVest
							W.loc = M
						if(M.Village =="Cloud")
							var/obj/LChuuninVest/L = new/obj/LChuuninVest
							L.loc = M

			else
				if(istype(A,/obj/)) del(A)

turf
	NPCBLOCK
		Enter(mob/M)
			if(istype(M,/mob/akatsuki_enemys)) return 0
			else if(istype(M,/mob/enemy)) return 0
			else if(istype(M,/mob/Demons)) return 0
			else return 1

turf
	floor
		icon = 'Landscapes.dmi'
		icon_state = "floor"
		density = 0
	floor2
		icon = 'Landscapes.dmi'
		icon_state = "floor2"
		density = 0
	floor3
		icon = 'Landscapes.dmi'
		icon_state = "floor3"
		density = 0
	floor4
		icon = 'Landscapes.dmi'
		icon_state = "floor4"
		density = 0
	floor90
		icon = 'Landscapes.dmi'
		icon_state = "floor555"
		density = 0
obj
	tree1
		icon = 'treee.dmi'
		icon_state = "top"
		layer = MOB_LAYER+1
	tree2
		icon = 'treee.dmi'
		icon_state = "bottom"
		density = 1
turf
	chair
		icon = 'furnature.dmi'
		icon_state = "75"
		density = 0
	chair2
		icon = 'furnature.dmi'
		icon_state = "77"
		density = 0
		layer = MOB_LAYER+1
	dirt
		icon = 'Landscapes.dmi'
		icon_state = "dirt"
		density = 0
	tayuya_genjutsu_turf
		icon = 'tayuya_gen_turf.dmi'
		density = 0
	bridgeup
		icon = 'Landscapes.dmi'
		icon_state = "bridgeup"
		density = 0
	bridgeside
		icon = 'Landscapes.dmi'
		icon_state = "bridgeside"
		density = 0
	wall
		icon = 'Landscapes.dmi'
		icon_state = "wall"
		density = 1
		Enter(mob/player/M)
			if (istype(M,/mob/player))
				if(M.density == 0)
					return 0
				else
					return 0
	wall2
		icon = 'Landscapes.dmi'
		icon_state = "wall"
		density = 1
		opacity=1
		Enter(mob/player/M)
			if (istype(M,/mob/player))
				if(M.density == 0)
					return 0
				else
					return 0
	desk
		icon = 'furnature.dmi'
		icon_state = "55"
		density = 1
	sanddune
		icon = 'Landscapes.dmi'
		icon_state = "sandDune"
		density = 0
	sanddune2
		icon = 'Landscapes.dmi'
		icon_state = "sandDune2"
		density = 0
	Cactus
		icon = 'Landscapes.dmi'
		icon_state = "cactus"
		density = 1

	worldshopE//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(M.client)
					M.loc = locate(146,360,2)
			else
				if(istype(A,/obj/)) del(A)

	worldshopl//usr.loc = locate(x,y,4)
		density = 0
		Enter()
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(usr.leafS)
					usr.loc=locate(189,196,1)
				if(usr.rainS)
					usr.loc=locate(342,357,1)
				if(usr.sandS)
					usr.loc=locate(46,17,1)
				if(usr.soundS)
					usr.loc=locate(12,308,1)
				if(usr.earthS)
					usr.loc=locate(12,308,1)
				if(usr.lightningS)
					usr.loc=locate(304,362,1)
				if(usr.akatsukiS)
					usr.loc=locate(208,155,3)
				if(usr.spawnfourS)
					usr.loc=locate(274,211,3)
				if(usr.soundorgS)
					usr.loc=locate(71,137,3)
				if(usr.mistS)
					usr.loc=locate(296,47,1)
					M.firing = 0
			else
				if(istype(A,/obj/)) del(A)


	Arenaenter//usr.loc = locate(x,y,4)
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(53,2,13)
			else
				if(istype(A,/obj/)) del(A)

	Arenaleave//usr.loc = locate(x,y,4)
		density = 0
		Enter()
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				if(usr.leafS)
					usr.loc=locate(189,196,1)
				if(usr.rainS)
					usr.loc=locate(342,357,1)
				if(usr.sandS)
					usr.loc=locate(46,17,1)
				if(usr.soundS)
					usr.loc=locate(12,308,1)
				if(usr.earthS)
					usr.loc=locate(12,308,1)
				if(usr.lightningS)
					usr.loc=locate(304,362,1)
				if(usr.akatsukiS)
					usr.loc=locate(208,155,3)
				if(usr.spawnfourS)
					usr.loc=locate(274,211,3)
				if(usr.soundorgS)
					usr.loc=locate(71,137,3)
				if(usr.mistS)
					usr.loc=locate(296,47,1)
					M.firing = 0
			else
				if(istype(A,/obj/)) del(A)


	MizuplaceIN//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(91,2,10)
			else
				if(istype(A,/obj/)) del(A)

	MizuplaceOUT//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(77,79,9)
			else
				if(istype(A,/obj/)) del(A)

	inuzukaIN//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(112,77,2)
			else
				if(istype(A,/obj/)) del(A)

	inuzukaOUT//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(226,220,1)
			else
				if(istype(A,/obj/)) del(A)

	missionS3IN//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(282,80,3)
			else
				if(istype(A,/obj/)) del(A)

	missionS3OUT//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(101,162,1)
			else
				if(istype(A,/obj/)) del(A)

	fence3
		icon = 'Landscapes.dmi'
		icon_state = "fence3"
		density = 1
		Enter(mob/player/M)
			if (istype(M,/mob/player))
				if(M.density == 0)
					return 0
				else
					return 0
	level_restrict
		icon = 'blank.dmi'
		density = 1
		Enter()
			if(usr.level > 4000)
				return 1
				usr << "You may pass."
			else
				usr << "You must level up some more."
	water
		icon = 'Landscapes.dmi'
		icon_state="water2"
		layer = 1
		density=0
		Enter(mob/M)
			..()
			if(ismob(M)&&M.waterwalk)
				if(!M.onwater)
					M.onwater = 1
				return 1
			else if(isobj(M))
				return 1
			else ..()
		Exit(mob/M)
			..()
			if(ismob(M)&&M.waterwalk)
				M.onwater=0
				return 1
			else if(isobj(M))
				return 1
			else ..()

obj
	movie
		icon='Sweet movie.dmi'


var/COVER_LAYER = 10
obj
	konosign
		icon = 'hiddenleafvillage.PNG'
		layer=555



turf
	floor5
		icon = 'Landscapes.dmi'
		icon_state = "floor4"
		density = 0
area
	chuunin
		Entered(A)
			if(ismob(A))
				var/mob/M = A
				if(M.client)
					if(M.health >=50000&&M.level>=50&&M.rank=="Genin")
						M.bchuuninx = M.x
						M.bchuuniny = M.y
						M.bchuuninz = M.z
						usr.loc=locate(360,1,2)
					else
						M<<"You aren't qualified (Need 50k Health, Genin, and level 50 to qualify."
						return
			else
				if(istype(A,/obj/)) del(A)


	chuuninout
		Entered(A)
			if(ismob(A))
				var/mob/M = A
				if(M.client)
					M.loc=locate(M.bchuuninx,M.bchuuniny-1,M.bchuuninz)
			else
				if(istype(A,/obj/)) del(A)

turf
	mountain1
		name="Mountain"
		density=0
		icon='Mountain.dmi'
		icon_state="MountainTop"
turf
	mountain3
		name="Mountain"
		density=0
		icon='Mountain.dmi'
		icon_state="MountainBottom"
obj
	mountain2
		name="Mountain"
		density=1
		icon='Mountain.dmi'
		icon_state="Mountain"

turf
	waterfall
		name="WaterNew"
		density=0
		icon='landscapes2.dmi'
		icon_state="waterfall"
turf
	waternew
		name="WaterNew2"
		density=0
		icon='landscapes2.dmi'
		icon_state="Water"
turf
	waterfallbottom
		name="WaterNew3"
		density=0
		icon='landscapes2.dmi'
		icon_state="bottom"
turf
	NewSand
		name="Konoha"
		density=0
		icon='landscapes2.dmi'
		icon_state="Konoha"
turf
	NewSandW
		name="????"
		density=0
		icon='landscapes2.dmi'
		icon_state="Water2"
turf
	NewSandW2
		name="???"
		density=0
		icon='landscapes2.dmi'
		icon_state="Water 1"
turf
	NewSandW3
		name="??"
		density=0
		icon='landscapes2.dmi'
		icon_state="Water3"
turf
	NewSandW4
		name="?"
		density=0
		icon='landscapes2.dmi'
		icon_state="Water4"


area
	cliff
		Entered(atom/M)
			if(ismob(M))
				M.verbs+=typesof(/mob/cliff/verb)
				usr.Mountain=1
			return ..()
		Exited(atom/M)
			if(ismob(M))
				M.verbs-=typesof(/mob/cliff/verb)
				usr.Mountain=0
			return ..()
mob/var/Mountain=0
mob/var/tmp/climbing=0

mob
	cliff
		verb
			climbup()
				set name="Climb Up"
				set category = "Mountain"
				var/obj/mountain2/C
				if(usr.climbing)
					return
				if(usr.firing)
					return
				if(usr.resting)
					usr<<"You cannot rest and climb at the same time, Impossible"
					return
				if(usr.meditating)
					return
				if(usr.health<=5)
					for(C in get_step(usr,SOUTH))
						if(C)
							usr << "<b>You are to tired, you slip and fall.</b>"
							usr.loc=locate(usr.x,usr.y-1,usr.z)
							return
					for(C in get_step(usr,NORTH))
						if(C)
							usr << "<b>You are to tired to climb up</b>"
				else
					for(C in get_step(usr,NORTH))
						if(C)
							if(prob(95))
								usr.climbing=1
								var/minus=pick(prob(70); 5,prob(30); rand(1,3))
								minus=pick(prob(60); 5,prob(30); rand(1,50))
								usr.health-=minus
								usr.y+=1
								if(usr.health<=0)
									Death(usr)
								sleep(10)
								usr.climbing=0
								if(usr.maxhealth<100000)
									switch(rand(1,5))
										if(1)
											taiexp+=rand(1,4)
											taiup()
										if(2)
											if(usr.Weights)
												maxhealth+=rand(1,20)
												usr<<"Your weights put a harder strain on you"
												taiexp+=rand(1,3)
												taiup()
										if(3)
											maxhealth+=rand(1,20)
											usr<<"Your Stamina increases"
										if(4)
											maxhealth+=rand(1,15)
											usr<<"Your Stamina increases"
										if(5)
											taiexp+=rand(1,6)
											taiup()
								else
									switch(rand(1,5))
										if(1)
											maxhealth+=rand(1,5)
											usr<<"Your Stamina increases"
										if(2)
											taiexp+=rand(1,3)
											taiup()
							else
								if(prob(10))
									usr.loc=locate(src.x,src.y-rand(1,2),src.z)
									usr << "<b>You reach for the next ledge but slip</b>"

			climbdown()
				set name="Climb Down"
				set category = "Mountain"
				var/obj/mountain2/C
				if(usr.climbing)
					return
				for(C in get_step(usr,SOUTH))
					if(C)
						usr.climbing=1
						usr.loc=locate(src.x,src.y-1,src.z)
						spawn(5) usr.climbing=0
turf
	Konahadevil
		icon = 'MK.dmi'
		density = 1
turf
	stadium1
		icon = 'stadium.dmi'
		icon_state = "1"
		density = 1
	stadium2
		icon = 'stadium.dmi'
		icon_state = "2"
		density = 1
	stadium3
		icon = 'stadium.dmi'
		icon_state = "3"
		density = 1
	stadium4
		icon = 'stadium.dmi'
		icon_state = "4"
		density = 1
	stadium5
		icon = 'stadium.dmi'
		icon_state = "5"
		density = 1
	stadium6
		icon = 'stadium.dmi'
		icon_state = "6"
		density = 1
	stadium7
		icon = 'stadium.dmi'
		icon_state = "7"
		density = 1
	stadium8
		icon = 'stadium.dmi'
		icon_state = "8"
		density = 1
	stadium9
		icon = 'stadium.dmi'
		icon_state = "9"
		density = 1
	stadium10
		icon = 'stadium.dmi'
		icon_state = "10"
		density = 0

	S1
		icon = 'furnature.dmi'
		icon_state = "S1"
		density = 1
	S2
		icon = 'furnature.dmi'
		icon_state = "S2"
		density = 1
	S3
		icon = 'furnature.dmi'
		icon_state = "S3"
		density = 1
	S4
		icon = 'furnature.dmi'
		icon_state = "S4"
		density = 1
	S5
		icon = 'furnature.dmi'
		icon_state = "S5"
		density = 1
	mountain11
		icon = 'Mountain.dmi'
		icon_state = "1"
		density = 1
	mountain12
		icon = 'Mountain.dmi'
		icon_state = "2"
		density = 1
	mountain13
		icon = 'Mountain.dmi'
		icon_state = "3"
		density = 1
	mountain14
		icon = 'Mountain.dmi'
		icon_state = "4"
		density = 1
	mountain15
		icon = 'Mountain.dmi'
		icon_state = "5"
		density = 1
	mountain16
		icon = 'Mountain.dmi'
		icon_state = "6"
		density = 1
	mountain17
		icon = 'Mountain.dmi'
		icon_state = "7"
		density = 1
	mountain18
		icon = 'Mountain.dmi'
		icon_state = "8"
		density = 1
	mountain19
		icon = 'Mountain.dmi'
		icon_state = "9"
		density = 1
	leafmansion1
		icon = 'mansions.dmi'
		icon_state = "1"
		density = 1
	leafmansion2
		icon = 'mansions.dmi'
		icon_state = "2"
		density = 1
	leafmansion3
		icon = 'mansions.dmi'
		icon_state = "3"
		density = 1
	leafmansion4
		icon = 'mansions.dmi'
		icon_state = "4"
		density = 1
	leafmansion5
		icon = 'mansions.dmi'
		icon_state = "5"
		density = 1
	leafmansion6
		icon = 'mansions.dmi'
		icon_state = "6"
		density = 1
	leafmansion7
		icon = 'mansions.dmi'
		icon_state = "7"
		density = 1
	leafmansion8
		icon = 'mansions.dmi'
		icon_state = "8"
		density = 1
	leafmansion9
		icon = 'mansions.dmi'
		icon_state = "9"
		density = 1
	leafmansion10
		icon = 'mansions.dmi'
		icon_state = "10"
		density = 1
	leafmansion11
		icon = 'mansions.dmi'
		icon_state = "11"
		density = 1
	leafmansion12
		icon = 'mansions.dmi'
		icon_state = "12"
		density = 1
	leafmansion13
		icon = 'mansions.dmi'
		icon_state = "13"
		density = 1
	leafmansion14
		icon = 'mansions.dmi'
		icon_state = "14"
		density = 1
	leafmansion15
		icon = 'mansions.dmi'
		icon_state = "15"
		density = 1
	leafmansion16
		icon = 'mansions.dmi'
		icon_state = "16"
		density = 1
	leafmansion17
		icon = 'mansions.dmi'
		icon_state = "17"
		density = 1
	leafmansion18
		icon = 'mansions.dmi'
		icon_state = "18"
		density = 1
	leafmansion19
		icon = 'mansions.dmi'
		icon_state = "19"
		density = 1
	leafmansion20
		icon = 'mansions.dmi'
		icon_state = "20"
		density = 1
	leafmansion21
		icon = 'mansions.dmi'
		icon_state = "21"
		density = 1
	leafmansion22
		icon = 'mansions.dmi'
		icon_state = "22"
		density = 1
	leafmansion23
		icon = 'mansions.dmi'
		icon_state = "23"
		density = 1
	leafmansion24
		icon = 'mansions.dmi'
		icon_state = "24"
		density = 1
	leafmansion25
		icon = 'mansions.dmi'
		icon_state = "25"
		density = 1
	leafmansion26
		icon = 'mansions.dmi'
		icon_state = "26"
		density = 1
	leafmansion27
		icon = 'mansions.dmi'
		icon_state = "27"
		density = 1
	Density_Area
		density = 1
	No_Walking
		density = 1
		Enter()
			return
	kageIN
		density = 1
		opacity = 1
		Enter()
			if(usr.rank == "Kazekage"||usr.rank == "Hokage"||usr.rank == "Raikage"||usr.rank == "Mizukage"||usr.rank == "Tsuchikage"||usr.rank == "ANBU"||usr.rank == "Sannin")
				return 1
				usr << "You may pass."
			else
				usr << "You must be Kage or Anbu or Sannin rank to enter."

	Uchiha_MS_IN
		density = 1
		opacity = 1
		Enter()
			if(usr.Clan == "Uchiha"||usr.Clan == "Awakened Uchiha")
				usr.loc = locate(/turf/Uchiha_MS_OUT)
				usr << "You find a lose floor board and move it to find a hidden room."
			else
				usr.loc = locate(/turf/Uchiha_MS_IN)

	Uchiha_MS_OUT
		density = 1
		opacity = 1
		Enter()
			if(usr.Clan == "Uchiha"||usr.Clan == "Awakened Uchiha")
				usr.loc = locate(/turf/Uchiha_MS_IN)
				usr << "You close back up the floor board."
			else
				usr.loc = locate(/turf/Uchiha_MS_OUT)

	NOKILLZONE
		icon = 'NONPK.dmi'
		density=0
		layer=0
		Enter(mob/M)
			..()
			if(ismob(M))
				if(M.NOKILL==0)
					M.NOKILL = 1
					M.density=1
				return 1
			else if(isobj(M))
				del(M)
			else ..()
		Exit(mob/M)
			..()
			if(ismob(M))
				M.NOKILL=0
				M.density=1
				return 1
			else if(isobj(M))
				del (M)
			else ..()

	Uchiha_Banner
		icon = 'UchihaBanner.dmi'
		layer = 99999
	sandmansion1
		icon = 'mansionsand.dmi'
		icon_state = "1"
		density = 1
	sandmansion2
		icon = 'mansionsand.dmi'
		icon_state = "2"
		density = 1
	sandmansion3
		icon = 'mansionsand.dmi'
		icon_state = "3"
		density = 1
	sandmansion4
		icon = 'mansionsand.dmi'
		icon_state = "4"
		density = 1
	sandmansion5
		icon = 'mansionsand.dmi'
		icon_state = "5"
		density = 1
	sandmansion6
		icon = 'mansionsand.dmi'
		icon_state = "6"
		density = 1
	sandmansion7
		icon = 'mansionsand.dmi'
		icon_state = "7"
		density = 1
	sandmansion8
		icon = 'mansionsand.dmi'
		icon_state = "8"
		density = 1
	sandmansion9
		icon = 'mansionsand.dmi'
		icon_state = "9"
		density = 1
	sandmansion10
		icon = 'mansionsand.dmi'
		icon_state = "10"
		density = 1
	sandmansion11
		icon = 'mansionsand.dmi'
		icon_state = "11"
		density = 1
	sandmansion12
		icon = 'mansionsand.dmi'
		icon_state = "12"
		density = 1
	sandmansion13
		icon = 'mansionsand.dmi'
		icon_state = "13"
		density = 1
	sandmansion14
		icon = 'mansionsand.dmi'
		icon_state = "14"
		density = 1
	sandmansion15
		icon = 'mansionsand.dmi'
		icon_state = "15"
		density = 1
	sandmansion16
		icon = 'mansionsand.dmi'
		icon_state = "16"
		density = 1
	sandmansion17
		icon = 'mansionsand.dmi'
		icon_state = "17"
		density = 1
	sandmansion18
		icon = 'mansionsand.dmi'
		icon_state = "18"
		density = 1
	sandmansion19
		icon = 'mansionsand.dmi'
		icon_state = "19"
		density = 1
	sandmansion20
		icon = 'mansionsand.dmi'
		icon_state = "20"
		density = 1
	sandmansion21
		icon = 'mansionsand.dmi'
		icon_state = "21"
		density = 1
	sandmansion22
		icon = 'mansionsand.dmi'
		icon_state = "22"
		density = 1
	sandmansion23
		icon = 'mansionsand.dmi'
		icon_state = "23"
		density = 1
	sandmansion24
		icon = 'mansionsand.dmi'
		icon_state = "24"
		density = 1
	sandmansion25
		icon = 'mansionsand.dmi'
		icon_state = "25"
		density = 1
	sandmansion26
		icon = 'mansionsand.dmi'
		icon_state = "26"
		density = 1
	sandmansion27
		icon = 'mansionsand.dmi'
		icon_state = "27"
		density = 1
	wmansion1
		icon = 'mansionwater.dmi'
		icon_state = "1"
		density = 1
	wmansion2
		icon = 'mansionwater.dmi'
		icon_state = "2"
		density = 1
	wmansion3
		icon = 'mansionwater.dmi'
		icon_state = "3"
		density = 1
	wmansion4
		icon = 'mansionwater.dmi'
		icon_state = "4"
		density = 1
	wmansion5
		icon = 'mansionwater.dmi'
		icon_state = "5"
		density = 1
	wmansion6
		icon = 'mansionwater.dmi'
		icon_state = "6"
		density = 1
	wmansion7
		icon = 'mansionwater.dmi'
		icon_state = "7"
		density = 1
	wmansion8
		icon = 'mansionwater.dmi'
		icon_state = "8"
		density = 1
	wmansion9
		icon = 'mansionwater.dmi'
		icon_state = "9"
		density = 1
	wmansion10
		icon = 'mansionwater.dmi'
		icon_state = "10"
		density = 1
	wmansion11
		icon = 'mansionwater.dmi'
		icon_state = "11"
		density = 1
	wmansion12
		icon = 'mansionwater.dmi'
		icon_state = "12"
		density = 1
	wmansion13
		icon = 'mansionwater.dmi'
		icon_state = "13"
		density = 1
	wmansion14
		icon = 'mansionwater.dmi'
		icon_state = "14"
		density = 1
	wmansion15
		icon = 'mansionwater.dmi'
		icon_state = "15"
		density = 1
	wmansion16
		icon = 'mansionwater.dmi'
		icon_state = "16"
		density = 1
	wmansion17
		icon = 'mansionwater.dmi'
		icon_state = "17"
		density = 1
	wmansion18
		icon = 'mansionwater.dmi'
		icon_state = "18"
		density = 1
	wmansion19
		icon = 'mansionwater.dmi'
		icon_state = "19"
		density = 1
	wmansion20
		icon = 'mansionwater.dmi'
		icon_state = "20"
		density = 1
	wmansion21
		icon = 'mansionwater.dmi'
		icon_state = "21"
		density = 1
	wmansion22
		icon = 'mansionwater.dmi'
		icon_state = "22"
		density = 1
	wmansion23
		icon = 'mansionwater.dmi'
		icon_state = "23"
		density = 1
	wmansion24
		icon = 'mansionwater.dmi'
		icon_state = "24"
		density = 1
	wmansion25
		icon = 'mansionwater.dmi'
		icon_state = "25"
		density = 1
	wmansion26
		icon = 'mansionwater.dmi'
		icon_state = "26"
		density = 1
	wmansion27
		icon = 'mansionwater.dmi'
		icon_state = "27"
		density = 1
	lmansion1
		icon = 'mansionlight.dmi'
		icon_state = "1"
		density = 1
	lmansion2
		icon = 'mansionlight.dmi'
		icon_state = "2"
		density = 1
	lmansion3
		icon = 'mansionlight.dmi'
		icon_state = "3"
		density = 1
	lmansion4
		icon = 'mansionlight.dmi'
		icon_state = "4"
		density = 1
	lmansion5
		icon = 'mansionlight.dmi'
		icon_state = "5"
		density = 1
	lmansion6
		icon = 'mansionlight.dmi'
		icon_state = "6"
		density = 1
	lmansion7
		icon = 'mansionlight.dmi'
		icon_state = "7"
		density = 1
	lmansion8
		icon = 'mansionlight.dmi'
		icon_state = "8"
		density = 1
	lmansion9
		icon = 'mansionlight.dmi'
		icon_state = "9"
		density = 1
	lmansion10
		icon = 'mansionlight.dmi'
		icon_state = "10"
		density = 1
	lmansion11
		icon = 'mansionlight.dmi'
		icon_state = "11"
		density = 1
	lmansion12
		icon = 'mansionlight.dmi'
		icon_state = "12"
		density = 1
	lmansion13
		icon = 'mansionlight.dmi'
		icon_state = "13"
		density = 1
	lmansion14
		icon = 'mansionlight.dmi'
		icon_state = "14"
		density = 1
	lmansion15
		icon = 'mansionlight.dmi'
		icon_state = "15"
		density = 1
	lmansion16
		icon = 'mansionlight.dmi'
		icon_state = "16"
		density = 1
	lmansion17
		icon = 'mansionlight.dmi'
		icon_state = "17"
		density = 1
	lmansion18
		icon = 'mansionlight.dmi'
		icon_state = "18"
		density = 1
	lmansion19
		icon = 'mansionlight.dmi'
		icon_state = "19"
		density = 1
	lmansion20
		icon = 'mansionlight.dmi'
		icon_state = "20"
		density = 1
	lmansion21
		icon = 'mansionlight.dmi'
		icon_state = "21"
		density = 1
	lmansion22
		icon = 'mansionlight.dmi'
		icon_state = "22"
		density = 1
	lmansion23
		icon = 'mansionlight.dmi'
		icon_state = "23"
		density = 1
	lmansion24
		icon = 'mansionlight.dmi'
		icon_state = "24"
		density = 1
	lmansion25
		icon = 'mansionlight.dmi'
		icon_state = "25"
		density = 1
	lmansion26
		icon = 'mansionlight.dmi'
		icon_state = "26"
		density = 1
	lmansion27
		icon = 'mansionlight.dmi'
		icon_state = "27"
		density = 1
	emansion1
		icon = 'mansioner.dmi'
		icon_state = "1"
		density = 1
	emansion2
		icon = 'mansioner.dmi'
		icon_state = "2"
		density = 1
	emansion3
		icon = 'mansioner.dmi'
		icon_state = "3"
		density = 1
	emansion4
		icon = 'mansioner.dmi'
		icon_state = "4"
		density = 1
	emansion5
		icon = 'mansioner.dmi'
		icon_state = "5"
		density = 1
	emansion6
		icon = 'mansioner.dmi'
		icon_state = "6"
		density = 1
	emansion7
		icon = 'mansioner.dmi'
		icon_state = "7"
		density = 1
	emansion8
		icon = 'mansioner.dmi'
		icon_state = "8"
		density = 1
	emansion9
		icon = 'mansioner.dmi'
		icon_state = "9"
		density = 1
	emansion10
		icon = 'mansioner.dmi'
		icon_state = "10"
		density = 1
	emansion11
		icon = 'mansioner.dmi'
		icon_state = "11"
		density = 1
	emansion12
		icon = 'mansioner.dmi'
		icon_state = "12"
		density = 1
	emansion13
		icon = 'mansioner.dmi'
		icon_state = "13"
		density = 1
	emansion14
		icon = 'mansioner.dmi'
		icon_state = "14"
		density = 1
	emansion15
		icon = 'mansioner.dmi'
		icon_state = "15"
		density = 1
	emansion16
		icon = 'mansioner.dmi'
		icon_state = "16"
		density = 1
	emansion17
		icon = 'mansioner.dmi'
		icon_state = "17"
		density = 1
	emansion18
		icon = 'mansioner.dmi'
		icon_state = "18"
		density = 1
	emansion19
		icon = 'mansioner.dmi'
		icon_state = "19"
		density = 1
	emansion20
		icon = 'mansioner.dmi'
		icon_state = "20"
		density = 1
	emansion21
		icon = 'mansioner.dmi'
		icon_state = "21"
		density = 1
	emansion22
		icon = 'mansioner.dmi'
		icon_state = "22"
		density = 1
	emansion23
		icon = 'mansioner.dmi'
		icon_state = "23"
		density = 1
	emansion24
		icon = 'mansioner.dmi'
		icon_state = "24"
		density = 1
	emansion25
		icon = 'mansioner.dmi'
		icon_state = "25"
		density = 1
	emansion26
		icon = 'mansioner.dmi'
		icon_state = "26"
		density = 1
	emansion27
		icon = 'mansioner.dmi'
		icon_state = "27"
		density = 1

	UCHIHAIN//usr.loc = locate(x,y,4)
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(109,2,2)
			else
				if(istype(A,/obj/)) del(A)

	UCHIHAOUT//usr.loc = locate(x,y,4)
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(137,187,1)
			else
				if(istype(A,/obj/)) del(A)
mob
	see_invisible=1
obj
	roof
		icon = 'Landscapes.dmi'
		icon_state="wall"
		invisibility = 1
		layer = 10
turf
	wall3
		icon = 'Landscapes.dmi'
		icon_state="omg"
		density=1
area
    houseroof
        Entered(mob/M)
            if(ismob(M))
                M.see_invisible = 0
        Exited(mob/M)
            if(ismob(M))
                M.see_invisible = 1

turf
	DoorT
		icon = 'Landscapes.dmi'
		icon_state="doort"
		layer = MOB_LAYER+1
turf
	Door
		icon = 'Landscapes.dmi'
		icon_state="door"
		layer = MOB_LAYER+1


turf
	layerwall
		icon = 'Landscapes.dmi'
		icon_state="wall"
		layer = MOB_LAYER+1
		density=1
turf
	layerwall2
		icon = 'Landscapes.dmi'
		icon_state="wall2"
		layer = MOB_LAYER+1
		density=1
turf
	layerwall3
		icon = 'Landscapes.dmi'
		icon_state="wall3"
		layer = MOB_LAYER+1
		density=1
turf
	layerwall4
		icon = 'Landscapes.dmi'
		icon_state="wall4"
		layer = MOB_LAYER+1
		density=1


	W1
		icon = 'W1.PNG'
		icon_state = "1"
		density=0
		layer = MOB_LAYER+1
	W2
		icon = 'W2.PNG'
		icon_state = "2"
		density=0
		layer = MOB_LAYER+1
	W3
		icon = 'W3.PNG'
		icon_state = "3"
		density=0
		layer = MOB_LAYER+1
	W4
		icon = 'W4.PNG'
		icon_state = "4"
		density=0
		layer = MOB_LAYER+1
	W5
		icon = 'W5.PNG'
		icon_state = "5"
		density=0
		layer = MOB_LAYER+1
	W6
		icon = 'W6.PNG'
		icon_state = "6"
		density=0
	W7
		icon = 'W7.PNG'
		icon_state = "7"
		density=0
	W8
		icon = 'W8.PNG'
		icon_state = "8"
		density=0
	W9
		icon = 'W9.PNG'
		icon_state = "9"
		density=0
	W10
		icon = 'W10.PNG'
		icon_state = "10"
		density=0
	W11
		icon = 'W11.PNG'
		icon_state = "11"
		density=0
	W12
		icon = 'W12.PNG'
		icon_state = "12"
		density=0
	W13
		icon = 'W13.PNG'
		icon_state = "13"
		density=0
	W14
		icon = 'W14.PNG'
		icon_state = "14"
		density=0
	W15
		icon = 'W15.PNG'
		icon_state = "15"
		density=0
	W16
		icon = 'W16.PNG'
		icon_state = "16"
		density=0

	hokage
		icon = 'hokage.PNG'
		icon_state = "7"
	HokageMountain
		icon = 'HokageMountain.PNG'
		icon_state = "8"
	hospitalbottom
		icon = 'hospitalbottom.PNG'
		icon_state = "9"
	hospitaltop
		icon = 'hospitaltop.PNG'
		icon_state = "10"
	konohapolice
		icon = 'konohapolice.PNG'
		icon_state = "11"


	SandAcademy
		icon = 'SandAcademy.PNG'
		icon_state = "12"
	sandarena
		icon = 'sandarena.PNG'
		icon_state = "13"
	sandhouse1
		icon = 'sandhouse1.PNG'
		icon_state = "14"
	sandhouse2
		icon = 'sandhouse2.PNG'
		icon_state = "15"
	sandhouse3
		icon = 'sandhouse3.PNG'
		icon_state = "16"

	adminbuilding
		icon = 'adminbuilding.PNG'
		icon_state = "17"

	Goaacad
		icon = 'GOA Academy Mach 2.PNG'
		icon_state = "18"

	Ramen
		icon = 'Ramen.PNG'
		icon_state = "33"

	Hyuugahouse
		icon = 'hyuuga house.PNG'
		icon_state = "19"

	arena
		icon = 'arena.PNG'
		icon_state = "20"
	chuuninbuilding
		icon = 'chuuninbuilding.PNG'
		icon_state = "21"
	danhouse
		icon = 'danhouse.PNG'
		icon_state = "22"
	Dojo1
		icon = 'Dojo1.PNG'
		icon_state = "23"

	Hokage
		icon = 'HokageH.PNG'
		icon_state = "25"
	Mizuage
		icon = 'Mizukage.PNG'
		icon_state = "26"
	Kazekage
		icon = 'Kazekage.PNG'
		icon_state = "23"
	Raikage
		icon = 'Tsuchikage.PNG'
		icon_state = "24"

	Weapon_shop
		icon = 'Weapons1.PNG'
		icon_state = "24"




turf
	w1
		icon = 'stolen.dmi'
		icon_state = "1"
		layer = 8
	w2
		icon = 'stolen.dmi'
		icon_state = "2"
		layer = 8
	w3
		icon = 'stolen.dmi'
		icon_state = "3"
		layer = 8
	w4
		icon = 'stolen.dmi'
		icon_state = "4"
		layer = 8
	w5
		icon = 'stolen.dmi'
		icon_state = "5"
		layer = 8
	w6
		icon = 'stolen.dmi'
		icon_state = "6"
		layer = 8
	w7
		icon = 'stolen.dmi'
		icon_state = "7"
		layer = 8
	w8
		icon = 'stolen.dmi'
		icon_state = "8"
		layer = 8
	w9
		icon = 'stolen.dmi'
		icon_state = "9"
		layer = 8
	w10
		icon = 'stolen.dmi'
		icon_state = "10"
		layer = 8
	w11
		icon = 'stolen.dmi'
		icon_state = "11"
		layer = 8
	w12
		icon = 'stolen.dmi'
		icon_state = "12"
		layer = 8
	w13
		icon = 'stolen.dmi'
		icon_state = "13"
		layer = 8
	w14
		icon = 'stolen.dmi'
		icon_state = "14"
		layer = 8
	w15
		icon = 'stolen.dmi'
		icon_state = "15"
		layer = 8
	w16
		icon = 'stolen.dmi'
		icon_state = "16"
		layer = 8
	w17
		icon = 'stolen.dmi'
		icon_state = "17"
		layer = 8
	w18
		icon = 'stolen.dmi'
		icon_state = "18"
		layer = 8
	w19
		icon = 'stolen.dmi'
		icon_state = "19"
		layer = 8
	w20
		icon = 'stolen.dmi'
		icon_state = "20"
		layer = 8
	w21
		icon = 'stolen.dmi'
		icon_state = "21"
		layer = 8

turf
	Izou_Turfs
		TtableL
			icon = 'landscapes3.dmi'
			icon_state = "tablel"
			density=1
		TtableR
			icon = 'landscapes3.dmi'
			icon_state = "tabler"
			density=1
		TtableM
			icon = 'landscapes3.dmi'
			icon_state = "tablem"
			density=1
		Grass_Light
			icon = 'landscapes3.dmi'
			icon_state = "grass"
			density=0
		Grass_Dark
			icon = 'landscapes3.dmi'
			icon_state = "grass2"
			density=0
		Sand_Light
			icon = 'landscapes3.dmi'
			icon_state = "sand"
			density=0
		Rock
			icon = 'landscapes3.dmi'
			icon_state = "rock"
			density=1
		Chalk_Board_Left
			icon = 'landscapes3.dmi'
			icon_state = "chalkboardl"
			density=1
		Chalk_Board_Right
			icon = 'landscapes3.dmi'
			icon_state = "chalkboardr"
			density=1
		Wall_Enter_Right
			icon = 'landscapes3.dmi'
			icon_state = "enter-right"
			density = 1
		Wall_Enter_Left
			icon = 'landscapes3.dmi'
			icon_state = "enter-left"
			density = 1
		Wall_Top_Enter_Right
			icon = 'landscapes3.dmi'
			icon_state = "top-enterright"
			density = 1
		Wall_Top_Enter_Left
			icon = 'landscapes3.dmi'
			icon_state = "top-enterleft"
			density = 1
		Wall_Corner_1
			icon = 'landscapes3.dmi'
			icon_state = "corner1"
			density = 1
		Wall_Corner_2
			icon = 'landscapes3.dmi'
			icon_state = "corner2"
			density = 1
		Steps
			icon = 'landscapes3.dmi'
			icon_state = "steps"
			density=0
		Bridge
			icon = 'landscapes3.dmi'
			icon_state = "bridge"
			density=0
		Bridge_Up
			icon = 'landscapes3.dmi'
			icon_state = "bridgeup"
			density=0
		Bridge_Top
			icon = 'landscapes3.dmi'
			icon_state = "bridgetop"
			density=1
		Bridge_Down
			icon = 'landscapes3.dmi'
			icon_state = "bridgedown"
			density=1
		B_Side_Right
			icon = 'landscapes3.dmi'
			icon_state = "b1"
			density=1
		B_Side_Left
			icon = 'landscapes3.dmi'
			icon_state = "b2"
			density=1
		Arena_Floor
			icon = 'landscapes3.dmi'
			icon_state = "arena"
			density=0
		Sign
			icon = 'landscapes3.dmi'
			icon_state = "sign"
			density=1
		Cave_Wall
			icon = 'landscapes3.dmi'
			icon_state = "cave wall"
			density=1
		Chair3
			icon = 'landscapes3.dmi'
			icon_state = "chair"
			density=0
			layer = MOB_LAYER+1
		Torch
			icon = 'landscapes3.dmi'
			icon_state = "torch"
			density=1
		Sound_Road
			icon = 'landscapes3.dmi'
			icon_state = "sound_road"
			density=0
		Sound_Pillar
			icon = 'landscapes3.dmi'
			icon_state = "sound_pillar"
			density=1
		Mist_Grass
			icon = 'landscapes3.dmi'
			icon_state = "mistgrass"
			density=0
		Mist_Floor
			icon = 'landscapes3.dmi'
			icon_state = "mistfloor"
			density=0
		Brick_Wall
			icon = 'landscapes3.dmi'
			icon_state = "wall"
			density=1
		Metal_1
			icon = 'landscapes3.dmi'
			icon_state = "metal1"
			density=1
		Metal_2
			icon = 'landscapes3.dmi'
			icon_state = "metal2"
			density=1
		Cliff_1
			icon = 'landscapes3.dmi'
			icon_state = "cliff"
			density=1
		Cliff_2
			icon = 'landscapes3.dmi'
			icon_state = "cliff2"
			density=1
		White_Paper
			icon = 'landscapes3.dmi'
			icon_state = "paper"
			density=0
		ICE
			icon = 'landscapes3.dmi'
			icon_state = "ICE"
			density=1
		WFall
			icon = 'landscapes3.dmi'
			icon_state = "wfall"
			density=0
			layer = MOB_LAYER+52
		Stones
			icon = 'landscapes3.dmi'
			icon_state = "stones"
			density=0
		Leaf_Sigh
			icon = 'landscapes3.dmi'
			icon_state = "leafsign"
			density=1
		Sand_Sign
			icon = 'landscapes3.dmi'
			icon_state = "sandsign"
			density=1
		Mist_Sign
			icon = 'landscapes3.dmi'
			icon_state = "mistsign"
			density=1
		Snow_Man
			icon = 'landscapes3.dmi'
			icon_state = "snowman"
			density=1
		Ice_Pikes
			icon = 'landscapes3.dmi'
			icon_state = "ices"
			density=0
			layer = MOB_LAYER+52
		Mist_Left
			icon = 'landscapes3.dmi'
			icon_state = "mistl"
			density=0
			layer = MOB_LAYER+52
		Mist_Right
			icon = 'landscapes3.dmi'
			icon_state = "mistr"
			density=0
			layer = MOB_LAYER+52
		Wood_Floor
			icon = 'landscapes3.dmi'
			icon_state = "woodfloor"
			density=0
		Poison_Sign
			icon = 'landscapes3.dmi'
			icon_state = "poisonsign"
			density=1
		Poison_gas
			icon = 'landscapes3.dmi'
			icon_state = "poisongas"
			density = 0
			layer = MOB_LAYER+52

			Entered(mob/M)
				if(istype(M))
					if(!M.ga_eq)
						M.health=0
						M.Death(M)
						M<<"You Choke on the Gas And Die"
		Fake_Poison_gas
			icon = 'landscapes3.dmi'
			icon_state = "poisongas"
			density = 0
			layer = MOB_LAYER+52
		Sound_Sign1
			icon = 'landscapes3.dmi'
			icon_state = "soundsign"
			density=1
		Sound2
			icon = 'landscapes3.dmi'
			icon_state = "sound2"
			density=0
			layer = MOB_LAYER+52
		Light_Rain
			icon = 'landscapes3.dmi'
			icon_state = "rain"
			density=0
			layer = MOB_LAYER+52
		Heavy_Rain
			icon = 'landscapes3.dmi'
			icon_state = "hrain"
			density=0
			layer = MOB_LAYER+52
		Uchiha_Sign
			icon = 'landscapes3.dmi'
			icon_state = "uchiha"
			density=0
			layer = MOB_LAYER+52
		Grass5
			icon = 'landscapes3.dmi'
			icon_state = "grass5"
			density=0
		Grass4
			icon = 'landscapes3.dmi'
			icon_state = "grass4"
			density=0
		Grass3
			icon = 'landscapes3.dmi'
			icon_state = "grass3"
			density=0
		Path
			icon = 'landscapes3.dmi'
			icon_state = "path"
			density=0
		Broken_Bridge1
			icon = 'landscapes3.dmi'
			icon_state = "bbridge"
			density=1
		Broken_Bridge2
			icon = 'landscapes3.dmi'
			icon_state = "bbridge2"
			density=1
		Snow
			icon = 'landscapes3.dmi'
			icon_state = "snow"
			density=0
		Roof
			icon = 'landscapes3.dmi'
			icon_state = "roof"
			density=1
		water2
			icon = 'landscapes3.dmi'
			icon_state="moving"
			layer = 1
			density=0
			Enter(mob/M)
				..()
				if(ismob(M)&&M.waterwalk)
					if(!M.onwater)
						M.onwater = 1
					return 1
				else if(isobj(M))
					return 1
				else ..()
			Exit(mob/M)
				..()
				if(ismob(M)&&M.waterwalk)
					M.onwater=0
					return 1
				else if(isobj(M))
					return 1
				else ..()
		water2_still
			icon = 'landscapes3.dmi'
			icon_state="still"
			layer = 1
			density=0
			Enter(mob/M)
				..()
				if(ismob(M)&&M.waterwalk)
					if(!M.onwater)
						M.onwater = 1
					return 1
				else if(isobj(M))
					return 1
				else ..()
			Exit(mob/M)
				..()
				if(ismob(M)&&M.waterwalk)
					M.onwater=0
					return 1
				else if(isobj(M))
					return 1
				else ..()
		water2_left
			icon = 'landscapes3.dmi'
			icon_state="left"
			layer = 1
			density=0
			Enter(mob/M)
				..()
				if(ismob(M)&&M.waterwalk)
					if(!M.onwater)
						M.onwater = 1
					return 1
				else if(isobj(M))
					return 1
				else ..()
			Exit(mob/M)
				..()
				if(ismob(M)&&M.waterwalk)
					M.onwater=0
					return 1
				else if(isobj(M))
					return 1
				else ..()
		water2_right
			icon = 'landscapes3.dmi'
			icon_state="right"
			layer = 1
			density=0
			Enter(mob/M)
				..()
				if(ismob(M)&&M.waterwalk)
					if(!M.onwater)
						M.onwater = 1
					return 1
				else if(isobj(M))
					return 1
				else ..()
			Exit(mob/M)
				..()
				if(ismob(M)&&M.waterwalk)
					M.onwater=0
					return 1
				else if(isobj(M))
					return 1
				else ..()
		Sand_Dune1
			icon = 'landscapes3.dmi'
			icon_state = "dune1"
			density=0
		Sand_Dune2
			icon = 'landscapes3.dmi'
			icon_state = "dune2"
			density=0
		Sand1
			icon = 'landscapes3.dmi'
			icon_state = "s1"
			density=0
		Sand2
			icon = 'landscapes3.dmi'
			icon_state = "s2"
			density=0
		Sand3
			icon = 'landscapes3.dmi'
			icon_state = "s3"
			density=0
		Sand4
			icon = 'landscapes3.dmi'
			icon_state = "s4"
			density=0
		Sand5
			icon = 'landscapes3.dmi'
			icon_state = "s5"
			density=0
		Sand6
			icon = 'landscapes3.dmi'
			icon_state = "s6"
			density=0
		Sand7
			icon = 'landscapes3.dmi'
			icon_state = "s7"
			density=0
		Sand8
			icon = 'landscapes3.dmi'
			icon_state = "s8"
			density=0
		Sand9
			icon = 'landscapes3.dmi'
			icon_state = "s9"
			density=0
		SandL1
			icon = 'landscapes3.dmi'
			icon_state = "l1"
			density=0
		SandL2
			icon = 'landscapes3.dmi'
			icon_state = "l2"
			density=0
		SandL3
			icon = 'landscapes3.dmi'
			icon_state = "l3"
			density=0
		SandL4
			icon = 'landscapes3.dmi'
			icon_state = "l4"
			density=0
		SandL5
			icon = 'landscapes3.dmi'
			icon_state = "l5"
			density=0
		SandL6
			icon = 'landscapes3.dmi'
			icon_state = "l6"
			density=0
		SandL7
			icon = 'landscapes3.dmi'
			icon_state = "l7"
			density=0
		SandL8
			icon = 'landscapes3.dmi'
			icon_state = "l8"
			density=0
		SandL9
			icon = 'landscapes3.dmi'
			icon_state = "l9"
			density=0
		SandL10
			icon = 'landscapes3.dmi'
			icon_state = "l10"
			density=0
		SandL11
			icon = 'landscapes3.dmi'
			icon_state = "l11"
			density=0
		SandL12
			icon = 'landscapes3.dmi'
			icon_state = "l12"
			density=0

turf
	Valley_of_the_End
		Valey_Statues
			icon = 'Valley.dmi'
			density=1
			layer = MOB_LAYER+9

turf
	Lamp
		Lamp_Top
			icon = 'landscapes3.dmi'
			icon_state = "lamp1"
			density=0
			layer = MOB_LAYER+1
		Lamp_Top_Lit
			icon = 'landscapes3.dmi'
			icon_state = "lit"
			density=0
			layer = MOB_LAYER+1
		Lamp_Bottom
			icon = 'landscapes3.dmi'
			icon_state = "lamp2"
			density=1

turf
	Akatsuki_Building
		Akat1
			icon = 'landscapes3.dmi'
			icon_state = "akat1"
			density=1
		Akat2
			icon = 'landscapes3.dmi'
			icon_state = "akat2"
			density=1
		Akat3
			icon = 'landscapes3.dmi'
			icon_state = "akat3"
			density=1

turf
	Sound_Building
		Sound1
			icon = 'landscapes3.dmi'
			icon_state = "sound1"
			density=1
		Sound2
			icon = 'landscapes3.dmi'
			icon_state = "sound2"
			density=1
		Sound3
			icon = 'landscapes3.dmi'
			icon_state = "sound3"
			density=1
		Sound4
			icon = 'landscapes3.dmi'
			icon_state = "sound4"
			density=1
		Sound5
			icon = 'landscapes3.dmi'
			icon_state = "sound5"
			density=1
		Sound6
			icon = 'landscapes3.dmi'
			icon_state = "sound6"
			density=1
		Sound7
			icon = 'landscapes3.dmi'
			icon_state = "sound7"
			density=1
		Sound8
			icon = 'landscapes3.dmi'
			icon_state = "sound8"
			density=1
		Sound9
			icon = 'landscapes3.dmi'
			icon_state = "sound9"
			density=1
		Sound10
			icon = 'landscapes3.dmi'
			icon_state = "sound10"
			density=1
		Sound11
			icon = 'landscapes3.dmi'
			icon_state = "sound11"
			density=1
		Sound12
			icon = 'landscapes3.dmi'
			icon_state = "sound12"
			density=1

obj
	roof
		icon = 'house.dmi'
		icon_state = "roof"
		invisibility = 1
		layer = MOB_LAYER+52

turf
	House
		roof
			icon = 'house.dmi'
			icon_state = "roof"
			density=1
		window
			icon = 'house.dmi'
			icon_state = "Window"
			density=1
		door
			icon = 'house.dmi'
			icon_state = "door"
			density=0
			Entered(mob/M)
				src.icon_state="floor"
				sleep(100)
				src.icon_state="door"

		BottomMWall
			icon = 'house.dmi'
			icon_state = "BottomMWall"
			density=0
		BottomRWall
			icon = 'house.dmi'
			icon_state = "BottomRWall"
			density=0
		middle
			icon = 'house.dmi'
			icon_state = "house6"
			density=1
		roofl
			icon = 'house.dmi'
			icon_state = "roofl"
			layer = MOB_LAYER+52
		roofr
			icon = 'house.dmi'
			icon_state = "roofr"
			layer = MOB_LAYER+52
		rooft
			icon = 'house.dmi'
			icon_state = "rooft"
			layer = MOB_LAYER+52

turf
	Tsukiyomi_Realm
		left_bottom
			icon = 'tsukiyomi realm.dmi'
			icon_state = "left bottom"
			density=1
		middle_bottom
			icon = 'tsukiyomi realm.dmi'
			icon_state = "middle bottom"
			density=1
		right_bottom
			icon = 'tsukiyomi realm.dmi'
			icon_state = "right bottom"
			density=1
		left_top
			icon = 'tsukiyomi realm.dmi'
			icon_state = "left top"
			density=1
		middle_top
			icon = 'tsukiyomi realm.dmi'
			icon_state = "middle top"
			density=1
		right_top
			icon = 'tsukiyomi realm.dmi'
			icon_state = "right top"
			density=1
		left_middle
			icon = 'tsukiyomi realm.dmi'
			icon_state = "left middle"
			density=1
		middle
			icon = 'tsukiyomi realm.dmi'
			icon_state = "middle"
			density=1
		right_middle
			icon = 'tsukiyomi realm.dmi'
			icon_state = "right middle"
			density=1
		side1
			icon = 'tsukiyomi realm.dmi'
			icon_state = "side1"
			density=1
		side2
			icon = 'tsukiyomi realm.dmi'
			icon_state = "side2"
			density=1
		side3
			icon = 'tsukiyomi realm.dmi'
			icon_state = "side3"
			density=1
		side4
			icon = 'tsukiyomi realm.dmi'
			icon_state = "side4"
			density=1
		side5
			icon = 'tsukiyomi realm.dmi'
			icon_state = "side5"
			density=1
		side6
			icon = 'tsukiyomi realm.dmi'
			icon_state = "side6"
			density=1
		side7
			icon = 'tsukiyomi realm.dmi'
			icon_state = "side7"
			density=1
		side8
			icon = 'tsukiyomi realm.dmi'
			icon_state = "side8"
			density=1
		floor
			icon = 'tsukiyomi realm.dmi'
			icon_state = "floor normal"
			density=0
		floor_water
			icon = 'tsukiyomi realm.dmi'
			icon_state = "floor water"
			density=0

//////////////////////////////////////////////////
	Leafacadenter//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(240,4,2)
			else
				if(istype(A,/obj/)) del(A)
	Leafacadexit
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(189,196,1)
			else
				if(istype(A,/obj/)) del(A)
	LeafmansionIN
		density = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(21,2,2)
			else
				if(istype(A,/obj/)) del(A)

	LeafmansionOUT
		density = 1
		opacity = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(210,208,1)
			else
				if(istype(A,/obj/)) del(A)
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	Sandacadenter//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(240,46,2)
			else
				if(istype(A,/obj/)) del(A)
	Sandacadexit
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(46,17,1)
			else
				if(istype(A,/obj/)) del(A)
	SandmansionIN
		density = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(21,65,2)
			else
				if(istype(A,/obj/)) del(A)

	SandmansionOUT
		density = 1
		opacity = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(15,49,1)
			else
				if(istype(A,/obj/)) del(A)
 ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	Mistacadenter//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(237,84,2)
			else
				if(istype(A,/obj/)) del(A)
	Mistacadexit
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(296,47,1)
			else
				if(istype(A,/obj/)) del(A)
	MistmansionIN
		density = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(21,126,2)
			else
				if(istype(A,/obj/)) del(A)

	MistmansionOUT
		density = 1
		opacity = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(318,81,1)
			else
				if(istype(A,/obj/)) del(A)
 ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	Cloudacadenter//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(235,135,2)
			else
				if(istype(A,/obj/)) del(A)
	Cloudacadexit
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(304,362,1)
			else
				if(istype(A,/obj/)) del(A)
	CloudmansionIN
		density = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(21,185,2)
			else
				if(istype(A,/obj/)) del(A)

	CloudmansionOUT
		density = 1
		opacity = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(252,361,1)
			else
				if(istype(A,/obj/)) del(A)
 ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	Soundacadenter//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(21,2,2)
			else
				if(istype(A,/obj/)) del(A)
	Soundacadexit
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(189,196,1)
			else
				if(istype(A,/obj/)) del(A)
	SoundmansionIN
		density = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(22,24,10)
			else
				if(istype(A,/obj/)) del(A)

	SoundmansionOUT
		density = 1
		opacity = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(23,55,1)
			else
				if(istype(A,/obj/)) del(A)
 ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	Rockacadenter//usr.loc = locate(x,y,4)
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(229,241,2)
			else
				if(istype(A,/obj/)) del(A)
	Rockacadexit
		density = 0
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc = locate(12,308,1)
			else
				if(istype(A,/obj/)) del(A)
	RockmansionIN
		density = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(21,308,2)
			else
				if(istype(A,/obj/)) del(A)

	RockmansionOUT
		density = 1
		opacity = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(18,339,1)
			else
				if(istype(A,/obj/)) del(A)
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	AkatsukiHideoutIN
		icon = 'landscapes3.dmi'
		icon_state = "sound5"
		density = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(208,165,3)
			else
				if(istype(A,/obj/)) del(A)

	AkatsukiHideoutOUT
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 1
		opacity = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(5,204,1)
			else
				if(istype(A,/obj/)) del(A)

	AkatsukiINOnly
		density = 1
		opacity = 1
		Enter()
			if(usr.Village == "Akatsuki")
				return 1
			else
				usr << "You must be Akatsuki to go any further."
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	SpawnFourHideoutIN
		icon = 'landscapes3.dmi'
		icon_state = "sound5"
		density = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(274,211,3)
			else
				if(istype(A,/obj/)) del(A)

	SpawnFourHideoutOUT
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 1
		opacity = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(46,239,1)
			else
				if(istype(A,/obj/)) del(A)

	SpawnFourINOnly
		density = 1
		opacity = 1
		Enter()
			if(usr.Village == "Spawn Four of the Devil")
				return 1
			else
				usr << "You must be Spawn Four of the Devil to go any further."
//////////////////////////////////////////////////////////////////////////////////////////////
	SoundOrganizationHideoutIN
		icon = 'landscapes3.dmi'
		icon_state = "sound5"
		density = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(72,152,3)
			else
				if(istype(A,/obj/)) del(A)

	SoundOrganizationOUT
		icon = 'Landscapes.dmi'
		icon_state = "openwall"
		density = 1
		opacity = 1
		Enter(A)
			if(ismob(A))
				var/mob/M = A
				M.loc=locate(303,334,1)
			else
				if(istype(A,/obj/)) del(A)

	SoundOrganizationINOnly
		density = 1
		opacity = 1
		Enter()
			if(usr.soundorgS)
				return 1
			else
				usr << "You must be Sound Organization,Hebi, or Hawk to go any further."









































