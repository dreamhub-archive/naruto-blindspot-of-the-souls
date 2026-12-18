var/list/VillageDefenders=list()
var/list/VillageAttackers=list()
var/list/VillagesInGame=list("Leaf","Rain","Cloud","Earth","Mist","Sand")
mob
	KageLevel
		verb
			PeaceTreaty()
				set category = "Kage"
				set name = "Make Peace"
				if(!("[usr.Village]" in VillagesInGame)) return
				if(!("[usr.Village]" in VillageDefenders) && !("[usr.Village]" in VillageAttackers)) {usr<<"<br><center><b>Your Village isn't in a war!</b><br>";return}
				if(usr.choosing) return
				usr.choosing=1
				var/tmp/list/warVillages=list("Leaf","Rain","Cloud","Earth","Mist","Sand")
				if("[usr.Village]" in warVillages) warVillages-="[usr.Village]"
				var/input1=input("Make peace with which Village?")in warVillages+"Cancel"
				if(input1=="Cancel") {usr.choosing=0;return}
				if(("[input1]" in VillageDefenders) && ("[usr.Village]" in VillageAttackers)||("[input1]" in VillageAttackers) && ("[usr.Village]" in VillageDefenders))
					var/found=0
					for(var/mob/M in world)
						if(M.client && findtext("[M.rank]","Kage",1) && M.Village=="[input1]")
							found=1
							var/Villagetochange=usr.Village
							var/input2=input(M,"[Villagetochange] wants to make peace. Do you agree?")in list("Yes","No")
							if(input2=="Yes")
								usr<<"<br><center>[input1] has agreed to the peace offering!<br>"
								if("[input2]" in VillageDefenders)
									VillageAttackers-="[Villagetochange]"
									VillageDefenders+="[Villagetochange]"
									if(!VillageAttackers.len)
										world<<"<br><center><font color=red size=5>All Wars have ended!</font><br>"
										for(var/f in VillageDefenders) VillageDefenders-=f
								else
									VillageDefenders-="[Villagetochange]"
									VillageAttackers+="[Villagetochange]"
									if(!VillageDefenders.len)
										world<<"<br><center><font color=red size=5>All Wars have ended!</font><br>"
										for(var/f in VillageAttackers) VillageDefenders-=f
							else
								usr<<"<br><center>[input1] has declined to the peace offering!<br>"
					if(!found)
						usr<<"<br><center>Their kage is not online at this moment<br>"
				else
					usr<<"<br>Your not at war with them!!!<br>"
				usr.choosing=0
			DeclareWar()
				set category = "Kage"
				set name = "Declare War"
				if(!("[usr.Village]" in VillagesInGame)) return
				if("[usr.Village]" in VillageDefenders) {usr<<"<br><center><b>Your Village is already in a war!</b><br>";return}
				if("[usr.Village]" in VillageAttackers) {usr<<"<br><center><b>Your Village is already in a war!</b><br>";return}
				if(usr.choosing) return
				usr.choosing=1
				var/tmp/list/warVillages=list("Leaf","Rain","Cloud","Earth","Mist","Sand")
				if("[usr.Village]" in warVillages) warVillages-="[usr.Village]"
				var/input1=input("Declare war with what Village?")in warVillages+"Cancel"
				if(input1=="Cancel") {usr.choosing=0;return}
				if("[input1]" in VillageDefenders)
					var/input2=input("[input1] is already in their own war. Do you wish to oppose or help aid them?")in list("Attack","Defend")
					if(input2=="Attack")
						var/msg="<br><center><font color=red size=4><u><b>[usr.Village] has joined the War to help "
						var/amount=0
						for(var/f in VillageAttackers)
							amount++
							if(VillageAttackers.len==amount) msg+=" and [f].</font></u><b><br>"
							else msg+="[f],"
						VillageAttackers+="[usr.Village]"
						world<<"[msg]"
					else
						var/msg="<br><center><font color=red size=4><u><b>[usr.Village] has joined the War to help "
						var/amount=0
						for(var/f in VillageDefenders)
							amount++
							if(VillageDefenders.len==amount) msg+=" and [f].</font></u><b><br>"
							else msg+="[f],"
						VillageDefenders+="[usr.Village]"
						world<<"[msg]"
				else if("[input1]" in VillageAttackers)
					var/input2=input("[input1] is already in their own war. Do you wish to oppose or help aid them?")in list("Attack","Defend")
					if(input2=="Attack")
						var/msg="<br><center><font color=red size=4><u><b>[usr.Village] has joined the War to help "
						var/amount=0
						for(var/f in VillageDefenders)
							amount++
							if(VillageDefenders.len==amount) msg+=" and [f].</font></u><b><br>"
							else msg+="[f],"
						VillageDefenders+="[usr.Village]"
						world<<"[msg]"
					else
						var/msg="<br><center><font color=red size=4><u><b>[usr.Village] has joined the War to help "
						var/amount=0
						for(var/f in VillageAttackers)
							amount++
							if(VillageAttackers.len==amount) msg+=" and [f].</font></u><b><br>"
							else msg+="[f],"
						VillageAttackers+="[usr.Village]"
						world<<"[msg]"
				else
					var/msg="<br><center><font color=red size=4><u><b>[usr.Village] has declared War on [input1]</font></u><b><br>"
					VillageAttackers+="[usr.Village]"
					VillageDefenders+="[input1]"
					world<<"[msg]"
				usr.choosing=0




var
	warring=0
mob/var/inthewar=0
