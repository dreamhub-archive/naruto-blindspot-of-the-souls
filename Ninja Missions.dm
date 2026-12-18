mob/var
	tmp/inmission=0
	amission=0
	tmp/roguekills=0
var
	peoplein=0
obj
	Weed
		icon = 'weed.dmi'
		verb
			Pick()
				set src in oview(1)
				var/place = src.loc
				usr<<"<font face=verdana>You picked up a [src]"
				usr.picked += 1
				src.loc = usr
				spawn(600)
					var/obj/Weed/W = new/obj/Weed
					W.loc = place
obj
	Hidden_Scroll
		icon = 'scroll.dmi'
		icon_state="1"
		verb
			Get()
				set src in oview(1)
				if(usr.gotscroll)
					usr<<"You already have it!"
					return
				var/place = src.loc
				usr<<"<font face=verdana>You picked up the [src]"
				usr.gotscroll = 1
				src.loc = usr
				spawn(600)
					var/obj/Hidden_Scroll/H = new/obj/Hidden_Scroll
					H.loc = place

mob/MissionJounin
	icon = 'APCs.dmi'
	icon_state="Mission Jounin"
	health = 99999999999999999999999999999999999999999999999999999999999999999999999999999999999
	human = 0
	verb
		Talk()
			set src in oview(3)
			set category ="Mission"
			if(usr.Village == "None"||usr.Village == "Missing"||usr.Village == "Sound Organization"||usr.Village == "Spawn Four of the Devil"||usr.Village == "Hawk"||usr.Village == "Hebi"||usr.Village == "Akatsuki")
				usr<<"You are a missing-nin please leave!"
				return
			switch(input("Would You Like A Mission?", text) in list ("D","C","B","A","S"))
				if("D")
					switch(input("Which D Rank Mission?", text) in list ("D1",""))
						if("D1")
							if(usr.rank == "Student")
								usr<<"You must be atleast a genin to do a D rank mission."
								return
							else
								if(usr.picked <= 0)
									usr.picked = 0
									usr<<"<b><font face=verdana>There a lot of troublesome weeds lingering around tripping people walking by, Please pick as many as you can ans you'll be rewarded for how many you pick."
								else
									usr.Ryo += usr.picked * 3
									usr.picked = 0
									usr.dmission+=1
									for(var/obj/Weed/W in usr.contents)
										del(W)
				if("C")
					switch(input("Which C Rank Mission?", text) in list ("C1",""))
						if("C1")
							if(usr.rank == "Student"||usr.rank=="Genin")
								usr<<"You must be atleast a Chuunin to do a C rank mission."
							else
								if(usr.gotscroll <= 0)
									usr.gotscroll = 0
									usr<<"<b><font face=verdana>There is a stolen scroll located in the Hidden Village of Rain, Defeat the guards and bring the scroll back in one piece for a reward."
								else
									usr.Ryo += 5000
									usr<<"<b><font face=verdana>Good job, I will now send the scroll back to lord Hokage."
									usr.gotscroll = 0
									usr.cmission+=1
									for(var/obj/Hidden_Scroll/HS in usr.contents)
										del(HS)
				if("B")
					switch(input("Which B Rank Mission?", text) in list ("B1",""))
						if("B1")
							if(usr.rank == "Student"||usr.rank=="Genin")
								usr<<"This mission is only for Chuunin or higher"
								return
							else if(usr.roguekills<=0)
								switch(input("You will embark on your mission, Sure you wish to leave so soon?", text) in list ("Yes","No"))
									if("Yes")
										usr<<"Objective: Rogue Ninja have been terrizing the village, Please seek out and eliminate them."
										return
									else
										return
							else
								usr<<"Lord Hokage is pleased with your performance, Good work."
								usr.bmission+=1
								usr.Ryo+=usr.roguekills*200
								usr.roguekills=0
								return
				if("A")
					switch(input("Which A Rank Mission?", text) in list ("A1",""))
						if("A1")
							if(usr.rank == "Student"||usr.rank=="Genin"||usr.rank=="Chuunin")
								usr<<"This mission is only for Jounin or higher"
								return
							else if(usr.Mnin >=400&&usr.Mgen>=400&&usr.Mtai>=400&&!usr.FinishedA1)
								switch(input("You will embark on your mission, Sure you wish to leave so soon?", text) in list ("Yes","No"))
									if("Yes")
										usr.inmission=1
										usr.currentquest = "Kill Orochimaru"
										usr<<"Objective: Detect The Sound Organization leader and retrieve information on his where abouts."
										usr.verbs += new /mob/mission/verb/Escape()
										sleep(60000)
										if(usr&&usr.inmission)
											usr<<"Sorry, You have run out of time, Lord Hokage has gotton impatient, Please return and try again next time!"
											usr.inmission=0
											usr.verbs -= new /mob/mission/verb/Escape()
											usr.verbs -= new /mob/mission/verb/Escape()
											usr.verbs -= new /mob/mission/verb/Escape()
											return
									else
										return
							else
								usr<<"You aren't qualified for this mission. Need to train some more."
								return
				if("S")
					switch(input("Which S Rank Mission?", text) in list ("S1","S2","S3",""))
						if("S1")
							if(usr.rank == "Student"||usr.rank=="Genin"||usr.rank=="Chuunin")
								usr<<"This mission is only for Jounin or higher"
								return
							else if(usr.Mnin >=400&&usr.Mgen>=400&&usr.Mtai>=400&&!usr.FinishedS1)
								switch(input("You will embark on your mission, Sure you wish to leave so soon?", text) in list ("Yes","No"))
									if("Yes")
										usr.questS1=1
										usr.currentquest = "Kill Dosu Kinuta"
										usr<<"Objective: Hunt down and kill Dosu Kinuta he is east of Leaf."
									else
										return
							else
								usr<<"You aren't qualified for this mission. Need to train some more."
								return
						if("S2")
							if(usr.rank == "Student"||usr.rank=="Genin"||usr.rank=="Chuunin")
								usr<<"This mission is only for Jounin or higher"
								return
							else if(usr.Mnin >=400&&usr.Mgen>=400&&usr.Mtai>=400&&!usr.FinishedS2)
								switch(input("You will embark on your mission, Sure you wish to leave so soon?", text) in list ("Yes","No"))
									if("Yes")
										usr.questS2=1
										usr.loc = locate(342,3,3)
										usr.currentquest = "Kill Curse Sealed Sasuke"
										usr<<"Objective: Make it through the Sound 5 and Kill Curse Sealed Sasuke."
									else
										return
							else
								usr<<"You aren't qualified for this mission. Need to train some more."
								return
						if("S3")
							if(usr.rank == "Student"||usr.rank=="Genin"||usr.rank=="Chuunin"||usr.rank=="Jounin")
								usr<<"This mission is only for ANBU or higher"
								return
							else if(usr.Mnin >=400&&usr.Mgen>=400&&usr.Mtai>=400&&!usr.FinishedS3)
								switch(input("You will embark on your mission, Sure you wish to leave so soon?", text) in list ("Yes","No"))
									if("Yes")
										usr.questS3=1
										usr.currentquest = "Kill Tobi(Madara)"
										usr<<"Objective: Theres word going around that people have seen Tobi(Madara) Uchiha near a cave West of here I want you to go and investigate be careful!"
									else
										return
							else
								usr<<"You aren't qualified for this mission. Need to train some more."
								return
mob/mission/verb/Escape()
	set category="Mission"
	usr.inmission=0
	usr.verbs -= new /mob/mission/verb/Escape()
	usr.verbs -= new /mob/mission/verb/Escape()
	usr.verbs -= new /mob/mission/verb/Escape()
	usr.verbs -= new /mob/mission/verb/Escape()