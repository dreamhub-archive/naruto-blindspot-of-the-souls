mob
	verb
		Send_File(mob/m in view(usr),F as file)

			switch(alert(m,"[usr] is trying to send you [F].  Do you accept the file?","**File Transfer**","Yes","No"))
				if("Yes")
					alert(usr,"[m] accepted the file","**File Accepted**")
					m<<ftp(F)
				if("No")
					alert(usr,"[m] declined the file","**File Declined**")

var
	Bugs = null//The var for the logging
	Sug = null

mob
	verb
		Villagewho()

			usr<<"<font color=blue>Online [usr.Village] Village Members -"
			for(var/mob/M in world)
				if(M.Village == usr.Village){usr<<"<font color=green>[M]"}

mob/verb
	FixOverlays()
		set category="Commands"
		usr.overlays=null
		usr.underlays=null
		usr.icon = usr.Oicon
		usr.<<"Your Overlay has been fixed."
mob/verb
	CheckRyo()
		set category="Commands"
		usr<<" You currently have [Ryo]$ on you"
		usr<<" You have [usr.goldinbank]$ in the bank"
var
	Ryo=0
mob/verb
	Give_Cash(mob/M in oview(5))
		var/give = input("How much Ryo do you wish to give [M]?")as num
		if(M==usr)
			usr<<"You cannot do that"
			return
		if(M.client)
			if(give>usr.Ryo)
				usr<<"You don't have that much to give"
				return
			if(give<=0)
				usr<<"You cannot do that."
				return
			if(usr.client.key == M.client.key)
				usr<<"Nice try, Cannot give Ryo to yourself."
				M<<"Nice try, Cannot give Ryo to yourself."
				return
			if(give<usr.Ryo)
				usr.Ryo-=give
				M.Ryo+=give
				usr<<"Successful transaction"
				M<<"[usr] gives you [give] Ryo"
				give=0
			return
var
	inwar = 0
	war1 = 0
	war2 = 0
	enemy = ""
	alli = ""
proc
	cuttext(msg as text)
		if(msg)
			if(length(msg)>400)
				msg = copytext(msg,1,400) + "...."
		return msg

mob
	verb
		StatsTab()
			set category="Commands"
			set name = "Stats Tab"
			if(usr.show_stats_tab==0)
				usr.show_stats_tab=1
			else
				usr.show_stats_tab=0

mob
	verb
		UsesTab()
			set category="Commands"
			set name = "Uses Tab"
			if(usr.show_jutsu_tab==0)
				usr.show_jutsu_tab=1
			else
				usr.show_jutsu_tab=0

mob
	verb
		BountyTab()
			set category="Commands"
			set name = "Bounty Tab"
			if(usr.show_bounty_tab==0)
				usr.show_bounty_tab=1
			else
				usr.show_bounty_tab=0

mob
	verb
		Waterwalk()
			set category="Taijutsu"
			set name = "Water Walk"
			if(usr.waterwalk==0||usr.waterwalk==null)
				usr.waterwalk=1
				usr<<"You are now able to walk on water"
			else
				usr.waterwalk=0
				usr<<"You are now incapable of walking on water"

mob
	verb
		GoAFK()
			set name = "AFK"
			if(src.AFK)
				world << "[src] Is Back."
				src.AFK = 0
				src.Frozen = 0
				src.firing = 0
				src.immortal = 0
				src.immortal = 0
				src.immortal = 0
				src.overlays -= 'AFK.dmi'
			else
				world << "[src] Is Now AFK."
				src.AFK = 1
				src.Frozen = 1
				src.firing = 1
				src.immortal = 1
				src.overlays += 'AFK.dmi'

mob/verb/Help()

	set name ="Options"
	switch(input("What do you need?","Options",) in list("Rules","Credits","Training","Fix Me!","Huds","Cancel"))
		if("Rules")
			usr.PlayerRulesSpawn()
		if("Training")
			switch(input("What do you need help on?","Help",) in list("Ninjutsu","Genjutsu","Taijutsu","Cancel"))
				if("Ninjutsu")
					usr.Ninjutsu()
				if("Genjutsu")
					usr.Genjutsu()
				if("Taijutsu")
					usr.Taijutsu()
		if("Credits")
			usr.Credits()
		if("Fix Me!")
			switch(input("What do you need to be Fixed?","Help",) in list("Black Screen!","Cancel"))
				if("Black Screen!")
					if(usr.loc==null)
						usr.loc=locate(6,29,2)
						usr<<"Fixed"
					else
						usr<< "You don't have a Black Screen"
		if("Huds")
			switch(input("Do you want to turn on/off the Menus in your game screen","Menus Options",) in list("ON","OFF"))
				if("ON")
					if(usr.menus==1)
						alert("Sorry it´s already on...")
						return
					usr.menus=1
					usr.menu()
				if("OFF")
					if(usr.menus==0)
						alert("Sorry it´s already off...")
						return
					usr.menus=0
					usr.menu2()
		if("Screen Size")
			alert("Your current view is [client.view]. The default view is 5.")//**NOTE**:'5' is the closest to the default view as you can get, IF you don't want to get into fractions.
			switch(input("What Screen size do you want?","Choose your screen size!",) in list("1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","Cancel"))
				if("1")
					if(client.view == 1)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 1
						usr.view=1
				if("2")
					if(client.view == 2)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 2
						usr.view=2
				if("3")
					if(client.view == 3)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 3
						usr.view=3
				if("4")
					if(client.view == 4)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 4
						usr.view=4
				if("5")
					if(client.view == 5)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 5
						usr.view=5
				if("6")
					if(client.view == 6)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 6
						usr.view=6
				if("7")
					if(client.view == 7)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 7
						usr.view=7
				if("8")
					if(client.view == 8)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 8
						usr.view=8
				if("9")
					if(client.view == 9)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 9
						usr.view=9
				if("10")
					if(client.view == 10)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 10
						usr.view=10
				if("11")
					if(client.view == 11)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 11
						usr.view=11
				if("12")
					if(client.view == 12)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 12
						usr.view=12
				if("13")
					if(client.view == 13)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 13
						usr.view=13
				if("14")
					if(client.view == 14)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 14
						usr.view=14
				if("15")
					if(client.view == 15)
						usr << "You are on this size ([client.view]) already..."
					else
						client.view = 15
						usr.view=15
				if("Cancel")
					return
		if("Go AFK")
			if(src.AFK)
				world << "[src] Is Back."
				src.AFK = 0
				src.Frozen = 0
				src.firing = 0
				src.health = src.maxhealth
				src.overlays -= 'AFK.dmi'
			else
				world << "[src] Is Now AFK."
				src.AFK = 1
				src.Frozen = 1
				src.firing = 1
				src.health = 9.99999e+999
				src.overlays += 'AFK.dmi'
//--------------------------------------------------------------------------------------------------------
mob/proc/Credits()
	var/credittext = {"
		<html>
		<head>
		<title>Naruto: Life of a Shinobi</title>
		</head>
		<body bgcolor=#000000 text=#DDDDDD>
		<center><h2>Naruto:Life of a Shinobi</h2></center><hr>
		<p><strong>Owners:</strong> Hokage Yondaime / Duragon / <br>
		<strong>Old Owners:</strong> Axerob/Bustercannon/Acryptid<br>
		<p>
		<br>
		</body>
		</html>
		"}
	usr << browse(credittext)
//--------------------------------------------------------------------------------------------------------
mob/proc/Taijutsu()
	var/helptext = {"
		<html>
		<STYLE>BODY {font-family: Verdana}</STYLE>
		<head>
		<title>Training</title>
		</head>
		<body bgcolor=#f5f5f5 text=#000000>
		<center><h2>Taijutsu</h2></center><hr>
		<p><strong>Logs:</strong> Logs are scattered about, You lose Stamina per log hit and gain Taijutsu randomly, New! - Shuriken Senbon and Kunai can be thrown at logs as a Taijutsu and Ninjutsu training method, Also to increase your Shuriken Skill ,Kunai skill and Senbon Skill to learn a Jutsu for that weapon.<br>
		<strong>Mountain Climbing:</strong> This is a form of Stamina and Taijutsu training.<br>
		<strong>Level Up:</strong> Trains All Stats a bit.<br>
		<p>
		<br>
		</body>
		</html>
		"}
	usr << browse(helptext)
//--------------------------------------------------------------------------------------------------------
mob/proc/Genjutsu()
	var/helptext = {"
		<html>
		<STYLE>BODY {font-family: Verdana}</STYLE>
		<head>
		<title>Training</title>
		</head>
		<body bgcolor=#f5f5f5 text=#000000>
		<center><h2>Genjutsu</h2></center><hr>
		<p><strong>Using your Genjutsu Jutsus:</strong> Easy gaining of Genjutsu would be solid use of Genjutsu Jutsus.<br>
		<strong>Level Up:</strong> Trains All Stats a bit.<br>
		<p>
		<br>
		</body>
		</html>
		"}
	usr << browse(helptext)
//--------------------------------------------------------------------------------------------------------
mob/proc/Ninjutsu()
	var/helptext = {"
		<html>
		<STYLE>BODY {font-family: Verdana}</STYLE>
		<head>
		<title>Training</title>
		</head>
		<body bgcolor=#f5f5f5 text=#000000>
		<center><h2>Ninjutsu</h2></center><hr>
		<p><strong>Using your Ninjutsu Jutsus:</strong> Easy gaining of Ninjutsu would be solid use of Ninjutsu Jutsus.  New! - Shuriken and Kunai Senbon can be thrown at logs as a Taijutsu and Ninjutsu training method, Also to increase your Shuriken Skill or Kunai skill Senbon Skill to learn a Jutsu for that weapon.<br>
		<strong>Level Up:</strong> Trains All Stats a bit.<br>
		<p>
		<br>
		</body>
		</html>
		"}
	usr << browse(helptext)
//--------------------------------------------------------------------------------------------------------
mob/proc/Techniques()
	var/helptext = {"
		<html>
		<STYLE>BODY {font-family: Verdana;font-size: 10px}</STYLE>
		<head>
		<BODY>
		<title>Techniques</title>
		</head>
		<body bgcolor=#000000 text=#f5f5f5>
		<center><h2>Techniques<br></h2>
		<p>(A new Jutsu is triggered by talkin to a Leveling Up if you have the required Nin, Gen, and Tai And Note: If I a Jutsu is hidden, Don't go asking for the requirement.) Clans:<br>

		<center><h2>Uchiha Info-</h2>

		Katon Goukakyuu No Jutsu - 300 Ninjutsu<br>
		Katon Housenka No Jutsu - 400 Ninjutsu<br>
		Katon Ryuuka No Jutsu - 500 Ninjutsu<br>
		Katon Karyuu Endan - 600 Ninjutsu<br>
		Sharingan - 50 Level<br>
		Sharingan level 2 - Hidden Level<br>
		Sharingan level 3 - Hidden<br>
		Mangekyou Sharingan - Hidden<br>
		Eternal MS - Hidden<br>

		<center><h2>Hyuga Info-<br></h2>

		Jyuuken - 200 Taijutsu, Talk to Neji in Hyuga house.<br>
		Hakke Kuushou - 500 Taijutsu<br>
		Hakkeshou Kaiten - 500 Ninjutsu<br>
		Byakugan - 50 Level<br>
		Hakke Rokujuu Yonshou - Hidden<br>
		Byakugan 2 - Hidden<br>
		Hakke Hyaku Nijuha Chishou - Hidden<br>

		<center><h2>Haku Info-<br></h2>

		Sensatsu Suishou - 50 Nin+Tai<br>
		Kirigakure - 100 Ninjutsu<br>
		Makyou Hyoushou - Hidden<br>

		<center><h2>Akimichi Info-<br></h2>

		Baika No Jutsu - 60 Ninjutsu<br>
		Nikudan Sensha - 100 Taijutsu<br>
		Nikudan Hari Sensha - 300 Taijutsu<br>
		Bubun Baika No Jutsu - Hidden<br>

		<center><h2>Nara Info-<br></h2>

		Kage Shibari No Jutsu - 100 Genjutsu<br>
		Kage Kubi Shibaru - 350 Genjutsu, 400 Ninjutsu<br>

		<center><h2>Kaguya-<br></h2>

		Yanagi No Mai(Dance one) - 60 Taijutsu<br>
		Tsubaki No Mai(Dance two) - 150 Taijutsu<br>
		Karamatsu No Mai(Dance three) - 300 Taijutsu<br>
		Teshi Sendan - 180 Taijutsu, 100 Ninjutsu<br>
		Tessenka No Mai(Dance four) - Hidden<br>
		Sawarabi No Mai(Dance five) - Hidden<br>

		<center><h2>Aburame Info-<br></h2>

		Summon Konchuu - 30 Ninjutsu<br>
		Place Konchuu - 30 Ninjutsu<br>
		Destroy Konchuu - 30 Ninjutsu<br>
		Exploding Konchuu - 200 Nin+Gen<br>
		Kekkai Bunshin No Jutsu - Hidden<br>

		<center><h2>Inuzuka Info-<br></h2>

		Juujin Bunshin No Jutsu <br>
		Tsuuga - 100 Taijutsu<br>
		Gatsuuga - 300 Taijutsu<br>
		Soutourou - 300 Nin+Tai<br>
		Garouga - Hidden<br>

		<center><h2>Rock Lee-<br></h2>

		Konoha Renpuu - 50 Taijutsu<br>
		Konoha Senpuu - 100 Taijutsu<br>
		Omote Renge - 300 Taijutsu<br>
		Ura Renge - 400 Taijutsu<br>
		Lotus - Hidden<br>
		Konoha Genuriki Senpuu - Hidden<br>

		<center><h2>Gaara-<br></h2>

		Suna Shuriken - 60 Ninjutsu<br>
		Suna Shushin - 30 Kawarimi Uses, 100 Ninjutsu<br>
		Sand Sphere - 300 Ninjutsu<br>
		Suna Bunshin No Jutsu - 200 Ninjutsu<br>
		Sabaku Kyuu - Hidden<br>
		Sabaku Sousou - Hidden<br>

		<center><h2>Village:<br></h2>

		Leaf-<br>

		Katon Goukakyuu No Jutsu - 300 Ninjutsu<br>
		Katon Housenka No Jutsu - 400 Ninjutsu<br>
		Katon Karyuu Endan - Hidden<br></h2>

		Mist, Rain, Waterfall-<br>

		Suiton Suiryuudan No Jutsu - 300 Ninjutsu<br>
		Suiton Daibakufu No Jutsu - 400 Ninjutsu<br>
		Suiton Suikoudan No Jutsu - Hidden<br>

		Earth-<br>

		Doton Doryo Dango - 300 Taijutsu<br>
		Doton Doryuuheki - 400 Taijutsu<br>
		Doton Doryuudan - Hidden<br>

		Sand-<br>

		Fuuton Kaze Dangan No Jutsu - 300 Ninjutsu<br>
		Fuuton Renkuudan No Jutsu - 400 Ninjutsu<br>
		Fuuton Daitoppa No Jutsu - Hidden<br>

		Cloud-<br>

		Raikyuu No Jutsu - 300 Ninjutsu<br>
		Rairyuu No Tatsumaki - 400 Ninjutsu<br>
		Ikazuchi No Kiba - Hidden<br>

		Everyone-<br>

		Sennen Goroshi - 50 Taijutsu<br>
		Kage Shuriken No Jutsu - 10 Shuriken Skill<br>
		Shuriken Melee - 30 shuriken melee<br>
		Shushin No Jutsu - 100 Kawarimi Uses, 100 Ninjutsu<br>
		Mei Mei No Jutsu - 100 Henge Uses, 100 Genjutsu<br>
		<p>
		<br>
		</body>
		</html>
		"}
	usr << browse(helptext)
//--------------------------------------------------------------------------------------------------------
mob
	proc
		WATER()
			if(src.onwater)
				var/tc = rand(1,4)
				src.used=tc
				if(src.ChakraC <= 99)
					if(used >= 3)
						if(src.chakra < src.used)
							src.health -= src.used
							var/random = rand(1,10)
							if(random==3)
								src<<"Your chakra raised!"
								src.Mchakra += rand(2,5)
							var/random2=rand(1,8)
							if(random2==1||random2==3)
								var/random3=rand(1,10)
								if(random3==2)
									src<<"<font size=1><font name=courier new><font color=green>You control your chakra better!"
									src.ChakraC+=1
							src << "[src.used]/3 Chakra converted..."
							if(src.health<=0)
								src.DeathCheck6(src)
								src.onwater = 0
								return
						else
							src << "[src.used]/3 Chakra converted..."
							src.chakra -= src.used
					if(src.used < 3)
						if(src.chakra<src.used)
							if(src.chakra<src.used)
								src.health -= src.used
								if(src.health<=0)
									src.DeathCheck6(src)
								src << "[src.used]/3 Chakra converted..."
							else
								src.chakra -= 1
								src << "[src.used]/3 Chakra converted..."
				if(src.ChakraC >= 100)
					if(src.chakra >= 3)
						src.chakra -= 3
						var/random = rand(1,10)
						if(random==3)
							src<<"Your chakra raised!"
							src.Mchakra += rand(2,5)
							if(src.health <= 0)
								src.DeathCheck6(src)
								src.onwater = 0
								return
					else
						src.health -= 3
						var/random = rand(1,10)
						if(random==3)
							src<<"Your chakra raised!"
							src.Mchakra += rand(2,5)
							src << "3/3 Chakra converted..."
							if(src.health<=0)
								src.DeathCheck6(src)
								src.onwater = 0
								return
var
	worldC=1
mob/var/OOC=0
var/World_Mute=0
mob/verb/OOC(msg as text)

	set desc = "Say something to everyone in the game"
	var/list/L
	L = list("font size","font color")
	for(var/H in L)
		if(findtext(msg,H))
			alert("No HTML in text!")
			return
	if(!usr.OOC)
		alert("You are muted!")
		return
	if(World_Mute)
		src << "The world is Muted!"
		return
	if(!worldC)
		alert("An admin has turned off world chat.")
		return
	if(length(msg) >= 400)
		alert("Message is too long")
		return
	if(filter_(msg,tags) == TRUE)	 //if the msg has profanity in it
		usr.html() // call the proc
		return
	if(filter_(msg,profane) == TRUE)	 //if the msg has profanity in it
		usr.profane() // call the proc
		return //stop it from sending
	if(filter_(msg,bannedwords) == TRUE) // if the msg has banned words in it
		usr.bannedwords() //call the proc
		return
	else //if it checks out
		if(spamcheck == TRUE)//if the player is spamming
			usr << "Spam rate exceeded please wait a moment and try again!"//tell him to wait for a second
			return //stop it from sending
		else//if the message is ok to send
			usr.spamcheck()//check for spam
			msg=cuttext(msg)
			if(log)//if logging is turned on
				text2file("(((((OOC)))))[time2text(world.realtime)]:[usr] says, [msg]","log.txt") // add it to the log
	for(var/mob/M in world)
		if(M.OOC)
			M <<output("<font size=1><font face=verdana><B><font color=purple>([usr.guild_name_html]){[usr.Village]}-{[usr.Clan]}-[usr.Rank2]-{[usr]}<font color=red>: [msg]","Chat")
			if(M.checking == 1)
				src << "you have been verified as active"
				src.checking = 0
mob/verb/VillageSay(msg as text)

	set desc = "Say something to everyone in your village"
	var/list/L
	L = list("font size","font color")
	for(var/H in L)
		if(findtext(msg,H))
			alert("No HTML in text!")
			return
	if(!usr.OOC)
		alert("You are muted!")
		return
	if(length(msg) >= 400)
		alert("Message is too long")
		return
	for(var/mob/M in world)
		if(usr.Village == M.Village)
			M <<output( "<font size=1><font face=verdana><B><font color=white>(Village Say)([usr.Clan]}-[usr]<font color=yellow>: [msg]","chat")
mob
	verb
		Say(msg as text)

			if(!usr.OOC)
				return
			if(usr.testing)
				usr<<"Not right now!"
				return
			if(filter_(msg,tags) == TRUE)	 //if the msg has profanity in it
				usr.html() // call the proc
				return
			if(filter_(msg,profane) == TRUE)	 //if the msg has profanity in it
				usr.profane() // call the proc
				return //stop it from sending
			if(filter_(msg,bannedwords) == TRUE) // if the msg has banned words in it
				usr.bannedwords() //call the proc
				return
			else //if it checks out
				if(spamcheck == TRUE)//if the player is spamming
					usr << "Spam rate exceeded please wait a moment and try again!"//tell him to wait for a second
					return //stop it from sending
				else//if the message is ok to send
					usr.spamcheck()//check for spam
					msg=cuttext(msg)
					view(usr) << output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: [msg]","chat")
					if(log)//if logging is turned on
						text2file("[time2text(world.realtime)]:[usr] says, [msg]","log.txt") // add it to the log
					for(var/mob/M in oview(usr))
						if(M.isGedouRinneTensei)
							for(var/mob/GedouJutsu/GedouBody/G)
								G.owner<< output("<font size=1><font face=verdana><b><font color=white>[usr]<font color=green> Says: [msg]","chat")

mob
	verb
		Emote(msg as text)

			if(!usr.OOC)
				return
			if(!worldC)
				return
			if(usr.testing)
				usr<<"Not right now!"
				return
			if(filter_(msg,tags) == TRUE)	 //if the msg has profanity in it
				usr.html() // call the proc
				return
			if(filter_(msg,profane) == TRUE)	 //if the msg has profanity in it
				usr.profane() // call the proc
				return //stop it from sending
			if(filter_(msg,bannedwords) == TRUE) // if the msg has banned words in it
				usr.bannedwords() //call the proc
				return
			else //if it checks out
				if(spamcheck == TRUE)//if the player is spamming
					usr << "Spam rate exceeded please wait a moment and try again!"//tell him to wait for a second
					return //stop it from sending
				else//if the message is ok to send
					usr.spamcheck()//check for spam
					msg=cuttext(msg)
					view(usr) << "<font color=yellow>*<font color=red> [usr] [msg] <font color=yellow>*"
					if(log)//if logging is turned on
						text2file("[time2text(world.realtime)]:[usr] says, [msg]","log.txt") // add it to the log
mob/var/wartoggle=1
mob
	verb
		War_Toggle()
			set hidden =1

			if(usr.wartoggle)
				usr.wartoggle=0
				usr<<"You turn off village warring"
			else
				usr.wartoggle=1
				usr<<"You turn on village warring"

var/motd={"
	<html>
	<title>Motd</title>
	<body>
	<STYLE>BODY{background-color: black; color:white}</STYLE>
	<table cellpadding="0" cellspacing="0" border="0" align="center">
	<td>
	<center><u><font size=4><font color=red>Naruto Life Of a Shinobi</center></u></font></font size><p>

	[motdmessage]<p>
	</td>
	</table>
	</body>
	</html>
	"}

proc
	info()

var/motdmessage={"
<center>
Welcome to NBSOTS .<p>

* Save before you logout. *
</center>
"}


mob
	verb
		Challenge(mob/M in world)
			set category = "Commands"
			set name = "ARENA-Challenge"
			if (M.Village=="")
				usr << "You cannot challenge a NPC!"
				return
			if(M == usr)
				usr<<"You can not challenge yourself."
				return
			if(usr.jailed==1)
				usr<<"Not while your jailed."
				return
			else
				usr.challenge = 1
				M.challenged = 1
				world << "<b>Arena:</b>[M] has been challenged by [usr]! You have 1 minute to respond!"
				sleep(600)
				M<<"Chicken"
				usr<<"They chickened out."
				M.challenged = 0
				usr.challenge = 0


		Accept(mob/M in world)
			set category = "Commands"
			set name = "ARENA-Accept"
			if(M == usr)
				usr<<"You can not challenge yourself."
				return
			if(usr.jailed==1)
				usr<<"Not while your jailed."
				return
			if(M.challenge == 1)
				if(usr.challenged == 1)
					world << "<b>Arena:</b>[usr] has accepted [M]'s challenge!"
					M.loc = locate(109,231,3)
					usr.loc = locate(68,231,3)
					M.challenged = 0
					usr.challenge = 0
				else
					usr << "They have not challenged you!"
			else
				usr << "They have not challenged you!"


		Decline(mob/M in world)
			set category = "Commands"
			set name = "ARENA-Decline"
			if(M.challenge == 1)
				if(usr.challenged == 1)
					world << "<b>Arena:</b>[usr] has declined [M]'s challenge!"
					usr.challenged = 0
					M.challenge = 0
				else
					usr << "They have not challenged you!"
			else
				usr << "They have not challenged you!"

mob
	verb
		GM_Help()
		 switch(input("This will send an alert to all GMs, if you use this verb without reason you will be punished. Are you sure you want to use this verb?", text) in list ("Yes","No"))
		  if("Yes")
		   var/msg=input("What do you want to say?","Alert")as text
		   for(var/mob/M in world)
		    if(M.GM)
		     M << "<b><font color = lime>ALERT: [usr] has alerted us and the reason is [msg]!"




world
	proc
		AFKcheck()
			set background = 1
			vara
				spawn(7200)
					world << "<center><b><font size = 3><font color = lime>AFK check, please say something in OOC in the next minute!"
					AFKcheckin = 1
					for(var/mob/M in world)
						if(M.client)
							M.checking = 1
					spawn(500)
					world << "<center><b><font size = 3><font color = lime>You have 10 seconds to say something on the OOC!"
					spawn(600)
						AFKcheckin = 0
						for(var/mob/M in world)
							if(M.checking == 1)
								del M.client
					spawn(30000)
					goto vara

mob
	var/tmp
var
 AFKcheckin = 0

mob
 var
  tmp/checking = 0

mob
	var
		tmp/tourny = 0

var/tournament = 0




mob/Tournament
	verb
		Enter_Tournament()
			set category = "Tournament"
			set name = "Enter Tournament"
			if(usr.tourny == 1)
				usr<<"<font color=white><b><u>Your already in the tournament!</font></b></u>"
				return
			else
				usr.loc=locate(116,116,2)
				usr.tourny=1
				usr<<"<font color=white><b><u>You joined the tournament!</font></b></u>"
		Leave_Tournament()
			set category = "Tournament"
			set name = "Leave Tournament"
			if(usr.tourny == 0)
				usr<<"<font color=white><b><u>Your not in the tournament!</font></b></u>"
				return
			else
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
				if(usr.mistS)
					usr.loc=locate(296,47,1)
				if(usr.akatsukiS)
					usr.loc=locate(208,155,3)
				if(usr.spawnfourS)
					usr.loc=locate(274,211,3)
				if(usr.soundorgS)
					usr.loc=locate(71,137,3)
				usr.tourny=0
				usr<<"<font color=white><b><u>You left the tournament!</font></b></u>"

mob/TournyHost/verb
	Start_Tourny()
		set category = "Staff"
		set name = "Start Tournament"
		if(tournament == 3)
			usr<<"<font color=white><b><u>There is already the max tournaments being held!</font></b></u>"
			return
		else
			var/ID=input("You want to start a tournament? What is your prize going to be?")as text
			if(ID == "")
				return
			else
				world << "<center><font size=3><font color = Silver><b><center>[usr] has started a tournament, the prize is [ID]!<br><font size = 1>To join please go to tournament tab and select Enter Tournament."
				tournament = 1
				for(var/mob/M in world)
					M.verbs += new/mob/Tournament/verb/Enter_Tournament()
					M.verbs += new/mob/Tournament/verb/Leave_Tournament()
	Stop_Tourny_Entance()
		set category = "Staff"
		set name = "Stop Tournament Entry"
		if(tournament == 1)
			world << "<center><font size=3><font color = Silver><b><center>The tournament entry has now ended."
			world << "<font size=1><font color = red><b>The following people are in the tournament"
			for(var/mob/M in world)
			 if(M.tourny)
			  world << "[M]"
			for(var/mob/M in world)
				M.verbs -= new/mob/Tournament/verb/Enter_Tournament()
				M.verbs -= new/mob/Tournament/verb/Leave_Tournament()
		else
			usr<<"<font color=white><b><u>There is no tournament being held!</font></b></u>"
			return
	End_Tourny()
		set category = "Staff"
		set name = "End Tournament"
		if(tournament == 1)
			var/ID=input("You are now ending the tournament, who won?")as text
			if(ID == "")
				return
			else
				world << "<center><font size=3><font color = Silver><b><center>[usr] has ended the tournament, the winner is [ID] and they will recieve their prize shortly."
				tournament = 0
				for(var/mob/M in world)
					M.verbs -= new/mob/Tournament/verb/Enter_Tournament()
					M.verbs -= new/mob/Tournament/verb/Leave_Tournament()
		else
			usr<<"<font color=white><b><u>There is no tournament to end!</font></b></u>"
			return
	Tourny_Announce()
		set category = "Staff"
		set name = "Tournament Announce"
		if(tournament == 1)
			var/ID=input("What do you wish to announce to the people in the tournament?")as text
			if(ID == "")
				return
			else
				for(var/mob/M in world)
					if(M.tourny == 1)
						M << "<center><font size=2><font color = Silver><b><center>[usr] would like to tournament announce!<center><br>[ID]"

		else
			usr<<"<font color=white><b><u>There is no tournament to announce to</font></b></u>"
			return

	Tourny_Fix(mob/M as mob in world)
		set category = "Staff"
		set name = "Tournament Fix"
		if(M.tourny == 1)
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
			if(usr.mistS)
				usr.loc=locate(296,47,1)
			if(usr.akatsukiS)
				usr.loc=locate(208,155,3)
			if(usr.spawnfourS)
				usr.loc=locate(274,211,3)
			if(usr.soundorgS)
				usr.loc=locate(71,137,3)
			M.tourny=0
			world << "<b><font color = red>Info: [usr] has tournament fixed [M]."
		else
			return


mob/Logout()
	src.verbs -= new/mob/Tournament/verb/Enter_Tournament()
	src.verbs -= new/mob/Tournament/verb/Leave_Tournament()

turf/Tournament
	Tournament_Safe_Transfer
	Enter()
		usr.loc=locate(102,88,1)

mob/verb/Who()
	var/tmp/counter = 0
	usr << output("--------------------------------------------------------------","Chat")
	usr << output("<small>~Naruto Blind Spot of the Souls~</small>","Chat")
	usr << output("<small>Shinobi's Online: </small>","Chat")
	for(var/mob/M in world)
		if(global.names.Find(M.key))
			if(M.client)
				usr << output("<font color = green></font><font size = 1>Village: ([M.Village])</font></b></i></font></b></i><font size = 1><font color = blue> Name: [M.name]<b> Clan: [M.Clan]</b></font><font color=green> Key: ([M.key])</b></font>","Chat")
			else
				usr << output("<font color = green></font><font size = 1>Village: ([M.Village])</font></b></i></font></b></i><font size = 1><font color = blue> Name: [M.name]<b> Clan: [M.Clan]</b></font><font color=green> Key: ([M.key])</b></font>","Chat")
			counter ++
	usr << output("<font color = white><font size = 1>There are <B></font><font color = blue>[counter]</b><font size = 1><font color = white> Shinobi<font color = white> Online.","Chat")
	usr << output("--------------------------------------------------------------","Chat")
	usr << output("<font color = blue><small>Kages/Leaders Online: </small>","Chat")
	for(var/mob/M in world)
		if(global.Kages.Find(M.key))
			if(M.client)
				usr << output("<font color = white><small>[M]([M.key]) is online ([M.rank]) </small>","Chat")
			else
				usr << output("There are 0 Kages/Leaders Online.","Chat")
	usr << output("--------------------------------------------------------------","Chat")
	usr << output("<font color = blue><small>Game Creator Online: </small>","Chat")
	for(var/mob/M in world)
		if(Game_Creator.Find(M.key))
			if(M.client)
				usr << output("<font color = white><small>{[M.Rank2]} [M] ([M.key]) is online (Game Creator) </small>","Chat")
				usr << output("--------------------------------------------------------------","Chat")
			else
				usr << output("The Game Creator is not on at the moment.","Chat")
	usr << output("<font color = blue><small>Owners Online: </small>","Chat")
	for(var/mob/M in world)
		if(global.Owners.Find(M.key))
			if(M.client)
				usr << output("<font color = white><small>{[M.Rank2]} [M] ([M.key]) is online (Owner) </small>","Chat")
				usr << output("--------------------------------------------------------------","Chat")
			else
				usr << output("There are 0 Owners Online.","Chat")
	usr << output("<font color = blue><small>Co-Creators Online: </small>","Chat")
	for(var/mob/M in world)
		if(global.Co_Owners.Find(M.key))
			if(M.client)
				usr << output("<font color = white><small>{[M.Rank2]} [M] ([M.key]) is online (Co-Owner) </small>","Chat")
				usr << output("--------------------------------------------------------------","Chat")
			else
				usr << output("There are 0 Co-Owners Online.","Chat")
	usr << output("<font color = blue><small>Game Hosts Online: </small>","Chat")
	for(var/mob/M in world)
		if(global.Game_Hosts.Find(M.key))
			if(M.client)
				usr << output("<font color = white><small>{[M.Rank2]} [M] ([M.key]) is online (Game Host) </small>","Chat")
				usr << output("--------------------------------------------------------------","Chat")
			else
				usr << output("There are 0 Game Hosts Online.","Chat")
	usr << output("<font color = blue><small>Administrators Online: </small>","Chat")
	for(var/mob/M in world)
		if(global.Admins.Find(M.key))
			if(M.client)
				usr << output("<font color = white><small>{[M.Rank2]} [M] ([M.key]) is online (Administrator) </small>","Chat")
				usr << output("--------------------------------------------------------------","Chat")
			else
				usr << output("There are 0 Administrators Online.","Chat")
	usr << output("<font color = blue><small>Enforcers Online: </small>","Chat")
	for(var/mob/M in world)
		if(global.Enforcers.Find(M.key))
			if(M.client)
				usr << output("<font color = white><small>{[M.Rank2]} [M] ([M.key]) is online (Enforcer) </small>","Chat")
				usr << output("--------------------------------------------------------------","Chat")
			else
				usr << output("There are 0 Enforcers Online.","Chat")
turf/Yadrat
	icon = 'YadratTurf.dmi'
	name = ""

/******\
*CLIFFS*
\******/

	cliff1
		icon_state = "cliff1"
		density = 0

	cliff2
		icon_state = "cliff2"
		density = 0

	cliff3
		icon_state = "cliff3"
		density = 0

	cliff4
		icon_state = "cliff4"
		density = 0

	cliff5
		icon_state = "cliff5"
		density = 1

	cliff6
		icon_state = "cliff6"
		density = 1

	cliff7
		icon_state = "cliff7"
		density = 0

	cliff8
		icon_state = "cliff8"
		density = 0

	cliff9
		icon_state = "cliff9"
		density = 0

	cliff10
		icon_state = "cliff10"
		density = 0

	cliff11
		icon_state = "cliff11"
		density = 0

	redrug1
		icon_state = "redrug1"
		density = 0

	redrug2
		icon_state = "redrug2"
		density = 0

	redrug3
		icon_state = "redrug3"
		density = 0

	redrug4
		icon_state = "redrug4"
		density = 0

	redrug5
		icon_state = "redrug5"
		density = 0

	redrug6
		icon_state = "redrug6"
		density = 0

	redrug7
		icon_state = "redrug7"
		density = 0

	redrug8
		icon_state = "redrug8"
		density = 0

	redrug9
		icon_state = "redrug9"
		density = 0

	redrug10
		icon_state = "redrug10"
		density = 0

	redrug11
		icon_state = "redrug11"
		density = 0

	redrug12
		icon_state = "redrug12"
		density = 0











