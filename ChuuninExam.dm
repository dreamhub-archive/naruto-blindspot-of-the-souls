var
	Chuunintime
	Chuuninexam
mob/var
	tmp/finals=0
	jounin=0
	missingnin=0
mob/owner
	verb
mob/var/tmp
	testing=0
	cantest=1
var
	Bmission=1
obj/GT2
	chuunintest
	name = "Chuunin Test"
	icon = 'Test.dmi'
	verb
		TakeTest()
			set src in oview(1)
			if(Chuunintime&&usr.cantest&&usr.rank=="Genin")
				usr.testing=1
				usr.cantest=0
				switch(input("What is the lowest ranked missions?","Lowest Mission Rank",) in list("Rank D","Rank C","Rank B","Rank A","Rank S"))
					if("Rank D")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What is the highest ranked missions?","Highest Mission Rank",) in list("Rank D","Rank C","Rank B","Rank A","Rank S"))
					if("Rank S")
						usr.points += 1
					else
						usr.points += 0
				switch(input("Who Does Naruto Have a crush on?","Cherry Blossoms",) in list("Chiyo","Sasori","Akatsuki","Sakura","No One"))
					if("Sakura")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What category does Lotus fall under?","Lotus",) in list("Ninjutsu","Doujutsu","Taijutsu","Genjutsu","Kinjutsu"))
					if("Taijutsu")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What are the clan abilities of the Yamanaka clan?","Yamanaka",) in list("Precise Target Hitters","Increase Body Size","Freeze The Enemy","Mind Transfer"))
					if("Mind Transfer")
						usr.points += 1
					else
						usr.points += 0
				switch(input("Who is Hinata's younger sister?","Younger Sister",) in list("Hiashi","Neji","Hizashi","Kurenai","Hanabi"))
					if("Hanabi")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What does Hokage stand for?","Hokage",) in list("Fire Emperor","Head Ruler","Fire Shadow","Head Honcho","Fire Guardian"))
					if("Fire Shadow")
						usr.points += 1
					else
						usr.points += 0
				switch(input("Name a Byakugan ability","Hyuga",) in list("See people among Bunshins","Sight of Opponents Chakra flow","Eyes pop out","Strength","Agility"))
					if("Sight of Opponents Chakra flow")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What type of Ninja is Akasuna no Sasori?","Sasori",) in list("Puppet","Medical","Fan","Sound"))
					if("Puppet")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What are the Kaguya clan known for?","Kaguya",) in list("Katon Goukakyuu No Jutsu","Hakke","Tsuuga","5 Dances","Their size"))
					if("5 Dances")
						usr.points+= 1
					else
						usr.points += 0
				switch(input("What is/are the main accessory(ies) of a Ninja?","Accessory",) in list("Kunai","Shuriken","Their Villages Forehead Protector","All of the Above"))
					if("All of the Above")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What is Naruto's signature jutsu?","Mastered",) in list("Bunshin","Chidori","Kyuubi","All of the Above"))
					if("Bunshin")
						usr.points += 1
					else
						usr.points += 0
				switch(input("Who is True leader of Akatsuki?",) in list("Tobi","Pain","Obito","Madara"))
					if("Pain")
						usr.points += 1
					else
						usr.points += 0
				switch(input("How many missions have Naruto been in","Naruto's Missions",) in list("12","14","16","24"))
					if("16")
						usr.points += 1
					else
						usr.points += 0
				switch(input("IF You Get 9 out of 10 right do you pass or fail","?",) in list("Pass","Fail","Log off and retake","Complain"))
					if("Pass")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What does the symbol on Gaara's head stand for","???",) in list("Love","Hate","Evil","Doujutsu"))
					if("Love")
						usr.points += 1
					else
						usr.points += 0
				switch(input("Who if the Owner of This Game","True Owner!",) in list("GokuDeath","Kichi","Grim Reaper","KylesReaper"))
					if("GokuDeath")
						usr.points += 1
					else
						usr.points += 0
				switch(input("If You get all 20 correct would u get Auto Chuunin","I wonder",) in list("True","False","No one knows"))
					if("No one knows")
						usr.points += 1
					else
						usr.points += 0
				switch(input("What is The Duty of an ANBU","Something to do with Village or Kage",) in list("Protect the Kage","Fight The Kage","No one knows","Protect their Village"))
					if("Protect their Village")
						usr.points += 1
					else
						usr.points += 0
				if(usr.points>=14&&Chuunintime)
					usr.testing=0
					usr.loc=locate(38,3,8)
					usr<<output("You have passed the first part of the exam! Please make your way to the arena and form a line below the Exam host","chat")
					world<<output("[usr] Has completed the Chuunin test with a score of [usr.points]","chat")
					return
				else
					usr<<output("You have failed, Try again next time.","chat")
					world<<output("[usr] Has failed the Chuunin test with a score of [usr.points]","chat")
					return
			else
				usr<<"You must wait for the Exam to start."
				return



obj
	earthscroll
		name = "Scroll Of Earth"
		icon = 'scroll.dmi'
		icon_state = "15"
		verb
			Get()
				set src in oview(1)
				if(usr.earthscroll >= 1)
					usr<<"You already have this scroll"
				else
					usr<<"You picked up a [src]"
					usr.earthscroll = 1
			 	del(src)
			Drop()
				src.loc=locate(usr.x,usr.y-1,usr.z)
			Destroy()
			 set hidden = 1
			 del(src)
obj
	heavenscroll
		name = "Scroll Of Heaven"
		icon = 'scroll.dmi'
		icon_state = "16"
		verb
			Get()
				set src in oview(1)
				if(usr.heavenscroll >= 1)
					usr<<"You already have this scroll"
				else
					usr<<"You picked up a [src]"
					usr.heavenscroll = 1
			 	del(src)
			Drop()
				src.loc=locate(usr.x,usr.y-1,usr.z)
			Destroy()
			 set hidden = 1
			 del(src)