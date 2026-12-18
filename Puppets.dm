mob
	puppet
		var
			puppetowner = ""
			PEX = 0
			tmp/canhit = 1
mob
	puppet
		icon = 'puppet4.dmi'
		density = 1
		verb
			PickUp()
				set src in oview(1)
				if(puppetowner == usr)
					src.loc = usr
					usr<<"You picked up [src]"
					usr.verbs -= new /mob/puppet/verb/PuppetNorth()
					usr.verbs -= new /mob/puppet/verb/PuppetSouth()
					usr.verbs -= new /mob/puppet/verb/PuppetEast()
					usr.verbs -= new /mob/puppet/verb/PuppetWest()

				else
					usr<<"Not your puppet."
mob/puppet
	verb
		kugutsu(mob/puppet/P in usr.contents)
			set category = "Ninjutsu"
			set name = "Kugutsu No Jutsu"
			P.loc = locate(usr.x,usr.y - 1,usr.z)
			P.health = usr.health/2
			P.puppet = 1
			P.tai = usr.tai
			usr.verbs += new /mob/puppet/verb/PuppetNorth()
			usr.verbs += new /mob/puppet/verb/PuppetSouth()
			usr.verbs += new /mob/puppet/verb/PuppetEast()
			usr.verbs += new /mob/puppet/verb/PuppetWest()


mob/puppet
	verb
		PuppetNorth()
			set category = "Puppet"
			for(var/mob/puppet/K in oview())
				if(K.puppetowner == usr)
					K.puppet = 1
					step(K,NORTH)
		PuppetSouth()
			set category = "Puppet"
			for(var/mob/puppet/K in oview())
				if(K.puppetowner == usr)
					K.puppet = 1
					step(K,SOUTH)
		PuppetEast()
			set category = "Puppet"
			for(var/mob/puppet/K in oview())
				if(K.puppetowner == usr)
					K.puppet = 1
					step(K,EAST)
		PuppetWest()
			set category = "Puppet"
			for(var/mob/puppet/K in oview())
				if(K.puppetowner == usr)
					K.puppet = 1
					step(K,WEST)



mob/puppet
	verb
		Puppetattack()
			set category = "Puppet"
			for(var/mob/puppet/P in oview())
				for(var/mob/M in get_step(P,P.dir))
					if(P.puppetowner == usr)
						if(P.canhit == 0)
							return
						if (M.inspike == 1)
							P.canhit = 0
							usr<<"Your puppet's attack bounces off of [usr]!"
							sleep(8)
							P.canhit = 1
						if (M.sphere == 1)
							P.canhit = 0
							usr<<"Your puppet's attack bounces off of the sand!"
							sleep(8)
							P.canhit = 1
						if (M.Kaiten == 1)
							var/damage = round(usr.tai/2)
							if(damage <= 1)
								P.canhit = 0
								damage = 1
								usr <<"Your puppet attack [M] but their kaiten hakkeshou reflects the damage back at them."
								M <<"You reflect [usr]'s attack causing them to hurt themselfs."
								P.health -= damage
								Death(M)
								sleep(8)
								P.canhit = 1
								return
							else
								usr <<"Your puppet attacks [M] but their kaiten hakkeshou reflects the damage back at them."
								M <<"You reflect [usr]'s attack causing them to hurt themselfs."
								P.health -= damage
								Death(M)
								return
						if (M.ingat == 1)
							usr << "Your puppet's attack bounces off of [M] because they are in gatsuuga.."
							return
						else
							P.canhit = 0
							var/damage = round(P.tai/11)
							oview()<<"[P] hit [M] for [damage]!"
							M.health -= damage
							Death(usr)
							PEX = M.max_exp/2
							sleep(8)
							P.canhit = 1
//NEW PUPPETS


mob/var/atom/movable/controlled
mob/Move(l,d)
	if(controlled)
		step(controlled,d)
// This makes it so the person controlling the mob will move, if you don't want this to happen then just delete this line.
	else return ..()

mob
	var
		Puppet4Out = 0
		Puppet3Out = 0
		PuppetBlackAntOut = 0
		PuppetCrowOut = 0
		PuppetKazekageOut = 0
		PuppetCoilOut = 0
		controlling = 0
		tmp/usingmaiden = 0

mob/Puppets
	verb
		AttackPuppet4()
			set category="Marionet"
			set name="Puppet4 Attack"
			for(var/mob/puppets/Puppet4/E)
				if(E.owner==usr)
					for(var/mob/M in get_step(E,E.dir))
						if(usr.Puppet4Out)
							var/damage = round(E.tai/1.5)
							M.health-=damage
							view(4)<<"[usr.name]'s Puppet Attacks [M]!"
							M.Death(usr)
		AttackPuppet3()
			set category="Marionet"
			set name="Karasu Puppet Attack"
			for(var/mob/puppets/Puppet3/E)
				if(E.owner==usr)
					for(var/mob/M in get_step(E,E.dir))
						if(usr.Puppet3Out)
							var/damage = round(E.tai/1.5)
							M.health-=damage
							view(4)<<"[usr.name]'s Puppet Attacks [M]!"
							M.Death(usr)
		AttackPuppetBlackAnt()
			set category="Marionet"
			set name="Black Ant Puppet Attack"
			for(var/mob/puppets/PuppetBlackAnt/E)
				if(E.owner==usr)
					for(var/mob/M in get_step(E,E.dir))
						if(usr.PuppetBlackAntOut)
							var/damage = round(E.tai/1.5)
							M.health-=damage
							view(4)<<"[usr.name]'s Puppet Attacks [M]!"
							M.Death(usr)
		AttackPuppetCrow()
			set category="Marionet"
			set name="Crow Puppet Attack"
			for(var/mob/puppets/PuppetCrow/E)
				if(E.owner==usr)
					for(var/mob/M in get_step(E,E.dir))
						if(usr.PuppetCrowOut)
							var/damage = round(E.tai/1.5)
							M.health-=damage
							view(4)<<"[usr.name]'s Puppet Attacks [M]!"
							M.Death(usr)
		AttackPuppetKazekage()
			set category="Marionet"
			set name="Kazekage Puppet Attack"
			for(var/mob/puppets/PuppetKazekage/E)
				if(E.owner==usr)
					for(var/mob/M in get_step(E,E.dir))
						if(usr.PuppetKazekageOut)
							var/damage = round(E.tai/1.5)
							M.health-=damage
							view(4)<<"[usr.name]'s Puppet Attacks [M]!"
							M.Death(usr)
		AttackPuppetCoil()
			set category="Marionet"
			set name="Coil Puppet Attack"
			for(var/mob/puppets/PuppetCoil/E)
				if(E.owner==usr)
					for(var/mob/M in get_step(E,E.dir))
						if(usr.PuppetCoilOut)
							var/damage = round(E.tai/1.5)
							M.health-=damage
							view(4)<<"[usr.name]'s Puppet Attacks [M]!"
							M.Death(usr)

mob
	puppets
		Puppet4
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
		Puppet3
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
		PuppetBlackAnt
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
		PuppetCrow
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
		PuppetKazekage
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)
		PuppetCoil
			human = 1
			NPC = 1

			proc/Die()
				flick("smoke2",src)
				del(src)

obj
	Puppet4
		name = "Puppet4"
		icon = 'puppet4.dmi'
		density = 1
		Click()
			if(usr.Puppet3Out)
				usr<<"Must bring in Puppet 3"
				return
			if(usr.PuppetBlackAntOut)
				usr<<"Must bring in Black Ant"
				return
			if(usr.PuppetCrowOut)
				usr<<"Must bring in Crow"
				return
			if(usr.PuppetKazekageOut)
				usr<<"Must bring in Kazekage"
				return
			if(usr.PuppetCoilOut)
				usr<<"Must bring in Coil"
				return
			if(usr.Puppet4Out)
				usr << "You put away the [src.name]."
				usr.Puppet4Out=0
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				usr.Puppet4Out = 0
				usr.verbs -= new /mob/Puppets/verb/AttackPuppet4()
				for(var/mob/puppets/Puppet4/E)
					if(E.owner==usr)
						del(E)
			else
				usr << "You put out the [src.name]."
				usr.verbs += new /mob/Puppets/verb/AttackPuppet4()
				var/mob/puppets/Puppet4/E = new(locate(usr.x+1,usr.y,usr.z))
				E.owner=usr
				E.name="[usr.name]'s Puppet"
				E.tai=usr.tai*2
				E.nin=usr.nin*2
				E.gen=usr.gen*2
				E.icon='puppet4.dmi'
				E.Oicon='puppet4.dmi'
				E.health = usr.health*2
				E.chakra = usr.chakra*2
				E.Village = usr.Village
				E.level = usr.level*2
				E.waterwalk = 1
				usr.inspecialstate = 1
				usr.controlled = E
				usr.client.eye = E
				usr.client.perspective = 255
				usr.Puppet4Out = 1
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up [src]"

obj
	Puppet3
		name = "Karasu"
		icon = 'puppet3.dmi'
		density = 1
		Click()
			if(usr.Puppet4Out)
				usr<<"Must bring in Puppet 4"
				return
			if(usr.PuppetBlackAntOut)
				usr<<"Must bring in Black Ant"
				return
			if(usr.PuppetCrowOut)
				usr<<"Must bring in Crow"
				return
			if(usr.PuppetKazekageOut)
				usr<<"Must bring in Kazekage"
				return
			if(usr.PuppetCoilOut)
				usr<<"Must bring in Coil"
				return
			if(usr.Puppet3Out)
				usr << "You put away the [src.name]."
				usr.verbs -= new /mob/Puppets/verb/AttackPuppet3()
				usr.verbs -= new /mob/karasupuppet/verb/PoisonShot()
				usr.Puppet3Out=0
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				usr.Puppet3Out = 0
				for(var/mob/puppets/Puppet3/E)
					if(E.owner==usr)
						del(E)
			else
				usr << "You put out the [src.name]."
				usr.verbs += new /mob/Puppets/verb/AttackPuppet3()
				usr.verbs += new /mob/karasupuppet/verb/PoisonShot()
				var/mob/puppets/Puppet3/E = new(locate(usr.x+1,usr.y,usr.z))
				E.owner=usr
				E.name="[usr.name]'s Puppet"
				E.tai=usr.tai*2
				E.nin=usr.nin*2
				E.gen=usr.gen*2
				E.icon='puppet3.dmi'
				E.Oicon='puppet3.dmi'
				E.health = usr.health*2
				E.chakra = usr.chakra*2
				E.Village = usr.Village
				E.level = usr.level*2
				E.waterwalk = 1
				usr.inspecialstate = 1
				usr.controlled = E
				usr.client.eye = E
				usr.client.perspective = 255
				usr.Puppet3Out = 1
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up [src]"

mob/karasupuppet
	verb
		PoisonShot() // Verb used for firing the beam
			set category = "Marionet"
			set name = "Poison Shot"
			set desc = "Poison Shot"
			usr.Handseals()
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.inso)
				return
			if(usr.chakra <= 200)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.chakra >= 200)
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
					usr.PuppetArmsuses += 1
					usr.chakra -= 100
					usr.firing = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Poison Shot</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/PoisonShot/K = new /obj/PoisonShot
					for(var/mob/puppets/Puppet3/E)
						if(E.owner==usr)
							if(K)
								K.loc = E.loc
								K.nin=E.nin
								K.name="[usr]"
								K.Move_Delay=1.4
								K.Gowner=usr
								walk(K,E.dir)
							sleep(20)
							usr.firing = 0
							sleep(31)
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
							usr<<output("You failed to use Poison Shot","chat")

obj
	PuppetBlackAnt
		name = "Black Ant"
		icon = 'puppet(black ant).dmi'
		density = 1
		Click()
			if(usr.Puppet4Out)
				usr<<"Must bring in Puppet 4"
				return
			if(usr.Puppet3Out)
				usr<<"Must bring in Puppet 3"
				return
			if(usr.PuppetCrowOut)
				usr<<"Must bring in Crow"
				return
			if(usr.PuppetKazekageOut)
				usr<<"Must bring in Kazekage"
				return
			if(usr.PuppetCoilOut)
				usr<<"Must bring in Coil"
				return
			if(usr.PuppetBlackAntOut)
				usr << "You put away the [src.name]."
				usr.PuppetBlackAntOut=0
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				usr.PuppetBlackAntOut = 0
				usr.verbs -= new /mob/Puppets/verb/AttackPuppetBlackAnt()
				usr.verbs -= new /mob/blackantpuppet/verb/MaidenDance()
				for(var/mob/puppets/PuppetBlackAnt/E)
					if(E.owner==usr)
						del(E)
			else
				usr << "You put out the [src.name]."
				usr.verbs += new /mob/Puppets/verb/AttackPuppetBlackAnt()
				usr.verbs += new /mob/blackantpuppet/verb/MaidenDance()
				var/mob/puppets/PuppetBlackAnt/E = new(locate(usr.x+1,usr.y,usr.z))
				E.owner=usr
				E.name="[usr.name]'s Puppet"
				E.tai=usr.tai*2
				E.nin=usr.nin*2
				E.gen=usr.gen*2
				E.icon='puppet(black ant).dmi'
				E.Oicon='puppet(black ant).dmi'
				E.health = usr.health*2
				E.chakra = usr.chakra*2
				E.Village = usr.Village
				E.level = usr.level*2
				E.waterwalk = 1
				usr.controlled = E
				usr.client.eye = E
				usr.client.perspective = 255
				usr.inspecialstate = 1
				usr.PuppetBlackAntOut = 1
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up [src]"
obj
	maidendancecrow
		icon = 'maiden dance.dmi'
		layer = 99999
		pixel_y = 32
obj
	maidendancehead
		icon = 'maiden dance.dmi'
		icon_state = "head"
		layer = 99999
		pixel_y = 32
obj
	maidendancearm1
		icon = 'maiden dance.dmi'
		icon_state = "arm1"
		layer = 99999
		pixel_x = -32
		pixel_y = 32
obj
	maidendancearm2
		icon = 'maiden dance.dmi'
		icon_state = "arm2"
		layer = 99999
		pixel_x = 32
		pixel_y = 32
obj
	maidendanceleg1
		icon = 'maiden dance.dmi'
		icon_state = "leg1"
		layer = 99999
		pixel_x = -32
		pixel_y = -32
obj
	maidendanceleg2
		icon = 'maiden dance.dmi'
		icon_state = "leg2"
		layer = 99999
		pixel_x = 32
		pixel_y = -32

mob/blackantpuppet
	verb
		MaidenDance()
			set category = "Marionet"
			set name = "Maiden Dance"
			set desc = "Maiden Dance Capture: Strike"
			if(usr.firing)
				return
			if(usr.Kaiten)
				return
			if(usr.froze)
				usr<<"Your frozen"
				return
			if(usr.caught)
				usr<<"Your captured"
				return
			if(usr.resting)
				usr<<"Not while resting"
				return
			if(usr.Frozen)
				usr<<"Your frozen"
				return
			if(usr.captured)
				usr<<"Your captured"
				return
			if(usr.meditating)
				usr<<"Not while meditating"
				return
			if(usr.chakra <= 50000)
				usr<<"You don't got enough chakra(50000 needed)"
				return
			if(usr.usingmaiden)
				usr<<"You must wait for this to cooldown!"
				return
			if(usr.inso)
				return
			if(!usr.firing)
				usr.chakra-=50000
				for(var/mob/puppets/PuppetBlackAnt/E)
					if(E.owner==usr)
						for(var/mob/M in oview(1,E))
							if(M.immortal)
								view(M)<<output("[usr]: Maiden Dance Capture!","chat")
								usr.usingmaiden = 1
								E.Frozen = 1
								M.Frozen = 1
								M.firing = 1
								E.loc = M
								M.overlays += 'maiden dance capture.dmi'
								E.overlays += 'maiden dance capture.dmi'
								sleep(10)
								M.overlays -= 'maiden dance capture.dmi'
								E.overlays -= 'maiden dance capture.dmi'
								M.overlays += 'maiden dance captured.dmi'
								E.overlays += 'maiden dance captured.dmi'
								sleep(25)
								M.overlays += /obj/maidendancecrow
								E.overlays += /obj/maidendancecrow
								sleep(25)
								M.overlays -= /obj/maidendancecrow
								M.overlays += /obj/maidendancehead
								M.overlays += /obj/maidendancearm1
								M.overlays += /obj/maidendancearm2
								M.overlays += /obj/maidendanceleg1
								M.overlays += /obj/maidendanceleg2
								E.overlays -= /obj/maidendancecrow
								E.overlays += /obj/maidendancehead
								E.overlays += /obj/maidendancearm1
								E.overlays += /obj/maidendancearm2
								E.overlays += /obj/maidendanceleg1
								E.overlays += /obj/maidendanceleg2
								sleep(30)
								E.overlays -= /obj/maidendancehead
								E.overlays -= /obj/maidendancearm1
								E.overlays -= /obj/maidendancearm2
								E.overlays -= /obj/maidendanceleg1
								E.overlays -= /obj/maidendanceleg2
								M.overlays -= /obj/maidendancehead
								M.overlays -= /obj/maidendancearm1
								M.overlays -= /obj/maidendancearm2
								M.overlays -= /obj/maidendanceleg1
								M.overlays -= /obj/maidendanceleg2
								sleep(10)
								M.overlays -= 'maiden dance captured.dmi'
								E.overlays -= 'maiden dance captured.dmi'
								M.overlays += 'maiden dance death.dmi'
								E.overlays += 'maiden dance death.dmi'
								view(M)<<output("[usr]: NOW DIE!!!!","chat")
								sleep(40)
								M.overlays -= 'maiden dance death.dmi'
								E.overlays -= 'maiden dance death.dmi'
								view(M)<<output("[usr]: Pathetic!","chat")
								sleep(5)
								usr << "Now put away your Black Ant puppet!"
								sleep(300)
								usr.usingmaiden = 0
								return
							if(M.Parmor)
								M.armorhitrate += 6
								view(M)<<output("[usr]: Maiden Dance Capture!","chat")
								usr.usingmaiden = 1
								E.Frozen = 1
								M.Frozen = 1
								M.firing = 1
								E.loc = M
								M.overlays += 'maiden dance capture.dmi'
								E.overlays += 'maiden dance capture.dmi'
								sleep(10)
								M.overlays -= 'maiden dance capture.dmi'
								E.overlays -= 'maiden dance capture.dmi'
								M.overlays += 'maiden dance captured.dmi'
								E.overlays += 'maiden dance captured.dmi'
								sleep(25)
								M.overlays += /obj/maidendancecrow
								E.overlays += /obj/maidendancecrow
								sleep(25)
								M.overlays -= /obj/maidendancecrow
								M.overlays += /obj/maidendancehead
								M.overlays += /obj/maidendancearm1
								M.overlays += /obj/maidendancearm2
								M.overlays += /obj/maidendanceleg1
								M.overlays += /obj/maidendanceleg2
								E.overlays -= /obj/maidendancecrow
								E.overlays += /obj/maidendancehead
								E.overlays += /obj/maidendancearm1
								E.overlays += /obj/maidendancearm2
								E.overlays += /obj/maidendanceleg1
								E.overlays += /obj/maidendanceleg2
								sleep(30)
								E.overlays -= /obj/maidendancehead
								E.overlays -= /obj/maidendancearm1
								E.overlays -= /obj/maidendancearm2
								E.overlays -= /obj/maidendanceleg1
								E.overlays -= /obj/maidendanceleg2
								M.overlays -= /obj/maidendancehead
								M.overlays -= /obj/maidendancearm1
								M.overlays -= /obj/maidendancearm2
								M.overlays -= /obj/maidendanceleg1
								M.overlays -= /obj/maidendanceleg2
								sleep(10)
								M.overlays -= 'maiden dance captured.dmi'
								E.overlays -= 'maiden dance captured.dmi'
								M.overlays += 'maiden dance death.dmi'
								E.overlays += 'maiden dance death.dmi'
								view(M)<<output("[usr]: NOW DIE!!!!","chat")
								sleep(40)
								M.overlays -= 'maiden dance death.dmi'
								E.overlays -= 'maiden dance death.dmi'
								view(M)<<output("[usr]: Pathetic!","chat")
								sleep(5)
								usr << "Now put away your Black Ant puppet!"
								sleep(300)
								usr.usingmaiden = 0
								return
							if(M.Sarmor)
								M.armorhitrate += 6
								view(M)<<output("[usr]: Maiden Dance Capture!","chat")
								usr.usingmaiden = 1
								E.Frozen = 1
								M.Frozen = 1
								M.firing = 1
								E.loc = M
								M.overlays += 'maiden dance capture.dmi'
								E.overlays += 'maiden dance capture.dmi'
								sleep(10)
								M.overlays -= 'maiden dance capture.dmi'
								E.overlays -= 'maiden dance capture.dmi'
								M.overlays += 'maiden dance captured.dmi'
								E.overlays += 'maiden dance captured.dmi'
								sleep(25)
								M.overlays += /obj/maidendancecrow
								E.overlays += /obj/maidendancecrow
								sleep(25)
								M.overlays -= /obj/maidendancecrow
								M.overlays += /obj/maidendancehead
								M.overlays += /obj/maidendancearm1
								M.overlays += /obj/maidendancearm2
								M.overlays += /obj/maidendanceleg1
								M.overlays += /obj/maidendanceleg2
								E.overlays -= /obj/maidendancecrow
								E.overlays += /obj/maidendancehead
								E.overlays += /obj/maidendancearm1
								E.overlays += /obj/maidendancearm2
								E.overlays += /obj/maidendanceleg1
								E.overlays += /obj/maidendanceleg2
								sleep(30)
								E.overlays -= /obj/maidendancehead
								E.overlays -= /obj/maidendancearm1
								E.overlays -= /obj/maidendancearm2
								E.overlays -= /obj/maidendanceleg1
								E.overlays -= /obj/maidendanceleg2
								M.overlays -= /obj/maidendancehead
								M.overlays -= /obj/maidendancearm1
								M.overlays -= /obj/maidendancearm2
								M.overlays -= /obj/maidendanceleg1
								M.overlays -= /obj/maidendanceleg2
								sleep(10)
								M.overlays -= 'maiden dance captured.dmi'
								E.overlays -= 'maiden dance captured.dmi'
								M.overlays += 'maiden dance death.dmi'
								E.overlays += 'maiden dance death.dmi'
								view(M)<<output("[usr]: NOW DIE!!!!","chat")
								sleep(40)
								M.overlays -= 'maiden dance death.dmi'
								E.overlays -= 'maiden dance death.dmi'
								view(M)<<output("[usr]: Pathetic!","chat")
								sleep(5)
								usr << "Now put away your Black Ant puppet!"
								sleep(300)
								usr.usingmaiden = 0
								return
							else
								view(M)<<output("[usr]: Maiden Dance Capture!","chat")
								usr.usingmaiden = 1
								E.Frozen = 1
								M.Frozen = 1
								M.firing = 1
								E.loc = M
								M.overlays += 'maiden dance capture.dmi'
								E.overlays += 'maiden dance capture.dmi'
								sleep(10)
								M.overlays -= 'maiden dance capture.dmi'
								E.overlays -= 'maiden dance capture.dmi'
								M.overlays += 'maiden dance captured.dmi'
								E.overlays += 'maiden dance captured.dmi'
								sleep(25)
								M.overlays += /obj/maidendancecrow
								E.overlays += /obj/maidendancecrow
								sleep(25)
								M.overlays -= /obj/maidendancecrow
								M.overlays += /obj/maidendancehead
								M.overlays += /obj/maidendancearm1
								M.overlays += /obj/maidendancearm2
								M.overlays += /obj/maidendanceleg1
								M.overlays += /obj/maidendanceleg2
								E.overlays -= /obj/maidendancecrow
								E.overlays += /obj/maidendancehead
								E.overlays += /obj/maidendancearm1
								E.overlays += /obj/maidendancearm2
								E.overlays += /obj/maidendanceleg1
								E.overlays += /obj/maidendanceleg2
								sleep(30)
								E.overlays -= /obj/maidendancehead
								E.overlays -= /obj/maidendancearm1
								E.overlays -= /obj/maidendancearm2
								E.overlays -= /obj/maidendanceleg1
								E.overlays -= /obj/maidendanceleg2
								M.overlays -= /obj/maidendancehead
								M.overlays -= /obj/maidendancearm1
								M.overlays -= /obj/maidendancearm2
								M.overlays -= /obj/maidendanceleg1
								M.overlays -= /obj/maidendanceleg2
								sleep(10)
								M.overlays -= 'maiden dance captured.dmi'
								E.overlays -= 'maiden dance captured.dmi'
								M.overlays += 'maiden dance death.dmi'
								E.overlays += 'maiden dance death.dmi'
								view(M)<<output("[usr]: NOW DIE!!!!","chat")
								sleep(40)
								M.overlays -= 'maiden dance death.dmi'
								E.overlays -= 'maiden dance death.dmi'
								view(M)<<output("[usr]: Pathetic!","chat")
								sleep(5)
								M.health = 0
								M.Death(usr)
								usr << "Now put away your Black Ant puppet!"
								sleep(300)
								usr.usingmaiden = 0
								return

obj
	PuppetCrow
		name = "Crow"
		icon = 'puppet(crow).dmi'
		density = 1
		Click()
			if(usr.Puppet4Out)
				usr<<"Must bring in Puppet 4"
				return
			if(usr.Puppet3Out)
				usr<<"Must bring in Puppet 3"
				return
			if(usr.PuppetBlackAntOut)
				usr<<"Must bring in Black Ant"
				return
			if(usr.PuppetKazekageOut)
				usr<<"Must bring in Kazekage"
				return
			if(usr.PuppetCoilOut)
				usr<<"Must bring in Coil"
				return
			if(usr.PuppetCrowOut)
				usr << "You put away the [src.name]."
				usr.PuppetCrowOut=0
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				usr.PuppetCrowOut = 0
				usr.verbs -= new /mob/Puppets/verb/AttackPuppetCrow()
				usr.verbs -= new /mob/crowpuppet/verb/PoisonShot()
				for(var/mob/puppets/PuppetCrow/E)
					if(E.owner==usr)
						del(E)
			else
				usr << "You put out the [src.name]."
				usr.verbs += new /mob/Puppets/verb/AttackPuppetCrow()
				usr.verbs += new /mob/crowpuppet/verb/PoisonShot()
				var/mob/puppets/PuppetCrow/E = new(locate(usr.x+1,usr.y,usr.z))
				E.owner=usr
				E.name="[usr.name]'s Puppet"
				E.tai=usr.tai*2
				E.nin=usr.nin*2
				E.gen=usr.gen*2
				E.icon='puppet(crow).dmi'
				E.Oicon='puppet(crow).dmi'
				E.health = usr.health*2
				E.chakra = usr.chakra*2
				E.Village = usr.Village
				E.level = usr.level*2
				E.waterwalk = 1
				usr.controlled = E
				usr.inspecialstate = 1
				usr.client.eye = E
				usr.client.perspective = 255
				usr.PuppetCrowOut = 1
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up [src]"

obj
	PoisonShot
		icon = 'Poison Shot.dmi'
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
					view(M) << output("[M] was hit by Poison Shot for [damage] damage!!","chat")
					flick("cloud",M)
					var/mob/O = src.Gowner
					M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob/crowpuppet
	verb
		PoisonShot() // Verb used for firing the beam
			set category = "Marionet"
			set name = "Poison Shot"
			set desc = "Poison Shot"
			usr.Handseals()
			if(usr.firing)
				usr<<"Not now."
				return
			if(usr.inso)
				return
			if(usr.chakra <= 200)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(!usr.handseals)

				return
			else
				if(usr.chakra >= 200)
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
					usr.PuppetArmsuses += 1
					usr.chakra -= 100
					usr.firing = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Poison Shot</FONT><FONT COLOR=#8b0000>!</FONT>","chat")
					var/obj/PoisonShot/K = new /obj/PoisonShot
					for(var/mob/puppets/PuppetCrow/E)
						if(E.owner==usr)
							if(K)
								K.loc = E.loc
								K.nin=E.nin
								K.name="[usr]"
								K.Move_Delay=1.4
								K.Gowner=usr
								walk(K,E.dir)
							sleep(20)
							usr.firing = 0
							sleep(31)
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
							usr<<output("You failed to use Poison Shot","chat")

obj
	KazekagePuppet
		name = "Kazekage Puppet"
		icon = 'puppet(kazekage).dmi'
		density = 1
		Click()
			if(usr.Puppet4Out)
				usr<<"Must bring in Puppet 4"
				return
			if(usr.Puppet3Out)
				usr<<"Must bring in Puppet 3"
				return
			if(usr.PuppetBlackAntOut)
				usr<<"Must bring in Black Ant"
				return
			if(usr.PuppetCrowOut)
				usr<<"Must bring in Crow"
				return
			if(usr.PuppetCoilOut)
				usr<<"Must bring in Coil"
				return
			if(usr.IronSandOut)
				usr<<"Must bring revert the Iron Sand"
				return
			if(usr.PuppetKazekageOut)
				usr << "You put away the [src.name]."
				usr.verbs -= new /mob/kazekagepuppet/verb/IronSand()
				usr.verbs -= new /mob/kazekagepuppet/verb/KazekagePuppetArms()
				usr.verbs -= new /mob/Puppets/verb/AttackPuppetKazekage()
				usr.PuppetKazekageOut=0
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				usr.PuppetKazekageOut = 0
				for(var/mob/puppets/PuppetKazekage/E)
					if(E.owner==usr)
						del(E)
			else
				usr << "You put out the [src.name]."
				usr.verbs += new /mob/kazekagepuppet/verb/IronSand()
				usr.verbs += new /mob/kazekagepuppet/verb/KazekagePuppetArms()
				usr.verbs += new /mob/Puppets/verb/AttackPuppetKazekage()
				var/mob/puppets/PuppetKazekage/E = new(locate(usr.x+1,usr.y,usr.z))
				E.owner=usr
				E.name="[usr.name]'s Puppet"
				E.tai=usr.tai*2
				E.nin=usr.nin*2
				E.gen=usr.gen*2
				E.icon='puppet(kazekage).dmi'
				E.Oicon='puppet(kazekage).dmi'
				E.health = usr.health*2
				E.chakra = usr.chakra*2
				E.Village = usr.Village
				E.level = usr.level*2
				E.waterwalk = 1
				usr.inspecialstate = 1
				usr.controlled = E
				usr.client.eye = E
				usr.client.perspective = 255
				usr.PuppetKazekageOut = 1
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up [src]"

mob/kazekagepuppet
	verb
		KazekagePuppetArms() // Verb used for firing the beam
			set category = "Marionet"
			set name = "Kazekage Puppet Arms"
			set desc = "Kazekage Puppet Arms: Strike"
			if(usr.chakra <= 200)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.firing)
				usr<<"Not now."
				return
			else
				if(usr.chakra >= 200)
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
					usr.chakra -= 200
					usr.firing = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Hehe...........DIE</FONT><FONT COLOR=#8b0000>!!!!!!</FONT>","chat")
					var/obj/PuppetArms/K = new /obj/PuppetArms
					for(var/mob/puppets/PuppetKazekage/E)
						if(E.owner==usr)
							if(K)
								K.loc = E.loc
								K.nin=E.nin
								K.name="[usr]"
								K.Move_Delay=1.4
								K.Gowner=usr
								walk(K,E.dir)
							sleep(20)
							usr.firing = 0
							sleep(31)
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
							usr<<output("You failed to use Kazekage Puppet Arms","chat")

mob
	ironsand
	 name = "Iron Sand"
		icon = 'puppet(kazekage iron sand).dmi'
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
						var/mob/O = src.owner
						P.Death(O)
						src.firing = 0



turf/Click()
	for(var/mob/ironsand/M in view())
		if(M.owner==usr)
			walk_towards(M,src)
	..()
mob/Click()
	for(var/mob/ironsand/M in view())
		if(M.owner==usr)
			walk_towards(M,src)
	..()

mob/kazekagepuppet
	verb
		IronSand()
			set category = "Marionet"
			set name = "Iron Sand"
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
			if(!usr.IronSandOut)
				for(var/mob/puppets/PuppetKazekage/E)
					if(E.owner==usr)
						E.IronSandOut=1
						view()<<"<font color = Red>Iron Sand begins to fall out of [usr]'s Kazekage Puppet's mouth!"
						var/T1 = new/mob/ironsand(E.loc)
						var/T2 = new/mob/ironsand(E.loc)
						var/T3 = new/mob/ironsand(E.loc)
						var/T4 = new/mob/ironsand(E.loc)
						var/T5 = new/mob/ironsand(E.loc)
						var/T6 = new/mob/ironsand(E.loc)
						var/T7 = new/mob/ironsand(E.loc)
						T1:owner = E
						T2:owner = E
						T3:owner = E
						T4:owner = E
						T5:owner = E
						T6:owner = E
						T7:owner = E
						sleep(400)
						for(var/mob/ironsand/M in world)
							if(M.owner == usr)
								del M
						E.IronSandOut =0
						view()<<"<font color = Red>The Iron Sand begins return to [usr]'s Kazekage Puppet's mouth!"
						usr<<"Your puppet reverts the Iron Sand."

obj
	CoilPuppet
		name = "Coil Puppet"
		icon = 'puppet(coil).dmi'
		density = 1
		Click()
			if(usr.Puppet4Out)
				usr<<"Must bring in Puppet 4"
				return
			if(usr.Puppet3Out)
				usr<<"Must bring in Puppet 3"
				return
			if(usr.PuppetBlackAntOut)
				usr<<"Must bring in Black Ant"
				return
			if(usr.PuppetKazekageOut)
				usr<<"Must bring in Kazekage"
				return
			if(usr.PuppetCoilOut)
				usr << "You put away the [src.name]."
				usr.PuppetCoilOut=0
				usr.controlled = null
				usr.client.eye = src
				usr.inspecialstate = 0
				usr.PuppetCoilOut = 0
				usr.verbs -= new /mob/Puppets/verb/AttackPuppetCoil()
				usr.verbs -= new /mob/coilpuppet/verb/Coils()
				for(var/mob/puppets/PuppetCoil/E)
					if(E.owner==usr)
						del(E)
			else
				usr << "You put out the [src.name]."
				usr.verbs += new /mob/Puppets/verb/AttackPuppetCoil()
				usr.verbs += new /mob/coilpuppet/verb/Coils()
				var/mob/puppets/PuppetCoil/E = new(locate(usr.x+1,usr.y,usr.z))
				E.owner=usr
				E.name="[usr.name]'s Puppet"
				E.tai=usr.tai*2
				E.nin=usr.nin*2
				E.gen=usr.gen*2
				E.icon='puppet(coil).dmi'
				E.Oicon='puppet(coil).dmi'
				E.health = usr.health*2
				E.chakra = usr.chakra*2
				E.Village = usr.Village
				E.level = usr.level*2
				E.waterwalk = 1
				usr.inspecialstate = 1
				usr.controlled = E
				usr.client.eye = E
				usr.client.perspective = 255
				usr.PuppetCoilOut = 1
		verb/Get()
			set src in oview(1)
			src.loc = usr
			usr<<"You picked up [src]"

obj
	Coils
		icon = 'puppet(coil coils).dmi'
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
					view(M) << output("[M] was hit by Coils for [damage] damage!!","chat")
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
		 var/k = new/obj/Coilstrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 Coilstrail
  icon = 'puppet(coil coils).dmi'
  icon_state = "trail"
  layer = 999
  New()
   spawn(30)
   del src
mob/coilpuppet
	verb
		Coils() // Verb used for firing the beam
			set category = "Marionet"
			set name = "Coils"
			set desc = "Coils: Strike"
			if(usr.chakra <= 200)
				usr<<output("You dont have enough chakra!","chat")
				return
			if(usr.firing)
				usr<<"Not now."
				return
			else
				if(usr.chakra >= 200)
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
					usr.chakra -= 200
					usr.firing = 1
					view()<<output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: <FONT COLOR=#ff4500>Hehe...........DIE</FONT><FONT COLOR=#8b0000>!!!!!!</FONT>","chat")
					var/obj/Coils/K = new /obj/Coils
					var/obj/Coils/J = new /obj/Coils
					var/obj/Coils/H = new /obj/Coils
					var/obj/Coils/G = new /obj/Coils
					for(var/mob/puppets/PuppetCoil/E)
						if(E.owner==usr)
							E.icon = 'puppet(coils coils).dmi'
							E.Frozen = 1
							if(K)
								K.loc = E.loc
								K.nin=E.nin
								K.name="[usr]"
								K.Move_Delay=1.4
								K.Gowner=usr
								walk(K,SOUTH)
							if(J)
								J.loc = E.loc
								J.nin=E.nin
								J.name="[usr]"
								J.Move_Delay=1.4
								J.Gowner=usr
								walk(J,NORTH)
							if(H)
								H.loc = E.loc
								H.nin=E.nin
								H.name="[usr]"
								H.Move_Delay=1.4
								H.Gowner=usr
								walk(H,EAST)
							if(G)
								G.loc = E.loc
								G.nin=E.nin
								G.name="[usr]"
								G.Move_Delay=1.4
								G.Gowner=usr
								walk(G,WEST)
							sleep(20)
							E.icon = E.Oicon
							E.Frozen = 0
							usr.firing = 0
							sleep(31)
							del(K)
							del(J)
							del(H)
							del(G)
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
							usr<<output("You failed to use Coils","chat")