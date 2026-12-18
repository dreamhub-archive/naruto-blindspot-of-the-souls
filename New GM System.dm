var/annc_1 = ""
var/annc_2 = ""
var/annc_3 = ""
var/annc_4 = ""
var/annc_5 = ""

var/list/BootedB
var/list/BanRecord
var/list/BannedK
var/list/BannedA
var/list/TempBanK
var/list/TempBanA
var/list/LogList
var/list/OOCChatLog
var/list/SayChatLog
var/list/VillaChatLog
var/list/GuildChatLog
var/list/A_GML1
var/list/A_GML2
var/list/A_GML3
var/list/A_GML4
var/list/A_GML5
var/PlayerLog=file("World Save Files/System/Connection/Player Connections.txt")
var/ChatLog=file("World Save Files/Chat Logs/Chat Log.txt")
var/AdminLog=file("World Save Files/System/Admin Verb Use/Admin Log.txt")

mob/proc/SAdminLog(mob/usr,Info)
	var/ISF=file("World Save Files/System/Admin Verb Use/[usr.ckey].txt")
	ISF<<"[Info]"
mob/proc/SChatLog(mob/usr,Info)
	var/ISF=file("World Save Files/Player Chat Logs/[usr.ckey].txt")
	ISF<<"[Info]"

mob/proc/SPlayerLog(client/usr,Info)
	var/ISF=file("World Save Files/System/Connection/[ckey].txt")
	ISF<<"[Info]"

world
	New()
		..()
		ALog("World Opened. [ReportDate(world.realtime)] Host Address: [world.address].")

		var/savefile/X=new("World Save Files/System/A_Admin.sav")
		X["Log"]>>LogList
		X["BootedB"]>>BootedB
		X["BannedK"]>>BannedK
		X["BannedA"]>>BannedA
		X["A_GML1"]>>A_GML1
		X["A_GML2"]>>A_GML2
		X["A_GML3"]>>A_GML3
		X["A_GML4"]>>A_GML4
		X["A_GML5"]>>A_GML5


		TempBanK = new /list
		TempBanA = new /list
		BanRecord = new /list
		if(isnull(BannedK))
			BannedK = new /list
		if(isnull(BannedA))
			BannedA = new /list
		if(isnull(A_GML1))
			A_GML1 = new /list
		if(isnull(A_GML2))
			A_GML2 = new /list
		if(isnull(A_GML3))
			A_GML3 = new /list
		if(isnull(A_GML4))
			A_GML4 = new /list
		if(isnull(A_GML5))
			A_GML5 = new /list


world/Del()
		ALog("World Closed. [ReportDate(world.realtime)] Host Address: [world.address].")
		var/savefile/X=new("World Save Files/System/A_Admin.sav")
		X["Log"]<<LogList
		X["BootedB"]<<BootedB
		X["BannedK"]<<BannedK
		X["BannedA"]<<BannedA
		X["A_GML1"]<<A_GML1
		X["A_GML2"]<<A_GML2
		X["A_GML3"]<<A_GML3
		X["A_GML4"]<<A_GML4
		X["A_GML5"]<<A_GML5

		..()

//////*****************//////
  //***Ban/Log Related***//
//////*****************//////
client/New()
	sleep(0)
	spawn(1)
/*		if(BootedB.Find(ckey))
			src << "\red You are temporarely booted from [world.name]"
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			spawn(1) del src
			return*/
		if(TempBanK.Find(ckey)&&TempBanA.Find(address))
			if(BanRecord.Find(ckey))
				src<<"<font color=red>You are banned from [world.name]"
				spawn(1) del src
				return
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			ALog("Temp Ban: [key] was prevented from connecting from [address] but was temp key and ip banned. Time: [ReportDate(world.realtime)]")
			usr<<"<font color=red>You are banned from this server"
			BanRecord+=ckey
			spawn(1) del src
			return
		if(TempBanK.Find(ckey))
			if(BanRecord.Find(ckey))
				src<<"<font color=red>You are banned from [world.name]"
				spawn(1) del src
				return
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			ALog("Temp Ban: [key] was prevented from connecting from [address] but was temp key banned. Time: [ReportDate(world.realtime)]")
			usr<<"<font color=red>You are banned from this server"
			BanRecord+=ckey
			spawn(1) del src
			return
		if(TempBanA.Find(address))
			if(BanRecord.Find(ckey))
				src<<"<font color=red>You are banned from [world.name]"
				spawn(1) del src
				return
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			ALog("Temp Ban: [key] was prevented from connecting from [address] but was temp ip banned. Time: [ReportDate(world.realtime)]")
			usr<<"<font color=red>You are banned from [world.name]"
			BanRecord+=ckey
			spawn(1) del src
			return
		if(BannedK.Find(ckey)&&BannedA.Find(address))
			if(BanRecord.Find(ckey))
				src<<"<font color=red>You are banned from [world.name]"
				spawn(1)
					del src
				return
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			ALog("Ban: [key] was prevented from connecting from address [address]. Time: [ReportDate(world.realtime)]")
			BanRecord+=ckey
			usr<<"<font color=red>You are banned from [world.name]"
			spawn(1)
				del src
			return
		if(BannedK.Find(ckey))
			if(BanRecord.Find(ckey))
				src<<"<font color=red>You are banned from [world.name]"
				spawn(1)
					del src
				return
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			ALog("Ban: [key] was prevented from connecting from address [address]. Time: [ReportDate(world.realtime)]")
			BanRecord+=ckey
			usr<<"<font color=red>You are banned from [world.name]"
			spawn(1)
				del src
			return
		if(BannedA.Find(address))
			if(BanRecord.Find(ckey))
				src<<"<font color=red>You are banned from [world.name]"
				spawn(1)
					del src
				return
			AdminMessage("[key] tried connecting from [address] Time: [ReportDate(world.realtime)]")
			ALog("Ban: [key] was prevented from connecting from address [address]. Time: [ReportDate(world.realtime)]")
			BanRecord+=ckey
			usr<<"<font color=red>You are banned from [world.name]"
			spawn(1)
				del src
			return
	sleep(0)
	..()
	spawn(5) PLog("[key] Connected. Mob Name: [mob.name]. Time: [ReportDate(world.realtime)]. Address: [address].")


client/Del()
	PLog("[key] Disconnected. Time: [ReportDate(world.realtime)]. Address: [address].")
	..()

proc/ALog(Text)
	AdminLog<<"[Text]"
proc/PLog(Text)
	PlayerLog<<"[Text]"
proc/ChatLog(mob/M,Text)
	ChatLog<<"Time: [ReportDate(world.realtime)] Key: [M.key] Name: [M]: [Text]"
	M.SChatLog(M,"Time: [ReportDate(world.realtime)] Key: [M.key] Name: [M]: [Text]")
mob/proc/AdminBadLog(Offence,Reason,Other,mob/M)
	AdminLog<<{"Attempted [Offence]:
   [usr], GM Rank [GM] tried to [Offence] [M], GM Rank [M.GM].
   Reason: [Reason] (If Given)
   Other Information: [Other] (If Given)"}
	AdminLog<<"   Admin Information: Key: [usr.key] - IP Address: [usr.client.address]"
	if(M.key)
		AdminLog<<"   Target Information: Key: [M.key] - IP Address: [M.client.address]"
	else
		AdminLog<<"   Target Information: Key: Null - IP Address: Null"
	AdminLog<<"   Date/Time: [ReportDate(world.realtime)]\n"
	if(M.key)
		SAdminLog(usr,{"[Offence]:
   [usr], GM Rank [GM] [Offence]ed [M], GM Rank [M.GM].
   Reason: [Reason] (If Given)
   Other Information: [Other] (If Given)
   Admin Information: Key: [usr.key] - IP Address: [usr.client.address]
   Target Information: Key: [M.key] - IP Address: [M.client.address]
   Date/Time: [ReportDate(world.realtime)]\n"})
	else
		SAdminLog(usr,{"[Offence]:
   [usr], GM Rank [GM] [Offence]ed [M], GM Rank [M.GM].
   Reason: [Reason] (If Given)
   Other Information: [Other] (If Given)
   Admin Information: Key: [usr.key] - IP Address: [usr.client.address]
   Target Information: Name: [M.name] - Type: [M.type]
   Date/Time: [ReportDate(world.realtime)]\n"})
mob/proc/AdminLog(Offence,Reason,Other,mob/M)
	AdminLog<<{"[Offence]:
   [usr], GM Rank [GM] [Offence]ed [M], GM Rank [M.GM].
   Reason: [Reason] (If Given)
   Other Information: [Other] (If Given)
   Admin Information: Key: [usr.key] - IP Address: [usr.client.address]"}
	if(M.key)
		AdminLog<<"   Target Information: Key: [M.key] - IP Address: [M.client.address]"
	else
		AdminLog<<"   Target Information: Key: Null - IP Address: Null"
	AdminLog<<"   Date/Time: [ReportDate(world.realtime)]\n"
	if(M.key)
		SAdminLog(usr,{"[Offence]:
   [usr], GM Rank [GM] [Offence]ed [M], GM Rank [M.GM].
   Reason: [Reason] (If Given)
   Other Information: [Other] (If Given)
   Admin Information: Key: [usr.key] - IP Address: [usr.client.address]
   Target Information: Key: [M.key] - IP Address: [M.client.address]
   Date/Time: [ReportDate(world.realtime)]\n"})
	else
		SAdminLog(usr,{"[Offence]:
   [usr], GM Rank [GM] [Offence]ed [M], GM Rank [M.GM].
   Reason: [Reason] (If Given)
   Other Information: [Other] (If fn)
   Admin Information: Key: [usr.key] - IP Address: [usr.client.address]
   Target Information: Name: [M.name] - Type: [M.type]
   Date/Time: [ReportDate(world.realtime)]\n"})

proc/ReportDate(time)
	var/format = "hh:mm:ss MM/DD/YYYY"
	return time2text(time, format)

proc/ReportTime(time)
	time = round(world.time/10, 1) //round to the nearest second
	var/hours = round(time / 3600)
	time %= 3600
	var/minutes = round(time / 60)
	time %= 60
	if(minutes < 10) minutes = "0[minutes]"
	if(time < 10) time = "0[time]"
	return "[hours]:[minutes]:[time]"

proc/AdminMessage(MSG)
	for(var/mob/M in world)
		if(M.GM>=1)
			M<<"<b><font color=silver><font color=red>Admin Message:</font> [MSG]"
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

#define DEBUG

mob/System

	// -- LEVEL 1 GM VERBS --
mob/ChuuninHost/verb
	Warn(mob/M in world)
		set category = "C-Host"
		switch(alert("Are you sure you want to warn [M]?","Warn [M]","Yes","No"))
			if("Yes")
				goto Yes
			if("No")
				return
		return
		Yes
		var/Warn=input("Include What In The Warning? (Admin Warning: \[Warning\])")as text
		var/Type=input("Alert (Popup) or send in chat bar?")in list(/*"Alert"*/,"Text")
		if(Type=="Alert")
			M<<alert("Admin Warning: [Warn] ~ [usr]")
		if(Type=="Text")
			M<<"<font color =silver><font color=red>Admin Warning: </font>[Warn] ~ [usr]"
		AdminLog("Warn","[Warn]","[Type]",M)
		AdminMessage("[usr] Warned [M]: [Warn].")

	MakeChuunin(mob/M in world)
		set category = "C-Host"
		world<<"[M] is now a <font color=blue>Chuunin"
		M.rank = "Chuunin"
		M.cap = Ccap
		M.SubElementCheck()
		M.hassubelement = 1
		if(M.Village =="Leaf")
			var/obj/ChuuninVest/B = new/obj/ChuuninVest
			B.loc = M
		if(M.Village =="Sand")
			var/obj/SChuuninVest/S = new/obj/SChuuninVest
			S.loc = M
		if(M.Village =="Earth")
			var/obj/EChuuninVest/E = new/obj/EChuuninVest
			E.loc = M
		if(M.Village =="Mist")
			var/obj/WChuuninVest/W = new/obj/WChuuninVest
			W.loc = M
		if(M.Village =="Rain")
			var/obj/WChuuninVest/K = new/obj/WChuuninVest
			K.loc = K
		if(M.Village =="Cloud")
			var/obj/LChuuninVest/L = new/obj/LChuuninVest
			L.loc = M
		if(M.Village == "Grass")
			var/obj/GChuuninVest/G = new/obj/GChuuninVest
			G.loc = M
		if(M.Village == "Sound")
			var/obj/SoundChuuninVest/G = new/obj/SoundChuuninVest
			G.loc = M
		if(M.Village =="Waterfall")
			var/obj/WChuuninVest/MM = new/obj/WChuuninVest
			MM.loc = M

	Summon(mob/M in world)
		set name = "Summon"
		set category = "C-Host"
		if(M != src) // so they cant summon themself
			M.loc = locate(usr.x,usr.y-1,usr.z)
			src.dir = SOUTH // face them
			M << "You have been summoned by [src.name]"
	Key_Ban(mob/M in world)
		set category = "C-Host"
		set desc = "Key ban a player from the world."
		if(!M) return
		if(M==usr)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(M.key=="GokuDeath")
			usr << "What the Fuck are you thinking"
			return
		if(M.client)
			Bans:Add(M.key)
			Bans[M.key]="[M.client.address]"
			del(M)
		else
			usr<<"<font color = red>You cant ban npc's.</font>"
	UnBanKey(Key in Bans)
		set category = "C-Host"
		set desc = "Key Unban a player."
		if(!Key) return
		var/confirm=input(usr,"Unban","Really unban [Key]?") in list("Yes","No")
		switch(confirm)
			if("Yes")
				Bans:Remove(Key)
			if("No")
				return
	IPBan(mob/M in world)
		set category = "C-Host"
		set desc = "IP Ban Someone in he world."
		if(!M) return
		if(M==usr)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(M.key=="Tenkichi"||M.key=="GokuDeath"||M.key=="")
			usr << "o_O"
			return
		if(M.client)
			IPBans:Add(M.client.address)//Adds the players key to the ban list.
			del(M)// after adding the mobs key to the ban list they are then deleted from the world.
		else
			usr<<"<font color = red>You can only ban non-npc's."
	UnBanIP(IP in IPBans)
		set category = "C-Host"
		set desc = "IP UnBan Someone."
		if(!IP) return
		var/confirm=input(usr,"Unban","Really unban [IP]?") in list("Yes","No")
		switch(confirm)
			if("Yes")
				IPBans:Remove(IP)
			if("No")
				return
	Manual_Ban(mkey as text)
		set category = "C-Host"
		set desc = "Manualy Enter a key to ban."
		if(!mkey) return
		if(mkey in Bans)
			usr<<"They are already banned!</font>"
			return
		if(mkey==usr.key)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(mkey=="GokuDeath")
			usr << "You must Be Stupid  <.<"
			return
		Bans:Add(mkey)
	// -- LEVEL 2 GM VERBS --
mob/Enforcer/verb
	Warn(mob/M in world)
		set category = "Enforcer"
		switch(alert("Are you sure you want to warn [M]?","Warn [M]","Yes","No"))
			if("Yes")
				goto Yes
			if("No")
				return
		return
		Yes
		var/Warn=input("Include What In The Warning? (Admin Warning: \[Warning\])")as text
		var/Type=input("Alert (Popup) or send in chat bar?")in list(/*"Alert"*/,"Text")
		if(Type=="Alert")
			M<<alert("Admin Warning: [Warn] ~ [usr]")
		if(Type=="Text")
			M<<"<font color =silver><font color=red>Admin Warning: </font>[Warn] ~ [usr]"
		AdminLog("Warn","[Warn]","[Type]",M)
		AdminMessage("[usr] Warned [M]: [Warn].")

	Summon(mob/M in world)
		set name = "Summon"
		set category = "Enforcer"
		if(M != src) // so they cant summon themself
			M.loc = locate(usr.x,usr.y-1,usr.z)
			src.dir = SOUTH // face them
			M << "You have been summoned by [src.name]"


	Teleport(mob/M in world)
		set popup_menu = 0
		set category = "Enforcer"
		set desc = "Teleport to an obj or mob"
		M << "GM [usr] teleports next to you"
		usr << "You teleport next to [M]"
		usr.loc = locate(M.x,M.y-1,M.z)

	Announce(txt as text) // this isn't anything fancy so you can use your own html and do whatever you want.
		set name = "Announce"
		set category = "Enforcer"
		world << "<font face=verdana><font size=3><b><center>[usr] would like to announce:<center><font color=silver>[txt]"

	World_Mute()
		set category = "Enforcer"
		set name = "World Mute"
		world << "<b><font size=1>[src] mutes the world!"
		worldC=0
	World_Unmute()
		set category = "Enforcer"
		set name = "World Unmute"
		world << "<b><font size=1>[src] unmutes the world!"
		worldC=1

	GMOOC(msg as text)
		set category = "Enforcer"
		set name = "GM OOC"
		for(var/mob/M in world)
			if(M.GM)
				M<<"(GM OOC)( [usr]: [msg] )"

	ForceNewName(M as mob in world)
		set name = "Force New Name"
		set category = "Enforcer"
		GotoName
		var/varOldName = M:name
		var/varNewName = input(M,"[src:name] has asked you to change your name","New Name","[M:name]") as text
		if(varNewName == varOldName)
			M << "Can't have your old name!"
			goto GotoName
		if(length(varNewName) < 1 || length(varNewName) > 35)
			M << "Invalid length!"
			goto GotoName
		if(alert("Is this new name ok?",varNewName,"Yes","No") == "No")
			M << "[src] disapproves"
			goto GotoName
		M:name = varNewName
		world << "[varOldName] is now [varNewName]"
	Key_Ban(mob/M in world)
		set category = "Enforcer"
		set desc = "Key ban a player from the world."
		if(!M) return
		if(M==usr)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(M.key=="GokuDeath")
			usr << "What the Fuck are you thinking"
			return
		if(M.client)
			Bans:Add(M.key)
			Bans[M.key]="[M.client.address]"
			del(M)
		else
			usr<<"<font color = red>You cant ban npc's.</font>"
	UnBanKey(Key in Bans)
		set category = "Enforcer"
		set desc = "Key Unban a player."
		if(!Key) return
		var/confirm=input(usr,"Unban","Really unban [Key]?") in list("Yes","No")
		switch(confirm)
			if("Yes")
				Bans:Remove(Key)
			if("No")
				return
	IPBan(mob/M in world)
		set category = "Enforcer"
		set desc = "IP Ban Someone in the world."
		if(!M) return
		if(M==usr)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(M.key==""||M.key==""||M.key=="")
			usr << "o_O"
			return
		if(M.client)
			IPBans:Add(M.client.address)//Adds the players key to the ban list.
			del(M)// after adding the mobs key to the ban list they are then deleted from the world.
		else
			usr<<"<font color = red>You can only ban non-npc's."
	UnBanIP(IP in IPBans)
		set category = "Enforcer"
		set desc = "IP UnBan Someone."
		if(!IP) return
		var/confirm=input(usr,"Unban","Really unban [IP]?") in list("Yes","No")
		switch(confirm)
			if("Yes")
				IPBans:Remove(IP)
			if("No")
				return
	Manual_Ban(mkey as text)
		set category = "Enforcer"
		set desc = "Manualy Enter a key to ban."
		if(!mkey) return
		if(mkey in Bans)
			usr<<"They are already banned!</font>"
			return
		if(mkey==usr.key)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(mkey=="GokuDeath")
			usr << "You must Be Stupid  <.<"
			return
		Bans:Add(mkey)

	Boot()
		set name = "Boot"
		set category = "Enforcer"
		var/varPeople = list()              // make a new var for the player list
		for(var/mob/T in world) // for each player in the world..
			varPeople += T         // add it to that list
		var/M = input("Who would you like to boot?","Boot") in varPeople + list("Cancel")
		if(M == "Cancel")
			return
		if(src.client)
			if(M == src)
				src << "You can't boot yourself!"
				text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
				return
			if(M:Rank2 == "Administrator" || M:Rank2 == "Moderator"||M:Rank2=="Owner"||M:Rank2=="Co-Owner")
				src << "Can't boot staff!"
				text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
			else
				if(M != null)     // make sure they havn't signed off any time soon.
					var/R = input("Why are you booting [M:name]?","Boot") as text|null
					if(R == "" || R == null)
						world << "A magical foot appears up [M:name]'s rear and and boots it off the server!"
						text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
					else
						world << "A magical foot appears up [M:name]'s rear and and boots it off the server while yelling \"[R]\""
						text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
					del(M)

	InactivityCheck(mob/M in world)
		set category = "Enforcer"
		usr << "[M] has been inactive for [client.inactivity/10] seconds."


	Mute(mob/M as mob in world,msg as text)
		set category = "Enforcer"
		M.OOC = 0
		text2file("[time2text(world.realtime)]: [M] was muted by [usr] for [msg]<BR>","GMlog.html")
	Unmute(mob/M as mob in world)
		set category = "Enforcer"
		M.OOC = 1
		text2file("[time2text(world.realtime)]: [M] was unmuted by [usr]<BR>","GMlog.html")

	// -- LEVEL 3 GM VERBS --
mob/Admin/verb
	Warn(mob/M in world)
		set category = "Admin"
		switch(alert("Are you sure you want to warn [M]?","Warn [M]","Yes","No"))
			if("Yes")
				goto Yes
			if("No")
				return
		return
		Yes
		var/Warn=input("Include What In The Warning? (Admin Warning: \[Warning\])")as text
		var/Type=input("Alert (Popup) or send in chat bar?")in list(/*"Alert"*/,"Text")
		if(Type=="Alert")
			M<<alert("Admin Warning: [Warn] ~ [usr]")
		if(Type=="Text")
			M<<"<font color =silver><font color=red>Admin Warning: </font>[Warn] ~ [usr]"
		AdminLog("Warn","[Warn]","[Type]",M)
		AdminMessage("[usr] Warned [M]: [Warn].")

	AFKCheck()
		set category = "Admin"
		set name = "AFK Check"
		set background = 1
		world << "<center><b><font size = 3><font color = blue>AFK check, please say something in OOC in the next 30 seconds!"
		AFKcheckin = 1
		for(var/mob/M in world)
			if(M.client)
				M.checking = 1
		sleep(200)
		world << "<center><b><font size = 3><font color = lime>You have 10 seconds to say something on the OOC!"
		spawn(100)
			AFKcheckin = 0
			for(var/mob/M in world)
				if(M.checking == 1)
					del M.client
					world << "[M] has been booted for being inactive.[client.inactivity/10] seconds."

	Inactivity_Check(mob/M in world)
		set category = "Admin"
		usr << "[M] has been inactive for [client.inactivity/10] seconds."

	Chuunin_exam()
		set category = "Admin"
		set name = "Chuunin Examination"
		if(!Chuunintime)
			usr<<"You will be teleported to the Chuunin host room when it starts"
			world<< "<font size=3><font color=green>An Exam has Started check Exams tab for Info"
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 5 minutes - Go to the Chuunin room theres one in all Villages...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 4 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 3 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 2 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 1 minute...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>Chuunin exam has now started...","Exam")
			Chuunintime=1
			usr.loc=locate(360,12,2)
		else
			world<<"Chuunin Exam Part one over"
			Chuunintime=0

	Genin_exam()
		set category = "Admin"
		set name = "Genin Examination"
		if(!Genintime)
			world<< "<font size=3><font color=green>An Exam has Started check Exams tab for Info"
			world<<output("<font size=3><font color=red>There will be a Genin exam in 5 minutes - Go to the Genin room theres one in all Villages...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Genin exam in 4 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Genin exam in 3 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Genin exam in 2 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Genin exam in 1 minute...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>Genin exam has now started...","Exam")
			Genintime=1
		else
			world<<"Genin Exam Part one over"
			Genintime=0

	Make_GM_Ranks(mob/M in world)
		set category = "Admin"
		switch(input("What Rank do you wish to give them?", text) in list ("Player","Enforcer","Admin","Chuunin Host","Tourny Host","Moderator","Cancel",))
			if("Player")
				M.Rank2 = "Player"
				M.verbs -= typesof(/mob/ChuuninHost/verb)
				M.verbs -= typesof(/mob/Enforcer/verb)
				M.verbs -= typesof(/mob/TournyHost/verb)
				world<< "<font size=1> [M] Has been Granted <font color=Green>Player Powers "
			if("Enforcer")
				M.Rank2 = "Enforcer"
				M.verbs += typesof(/mob/Enforcer/verb)
				world<< "<font size=1> [M] Has been Granted <font color=Red>Enforcer Powers "
			if("Admin")
				M.Rank2 = "Administrator"
				world<< "<font color=Red><font size=1> [M] Has been Granted Admin Powers "
			if("Chuunin Host")
				M.verbs += typesof(/mob/ChuuninHost/verb)
				world<< "<font color=Blue><font size=1> [M] Has been Granted Powers To Host a Chuunin Exam"
			if("Tourny Host")
				M.verbs += typesof(/mob/TournyHost/verb)
				world<< "<font color=Blue><font size=1> [M] Has been Granted Powers To Host a Tournament"
			if("Moderator")
				M.Rank2 = "Moderator"
				M.verbs += /mob/Admin/verb/Boot
				M.verbs += /mob/Admin/verb/Reboot
				M.verbs += /mob/Admin/verb/Announce
				M.verbs += /mob/Admin/verb/LAnnounce
				M.verbs += /mob/Admin/verb/Coords
				M.verbs += /mob/Admin/verb/Summon
				M.verbs += /mob/Admin/verb/Teleport
				M.verbs += /mob/Admin/verb/Mute
				M.verbs += /mob/Admin/verb/Unmute
				M.verbs += /mob/Admin/verb/World_Mute
				M.verbs += /mob/Admin/verb/World_Unmute
				M.verbs += /mob/Enforcer/verb/Key_Ban
				M.verbs += /mob/Enforcer/verb/UnBanKey
				M.verbs += /mob/Admin/verb/GMOOC
				M.verbs += /mob/Admin/verb/ForceNewName
				world<< "<font color=Blue><font size=1> [M] Has been Granted Moderator Powers "
			if("Cancel")
			 return

	Make_Ninja_Ranks(mob/M in world)
		set category = "Admin"
		switch(input("What Rank do you wish to give them?", text) in list ("Student","Genin","Chuunin","Jounin","ANBU","Cancel",))
			if("Student")
				world<<"[M] is now a <font color=green>Student"
				M.rank = "Student"
			if("Genin")
				world<<"[M] is now a <font color=green>genin"
				M.rank = "Genin"
				M.cap = Gcap
				var/obj/Headband/B = new/obj/Headband
				B.loc = M
			if("Chuunin")
				world<<"[M] is now a <font color=Blue>Chuunin"
				M.rank = "Chuunin"
				M.cap = Ccap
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
				if(M.Village == "Sound")
					var/obj/SoundChuuninVest/G = new/obj/SoundChuuninVest
					G.loc = M
			if("Jounin")
				world<<"[M] is now a <font color=red>Jounin"
				M.rank = "Jounin"
				M.cap = Jcap
				var/obj/Jouninsuit/B = new/obj/Jouninsuit
				B.loc = M
			if("ANBU")
				world<<"[M] is now a <font color=green>ANBU"
				M.rank = "ANBU"
				M.cap = Acap
				var/obj/anbuC/Z = new()
				Z.loc=M
				M.random = rand(1,3)
				if(M:random == 1)
					var/obj/Banbu/B = new/obj/Banbu
					B.loc = M
				if(M:random == 2)
					var/obj/Ranbu/R = new/obj/Ranbu
					R.loc = M
				if(M:random == 3)
					var/obj/Ganbu/G = new/obj/Ganbu
					G.loc = M
			if("Cancel")
			 return

	Rename(mob/M as mob in world, ID as text)
		set category="Admin"
		set desc="Change A Mob's ID"
		if(length(ID) <= 2)
			src<<"<font color = red> Their name must be longer then 2 characters!"
		else
			src<<"[M]'s name is now [ID]"
			M.name=ID
	EmptyPack(mob/M in world)
		set category="Admin"
		for(var/obj/O in M.contents)
			del(O)
	MakeJounin(mob/M in world)
		set category = "Admin"
		world<<"[M] is now a <font color=red>jounin"
		M.rank = "Jounin"
		M.cap = Jcap
		var/obj/Jouninsuit/B = new/obj/Jouninsuit
		B.loc = M

	World_Mute()
		set category = "Admin"
		set name = "World Mute"
		world << "<b><font size=1>[src] mutes the world!"
		worldC=0
	World_Unmute()
		set category = "Admin"
		set name = "World Unmute"
		world << "<b><font size=1>[src] unmutes the world!"
		worldC=1

	Coords(varX as num, varY as num, varZ as num)
		set name = "Coords"
		set category = "Admin"
		set desc = "X,Y,Z"
		if(varX > world.maxx) // if the number they put in is higher than the map's highest point make it go as close as it can, that way they dont go off map and have to relog
			src.x = world.maxx
		else
			if(varX < 1) // if its less than one go to one since you cant have negative map points
				src.x = 1
		if(varY > world.maxy)
			src.y = world.maxy
		else
			if(varY < 1)
				src.y = 1
		if(varZ > world.maxz)
			src.z = world.maxz
		else
			if(varZ < 1)
				src.z = 1
		src.loc = locate(varX,varY,varZ)

	Boot()
		set name = "Boot"
		set category = "Admin"
		var/varPeople = list()              // make a new var for the player list
		for(var/mob/T in world) // for each player in the world..
			varPeople += T         // add it to that list
		var/M = input("Who would you like to boot?","Boot") in varPeople + list("Cancel")
		if(M == "Cancel")
			return
		if(src.client)
			if(M == src)
				src << "You can't boot yourself!"
				text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
				return
			if(M:Rank2 == "Administrator" || M:Rank2 == "Moderator"||M:Rank2=="Owner"||M:Rank2=="Co-Owner")
				src << "Can't boot staff!"
				text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
			else
				if(M != null)     // make sure they havn't signed off any time soon.
					var/R = input("Why are you booting [M:name]?","Boot") as text|null
					if(R == "" || R == null)
						world << "A magical foot appears up [M:name]'s rear and and boots it off the server!"
						text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
					else
						world << "A magical foot appears up [M:name]'s rear and and boots it off the server while yelling \"[R]\""
						text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
					del(M)
	Summon(mob/M in world)
		set name = "Summon"
		set category = "Admin"
		if(M != src) // so they cant summon themself
			M.loc = locate(usr.x,usr.y-1,usr.z)
			src.dir = SOUTH // face them
			M << "You have been summoned by [src.name]"

	Teleport(obj/M as obj|mob in world)
		set popup_menu = 0
		set category = "Admin"
		set desc = "Teleport to an obj or mob"
		M << "GM [usr] teleports next to you"
		usr << "You teleport next to [M]"
		usr.loc = locate(M.x,M.y-1,M.z)

	Restore(M as mob in world)
		set name = "Restore"
		set category = "Admin"
		M:health = M:maxhealth
		M:chakra = M:Mchakra
		M << "your restored happy?!?!"


	MusicPlay(S as sound)
		set name = "Music Play"
		set category = "Admin"
		view(src) << sound(S,0)
		view(src) << "[src.name] plays [S] for us!"

	MusicStop()
		set name = "Music Stop"
		set category = "Admin"
		view(src) << sound(null)
		view(src) << "[src.name] has stopped the music!"

	Reboot()
		set name = "Reboot"
		set category = "Admin"
		world << "World Rebooting in 30 seconds. Save!"
		sleep(250)
		world << "Reboot in 5"
		sleep(10)
		world << "4"
		sleep(10)
		world << "3"
		sleep(10)
		world << "2"
		sleep(10)
		world << "1"
		sleep(10)
		world.Reboot()

	Announce(txt as text) // this isn't anything fancy so you can use your own html and do whatever you want.
		set name = "Announce"
		set category = "Admin"
		world << "<font face=verdana><font size=3><b><center>[usr] would like to announce:<center><font color=silver>[txt]"

	LAnnounce(txt as text) // L for local...
		set name = "LAnnounce"
		set category = "Admin"
		view(src) << "[txt]"

	Create()
		set name = "Create"
		set category = "Admin"
		var/varItem
		var/varType = input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
		if(varType == "Cancel")
			return
		if(varType == "Object")
			varItem = input("What do you want to make?","Create obj") in typesof(/obj) + list("Cancel")
		if(varType == "Mob")
			varItem = input("What do you want to make?","Create mob") in typesof(/mob) + list("Cancel")
		if(varType == "Turf")
			varItem = input("What do you want to make?","Create turf") in typesof(/turf) + list("Cancel")
		if(varItem == "Cancel")
			return
		new varItem(locate(src.x,src.y,src.z))

	WorldRestore()
		set category="Admin"
		world.Repop()
	Freeze(mob/M in world)
		set name = "Freeze"
		set category = "Admin"
		M.Frozen = 1

	Unfreeze(mob/M in world)
		set name = "Unfreeze"
		set category = "Admin"
		M.Frozen = 0
	GMOOC(msg as text)
		set category = "Admin"
		set name = "GM OOC"
		for(var/mob/M in world)
			if(M.GM)
				M<<"(GM OOC)( [usr]: [msg] )"

	ForceNewName(M as mob in world)
		set name = "Force New Name"
		set category = "Admin"
		GotoName
		var/varOldName = M:name
		var/varNewName = input(M,"[src:name] has asked you to change your name","New Name","[M:name]") as text
		if(varNewName == varOldName)
			M << "Can't have your old name!"
			goto GotoName
		if(length(varNewName) < 3 || length(varNewName) > 25)
			M << "Invalid length!"
			goto GotoName
		if(alert("Is this new name ok?",varNewName,"Yes","No") == "No")
			M << "[src] disapproves"
			goto GotoName
		M:name = varNewName
		world << "[varOldName] is now [varNewName]"
	Invisible()
		set name = "Invisible"
		set category = "Admin"
		if(!src.invisibility)
			src.invisibility = 1
		else
			src.invisibility = 0
	Mute(mob/M as mob in world)
		set category = "Admin"
		M.OOC = 0
		text2file("[time2text(world.realtime)]: [M] was muted by [usr]<BR>","GMlog.html")
	Unmute(mob/M as mob in world)
		set category = "Admin"
		M.OOC = 1
		text2file("[time2text(world.realtime)]: [M] was unmuted by [usr]<BR>","GMlog.html")
	Key_Ban(mob/M in world)
		set category = "Admin"
		set desc = "Key ban a player from the world."
		if(!M) return
		if(M==usr)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(M.key=="GokuDeath")
			usr << "What the Fuck are you thinking"
			return
		if(M.client)
			Bans:Add(M.key)
			Bans[M.key]="[M.client.address]"
			del(M)
		else
			usr<<"<font color = red>You cant ban npc's.</font>"
	UnBanKey(Key in Bans)
		set category = "Admin"
		set desc = "Key Unban a player."
		if(!Key) return
		var/confirm=input(usr,"Unban","Really unban [Key]?") in list("Yes","No")
		switch(confirm)
			if("Yes")
				Bans:Remove(Key)
			if("No")
				return
	IPBan(mob/M in world)
		set category = "Admin"
		set desc = "IP Ban Someone in the world."
		if(!M) return
		if(M==usr)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(M.key==""||M.key==""||M.key=="")
			usr << "o_O"
			return
		if(M.client)
			IPBans:Add(M.client.address)//Adds the players key to the ban list.
			del(M)// after adding the mobs key to the ban list they are then deleted from the world.
		else
			usr<<"<font color = red>You can only ban non-npc's."
	UnBanIP(IP in IPBans)
		set category = "Admin"
		set desc = "IP UnBan Someone."
		if(!IP) return
		var/confirm=input(usr,"Unban","Really unban [IP]?") in list("Yes","No")
		switch(confirm)
			if("Yes")
				IPBans:Remove(IP)
			if("No")
				return
	Manual_Ban(mkey as text)
		set category = "Admin"
		set desc = "Manualy Enter a key to ban."
		if(!mkey) return
		if(mkey in Bans)
			usr<<"They are already banned!</font>"
			return
		if(mkey==usr.key)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(mkey=="GokuDeath")
			usr << "You must Be Stupid  <.<"
			return
		Bans:Add(mkey)
	// -- LEVEL 4 GM VERBS --
mob/owner/verb
	Warn(mob/M in world)
		set category = "Admin"
		switch(alert("Are you sure you want to warn [M]?","Warn [M]","Yes","No"))
			if("Yes")
				goto Yes
			if("No")
				return
		return
		Yes
		var/Warn=input("Include What In The Warning? (Admin Warning: \[Warning\])")as text
		var/Type=input("Alert (Popup) or send in chat bar?")in list(/*"Alert"*/,"Text")
		if(Type=="Alert")
			M<<alert("Admin Warning: [Warn] ~ [usr]")
		if(Type=="Text")
			M<<"<font color =silver><font color=red>Admin Warning: </font>[Warn] ~ [usr]"
		AdminLog("Warn","[Warn]","[Type]",M)
		AdminMessage("[usr] Warned [M]: [Warn].")
	Mute(mob/M as mob in world,msg as text)
		set category = "Staff"
		M.OOC = 0
		text2file("[time2text(world.realtime)]: [M] was muted by [usr] for [msg]<BR>","GMlog.html")
	Unmute(mob/M as mob in world)
		set category = "Staff"
		M.OOC = 1
		text2file("[time2text(world.realtime)]: [M] was unmuted by [usr]<BR>","GMlog.html")
	Fair_stats(mob/M in world)
		set category = "Staff"
		M.level+=450
		M.maxhealth+=250000
		M.Mchakra+=250000
		M.Mtai += 1500
		M.Mnin += 1500
		M.Mgen += 1500
		M.tai += 1500
		M.nin += 1500
		M.gen += 1500

	Multi_Key_Check()
		set category = "Staff"
		set desc = "Check All Player for Multi Keying"

		var/Found[0]
		for(var/mob/M in world)
			if(Found.Find(M))continue
			if(M.client)
				for(var/mob/M2 in world)
					if(!M2.client)continue
					if(!M2)continue
					if(M == M2)continue
					if(M.client.address == M2.client.address)
						Found += M
						Found += M2
						usr << "<B>\red Match Found!"
						usr << "<B><font color = #999999>Name:</font> [M.name] <B><font color = #999999>- Key:</font> [M.key] <B><font color = #999999>- Address:</font> [M.client.address]."
						usr << "<B><font color = #999999>Name:</font> [M2.name] <B><font color = #999999>- Key:</font> [M2.key] <B><font color = #999999>- Address:</font> [M2.client.address]."


	AFKCheck()
		set category = "Staff"
		set name = "AFK Check"
		set background = 1
		world << "<center><b><font size = 3><font color = blue>AFK check, please say something in OOC in the next 30 seconds!"
		AFKcheckin = 1
		for(var/mob/M in world)
			if(M.client)
				M.checking = 1
		sleep(200)
		world << "<center><b><font size = 3><font color = lime>You have 10 seconds to say something on the OOC!"
		spawn(100)
			AFKcheckin = 0
			for(var/mob/M in world)
				if(M.checking == 1)
					del M.client
					world << "[M] has been booted for being inactive.[client.inactivity/10] seconds."

	Inactivity_Check(mob/M in world)
		set category = "Staff"
		usr << "[M] has been inactive for [client.inactivity/10] seconds."


	Rename(mob/M as mob in world, ID as text)
		set category="Staff"
		set desc="Change A Mob's ID"
		if(length(ID) <= 2)
			src<<"<font color = red> Their name must be longer then 2 characters!"
		else
			src<<"[M]'s name is now [ID]"
			M.name=ID

	ChangeWorldStatus()
		set category="Staff"
		world.status = input("What is the new world status?","Change World Status",world.status)

	SetServerDelay()
		set name = "Set Delay"
		set category = "Staff"
		set desc = "Set the delay for processing commands"
		var/nDelay = input(usr, "What do you want to set the tick_lag to?[ascii2text(10)]Current tick_lag is [world.tick_lag]","Set World Delay","1") as null|num
		if (nDelay == null)
			nDelay = 1
		else if (nDelay == 0)
			nDelay = 1
		else if (nDelay > 100)
			nDelay = 10
		else if (nDelay < 10)
			nDelay = 1
		world.tick_lag = nDelay
		text2file("[time2text(world.realtime)]: server delay was edited by [usr]<BR>","GMlog.html")
		world << "<font color=red><i>World delay set to [(nDelay/10)] second(s)</i></strong>"


	Make_Ninja_Rank(mob/M in world)
		set category = "Staff"
		switch(input("What Rank do you wish to give them?", text) in list ("Student","Genin","Chuunin","Jounin","ANBU","Cancel",))
			if("Student")
				world<<"[M] is now a <font color=green>Student"
				M.rank = "Student"
			if("Genin")
				world<<"[M] is now a <font color=green>genin"
				M.rank = "Genin"
				M.cap = Gcap
				var/obj/Headband/B = new/obj/Headband
				B.loc = M
			if("Chuunin")
				world<<"[M] is now a <font color=Blue>Chuunin"
				M.rank = "Chuunin"
				M.cap = Ccap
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
				if(M.Village == "Sound")
					var/obj/SoundChuuninVest/G = new/obj/SoundChuuninVest
					G.loc = M
			if("Jounin")
				world<<"[M] is now a <font color=red>Jounin"
				M.rank = "Jounin"
				M.cap = Jcap
				var/obj/Jouninsuit/B = new/obj/Jouninsuit
				B.loc = M
			if("ANBU")
				world<<"[M] is now a <font color=green>ANBU"
				M.rank = "ANBU"
				M.cap = Acap
				var/obj/anbuC/Z = new()
				Z.loc=M
				M.random = rand(1,3)
				if(M:random == 1)
					var/obj/Banbu/B = new/obj/Banbu
					B.loc = usr
				if(M:random == 2)
					var/obj/Ranbu/R = new/obj/Ranbu
					R.loc = usr
				if(M:random == 3)
					var/obj/Ganbu/G = new/obj/Ganbu
					G.loc = usr
			if("Cancel")
			 return


	World_Mute()
		set category = "Staff"
		set name = "World Mute"
		world << "<b><font color=red><font size=1>[src] mutes the world!"
		worldC=0
	World_Unmute()
		set category = "Staff"
		set name = "World Unmute"
		world << "<b><font color=red><font size=1>[src] unmutes the world!"
		worldC=1

	Coords(varX as num, varY as num, varZ as num)
		set name = "Coords"
		set category = "Staff"
		set desc = "X,Y,Z"
		if(varX > world.maxx) // if the number they put in is higher than the map's highest point make it go as close as it can, that way they dont go off map and have to relog
			src.x = world.maxx
		else
			if(varX < 1) // if its less than one go to one since you cant have negative map points
				src.x = 1
		if(varY > world.maxy)
			src.y = world.maxy
		else
			if(varY < 1)
				src.y = 1
		if(varZ > world.maxz)
			src.z = world.maxz
		else
			if(varZ < 1)
				src.z = 1
		src.loc = locate(varX,varY,varZ)

	Boot()
		set name = "Boot"
		set category = "Staff"
		var/varPeople = list()              // make a new var for the player list
		for(var/mob/T in world) // for each player in the world..
			varPeople += T         // add it to that list
		var/M = input("Who would you like to boot?","Boot") in varPeople + list("Cancel")
		if(M == "Cancel")
			return
		if(src.client)
			if(M == src)
				src << "You can't boot yourself!"
				text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
				return
			if(M:Rank2 == "Administrator" || M:Rank2 == "Moderator"||M:Rank2=="Owner"||M:Rank2=="Co-Owner")
				src << "Can't boot staff!"
				text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
			else
				if(M != null)     // make sure they havn't signed off any time soon.
					var/R = input("Why are you booting [M:name]?","Boot") as text|null
					if(R == "" || R == null)
						world << "A magical foot appears up [M:name]'s rear and and boots it off the server!"
						text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
					else
						world << "A magical foot appears up [M:name]'s rear and and boots it off the server while yelling \"[R]\""
						text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
					del(M)
	Summon(mob/M in world)
		set name = "Summon"
		set category = "Staff"
		if(M != src) // so they cant summon themself
			M.loc = locate(usr.x,usr.y-1,usr.z)
			src.dir = SOUTH // face them
			M << "You have been summoned by [src.name]"

	Teleport(obj/M as obj|mob in world)
		set popup_menu = 0
		set category = "Staff"
		set desc = "Teleport to an obj or mob"
		M << "[usr] teleports next to you"
		usr << "You teleport next to [M]"
		usr.loc = locate(M.x,M.y-1,M.z)

	Restore(M as mob in world)
		set name = "Restore"
		set category = "Staff"
		M:health = M:maxhealth
		M:chakra = M:Mchakra
		M << output("your restored happy?!?!","Chat")

	Delete(M as mob|obj|turf in view(src))
		set name = "Delete"
		set category = "Staff"
		del(M)

	MusicPlay(S as sound)
		set name = "Music Play"
		set category = "Staff"
		view(src) << sound(S,0)
		view(src) << "[src.name] plays [S] for us!"

	MusicStop()
		set name = "Music Stop"
		set category = "Staff"
		view(src) << sound(null)
		view(src) << "[src.name] has stopped the music!"

	Reboot()
		set name = "Reboot"
		set category = "Staff"
		world << "World Rebooting in 30 seconds. Save!"
		sleep(250)
		world << "Reboot in 5"
		sleep(10)
		world << "4"
		sleep(10)
		world << "3"
		sleep(10)
		world << "2"
		sleep(10)
		world << "1"
		sleep(10)
		world.Reboot()

	Announce(txt as text) // this isn't anything fancy so you can use your own html and do whatever you want.
		set name = "Announce"
		set category = "Staff"
		world << "<font face=verdana><font size=3><b><center>[usr] would like to announce:<center><font color=silver>[txt]"

	LAnnounce(txt as text) // L for local...
		set name = "LAnnounce"
		set category = "Staff"
		view(src) << "[txt]"

	Create()
		set name = "Create"
		set category = "Staff"
		var/varItem
		var/varType = input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
		if(varType == "Cancel")
			return
		if(varType == "Object")
			varItem = input("What do you want to make?","Create obj") in typesof(/obj) + list("Cancel")
		if(varType == "Mob")
			varItem = input("What do you want to make?","Create mob") in typesof(/mob) + list("Cancel")
		if(varType == "Turf")
			varItem = input("What do you want to make?","Create turf") in typesof(/turf) + list("Cancel")
		if(varItem == "Cancel")
			return
		new varItem(locate(src.x,src.y,src.z))

	WorldRestore()
		set category="Staff"
		world.Repop()
		world<< "<font color=Red><font size=1> The World has been Restored by [usr]"

	Freeze(mob/M in world)
		set name = "Freeze"
		set category = "Staff"
		M.Frozen = 1

	Unfreeze(mob/M in world)
		set name = "Unfreeze"
		set category = "Staff"
		M.Frozen = 0

	ForceNewName(M as mob in world)
		set name = "Force New Name"
		set category = "Staff"
		GotoName
		var/varOldName = M:name
		var/varNewName = input(M,"[src:name] has asked you to change your name","New Name","[M:name]") as text
		if(varNewName == varOldName)
			M << "Can't have your old name!"
			goto GotoName
		if(length(varNewName) < 1 || length(varNewName) > 40)
			M << "Invalid length!"
			goto GotoName
		if(alert("Is this new name ok?",varNewName,"Yes","No") == "No")
			M << "[src] disapproves"
			goto GotoName
		M:name = varNewName
		world << "[varOldName] is now [varNewName]"

	GMOOC(msg as text)
		set category = "Staff"
		set name = "GM OOC"
		for(var/mob/M in world)
			if(M.GM)
				M<<"(GM OOC)( [usr]: [msg] )"



	Make_Certain_Rank(mob/M in world)
		set category = "Staff"
		switch(input("What Rank do you wish to give them?", text) in list ("Player","Enforcer","Admin","Chuunin Host","Tourny Host","Moderator","Cancel",))
			if("Player")
				if(M.key=="Tenkichi" ||M.key=="GokuDeath" ||M.key=="")
					usr << "What the Fuck are you thinking"
					return
				M.Rank2 = "Player"
				M.verbs -= typesof(/mob/Admin/verb)
				M.verbs -= typesof(/mob/ChuuninHost/verb)
				M.verbs -= typesof(/mob/Enforcer/verb)
				M.verbs -= typesof(/mob/TournyHost/verb)
				world<< "<font size=1> [M] Has been Granted <font color=Green>Player Powers "
				if(M.key=="Tenkichi" ||M.key=="GokuDeath" ||M.key=="")
					usr << "What the Fuck are you thinking"
					return
			if("Enforcer")
				M.Rank2 = "Enforcer"
				M.verbs += typesof(/mob/Enforcer/verb)
				world<< "<font size=1> [M] Has been Granted <font color=Red>Enforcer Powers "
				if(M.key=="Tenkichi" ||M.key=="GokuDeath" ||M.key=="")
					usr << "What the Fuck are you thinking"
					return
			if("Admin")
				if(M.key=="Tenkichi" ||M.key=="GokuDeath" ||M.key=="")
					usr << "What the Fuck are you thinking"
					return
				M.Rank2 = "Administrator"
				M.verbs += typesof(/mob/Admin/verb)
				world<< "<font color=Red><font size=1> [M] Has been Granted Admin Powers "
			if("Chuunin Host")
				M.verbs += typesof(/mob/ChuuninHost/verb)
				world<< "<font color=Blue><font size=1> [M] Has been Granted Powers To Host a Chuunin Exam"
			if("Tourny Host")
				M.verbs += typesof(/mob/TournyHost/verb)
				world<< "<font color=Blue><font size=1> [M] Has been Granted Powers To Host a Tournament"
				if(M.key=="Tenkichi" ||M.key=="GokuDeath" ||M.key=="")
					usr << "What the Fuck are you thinking"
					return
			if("Moderator")
				M.Rank2 = "Moderator"
				M.verbs -= typesof(/mob/Enforcer/verb)
				M.verbs += /mob/Enforcer/verb/Boot
				M.verbs += /mob/Admin/verb/Reboot
				M.verbs += /mob/Enforcer/verb/Announce
				M.verbs += /mob/Admin/verb/LAnnounce
				M.verbs += /mob/Admin/verb/Coords
				M.verbs += /mob/Enforcer/verb/Summon
				M.verbs += /mob/Enforcer/verb/Teleport
				M.verbs += /mob/Enforcer/verb/Mute
				M.verbs += /mob/Enforcer/verb/Unmute
				M.verbs += /mob/Enforcer/verb/World_Mute
				M.verbs += /mob/Enforcer/verb/World_Unmute
				M.verbs += /mob/Enforcer/verb/Key_Ban
				M.verbs += /mob/Enforcer/verb/UnBanKey
				M.verbs += /mob/Enforcer/verb/GMOOC
				M.verbs += /mob/Enforcer/verb/ForceNewName
				world<< "<font color=Blue><font size=1> [M] Has been Granted Moderator Powers "
			if("Cancel")
			 return

	AutoReboot()
		set category="Staff"
		AutoReboot()

	Edit(var/O as obj|mob|turf in view(src))
		set name = "Edit"
		set category = "Staff"
		var/variable = input("Which var?","Var") in O:vars + list("Cancel")
		if(variable == "Cancel")
			return
		var/default
		var/typeof = O:vars[variable]
		if(isnull(typeof))
			default = "Text"
		else if(isnum(typeof))
			default = "Num"
			dir = 1
		else if(istext(typeof))
			default = "Text"
		else if(isloc(typeof))
			default = "Reference"
		else if(isicon(typeof))
			typeof = "\icon[typeof]"
			default = "Icon"
		else if(istype(typeof,/atom) || istype(typeof,/datum))
			default = "Type"
		else if(istype(typeof,/list))
			default = "List"
		else if(istype(typeof,/client))
			default = "Cancel"
		else
			default = "File"
		var/class = input("What kind of variable?","Variable Type",default) in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
		switch(class)
			if("Cancel")
				return
			if("Restore to default")
				O:vars[variable] = initial(O:vars[variable])
				text2file("[time2text(world.realtime)]: [O] was restored to default by [usr]<BR>","GMlog.html")
			if("Text")
				O:vars[variable] = input("Enter new text:","Text",O:vars[variable]) as text
				text2file("[time2text(world.realtime)]: [O] had one of his [variable] edited with text by [usr]<BR>","GMlog.html")
			if("Num")
				O:vars[variable] = input("Enter new number:","Num",O:vars[variable]) as num
				text2file("[time2text(world.realtime)]: [O] had one of his [variable] edited with numbers by [usr]<BR>","GMlog.html")
			if("Type")
				O:vars[variable] = input("Enter type:","Type",O:vars[variable]) in typesof(/obj,/mob,/area,/turf)
			if("Reference")
				O:vars[variable] = input("Select reference:","Reference",O:vars[variable]) as mob|obj|turf|area in world
			if("File")
				O:vars[variable] = input("Pick file:","File",O:vars[variable]) as file
			if("Icon")
				O:vars[variable] = input("Pick icon:","Icon",O:vars[variable]) as icon
			if("List")
				input("This is what's in [variable]") in O:vars[variable] + list("Close")
			if("Null")
				if(alert("Are you sure you want to clear this variable?","Null","Yes","No") == "Yes")
					O:vars[variable] = null


	Chuuninexam()
		set category = "Staff"
		set name = "Chuunin Examination"
		if(!Chuunintime)
			usr<<"You will be teleported to the Chuunin host room when it starts"
			world<< "<font size=3><font color=green>An Exam has Started check Exams tab for Info"
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 5 minutes - Go to the Chuunin room theres one in all Villages...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 4 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 3 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 2 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 1 minute...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>Chuunin exam has now started...","Exam")
			Chuunintime=1
			usr.loc=locate(360,12,2)
		else
			world<<"Chuunin Exam Part one over"
			Chuunintime=0

	Geninexam()
		set category = "Staff"
		set name = "Genin Examination"
		if(!Genintime)
			world<< "<font size=3><font color=green>An Exam has Started check Exams tab for Info"
			world<<output("<font size=3><font color=red>There will be a Genin exam in 5 minutes - Go to the Genin room theres one in all Villages...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Genin exam in 4 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Genin exam in 3 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Genin exam in 2 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Genin exam in 1 minute...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>Genin exam has now started...","Exam")
			Genintime=1
		else
			world<<"Genin Exam Part one over"
			Genintime=0

	Take_Admin(mob/M in world)
		set category="Staff"
		M.verbs -= typesof(/mob/Admin/verb)

	Player_Check()
		set category = "Staff"
		set desc="Check player IPs and Keys"
		usr<<"<font color=silver>Player Information:"
		for(var/mob/M in world)
			if(M.client)
				usr<<"<font color=silver>  Name: [M.name]. Key: [M.key]. Address: [M.client.address]."
	Key_Ban(mob/M in world)
		set category = "Staff"
		set desc = "Key ban a player from the world."
		if(!M) return
		if(M==usr)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(M.key=="GokuDeath")
			usr << "What the Fuck are you thinking"
			return
		if(M.client)
			Bans:Add(M.key)
			Bans[M.key]="[M.client.address]"
			del(M)
		else
			usr<<"<font color = red>You cant ban npc's.</font>"
	UnBanKey(Key in Bans)
		set category = "Staff"
		set desc = "Key Unban a player."
		if(!Key) return
		var/confirm=input(usr,"Unban","Really unban [Key]?") in list("Yes","No")
		switch(confirm)
			if("Yes")
				Bans:Remove(Key)
			if("No")
				return
	IPBan(mob/M in world)
		set category = "Staff"
		set desc = "IP Ban Someone in the world."
		if(!M) return
		if(M==usr)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(M.key==""||M.key==""||M.key=="")
			usr << "o_O"
			return
		if(M.client)
			IPBans:Add(M.client.address)//Adds the players key to the ban list.
			del(M)// after adding the mobs key to the ban list they are then deleted from the world.
		else
			usr<<"<font color = red>You can only ban non-npc's."
	UnBanIP(IP in IPBans)
		set category = "Staff"
		set desc = "IP UnBan Someone."
		if(!IP) return
		var/confirm=input(usr,"Unban","Really unban [IP]?") in list("Yes","No")
		switch(confirm)
			if("Yes")
				IPBans:Remove(IP)
			if("No")
				return
	Manual_Ban(mkey as text)
		set category = "Staff"
		set desc = "Manualy Enter a key to ban."
		if(!mkey) return
		if(mkey in Bans)
			usr<<"They are already banned!</font>"
			return
		if(mkey==usr.key)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(mkey=="GokuDeath")
			usr << "You must Be Stupid  <.<"
			return
		Bans:Add(mkey)

mob/owner/verb/DeathVerb(mob/M in world)
	set name = "Death"
	set category = "Staff"
	if(alert("Are you sure you want to cast death on [M]?","Death","Yes","No") == "Yes")
		M.health = 0
		M.Death(usr)
		if(M)
			M.dead=1

	// -- LEVEL 5 GM VERBS --

mob/Mowner2/verb

	Make_Nagotan_Clan(mob/M in world)
		set category = "Admin"
		M.Clan = "Nagotan"
		M.sharinneganclan = 1

	Make_Nagato_Main(mob/M in world)
		set category = "Admin"
		M.Clan = "Rokudou"
		M << "<B><font color = blue>You have acquired Rin'negan!!"
		M.learnedRinnegan = 1
		M.verbs += new /mob/pein/verb/RinneganMain()
		M.verbs += new /mob/pein/verb/FormBlade()
		M.icon = 'rokudou base main.dmi'
		M.Oicon = 'rokudou base main.dmi'
		M.SaveK()

	CheckPack(M as mob in world)
		set name = "Check Inventory"
		set category = "Admin"
		var/varPackList = list()
		if(locate(/obj) in M:contents)
			for(var/obj/O in M:contents)
				varPackList += O
		else
			src << "[M:name] has an empty inventory!"
			return
		var/varPackItem = input("Pick an item from [M:name]'s inventory","Check Pack") in varPackList + list("Cancel")
		if(varPackItem != "Cancel")
			if(alert("Would you like to delete [varPackItem:name] from [M:name]'s pack?","[varPackItem:name]","Yes","No") == "Yes")
				del(varPackItem)

	Max_Out_HandSeals(mob/M in world)
		set category = "Admin"
		M.seals = 100
		M.sealtime = 1

	Make_Kyuubi(mob/M in world)
		set category = "Admin"
		set name = "Give Kyuubi"
		M.Kyuubi=1
		M<< output("You feel a tingle but you don't pay any mind to it.","Chat")
		usr<< output("You have given [M] Kyuubi","Chat")
		M.verbs += /mob/Demon/verb/DKyuubi
		return

	Make_Rokubi(mob/M in world)
		set category = "Admin"
		set name = "Give Rokubi"
		M.Rokubi=1
		M<< output("You feel a tingle but you don't pay any mind to it.","Chat")
		usr<< output("You have given [M] Rokubi","Chat")
		M.verbs += /mob/Demon/verb/DRokubi
		return

	Make_Shichibi(mob/M in world)
		set category = "Admin"
		set name = "Give Shichibi"
		M.Shichibi=1
		M<< output("You feel a tingle but you don't pay any mind to it.","Chat")
		usr<< output("You have given [M] Shichibi","Chat")
		M.verbs += /mob/Demon/verb/DShichibi
		return

	Make_Hachibi(mob/M in world)
		set category = "Admin"
		set name = "Give Hachibi"
		M.Hachibi=1
		M<< output("You feel a tingle but you don't pay any mind to it.","Chat")
		usr<< output("You have given [M] Hachibi","Chat")
		M.verbs += /mob/Demon/verb/DHachibi
		return

	Make_Nibi(mob/M in world)
		set category = "Admin"
		set name = "Give Nibi"
		M.Nibi=1
		M<< output("You feel a tingle but you don't pay any mind to it.","Chat")
		usr<< output("You have given [M] Nibi","Chat")
		M.verbs += /mob/Demon/verb/DNibi
		return

	Make_Gobi(mob/M in world)
		set category = "Admin"
		set name = "Give Gobi"
		M.Gobi=1
		M<< output("You feel a tingle but you don't pay any mind to it.","Chat")
		usr<< output("You have given [M] Gobi","Chat")
		M.verbs += /mob/Demon/verb/DGobi
		return

	Curse_Seal_Someone(mob/M in world)
		set category = "Admin"
		set name = "Give Curse Seal(Sasuke)"
		M.bit=1
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have given [M] a chance at Curse seal","Chat")
		M.verbs += /mob/Demon/verb/CursedSeal
		return

	Sakon_Curse_Seal_Someone(mob/M in world)
		set category = "Admin"
		set name = "Give Curse Seal(Sakon/Ukon)"
		M.SakonCS=1
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have given [M] a chance at Curse seal","Chat")
		M.verbs += /mob/Demon/verb/SakonCursedSeal
		return

	Juugo_Curse_Seal_Someone(mob/M in world)
		set category = "Admin"
		set name = "Give Curse Seal(Juugo)"
		M.JuugoCS=1
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have given [M] a chance at Curse seal","Chat")
		M.verbs += /mob/Demon/verb/JuugoCS1
		return

	Tayuya_Curse_Seal_Someone(mob/M in world)
		set category = "Admin"
		set name = "Give Curse Seal(Tayuya)"
		M.TayuyaCS=1
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have given [M] a chance at Curse seal","Chat")
		M.verbs += /mob/Demon/verb/TayuyaCursedSeal
		return

	Jiroubou_Curse_Seal_Someone(mob/M in world)
		set category = "Admin"
		set name = "Give Curse Seal(Jiroubou)"
		M.JiroubouCS=1
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have given [M] a chance at Curse seal","Chat")
		M.verbs += /mob/Demon/verb/JiroubouCursedSeal
		return

	Kidomaru_Curse_Seal_Someone(mob/M in world)
		set category = "Admin"
		set name = "Give Curse Seal(Kidomaru)"
		M.KidomaruCS=1
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have given [M] a chance at Curse seal","Chat")
		M.verbs += /mob/Demon/verb/KidomaruCursedSeal
		return

	Kimmimaro_Curse_Seal_Someone(mob/M in world)
		set category = "Admin"
		set name = "Give Curse Seal(Kimmimaro)"
		M.KimmimaroCS=1
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have given [M] a chance at Curse seal","Chat")
		M.verbs += /mob/Demon/verb/KimmimaroCursedSeal
		return

	Make_Shukaku(mob/M in world)
		set category = "Admin"
		set name = "Give Shukaku"
		M.Shukaku=1
		M<<output("You feel a great urge for blood and you can't over come it.","Chat")
		usr<<output("You have given [M] a chance at Shukaku","Chat")
		M.verbs += /mob/Demon/verb/DShukaku
		return

	Make_Yonbi(mob/M in world)
		set category = "Admin"
		set name = "Give Yonbi"
		M.Yonbi=1
		M<<output("You feel a great urge to kill but you manage to ignore it.","Chat")
		usr<<output("You have given [M] a chance at Yonbi","Chat")
		M.verbs += /mob/Demon/verb/DYonbi
		return

	Make_Sanbi(mob/M in world)
		set category = "Admin"
		set name = "Give Sanbi"
		M.Sanbi=1
		M<<output("You feel a great urge to kill but you manage to ignore it.","Chat")
		usr<<output("You have given [M] a chance at Sanbi","Chat")
		M.verbs += /mob/Demon/verb/DSanbi
		return

	Remove_Kyuubi(mob/M in world)
		set category = "Admin"
		set name = "Remove Kyuubi"
		M.Kyuubi=0
		M<< output("You feel a tingle but you don't pay any mind to it.","Chat")
		usr<< output("You have removed [M]'s Kyuubi","Chat")
		M.verbs -= /mob/Demon/verb/DKyuubi
		return

	Remove_Rokubi(mob/M in world)
		set category = "Admin"
		set name = "Remove Rokubi"
		M.Rokubi=0
		M<< output("You feel a tingle but you don't pay any mind to it.","Chat")
		usr<< output("You have removed [M]'s Rokubi","Chat")
		M.verbs -= /mob/Demon/verb/DRokubi
		return

	Remove_Shichibi(mob/M in world)
		set category = "Admin"
		set name = "Remove Shichibi"
		M.Shichibi=0
		M<< output("You feel a tingle but you don't pay any mind to it.","Chat")
		usr<< output("You have removed [M]'s Shichibi","Chat")
		M.verbs -= /mob/Demon/verb/DShichibi
		return

	Remove_Hachibi(mob/M in world)
		set category = "Admin"
		set name = "Remove Hachibi"
		M.Hachibi=0
		M<< output("You feel a tingle but you don't pay any mind to it.","Chat")
		usr<< output("You have removed [M]'s Hachibi","Chat")
		M.verbs -= /mob/Demon/verb/DHachibi
		return

	Remove_Nibi(mob/M in world)
		set category = "Admin"
		set name = "Remove Nibi"
		M.Nibi=0
		M<< output("You feel a tingle but you don't pay any mind to it.","Chat")
		usr<< output("You have removed [M]'s Nibi","Chat")
		M.verbs -= /mob/Demon/verb/DNibi
		return

	Remove_Gobi(mob/M in world)
		set category = "Admin"
		set name = "Remove Gobi"
		M.Gobi=0
		M<< output("You feel a tingle but you don't pay any mind to it.","Chat")
		usr<< output("You have removed [M]'s Gobi","Chat")
		M.verbs -= /mob/Demon/verb/DGobi
		return

	Remove_Curse_Seal(mob/M in world)
		set category = "Admin"
		set name = "Remove Curse Seal(Sasuke)"
		M.bit=0
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have removed [M]'s chance at Curse seal","Chat")
		M.verbs -= /mob/Demon/verb/CursedSeal
		return

	Remove_Sakon_Curse_Seal(mob/M in world)
		set category = "Admin"
		set name = "Remove Curse Seal(Sakon/Ukon)"
		M.SakonCS=0
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have removed [M]'s chance at Curse seal","Chat")
		M.verbs -= /mob/Demon/verb/SakonCursedSeal
		return

	Remove_Tayuya_Curse_Seal(mob/M in world)
		set category = "Admin"
		set name = "Remove Curse Seal(Tayuya)"
		M.TayuyaCS=0
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have removed [M]'s chance at Curse seal","Chat")
		M.verbs -= /mob/Demon/verb/TayuyaCursedSeal
		return

	Remove_Jiroubou_Curse_Seal(mob/M in world)
		set category = "Admin"
		set name = "Remove Curse Seal(Jiroubou)"
		M.JiroubouCS=0
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have removed [M]'s chance at Curse seal","Chat")
		M.verbs -= /mob/Demon/verb/JiroubouCursedSeal
		return

	Remove_Kidomaru_Curse_Seal(mob/M in world)
		set category = "Admin"
		set name = "Remove Curse Seal(Kidomaru)"
		M.KidomaruCS=0
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have removed [M]'s chance at Curse seal","Chat")
		M.verbs -= /mob/Demon/verb/KidomaruCursedSeal
		return

	Remove_Kimmimaro_Curse_Seal(mob/M in world)
		set category = "Admin"
		set name = "Remove Curse Seal(Kimmimaro)"
		M.KimmimaroCS=0
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have removed [M]'s chance at Curse seal","Chat")
		M.verbs -= /mob/Demon/verb/KimmimaroCursedSeal
		return

	Remove_Juugo_Curse_Seal(mob/M in world)
		set category = "Admin"
		set name = "Remove Curse Seal(Juugo)"
		M.JuugoCS=0
		M<<output("You feel a great urge to avenge the faults of the past.","Chat")
		usr<<output("You have given [M] a chance at Curse seal","Chat")
		M.verbs -= /mob/Demon/verb/JuugoCS1
		return

	Remove_Shukaku(mob/M in world)
		set category = "Admin"
		set name = "Remove Shukaku"
		M.Shukaku=0
		M<<output("You feel a great urge for blood and you can't over come it.","Chat")
		usr<<output("You have removed [M]'s a chance at Shukaku","Chat")
		M.verbs -= /mob/Demon/verb/DShukaku
		return

	Remove_Yonbi(mob/M in world)
		set category = "Admin"
		set name = "Remove Yonbi"
		M.Yonbi=0
		M<<output("You feel a great urge to kill but you manage to ignore it.","Chat")
		usr<<output("You have removed [M]'s a chance at Yonbi","Chat")
		M.verbs -= /mob/Demon/verb/DYonbi
		return

	Remove_Sanbi(mob/M in world)
		set category = "Admin"
		set name = "Remove Sanbi"
		M.Sanbi=0
		M<<output("You feel a great urge to kill but you manage to ignore it.","Chat")
		usr<<output("You have removed [M]'s a chance at Sanbi","Chat")
		M.verbs -= /mob/Demon/verb/DSanbi
		return

	Teleport_To_Owner_Area()
		set category="Commands"
		usr.loc=locate(131,4,4)

	ShukakuAttack()
		set category="Admin"
		set name="Start Shukaku Attack"
		usr.ShukakuStart()
	KyuubiAttack()
		set category="Admin"
		set name="Start Kyuubi Attack"
		usr.KyuubiStart()
	SanbiAttack()
		set category="Admin"
		set name="Start Sanbi Attack"
		usr.SanbiStart()
	HachibiAttack()
		set category="Admin"
		set name="Start Hachibi Attack"
		usr.HachibiStart()
	NibiAttack()
		set category="Admin"
		set name="Start Nibi Attack"
		usr.NibiStart()
	GobiAttack()
		set category="Admin"
		set name="Start Gobi Attack"
		usr.GobiStart()


	GiveDoujutsuJutsu(mob/M in world)
		set name = "Give Doujutsu Jutsu"
		set category = "Admin"
		switch(input("What Jutsu do you wish to give them?", text) in list("Byakugan","Eye Piece","Eternal Mangekyou Sharingan","Hatake Sharingan","Hatake Mangekyou Sharingan","Mangekyou Sharingan","Rin'negan","Sharingan","Steal Mangekyou Sharingan","Cancel"))
			if("Hatake Sharingan")
				M << "<B><font color = blue>You obtained Half the Sharingan!"
				M.verbs += new /mob/hatake/verb/Use_Sharingan()
				M.learnedUse_Sharingan=1
				M.learnedHatakeSharingan=1
			if("Hatake Mangekyou Sharingan")
				M << "<B><font color = blue>Your sharingan eye forms a wierd shape!!"
				M.verbs += new /mob/hatake/verb/Hatake_Mangekyou()
				M.learnedHatake_Mangekyou = 1
			if("Sharingan")
				M << "<B><font color = blue>Your sharingan has activated!!"
				M.verbs += new /mob/uchiha/verb/Sharingan()
				M.hassharinganalready += 1
				M.learnedSharingan = 1
			if("Mangekyou Sharingan")
				M << "<B><font color = blue>You learned Mangekyou Sharingan!"
				M.verbs += new /mob/uchiha/verb/MangekyouPrep()
				M.hasmsalready += 1
				M.learnedMangekyouPrep = 1
				M.random = rand(1,6)
				if(random==1)
					M.MangekyouSasuke = 1
					M.MangekyouMadara = 0
					M.MangekyouItachi = 0
					M.MangekyouBrother = 0
					M.MangekyouCustom1 = 0
					M.MangekyouCustom2 = 0
					M.SaveK()
				if(random==2)
					M.MangekyouSasuke = 0
					M.MangekyouMadara = 1
					M.MangekyouItachi = 0
					M.MangekyouBrother = 0
					M.MangekyouCustom1 = 0
					M.MangekyouCustom2 = 0
					M.SaveK()
				if(random==3)
					M.MangekyouSasuke = 0
					M.MangekyouMadara = 0
					M.MangekyouItachi = 1
					M.MangekyouBrother = 0
					M.MangekyouCustom1 = 0
					M.MangekyouCustom2 = 0
					M.SaveK()
				if(random==4)
					M.MangekyouSasuke = 0
					M.MangekyouMadara = 0
					M.MangekyouItachi = 0
					M.MangekyouBrother = 1
					M.MangekyouCustom1 = 0
					M.MangekyouCustom2 = 0
					M.SaveK()
				if(random==5)
					M.MangekyouSasuke = 0
					M.MangekyouMadara = 0
					M.MangekyouItachi = 0
					M.MangekyouBrother = 0
					M.MangekyouCustom1 = 1
					M.MangekyouCustom2 = 0
					M.SaveK()
				if(random==6)
					M.MangekyouSasuke = 0
					M.MangekyouMadara = 0
					M.MangekyouItachi = 0
					M.MangekyouBrother = 0
					M.MangekyouCustom1 = 0
					M.MangekyouCustom2 = 1
					M.SaveK()
			if("Steal Mangekyou Sharingan")
				M << "<B><font color = blue>You learned how to Steal someones Mangekyou Sharingan!"
				M.verbs += new /mob/uchiha/verb/mangekyoustealleft()
				M.hasstealmsalready += 1
				M.learnedmangekyoustealleft = 1
			if("Eye Piece")
				M << "<B><font color = blue>You learned EyePiece!!"
				M.verbs += new /mob/Deidara/verb/EyePiece()
				M.learnedEyePiece = 1
			if("Rin'negan")
				M << "<B><font color = blue>You have acquired Rin'negan!!"
				M.learnedRinnegan = 1
				M.random = rand(1,9)
				if(random==1)
					M.icon = 'rokudou base5.dmi'
					M.Oicon = 'rokudou base5.dmi'
					M.verbs += new /mob/pein/verb/FormBlade()
					M.verbs += new /mob/pein/verb/RinneganBodyFive()
					M.SaveK()
				if(random==2)
					M.icon = 'rokudou base4.dmi'
					M.Oicon = 'rokudou base4.dmi'
					M.verbs += new /mob/pein/verb/FormBlade()
					M.verbs += new /mob/pein/verb/RinneganBodyFour()
					M.SaveK()
				if(random==3)
					M.icon = 'rokudou base3.dmi'
					M.Oicon = 'rokudou base3.dmi'
					M.verbs += new /mob/pein/verb/FormBlade()
					M.verbs += new /mob/pein/verb/RinneganBodyThree()
					M.SaveK()
				if(random==4)
					M.icon = 'rokudou base2.dmi'
					M.Oicon = 'rokudou base2.dmi'
					M.verbs += new /mob/pein/verb/FormBlade()
					M.verbs += new /mob/pein/verb/ChakraBarrier()
					M.verbs += new /mob/pein/verb/RinneganBodyTwo()
					M.SaveK()
				if(random==5)
					M.verbs += new /mob/pein/verb/RinneganBodyOne()
					M.verbs += new /mob/pein/verb/FormBlade()
					M.verbs += new /mob/pein/verb/BanshouTenin()
					M.icon = 'rokudou base1.dmi'
					M.Oicon = 'rokudou base1.dmi'
					M.SaveK()
				if(random==6)
					M.verbs += new /mob/pein/verb/RinneganMain()
					M.verbs += new /mob/pein/verb/FormBlade()
					M.icon = 'rokudou base main.dmi'
					M.Oicon = 'rokudou base main.dmi'
					M.SaveK()
				if(random==7)
					M.verbs += new /mob/pein/verb/Rinnegan()
					M.SaveK()
				if(random==8)
					M.verbs += new /mob/pein/verb/Rinnegan()
					M.SaveK()
				if(random==9)
					M.verbs += new /mob/pein/verb/Rinnegan()
					M.SaveK()
			if("Byakugan")
				M << "<B><font color = blue>Your byakugan has activated!!"
				M.verbs += new /mob/hyuuga/verb/Byakugan()
				M.learnedByakugan = 1
			if("Cancel")
				return

	RemoveDoujutsuJutsu(mob/M in world)
		set name = "Remove Doujutsu Jutsu"
		set category = "Admin"
		switch(input("What Jutsu do you wish to give them?", text) in list("Byakugan","Eye Piece","Eternal Mangekyou Sharingan","Hatake Sharingan","Hatake Mangekyou Sharingan","Mangekyou Sharingan","Rin'negan","Sharingan","Steal Mangekyou Sharingan","Cancel"))
			if("Hatake Sharingan")
				M << "<B><font color = blue>You lost Half the Sharingan!"
				M.verbs -= new /mob/hatake/verb/Use_Sharingan()
				M.learnedUse_Sharingan=0
				M.learnedHatakeSharingan=0
			if("Hatake Mangekyou Sharingan")
				M << "<B><font color = blue>Your sharingan eye de-forms the wierd shape!!"
				M.verbs -= new /mob/hatake/verb/Hatake_Mangekyou()
				M.learnedHatake_Mangekyou = 0
			if("Sharingan")
				M << "<B><font color = blue>Your sharingan vanishes from use!!"
				M.verbs -= new /mob/uchiha/verb/Sharingan()
				M.hassharinganalready = 0
				M.learnedSharingan = 0
				M.SaveK()
			if("Mangekyou Sharingan")
				M << "<B><font color = blue>Your Mangekyou Sharingan vanishes from use!!"
				M.verbs -= new /mob/uchiha/verb/MangekyouPrep()
				M.hasmsalready = 0
				M.learnedMangekyouPrep = 0
				M.MangekyouSasuke = 0
				M.MangekyouMadara = 0
				M.MangekyouItachi = 0
				M.MangekyouBrother = 0
				M.MangekyouCustom1 = 0
				M.MangekyouCustom2 = 0
				M.SaveK()
			if("Steal Mangekyou Sharingan")
				M << "<B><font color = blue>You forgot how to Steal someones Mangekyou Sharingan!"
				M.verbs -= new /mob/uchiha/verb/mangekyoustealleft()
				M.hasstealmsalready += 0
				M.learnedmangekyoustealleft = 0
				M.SaveK()
			if("Eye Piece")
				M << "<B><font color = blue>You lost your EyePiece!!"
				M.verbs -= new /mob/Deidara/verb/EyePiece()
				M.learnedEyePiece = 0
				M.SaveK()
			if("Byakugan")
				M << "<B><font color = blue>Your byakugan has de-activated!!"
				M.verbs -= new /mob/hyuuga/verb/Byakugan()
				M.learnedByakugan = 0
				M.SaveK()
			if("Rin'negan")
				M << "<B><font color = blue>You have lost Rin'negan!!"
				M.learnedRinnegan = 0
				M.icon = 'Base white.dmi'
				M.Oicon = 'Base white.dmi'
				M.verbs -= new /mob/pein/verb/FormBlade()
				M.verbs -= new /mob/pein/verb/RinneganBodyFive()
				M.verbs -= new /mob/pein/verb/FormBlade()
				M.verbs -= new /mob/pein/verb/RinneganBodyFour()
				M.verbs -= new /mob/pein/verb/FormBlade()
				M.verbs -= new /mob/pein/verb/RinneganBodyThree()
				M.verbs -= new /mob/pein/verb/FormBlade()
				M.verbs -= new /mob/pein/verb/ChakraBarrier()
				M.verbs -= new /mob/pein/verb/RinneganBodyTwo()
				M.verbs -= new /mob/pein/verb/RinneganBodyOne()
				M.verbs -= new /mob/pein/verb/FormBlade()
				M.verbs -= new /mob/pein/verb/BanshouTenin()
				M.verbs -= new /mob/pein/verb/RinneganMain()
				M.verbs -= new /mob/pein/verb/FormBlade()
				M.verbs -= new /mob/pein/verb/Rinnegan()
				M.verbs -= new /mob/pein/verb/Rinnegan()
				M.SaveK()
			if("Cancel")
				return

mob/Mowner/verb

	Make_Kage(mob/M in world)
		set category = "Admin"
		switch(input("What Kage do you wish to give them?", text) in list ("Amekage","Hokage","Kazekage","Mizukage","Raikage","Tsuchikage","Cancel",))
			if("Hokage")
				if(M.Village =="Leaf")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Kcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.verbs += typesof(/mob/hokage/verb)
					var/obj/Hokagesuit/B = new/obj/Hokagesuit
					B.loc = M
					var/obj/Hokagehat/R = new/obj/Hokagehat
					R.loc = M
					world << "[M] is now Hokage,[M]"
					M.name="Hokage [M]"
					M.rank = "Hokage"
				else
					usr<<"They are not from Leaf"
			if("Amekage")
				if(M.Village =="Rain")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Kcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.verbs += typesof(/mob/hokage/verb)
					var/obj/Amekagesuit/B = new/obj/Amekagesuit
					B.loc = M
					var/obj/Amekagehat/R = new/obj/Amekagehat
					R.loc = M
					world << "[M] is now Amekage,[M]"
					M.name="Amekage [M]"
					M.rank = "Amekage"
				else
					usr<<"They are not from Rain"
			if("Kazekage")
				if(M.Village =="Sand")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Kcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.verbs += typesof(/mob/hokage/verb)
					var/obj/Kazekagehat/R = new/obj/Kazekagehat
					R.loc = M
					var/obj/Kazekagesuit/S = new/obj/Kazekagesuit
					S.loc = M
					world << "[M] is now Kazekage,[M]"
					M.name="Kazekage [M]"
					M.rank = "Kazekage"
				else
					usr<<"They are not from Sand"
			if("Tsuchikage")
				if(M.Village =="Earth")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Kcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.verbs += typesof(/mob/hokage/verb)
					var/obj/tsuchikagesuit/B = new/obj/tsuchikagesuit
					B.loc = M
					var/obj/tsuchikagehat/R = new/obj/tsuchikagehat
					R.loc = M
					world << "[M] is now Tsuchikage,[M]"
					M.name="Tsuchikage [M]"
					M.rank = "Tsuchikage"
				else
					usr<<"They are not from Earth"
			if("Mizukage")
				if(M.Village =="Mist")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Kcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.verbs += typesof(/mob/hokage/verb)
					var/obj/Mizukagesuit/B = new/obj/Mizukagesuit
					B.loc = M
					var/obj/Mizukagehat/R = new/obj/Mizukagehat
					R.loc = M
					world << "[M] is now Mizukage,[M]"
					M.name="Mizukage [M]"
					M.rank = "Mizukage"
				else
					usr<<"They are not from Mist"
			if("Raikage")
				if(M.Village =="Cloud")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Kcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.verbs += typesof(/mob/hokage/verb)
					var/obj/Raikagesuit/L = new/obj/Raikagesuit
					L.loc = M
					var/obj/Raikagehat/R = new/obj/Raikagehat
					R.loc = M
					world << "[M] is now Raikage,[M]"
					M.name="Raikage [M]"
					M.rank = "Raikage"
				else
					usr<<"They are not from Cloud"
			if("Cancel")
			 return

	Remove_Kage(mob/M in world)
		set category = "Admin"
		switch(input("What Kage do you wish to remove from them?", text) in list ("Amekage","Hokage","Kazekage","Mizukage","Raikage","Tsuchikage","Cancel",))
			if("Hokage")
				if(M.Village =="Leaf")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					Kages.Remove(M.key)
					M.kageorleader = 0
					M.verbs -= typesof(/mob/hokage/verb)
					world << "[M] has had there Kage Rank removed by [usr]"
					for(var/obj/Hokagehat/S in M.contents)
						del(S)
					for(var/obj/Hokagesuit/A in M.contents)
						del(A)
				else
					usr<<"They are not from Leaf"
			if("Amekage")
				if(M.Village =="Rain")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					Kages.Remove(M.key)
					M.kageorleader = 0
					M.verbs -= typesof(/mob/hokage/verb)
					world << "[M] has had there Kage Rank removed by [usr]"
					for(var/obj/Mizukagehat/S in M.contents)
						del(S)
					for(var/obj/Mizukagesuit/A in M.contents)
						del(A)
				else
					usr<<"They are not from Rain"
			if("Kazekage")
				if(M.Village =="Sand")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					Kages.Remove(M.key)
					M.kageorleader = 0
					M.verbs -= typesof(/mob/hokage/verb)
					M.contents -= new/obj/Kazekagehat
					M.contents -= new/obj/Kazekagesuit
					world << "[M] has had there Kage Rank removed by [usr]"
					for(var/obj/Kazekagehat/W in M.contents)
						del(W)
					for(var/obj/Kazekagesuit/R in M.contents)
						del(R)
				else
					usr<<"They are not from Sand"
			if("Tsuchikage")
				if(M.Village =="Earth")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					Kages.Remove(M.key)
					M.kageorleader = 0
					M.verbs -= typesof(/mob/hokage/verb)
					M.contents -= new/obj/tsuchikagesuit
					M.contents -= new/obj/tsuchikagehat
					world << "[M] has had there Kage Rank removed by [usr]"
					for(var/obj/tsuchikagesuit/U in M.contents)
						del(U)
					for(var/obj/tsuchikagehat/J in M.contents)
						del(J)
				else
					usr<<"They are not from Earth"
			if("Mizukage")
				if(M.Village =="Mist")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					Kages.Remove(M.key)
					M.kageorleader = 0
					M.verbs -= typesof(/mob/hokage/verb)
					M.contents -= new/obj/Mizukagesuit
					M.contents -= new/obj/Mizukagehat
					world << "[M] has had there Kage Rank removed by [usr]"
					for(var/obj/Mizukagesuit/O in M.contents)
						del(O)
					for(var/obj/Mizukagehat/L in M.contents)
						del(L)
				else
					usr<<"They are not from Mist"
			if("Raikage")
				if(M.Village =="Cloud")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					Kages.Remove(M.key)
					M.kageorleader = 0
					M.verbs -= typesof(/mob/hokage/verb)
					M.contents -= new/obj/Raikagesuit
					M.contents -= new/obj/Raikagehat
					world << "[M] has had there Kage Rank removed by [usr]"
					for(var/obj/Raikagesuit/P in M.contents)
						del(P)
					for(var/obj/Raikagehat/H in M.contents)
						del(H)
				else
					usr<<"They are not from Cloud"
			if("Cancel")
			 return

	Make_Leader(mob/M in world)
		set category = "Admin"
		switch(input("What Leader do you wish to give them?", text) in list ("Anti Akatsuki Leader","Akatsuki Leader","Hebi Leader","Hawk Leader","Missing Leader","Police Leader","Sound Organization Leader","Spawn Four of the Devil Leader","Cancel",))
			if("Akatsuki Leader")
				if(M.Village =="None")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Lcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.name="Akatsuki Leader [M]"
					M.Village="Akatsuki"
					M.rank="Akatsuki Leader"
					var/obj/AKAH/H = new()
					var/obj/AKAS/S = new()
					H.loc=M
					S.loc=M
					M.akatsukileader=1
					M.akatsukimember=1
					M.leafS=0
					M.missingninjaS=0
					M.mistS=0
					M.sandS=0
					M.soundS=0
					M.earthS=0
					M.rainS=0
					M.grassS=0
					M.akatsukiS=1
					M.soundorgS=0
					M.waterfallS=0
					M.lightningS=0
					M.verbs += /mob/akatsuki/verb/InviteA
					M.verbs += /mob/akatsuki/verb/BootA
					world << "[M] is now [M]"
				else
			if("Anti Akatsuki Leader")
				if(M.Village =="None")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Lcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.name="Anti Akatsuki Leader [M]"
					M.Village="Anti Akatsuki"
					M.rank="Anti Akatsuki Leader"
					var/obj/AKAH/H = new()
					var/obj/AAKAS/S = new()
					H.loc=M
					S.loc=M
					M.akatsukileader=1
					M.akatsukimember=1
					M.leafS=0
					M.missingninjaS=0
					M.mistS=0
					M.sandS=0
					M.soundS=0
					M.earthS=0
					M.rainS=0
					M.grassS=0
					M.akatsukiS=1
					M.soundorgS=0
					M.waterfallS=0
					M.lightningS=0
					M.verbs += /mob/akatsuki/verb/InviteA
					M.verbs += /mob/akatsuki/verb/BootA
					world << "[M] is now [M]"
				else
					usr<<"They are not a Missing Ninja"
			if("Hebi Leader")
				if(M.Village =="None")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Lcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.name="Hebi Leader [M]"
					M.Village="Hebi"
					M.rank="Hebi Leader"
					var/obj/AKAH/H = new()
					var/obj/AKAS/S = new()
					H.loc=M
					S.loc=M
					M.akatsukileader=1
					M.akatsukimember=1
					M.leafS=0
					M.rainS=0
					M.mistS=0
					M.sandS=0
					M.soundS=0
					M.earthS=0
					M.missingninjaS=0
					M.rainS=0
					M.grassS=0
					M.akatsukiS=0
					M.soundorgS=1
					M.waterfallS=0
					M.lightningS=0
					M.verbs += /mob/hebi/verb/InviteHE
					M.verbs += /mob/hebi/verb/BootHE
					world << "[M] is now [M]"
				else
					usr<<"They are not a Missing Ninja"
			if("Hawk Leader")
				if(M.Village =="None")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Lcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.name="Hawk Leader [M]"
					M.Village="Hawk"
					M.rank="Hawk Leader"
					var/obj/SoundS/H = new()
					H.loc=M
					M.akatsukileader=1
					M.akatsukimember=1
					M.leafS=0
					M.mistS=0
					M.sandS=0
					M.rainS=0
					M.soundS=0
					M.earthS=0
					M.rainS=0
					M.grassS=0
					M.akatsukiS=0
					M.soundorgS=1
					M.missingninjaS=0
					M.waterfallS=0
					M.lightningS=0
					M.verbs += /mob/hawk/verb/InviteHA
					M.verbs += /mob/hawk/verb/BootHA
					world << "[M] is now [M]"
				else
					usr<<"They are not a Missing Ninja"
			if("Spawn Four of the Devil Leader")
				if(M.Village =="None")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Lcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.name="Spawn Four Leader [M]"
					M.Village="Spawn Four of the Devil"
					M.rank="Spawn Four Leader"
					var/obj/SpawnFourS/S = new()
					S.loc=M
					M.spawnfourleader=1
					M.spawnfourmember=1
					M.leafS=0
					M.rainS=0
					M.mistS=0
					M.sandS=0
					M.soundS=0
					M.earthS=0
					M.rainS=0
					M.grassS=0
					M.akatsukiS=0
					M.spawnfourS=1
					M.soundorgS=0
					M.missingninjaS=0
					M.waterfallS=0
					M.lightningS=0
					M.verbs += /mob/spawnfour/verb/InviteSF
					M.verbs += /mob/spawnfour/verb/BootSF
					world << "[M] is now [M]"
				else
					usr<<"They are not a Missing Ninja"
			if("Sound Organization Leader")
				if(M.Village =="None")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Lcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.name="Sound Leader [M]"
					M.Village="Sound Organization"
					M.soundleader=1
					M.rank="Sound Leader"
					M.soundmember=1
					M.leafS=0
					M.mistS=0
					M.sandS=0
					M.soundS=0
					M.rainS=0
					M.earthS=0
					M.rainS=0
					M.grassS=0
					M.akatsukiS=0
					M.soundorgS=1
					M.waterfallS=0
					M.missingninjaS=0
					M.lightningS=0
					M.cap = Lcap
					Kages.Add(M.key)
					var/obj/SoundS/Q = new()
					Q.loc=M
					M.verbs += /mob/sound/verb/InviteS
					M.verbs += /mob/sound/verb/BootS
					world << "[M] is now [M]"
				else
					usr<<"They are not a Missing Ninja"
			if("Police Leader")
				if(M.Village =="Leaf")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Lcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.name="Police Leader [M]"
					M.Village="Police"
					M.rank="Police Leader"
					M.Policeleader=1
					M.Policemember=1
					M.missingninjaS=0
					M.cap = Lcap
					Kages.Add(M.key)
					M.verbs += /mob/Police/verb/InviteS
					M.verbs += /mob/Police/verb/BootS
					M.verbs += /mob/Police/verb
					world << "[M] is now [M]"
				else
					usr<<"They are not in the Leaf Village"
			if("Missing Leader")
				if(M.Village =="None"&&M.rank =="Missing Rank-S")
					M.oldname = M.name
					M.oldrank = M.rank
					M.oldcap = M.cap
					M.cap = Lcap
					Kages.Add(M.key)
					M.kageorleader = 1
					M.name="Missing Leader [M]"
					M.Village="Missing"
					M.rank="Missing Leader"
					M.Missingleader=1
					M.Missingmember=1
					Kages.Add(M.key)
					M.verbs += /mob/Missing/verb/InviteS
					M.verbs += /mob/Missing/verb/BootS
					world << "[M] is now [M]"
				else
					usr<<"They are not a Missing Ninja S-Rank"
			if("Cancel")
			 return

	Remove_Leader(mob/M in world)
		set category = "Admin"
		switch(input("What Leader do you wish to remove from them?", text) in list ("Akatsuki Leader","Hebi Leader","Hawk Leader","Missing Leader","Police Leader","Sound Organization Leader","Spawn Four of the Devil Leader","Cancel",))
			if("Akatsuki Leader")
				if(M.Village =="Akatsuki")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					Kages.Remove(M.key)
					M.kageorleader = 0
					world << "[M] has had there Leader Rank removed by [usr]"
					M.Village="None"
					for(var/obj/AKAH/H in M.contents)
						del(H)
					for(var/obj/AKAS/S in M.contents)
						del(S)
					M.akatsukileader=0
					M.akatsukimember=0
					M.leafS=0
					M.missingninjaS=1
					M.mistS=0
					M.rainS=0
					M.sandS=0
					M.soundS=0
					M.earthS=0
					M.rainS=0
					M.grassS=0
					M.akatsukiS=0
					M.soundorgS=0
					M.waterfallS=0
					M.lightningS=0
					M.verbs -= /mob/akatsuki/verb/InviteA
					M.verbs -= /mob/akatsuki/verb/BootA
			if("Hebi Leader")
				if(M.Village =="Hebi")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					Kages.Remove(M.key)
					M.kageorleader = 0
					world << "[M] has had there Leader Rank removed by [usr]"
					M.Village="None"
					for(var/obj/AKAH/H in M.contents)
						del(H)
					for(var/obj/AKAS/S in M.contents)
						del(S)
					M.akatsukileader=0
					M.akatsukimember=0
					M.leafS=0
					M.missingninjaS=1
					M.mistS=0
					M.sandS=0
					M.rainS=0
					M.soundS=0
					M.earthS=0
					M.rainS=0
					M.grassS=0
					M.akatsukiS=0
					M.soundorgS=0
					M.waterfallS=0
					M.lightningS=0
					M.verbs -= /mob/hebi/verb/InviteHE
					M.verbs -= /mob/hebi/verb/BootHE
			if("Hawk Leader")
				if(M.Village =="Hawk")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					Kages.Remove(M.key)
					M.kageorleader = 0
					world << "[M] has had there Leader Rank removed by [usr]"
					M.Village="None"
					for(var/obj/AKAH/H in M.contents)
						del(H)
					for(var/obj/AKAS/S in M.contents)
						del(S)
					M.akatsukileader=0
					M.akatsukimember=0
					M.leafS=0
					M.missingninjaS=1
					M.mistS=0
					M.sandS=0
					M.soundS=0
					M.earthS=0
					M.rainS=0
					M.grassS=0
					M.akatsukiS=0
					M.rainS=0
					M.soundorgS=0
					M.waterfallS=0
					M.lightningS=0
					M.verbs -= /mob/hawk/verb/InviteHA
					M.verbs -= /mob/hawk/verb/BootHA
			if("Spawn Four of the Devil Leader")
				if(M.Village =="Spawn Four of the Devil")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					Kages.Remove(M.key)
					M.kageorleader = 0
					world << "[M] has had there Leader Rank removed by [usr]"
					M.Village="None"
					for(var/obj/SpawnFourS/S in M.contents)
						del(S)
					M.spawnfourleader=0
					M.spawnfourmember=0
					M.leafS=0
					M.missingninjaS=1
					M.mistS=0
					M.sandS=0
					M.soundS=0
					M.rainS=0
					M.earthS=0
					M.rainS=0
					M.grassS=0
					M.akatsukiS=0
					M.spawnfourS=0
					M.soundorgS=0
					M.waterfallS=0
					M.lightningS=0
					M.verbs -= /mob/spawnfour/verb/InviteSF
					M.verbs -= /mob/spawnfour/verb/BootSF
					world << "[M] is now [M]"
			if("Sound Organization Leader")
				if(M.Village =="Sound Organization")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					Kages.Remove(M.key)
					M.kageorleader = 0
					world << "[M] has had there Leader Rank removed by [usr]"
					M.Village="None"
					for(var/obj/SoundS/Q in M.contents)
						del(Q)
					M.soundleader=0
					M.soundmember=0
					M.leafS=0
					M.missingninjaS=1
					M.mistS=0
					M.sandS=0
					M.soundS=0
					M.earthS=0
					M.rainS=0
					M.grassS=0
					M.akatsukiS=0
					M.soundorgS=0
					M.rainS=0
					M.waterfallS=0
					M.lightningS=0
					M.verbs -= /mob/sound/verb/InviteS
					M.verbs -= /mob/sound/verb/BootS
				else
					usr<<"They are not in Sound Organization"
			if("Police Leader")
				if(M.Village =="Police")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					M.Village="Leaf"
					M.Policeleader=0
					M.Policemember=0
					Kages.Remove(M.key)
					M.kageorleader = 0
					M.verbs -= /mob/Police/verb/InviteS
					M.verbs -= /mob/Police/verb/BootS
					M.verbs -= /mob/Police/verb
					world << "[M] has had there Leader Rank removed by [usr]"
				else
					usr<<"They are not in Police Force"
			if("Missing Leader")
				if(M.Village =="Missing")
					M.cap = M.oldcap
					M.rank = M.oldrank
					M.name = M.oldname
					M.Village="None"
					M.Missingleader=0
					M.Missingmember=0
					Kages.Remove(M.key)
					M.kageorleader = 0
					M.verbs -= /mob/Missing/verb/InviteS
					M.verbs -= /mob/Missing/verb/BootS
					world << "[M] has had there Leader Rank removed by [usr]"
				else
					usr<<"They are not a Missing Ninja"
			if("Cancel")
			 return

	Change_Clan(mob/M in world)
		set category = "Admin"
		M.Clan=input("What  Clan")as text
		world<<"<B>[M] is now apart of [M.Clan]!"

	Change_Village(mob/M in world)
		set category = "Admin"
		M.Village=input("What Village?")as text
		world<<"<B>[M] is now a Member of [M.Village]!"

	Pwipe_Player()
		set category="Admin"
		set desc="Delete a player's savefile.(Player must be logged in)"
		var/list/players=new()
		for(var/mob/M in world)
			if(M.client)
				players+=M
		players+="CANCEL"
		var/mob/input = input("Which player would you like to delete?","Pwipe Player") in players
		if(input=="CANCEL")
			return
		else
			var/alert = alert("Are you SURE you want to delete [input]'s savefile?","Pwipe [input]","Yes","No")
			if(alert=="No")
				return
			else
				del(input)
				var/savefile/f="NBSOTS players/[input.key]"
				fdel(f)
				for(var/mob/M in world)
					if(M.GM)
						M << "<h3><font color = purple><b>[input.key]</font><b>'s savefile has been deleted!</h3>"

	Watch(mob/M in world)
		set category = "Admin"
		if(M.key == "GokuDeath")
			usr << "<font color = blue><center><i><u>You cannot watch,[M.name], for he is the Main Owner."
			usr << "<font color = red><center>------------------------"
		else
			client.eye = M
			usr<< "you're watching [M]"
			client.perspective = 255
	Add_Overlay(mob/M in world, arg as icon)
		set category = "Admin"
		set name = "Add Overlay"
		M.overlays += arg
	Remove_Overlay(mob/M in world, arg as icon)
		set category = "Admin"
		set name = "Remove Overlay"
		M.overlays -= arg
	Add_Underlay(mob/M in world, arg as icon)
		set category = "Admin"
		set name = "Add Underlay"
		M.underlays += arg
	Remove_Underlay(mob/M in world, arg as icon)
		set category = "Admin"
		set name = "Remove Underlay"
		M.underlays -= arg
	Stop_Watching()
		set category = "Admin"
		client.eye = usr
		usr << "<b>You stop watching who ever you were watching because they got boring."

	display_ip_address(mob/M as mob in world)
		set category="Admin"
		set name="Player IP"
		if (!M.client) return
		src << "[M.name] / [M.key]'s IP address is: [M.client.address] "

	display_verbs(mob/M as mob in world)
		set category="Admin"
		set name="Check verbs"
		if (!M.client) return
		src << "[M.name] / [M.key]'s has verbs: [M.client.verbs] "

	Spy(mob/M as mob in world)
		set category="Admin"
		usr.client.perspective = EYE_PERSPECTIVE
		usr.client.eye = M

	Stop_Spy()
		set category="Admin"
		usr.client.perspective = EYE_PERSPECTIVE
		usr.client.eye = usr

	Set_to_CAPS(mob/M as mob in world)
		set category = "Admin"
		M.Mtai = M.cap
		M.Mnin = M.cap
		M.Mgen = M.cap
		M.shurikenskill = M.cap
		M.kunaiskill = M.cap
		M.senbonskill = M.cap
	Motd()
		set category = "Admin"
		set name = "Motd"
		set desc = "This will change the 'message of the day'."
//		if(!isowner(src)){info(null,list(src),":/");return}
		var/mess=input("Change motd to?","Motd",motdmessage)as null|message
		if(mess)
			motdmessage=mess
			info(null,world,"Motd has been changed.")
			motd={"
					<html>
					<title>Motd</title>
					<body>
					<STYLE>BODY{background-color: black; color:white}</STYLE>
					<table cellpadding="0" cellspacing="0" border="0" align="center">
					<td>
					<center><u><font size=4><font color=red>Naruto Shinobi's Tribute</center></u></font></font size><p>

					[motdmessage]<p>
					</td>
					</table>
					</body>
					</html>
				"}

	ShinobiJail(mob/M in world)
		set popup_menu = 0
		set category = "Admin"
		set desc="To jail a unrulely character"
		world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you Throw {[M]} In Jail","Chat")
		sleep(10)
		M << "You have been jailed by Mr.Shinobi"
		M.loc = locate(374,8,3)
		M.OOC = 0
		M.jailed=1
		M.SaveK()
	ShinobiUnJail(mob/M in world)
		set category = "Admin"
		set name = "Unjail"
		set desc="To jail a unrulely character"
		world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you Release {[M]} from Jail","Chat")
		sleep(10)
		M.loc= locate(48,47,1)
		M << "You have been Unjailed by Mr.Shinobi"
		M.OOC = 1
		M.jailed=0
		M.SaveK()
	ShinobiSummon(mob/M in world)
		set name = "Summon"
		set category = "Admin"
		if(M != src) // so they cant summon themself
			M.loc = locate(usr.x,usr.y-1,usr.z)
			src.dir = SOUTH // face them
			world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you Summon {[M]} to me","Chat")
			sleep(10)
			M << "You have been summoned to [usr] by Mr.Shinobi"
	ShinobiTeleport(obj/M as obj|mob in world)
		set popup_menu = 0
		set category = "Admin"
		set desc = "Teleport to an obj or mob"
		world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you Teleport me to {[M]}","Chat")
		sleep(10)
		M << "[usr] has been teleported next to you"
		usr << "You teleport next to [M]"
		usr.loc = locate(M.x,M.y-1,M.z)
	ShinobiMute(mob/M as mob in world,msg as text)
		set category = "Admin"
		M.OOC = 0
		world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you Mute {[M]}","Chat")
		sleep(10)
		world << "<font color=silver><font size=1><B>Mr.Shinobi mutes [M] for [msg]"
		M.SaveK()
	ShinobiUnmute(mob/M as mob in world)
		set category = "Admin"
		M.OOC = 1
		world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you UnMute {[M]}","Chat")
		sleep(10)
		world << "<font color=silver><font size=1><B>Mr.Shinobi unmutes [M]"
		M.SaveK()
	ShinobiWorld_Save()
		set category = "Admin"
		for(var/mob/M in world)
			if(M.player ==1&usr.player==1)
				world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you Save everyone's game","Chat")
				sleep(10)
				world << "<b><font color=green>World Save: </font>Mr.Shinobi has saved the World"
				M.SaveK()
				M<<"Your Game has been Saved by Mr.Shinobi"
				usr.SaveK()
				usr<<"Your Game has been Saved by Mr.Shinobi"
				return
	ShinobiMulti_Key_Check()
		set category = "Admin"
		set desc = "Check All Player for Multi Keying"
		var/Found[0]
		for(var/mob/M in world)
			if(Found.Find(M))continue
			if(M.client)
				for(var/mob/M2 in world)
					if(!M2.client)continue
					if(!M2)continue
					if(M == M2)continue
					world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you See whos MKing","Chat")
					sleep(1)
					world <<output("<font size=1><font face=verdana><B><font color=silver>Mr Shinobi:<font color=red>: I have Fount the Following MKing","Chat")
					if(M.client.address == M2.client.address)
						Found += M
						Found += M2
						world << "<B>\red Match Found!"
						world << "<B><font color = #999999>Name:</font> [M.name] <B><font color = #999999>- Key:</font> [M.key] <B><font color = #999999>-"
						world << "<B><font color = #999999>Name:</font> [M2.name] <B><font color = #999999>- Key:</font> [M2.key] <B><font color = #999999>-"
					else
				return
	ShinobiAFKCheck()
		set category = "Admin"
		set name = "Shinobi AFK Check"
		set background = 1
		world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you Do an AFK Check","Chat")
		sleep(10)
		world << "<center><b><font size = 3><font color = blue>AFK check, please say something in OOC in the next 30 seconds!"
		AFKcheckin = 1
		for(var/mob/M in world)
			if(M.client)
				M.checking = 1
		sleep(200)
		world << "<center><b><font size = 3><font color = lime>You have 10 seconds to say something on the OOC!"
		spawn(100)
			AFKcheckin = 0
			for(var/mob/M in world)
				if(M.checking == 1)
					del M.client
					world << "[M] has been booted for being inactive.[client.inactivity/10] seconds."
	ShinobiWorld_Mute()
		set category = "Admin"
		set name = "World Mute1"
		world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you Mute the World","Chat")
		sleep(10)
		world <<output("<font size=1><font face=verdana><B><font color=silver>Mr Shinobi:<font color=red>: I have Muted the World","Chat")
		worldC=0
	ShinobiWorld_Unmute()
		set category = "Admin"
		set name = "World Unmute1"
		world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you UnMute the World","Chat")
		sleep(10)
		world <<output("<font size=1><font face=verdana><B><font color=silver>Mr Shinobi:<font color=red>: I have Unmuted the World","Chat")
		worldC=1
	ShinobiAnnounce(txt as text) // this isn't anything fancy so you can use your own html and do whatever you want.
		set name = "Announce1"
		set category = "Admin"
		world << "<font face=verdana><font size=3><b><center>Mr.Shinobi would like to announce:<center><font color=silver>[txt]"
	ShinobiTalk(msg as text) // this isn't anything fancy so you can use your own html and do whatever you want.
		set name = "OOC shinobi"
		set category = "Admin"
		set desc = "Say something to everyone in the game"
		if(length(msg) >= 99900)
			alert("Message is too long")
			return
		for(var/mob/M in world)
			if(M.OOC)
				M <<output("<font size=1><font face=verdana><B><font color=silver>Mr.Shinobi<font color=red>: [msg]","Chat")

	ShinobiWorldRestore()
		set category="Admin"
		world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you Restore the World","Chat")
		sleep(10)
		world.Repop()
		world<< "<font color=Red><font size=1> The World has been Restored by Mr.Shinobi"

	Warn(mob/M in world)
		set category = "Admin"
		switch(alert("Are you sure you want to warn [M]?","Warn [M]","Yes","No"))
			if("Yes")
				goto Yes
			if("No")
				return
		return
		Yes
		var/Warn=input("Include What In The Warning? (Admin Warning: \[Warning\])")as text
		var/Type=input("Alert (Popup) or send in chat bar?")in list(/*"Alert"*/,"Text")
		if(Type=="Alert")
			M<<alert("Admin Warning: [Warn] ~ [usr]")
		if(Type=="Text")
			M<<"<font color =silver><font color=red>Admin Warning: </font>[Warn] ~ [usr]"
		AdminLog("Warn","[Warn]","[Type]",M)
		AdminMessage("[usr] Warned [M]: [Warn].")

	ShinobiBan(mob/M in world)
		set category = "Admin"
		world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you Ban {[M]}","Chat")
		switch(alert("Are you sure you want to ban [M]?","Ban [M]","Yes","No"))
			if("Yes")
				world <<output("<font size=1><font face=verdana><B><font color=silver>(Mr Shinobi:<font color=red>: I have Banned {[M]}","Chat")
				var/Type=input("Ban Key or Address?")in list("Key","Address","Both")
				if(Type=="Key")
					BannedK+=M.ckey
				if(Type=="Address")
					BannedA+=M.client.address
				if(Type=="Both")
					BannedK+=M.ckey
					BannedA+=M.client.address
				del M
			if("No")
				return

	ShinobiBanList()
		set category = "Admin"
		switch(input("Select List: KeyBan. IPBan.") in list("KeyBan","IPBan"))
			if("KeyBan")
				input("Banned List:","Banned List(Key)")as null|anything in BannedK
				return
			if("IPBan")
				input("Banned List:","Banned List(IP)")as null|anything in BannedA
				return
		return

	Shinobi_UnBan()
		set category = "Admin"
		var/ListB=input("Which List Do You Want To Remove Something From?","Unban")in list("Key","IP")
		if(ListB=="IP")
			var/UnBan = input("Remove What From Address Banned List?","UnBan") as null|anything \
				in BannedA
			if(!UnBan) return
			BannedA -= UnBan
			for(var/mob/M in world)
				if(M.GM>=1)
					world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you unBan {The mysterious's} IP","Chat")
					sleep(10)
					world <<output("<font size=1><font face=verdana><B><font color=silver>(Mr Shinobi:<font color=red>: I have UnBanned {The mysterious's} IP","Chat")
		else
			var/UnBan = input("Remove What From Key Banned List?","UnBan") as null|anything \
				in BannedK
			if(!UnBan) return
			BannedK -= UnBan
			for(var/mob/M in world)
				if(M.GM>=1)
					world <<output("<font size=1><font face=verdana><B><font color=silver>([usr.Village])-{[usr.title]}-[usr]<font color=red>: Mr Shinobi could you unBan {The mysterious} Key","Chat")
					sleep(10)
					world <<output("<font size=1><font face=verdana><B><font color=silver>(Mr Shinobi:<font color=red>: I have UnBanned {The mysterious} Key","Chat")

	Heal_World()
		set category = "Admin"
		for(var/mob/M in world)
			if(M.player ==1&usr.player==1)
				M:health = M:maxhealth
				M:chakra = M:Mchakra
				usr:health = usr:maxhealth
				usr:chakra = usr:Mchakra
				M<<"The World has been healed"
				return


	Post_Announcement()
		set category = "Admin"

		var/annc = input("What is your announcement to the world?") as message
		switch(input("which slot?")in list("Slot 1","Slot 2","Slot 3","Slot 4","Slot 5","Cancel"))

			if("Slot 1")
				if(!annc)
					annc = ""
					annc_1 = ""
				else
					annc_1 = "---------------------------------------------------<br>[usr.name] ([usr.key]) : [annc]<br>"
					alert("Announcment Saved to slot 1")
					PlayerRulesSpawn()

			if("Slot 2")
				if(!annc)
					annc = ""
					annc_2 = ""
				else
					annc_2 = "---------------------------------------------------<br>[usr.name] ([usr.key]) : [annc]<br>"
					alert("Announcment Saved to slot 2")
					PlayerRulesSpawn()
			if("Slot 3")
				if(!annc)
					annc = ""
					annc_3 = ""
				else
					annc_3 = "---------------------------------------------------<br>[usr.name] ([usr.key]) : [annc]<br>"
					alert("Announcment Saved to slot 3")
					PlayerRulesSpawn()
			if("Slot 4")
				if(!annc)
					annc = ""
					annc_4 = ""
				else
					annc_4 = "---------------------------------------------------<br>[usr.name] ([usr.key]) : [annc]<br>"
					alert("Announcment Saved to slot 4")
					PlayerRulesSpawn()
			if("Slot 5")
				if(!annc)
					annc = ""
					annc_5 = ""
				else
					annc_5 = "---------------------------------------------------<br>[usr.name] ([usr.key]) : [annc]<br>"
					alert("Announcment Saved to slot 5")
					PlayerRulesSpawn()
			if("Cancel")
				alert("Canceled")
				return

	HTML_Announce(message as message)///Brand new Announce!
		set category = "Admin"
		for(var/mob/M in world)
			var/html_doc = "<head><title>Announcment</title></head><body bgcolor=#000000 text=#FFFFFF><center><B><U><font color = red><font size=1><font face=Verdana>Announcement</U><BR>From: [usr]</font><BR><BR><font face=Verdana><font color=COCOCO>[message]"
			M << browse(html_doc,"window=Announce")
	World_Save()
		set category = "Admin"
		for(var/mob/M in world)
			if(M.player ==1&usr.player==1)
				world << "<b><font color=green>World Save: </font>[usr] has saved the World"
				M.SaveK()
				M<<"Your Game has been Saved by [usr]"
				usr.SaveK()
				usr<<"Your Game has been Saved by [usr]"
				return

	Change_Title()
		set category = "Admin"
		var/list/Menu = list()
		for(var/mob/M in world)
			if(!M.client) continue
			Menu.Add(M)

		var/mob/M = input("Change Who's Title?","Guild Change Title") as null | anything in Menu
		if(!M)return
		if(istype(M,/mob))

			switch(alert("Do you wish to Alter their Custom Title?","Change Title","Yes","No"))
				if("Yes")
					var/new_title = input("What do you wish their Title to be called?(HTML Allowed)","Custom Title") as text | null
					M.title = new_title

					usr << "[M] has been granted the title of [new_title]!"
					M << "(GM)[usr] has granted you the title of [new_title]!"


				if("No")

					return

	Player_Check()
		set category = "Admin"
		set desc="Check player IPs and Keys"
		usr<<"<font color=silver>Player Information:"
		for(var/mob/M in world)
			if(M.client)
				usr<<"<font color=silver>  Name: [M.name]. Key: [M.key]. Address: [M.client.address]."

	Fair_stats(mob/M in world)
		set category = "Admin"
		M.level+=450
		M.maxhealth+=250000
		M.Mchakra+=250000
		M.Mtai += 1500
		M.Mnin += 1500
		M.Mgen += 1500
		M.tai += 1500
		M.nin += 1500
		M.gen += 1500

	Multi_Key_Check()
		set category = "Admin"
		set desc = "Check All Player for Multi Keying"

		var/Found[0]
		for(var/mob/M in world)
			if(Found.Find(M))continue
			if(M.client)
				for(var/mob/M2 in world)
					if(!M2.client)continue
					if(!M2)continue
					if(M == M2)continue
					if(M.client.address == M2.client.address)
						Found += M
						Found += M2
						usr << "<B>\red Match Found!"
						usr << "<B><font color = #999999>Name:</font> [M.name] <B><font color = #999999>- Key:</font> [M.key] <B><font color = #999999>- Address:</font> [M.client.address]."
						usr << "<B><font color = #999999>Name:</font> [M2.name] <B><font color = #999999>- Key:</font> [M2.key] <B><font color = #999999>- Address:</font> [M2.client.address]."


	AFKCheck()
		set category = "Admin"
		set name = "AFK Check"
		set background = 1
		world << "<center><b><font size = 3><font color = blue>AFK check, please say something in OOC in the next 30 seconds!"
		AFKcheckin = 1
		for(var/mob/M in world)
			if(M.client)
				M.checking = 1
		sleep(200)
		world << "<center><b><font size = 3><font color = lime>You have 10 seconds to say something on the OOC!"
		spawn(100)
			AFKcheckin = 0
			for(var/mob/M in world)
				if(M.checking == 1)
					del M.client
					world << "[M] has been booted for being inactive.[client.inactivity/10] seconds."

	Inactivity_Check(mob/M in world)
		set category = "Admin"
		usr << "[M] has been inactive for [client.inactivity/10] seconds."


	Rename(mob/M as mob in world, ID as text)
		set category="Admin"
		set desc="Change A Mob's ID"
		if(length(ID) <= 2)
			src<<"<font color = red> Their name must be longer then 2 characters!"
		else
			src<<"[M]'s name is now [ID]"
			M.name=ID

	ChangeWorldStatus()
		set category="Admin"
		world.status = input("What is the new world status?","Change World Status",world.status)

	SetServerDelay()
		set name = "Set Delay"
		set category = "Admin"
		set desc = "Set the delay for processing commands"
		var/nDelay = input(usr, "What do you want to set the tick_lag to?[ascii2text(10)]Current tick_lag is [world.tick_lag]","Set World Delay","1") as null|num
		if (nDelay == null)
			nDelay = 1
		else if (nDelay == 0)
			nDelay = 1
		else if (nDelay > 100)
			nDelay = 10
		else if (nDelay < 10)
			nDelay = 1
		world.tick_lag = nDelay
		text2file("[time2text(world.realtime)]: server delay was edited by [usr]<BR>","GMlog.html")
		world << "<font color=red><i>World delay set to [(nDelay/10)] second(s)</i></strong>"


	Make_Ninja_Rank(mob/M in world)
		set category = "Admin"
		switch(input("What Rank do you wish to give them?", text) in list ("Student","Genin","Chuunin","Jounin","ANBU","Cancel",))
			if("Student")
				world<<"[M] is now a <font color=green>Student"
				M.rank = "Student"
			if("Genin")
				world<<"[M] is now a <font color=green>Genin"
				M.rank = "Genin"
				M.cap = Gcap
				var/obj/Headband/B = new/obj/Headband
				B.loc = M
			if("Chuunin")
				world<<"[M] is now a <font color=Blue>Chuunin"
				M.rank = "Chuunin"
				M.cap = Ccap
				M.SubElementCheck()
				M.hassubelement = 1
				if(M.Village =="Leaf")
					var/obj/ChuuninVest/B = new/obj/ChuuninVest
					B.loc = M
				if(M.Village =="Sand")
					var/obj/SChuuninVest/S = new/obj/SChuuninVest
					S.loc = M
				if(M.Village =="Earth")
					var/obj/EChuuninVest/E = new/obj/EChuuninVest
					E.loc = M
				if(M.Village =="Mist")
					var/obj/WChuuninVest/W = new/obj/WChuuninVest
					W.loc = M
				if(M.Village =="Rain")
					var/obj/WChuuninVest/W = new/obj/WChuuninVest
					W.loc = M
				if(M.Village =="Cloud")
					var/obj/LChuuninVest/L = new/obj/LChuuninVest
					L.loc = M
				if(M.Village == "Sound")
					var/obj/SoundChuuninVest/G = new/obj/SoundChuuninVest
					G.loc = M
			if("Jounin")
				world<<"[M] is now a <font color=red>Jounin"
				M.rank = "Jounin"
				M.cap = Jcap
				var/obj/Jouninsuit/B = new/obj/Jouninsuit
				B.loc = M
			if("ANBU")
				world<<"[M] is now a <font color=green>ANBU"
				M.rank = "ANBU"
				M.cap = Acap
				M.random = rand(1,3)
				if(M:random == 1)
					var/obj/Banbu/B = new/obj/Banbu
					B.loc = M
				if(M:random == 2)
					var/obj/Ranbu/R = new/obj/Ranbu
					R.loc = M
				if(M:random == 3)
					var/obj/Ganbu/G = new/obj/Ganbu
					G.loc = M
				var/obj/anbuC/Z = new()
				Z.loc=M
			if("Cancel")
			 return

	World_Mute()
		set category = "Admin"
		set name = "World Mute"
		world << "<b><font size=1>[src] mutes the world!"
		worldC=0
	World_Unmute()
		set category = "Admin"
		set name = "World Unmute"
		world << "<b><font size=1>[src] unmutes the world!"
		worldC=1

	Coords(varX as num, varY as num, varZ as num)
		set name = "Coords"
		set category = "Admin"
		set desc = "X,Y,Z"
		if(varX > world.maxx) // if the number they put in is higher than the map's highest point make it go as close as it can, that way they dont go off map and have to relog
			src.x = world.maxx
		else
			if(varX < 1) // if its less than one go to one since you cant have negative map points
				src.x = 1
		if(varY > world.maxy)
			src.y = world.maxy
		else
			if(varY < 1)
				src.y = 1
		if(varZ > world.maxz)
			src.z = world.maxz
		else
			if(varZ < 1)
				src.z = 1
		src.loc = locate(varX,varY,varZ)

	Boot()
		set name = "Boot"
		set category = "Admin"
		var/varPeople = list()              // make a new var for the player list
		for(var/mob/T in world) // for each player in the world..
			varPeople += T         // add it to that list
		var/M = input("Who would you like to boot?","Boot") in varPeople + list("Cancel")
		if(M == "Cancel")
			return
		if(src.client)
			if(M == src)
				src << "You can't boot yourself!"
				text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
				return
			if(M:Rank2 == "Administrator" || M:Rank2 == "Moderator"||M:Rank2=="Owner"||M:Rank2=="Co-Owner")
				src << "Can't boot staff!"
				text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
			else
				if(M != null)     // make sure they havn't signed off any time soon.
					var/R = input("Why are you booting [M:name]?","Boot") as text|null
					if(R == "" || R == null)
						world << "A magical foot appears up [M:name]'s rear and and boots it off the server!"
						text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
					else
						world << "A magical foot appears up [M:name]'s rear and and boots it off the server while yelling \"[R]\""
						text2file("[time2text(world.realtime)]: [M] was booted by [usr]<BR>","GMlog.html")
					del(M)
	Summon(mob/M in world)
		set name = "Summon"
		set category = "Admin"
		if(M != src) // so they cant summon themself
			M.loc = locate(usr.x,usr.y-1,usr.z)
			src.dir = SOUTH // face them
			M << "You have been summoned by [src.name]"

	Teleport(obj/M as obj|mob in world)
		set popup_menu = 0
		set category = "Admin"
		set desc = "Teleport to an obj or mob"
		M << "[usr] teleports next to you"
		usr << "You teleport next to [M]"
		usr.loc = locate(M.x,M.y-1,M.z)

	Restore(M as mob in world)
		set name = "Restore"
		set category = "Admin"
		M:health = M:maxhealth
		M:chakra = M:Mchakra
		M << output("your restored happy?!?!","Chat")

	Delete(M as mob|obj|turf in view(src))
		set name = "Delete"
		set category = "Admin"
		del(M)

	MusicPlay(S as sound)
		set name = "Music Play"
		set category = "Admin"
		view(src) << sound(S,0)
		view(src) << "[src.name] plays [S] for us!"

	MusicStop()
		set name = "Music Stop"
		set category = "Admin"
		view(src) << sound(null)
		view(src) << "[src.name] has stopped the music!"

	Reboot()
		set name = "Reboot"
		set category = "Admin"
		world << "World Rebooting in 30 seconds. Save!"
		sleep(250)
		world << "Reboot in 5"
		sleep(10)
		world << "4"
		sleep(10)
		world << "3"
		sleep(10)
		world << "2"
		sleep(10)
		world << "1"
		sleep(10)
		world.Reboot()

	Announce(txt as text) // this isn't anything fancy so you can use your own html and do whatever you want.
		set name = "Announce"
		set category = "Admin"
		world << "<font face=verdana><font size=3><b><center>[usr] would like to announce:<center><font color=silver>[txt]"

	LAnnounce(txt as text) // L for local...
		set name = "LAnnounce"
		set category = "Admin"
		view(src) << "[txt]"

	Create()
		set name = "Create"
		set category = "Admin"
		var/varItem
		var/varType = input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
		if(varType == "Cancel")
			return
		if(varType == "Object")
			varItem = input("What do you want to make?","Create obj") in typesof(/obj) + list("Cancel")
		if(varType == "Mob")
			varItem = input("What do you want to make?","Create mob") in typesof(/mob) + list("Cancel")
		if(varType == "Turf")
			varItem = input("What do you want to make?","Create turf") in typesof(/turf) + list("Cancel")
		if(varItem == "Cancel")
			return
		new varItem(locate(src.x,src.y,src.z))

	WorldRestore()
		set category="Admin"
		world.Repop()
		world<< "<font color=Red><font size=1> The World has been Restored by [usr]"

	Freeze(mob/M in world)
		set name = "Freeze"
		set category = "Admin"
		M.Frozen = 1

	Unfreeze(mob/M in world)
		set name = "Unfreeze"
		set category = "Admin"
		M.Frozen = 0

	ForceNewName(M as mob in world)
		set name = "Force New Name"
		set category = "Admin"
		GotoName
		var/varOldName = M:name
		var/varNewName = input(M,"[src:name] has asked you to change your name","New Name","[M:name]") as text
		if(varNewName == varOldName)
			M << "Can't have your old name!"
			goto GotoName
		if(length(varNewName) < 1 || length(varNewName) > 40)
			M << "Invalid length!"
			goto GotoName
		if(alert("Is this new name ok?",varNewName,"Yes","No") == "No")
			M << "[src] disapproves"
			goto GotoName
		M:name = varNewName
		world << "[varOldName] is now [varNewName]"

	GMOOC(msg as text)
		set category = "Admin"
		set name = "GM OOC"
		for(var/mob/M in world)
			if(M.GM)
				M<<"(GM OOC)( [usr]: [msg] )"

	Make_Certain_Rank(mob/M in world)
		set category = "Admin"
		switch(input("What Rank do you wish to give them?", text) in list ("Player","Low Administrator","Admin","Chuunin Host","High Administrator","Tourny Host","Enforcer","Cancel",))
			if("Player")
				if(M.key=="Tenkichi" ||M.key=="GokuDeath" ||M.key=="")
					usr << "What the Fuck are you thinking"
					return
				M.Rank2 = "Player"
				M.verbs -= typesof(/mob/Admin/verb)
				M.verbs -= typesof(/mob/ChuuninHost/verb)
				M.verbs -= typesof(/mob/Enforcer/verb)
				M.verbs -= typesof(/mob/TournyHost/verb)
				M.verbs -= typesof(/mob/owner/verb)
				world<< "<font size=1> [M] Has been Granted <font color=Green>Player Powers "
			if("Low Administrator")
				if(M.key=="Tenkichi" ||M.key=="GokuDeath" ||M.key=="")
					usr << "What the Fuck are you thinking"
					return
				M.Rank2 = "Low Administrator"
				M.verbs += typesof(/mob/Enforcer/verb)
				world<< "<font size=1> [M] Has been Granted <font color=Red>Low Administrator Powers "
			if("Admin")
				if(M.key=="Tenkichi" ||M.key=="GokuDeath" ||M.key=="")
					usr << "What the Fuck are you thinking"
					return
				M.Rank2 = "Administrator"
				M.verbs += typesof(/mob/Admin/verb)
				world<< "<font color=Red><font size=1> [M] Has been Granted Admin Powers "
			if("Chuunin Host")
				M.verbs += typesof(/mob/ChuuninHost/verb)
				world<< "<font color=Blue><font size=1> [M] Has been Granted Powers To Host a Chuunin Exam"
			if("High Administrator")
				if(M.key=="Tenkichi" ||M.key=="GokuDeath" ||M.key=="")
					usr << "What the Fuck are you thinking"
					return
				M.verbs += typesof(/mob/owner/verb)
				M.Rank2 = "High Administrator"
				world<< "<font color=Blue><font size=1> [M] Has been Granted High Administrator Powers"
			if("Tourny Host")
				M.verbs += typesof(/mob/TournyHost/verb)
				world<< "<font color=Blue><font size=1> [M] Has been Granted Powers To Host a Tournament"
			if("Enforcer")
				if(M.key=="Tenkichi" ||M.key=="GokuDeath" ||M.key=="")
					usr << "What the Fuck are you thinking"
					return
				M.Rank2 = "Enforcer"
				M.verbs -= typesof(/mob/Admin/verb)
				M.verbs += /mob/Admin/verb/Boot
				M.verbs += /mob/Admin/verb/Reboot
				M.verbs += /mob/Admin/verb/Announce
				M.verbs += /mob/Admin/verb/LAnnounce
				M.verbs += /mob/Admin/verb/Coords
				M.verbs += /mob/Admin/verb/Summon
				M.verbs += /mob/Admin/verb/Teleport
				M.verbs += /mob/Admin/verb/Mute
				M.verbs += /mob/Admin/verb/Unmute
				M.verbs += /mob/Admin/verb/World_Mute
				M.verbs += /mob/Admin/verb/World_Unmute
				M.verbs += /mob/Enforcer/verb/Key_Ban
				M.verbs += /mob/Enforcer/verb/UnBanKey
				M.verbs += /mob/Admin/verb/GMOOC
				M.verbs += /mob/Admin/verb/ForceNewName
				world<< "<font color=Blue><font size=1> [M] Has been Granted Enforcer Powers "
			if("Cancel")
			 return


	AutoReboot()
		set category="Admin"
		AutoReboot()

	Edit(var/O as obj|mob|turf in view(src))
		set name = "Edit"
		set category = "Admin"
		var/variable = input("Which var?","Var") in O:vars + list("Cancel")
		if(variable == "Cancel")
			return
		var/default
		var/typeof = O:vars[variable]
		if(isnull(typeof))
			default = "Text"
		else if(isnum(typeof))
			default = "Num"
			dir = 1
		else if(istext(typeof))
			default = "Text"
		else if(isloc(typeof))
			default = "Reference"
		else if(isicon(typeof))
			typeof = "\icon[typeof]"
			default = "Icon"
		else if(istype(typeof,/atom) || istype(typeof,/datum))
			default = "Type"
		else if(istype(typeof,/list))
			default = "List"
		else if(istype(typeof,/client))
			default = "Cancel"
		else
			default = "File"
		var/class = input("What kind of variable?","Variable Type",default) in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
		switch(class)
			if("Cancel")
				return
			if("Restore to default")
				O:vars[variable] = initial(O:vars[variable])
				text2file("[time2text(world.realtime)]: [O] was restored to default by [usr]<BR>","GMlog.html")
			if("Text")
				O:vars[variable] = input("Enter new text:","Text",O:vars[variable]) as text
				text2file("[time2text(world.realtime)]: [O] had one of his [variable] edited with text by [usr]<BR>","GMlog.html")
			if("Num")
				O:vars[variable] = input("Enter new number:","Num",O:vars[variable]) as num
				text2file("[time2text(world.realtime)]: [O] had one of his [variable] edited with numbers by [usr]<BR>","GMlog.html")
			if("Type")
				O:vars[variable] = input("Enter type:","Type",O:vars[variable]) in typesof(/obj,/mob,/area,/turf)
			if("Reference")
				O:vars[variable] = input("Select reference:","Reference",O:vars[variable]) as mob|obj|turf|area in world
			if("File")
				O:vars[variable] = input("Pick file:","File",O:vars[variable]) as file
			if("Icon")
				O:vars[variable] = input("Pick icon:","Icon",O:vars[variable]) as icon
			if("List")
				input("This is what's in [variable]") in O:vars[variable] + list("Close")
			if("Null")
				if(alert("Are you sure you want to clear this variable?","Null","Yes","No") == "Yes")
					O:vars[variable] = null


	Chuuninexam()
		set category = "Admin"
		set name = "Chuunin Examination"
		if(!Chuunintime)
			usr<<"You will be teleported to the Chuunin host room when it starts"
			world<< "<font size=3><font color=green>An Exam has Started check Exams tab for Info"
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 5 minutes - Go to the Chuunin room theres one in all Villages...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 4 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 3 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 2 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Chuunin exam in 1 minute...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>Chuunin exam has now started...","Exam")
			Chuunintime=1
			usr.loc=locate(360,15,2)
		else
			world<<"Chuunin Exam Part one over"
			Chuunintime=0

	Geninexam()
		set category = "Admin"
		set name = "Genin Examination"
		if(!Genintime)
			world<< "<font size=3><font color=green>An Exam has Started check Exams tab for Info"
			world<<output("<font size=3><font color=red>There will be a Genin exam in 5 minutes - Go to the Genin room theres one in all Villages...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Genin exam in 4 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Genin exam in 3 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Genin exam in 2 minutes...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>There will be a Genin exam in 1 minute...","Exam")
			sleep(500)
			world<<output("<font size=3><font color=red>Genin exam has now started...","Exam")
			Genintime=1
		else
			world<<"Genin Exam Part one over"
			Genintime=0

	Take_Admin(mob/M in world)
		set category="Admin"
		M.verbs -= typesof(/mob/Admin/verb)

	Mute(mob/M as mob in world,msg as text)
		set category = "Admin"
		M.OOC = 0
		text2file("[time2text(world.realtime)]: [M] was muted by [usr] for [msg]<BR>","GMlog.html")
	Unmute(mob/M as mob in world)
		set category = "Admin"
		M.OOC = 1
		text2file("[time2text(world.realtime)]: [M] was unmuted by [usr]<BR>","GMlog.html")

	Key_Ban(mob/M in world)
		set category = "Admin"
		set desc = "Key ban a player from the world."
		if(!M) return
		if(M==usr)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(M.key=="c")
			usr << "What the Fuck are you thinking"
			return
		if(M.client)
			Bans:Add(M.key)
			Bans[M.key]="[M.client.address]"
			del(M)
		else
			usr<<"<font color = red>You cant ban npc's.</font>"
	UnBanKey(Key in Bans)
		set category = "Admin"
		set desc = "Key Unban a player."
		if(!Key) return
		var/confirm=input(usr,"Unban","Really unban [Key]?") in list("Yes","No")
		switch(confirm)
			if("Yes")
				Bans:Remove(Key)
			if("No")
				return
	IPBan(mob/M in world)
		set category = "Admin"
		set desc = "IP Ban Someone in the world."
		if(!M) return
		if(M==usr)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(M.key=="Tenkichi"||M.key=="GokuDeath"||M.key=="")
			usr << "o_O"
			return
		if(M.client)
			IPBans:Add(M.client.address)//Adds the players key to the ban list.
			del(M)// after adding the mobs key to the ban list they are then deleted from the world.
		else
			usr<<"<font color = red>You can only ban non-npc's."
	UnBanIP(IP in IPBans)
		set category = "Admin"
		set desc = "IP UnBan Someone."
		if(!IP) return
		var/confirm=input(usr,"Unban","Really unban [IP]?") in list("Yes","No")
		switch(confirm)
			if("Yes")
				IPBans:Remove(IP)
			if("No")
				return
	Manual_Ban(mkey as text)
		set category = "Admin"
		set desc = "Manualy Enter a key to ban."
		if(!mkey) return
		if(mkey in Bans)
			usr<<"They are already banned!</font>"
			return
		if(mkey==usr.key)
			usr<<"<font color = red>you cant ban yourself!</font>"
			return
		if(mkey=="GokuDeath")
			usr << "You must Be Stupid  <.<"
			return
		Bans:Add(mkey)
mob/Mowner/verb/DeathVerb(mob/M in world)
	set name = "Death"
	set category = "Admin"
	if(alert("Are you sure you want to cast death on [M]?","Death","Yes","No") == "Yes")
		M.health = 0
		M.Death(usr)
		if(M)
			M.dead=1
//------------------------------------------------//
var/list/Bans = list()
var/list/IPBans = list()
var/tmp/list/boots = list()

proc
	BanSave()
		if(length(Bans)||length(IPBans))
			var/savefile/F = new("Bans.sav")
			F["Bans"] << Bans
			F["IPBans"] << IPBans
proc
	BanLoad()
		if(fexists("Bans.sav"))
			var/savefile/F = new("Bans.sav")
			F["Bans"] >> Bans
			F["IPBans"] >> IPBans
client/New()
	..()
	if(Bans.Find(key))
		src.verbs-=src.verbs
		src<<"<font color = red><big>You're banned from [world.name].</font>"
		spawn() del(src)
	if(IPBans.Find(address))
		src.verbs-=src.verbs
		src<<"<font color = red><big>You're banned from [world.name].</font>"
		spawn() del(src)
world
	New()
		..()
		BanLoad()
world
	Del()
		world << "<font color = #B22222>Mr.Shinobi's News: <font color = white>[src] has left the server."
		sleep(5)
		return ..()
		.=..()
		BanSave()
proc/Boottime(T,K)
	set background = 1
	sleep(T)
	boots.Remove(K)

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


mob/hokage/verb

	MakeSecurity(mob/M in world)
		set category = "Kage"
		world<<"[M] is now in the Security Team of their village."
		M.seals=100
		M.rank="Security"
	MakeSecurityCAP(mob/M in world)
		set category = "Kage"
		world<<"[M] is now the Security Team Captain of their village!"
		M.seals=100
		M.rank="Security-Captain"
	MakeSannin(mob/M in world)
		set category = "Kage"
		world<<"[M] is now a Legendary Sannin!"
		M.seals=100
		M.rank="Sannin"

	MakeANBU(mob/M in world)
		set category = "Kage"
		if(M.Village == usr.Village)
			M<<"You have been promoted to the rank of ANBU by the kage!"
			world<<"[M] is now a ANBU"
			M.rank = "ANBU"
			M.cap = Acap
			var/obj/anbuC/Z = new()
			Z.loc=M
			M.random = rand(1,3)
			if(M:random == 1)
				var/obj/Banbu/B = new/obj/Banbu
				B.loc = usr
			if(M:random == 2)
				var/obj/Ranbu/R = new/obj/Ranbu
				R.loc = usr
			if(M:random == 3)
				var/obj/Ganbu/G = new/obj/Ganbu
				G.loc = usr
		else
			usr<<"You can not edit some one's rank from another villages."

	VillageAnnounce()
		set category = "Kage"
		set name = "Village Announce"
		var/msg=input("What do you wish to announce to your village?? Use <br> for spaces!")as message|null
		if(msg==null) return
		var/html_doc={"
		<fieldset>
		<head>
		<legend><center><font color=white>[usr.Village] Announcment by your [usr.rank]</font></center></legend>
		<style type="text/css">
		BODY {
			background-color:red;
	        color:#ffffff;
		}
		form
		{
			background-color:#CC0000;
			color:#ffffff;
			border: 1px outset #000000;
			padding: 2pt;
		}
		input
		{
			background-color:#990033;
			color:#ffffff;
			border: 1px inset #000000;
		}
		a
		{
			color:#ffffff;
			text-decoration:none;
		}
		</style>
		</head>
		<body scroll=no>
		<hr />
		<small>
		<center>[msg]</center></small>
		</body>
		</fieldset>
		"}
		for(var/mob/m in world) if(m.client && m.Village==usr.Village) m<<browse(html_doc,"window=name;file=name;display=1;clear=0;size=500x500;border=1;can_close=1;can_resize=0;can_minimize=0;titlebar=1")

	VillageBoot(mob/M in world)
		set category="Kage"
		if(M.Village == usr.Village)
			M.Village="None"
			M.rank="Missing Rank-E"
			M.soundleader=0
			M.soundmember=0
			M.spawnfourleader=0
			M.spawnfourmember=0
			M.akatsukimember=0
			M.akatsukileader=0
			M.leafS=0
			M.mistS=0
			M.sandS=0
			M.missingninjaS=1
			M.BountyNinja=1
			M.soundS=0
			M.earthS=0
			M.rainS=0
			M.grassS=0
			M.akatsukiS=0
			M.soundorgS=0
			M.waterfallS=0
			M.lightningS=0
			M.cap = Jcap
			for(var/obj/AKAH/H in M.contents)
				del(H)
			for(var/obj/AKAS/S in M.contents)
				del(S)
		else
			usr<<"You can not edit some one's rank from another villages."

	Invite(mob/M in world)
		set category="Kage"
		set name="Invite"
		if(M.Village=="None")
			M.Village="[usr.Village]"
			M.BountyNinja=0
			M.rank="Genin"
		else
			usr<<"Cannot be done, There in a village."

	Reward(mob/M in world)
		set category="Kage"
		if(M.Village == usr.Village)
			M.Ryo += 10000
			M<<"You receive 10k reward from [src]"
			src<<"You give [M] 10k reward"
		else
			usr<<"You can Only do this to Fellow village members."


////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////~~Police~~////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


mob/Police/verb
	Jail(mob/M in world)
		set popup_menu = 0
		set category = "Police"
		set desc="To jail a unrulely character"
		usr << "You have Jailed [M]"
		M << "You have been jailed by [usr]"
		M.loc = locate(374,8,3)
		M.OOC = 0
		M.jailed=1
		M.SaveK()


	UnJail(mob/M in world)
		set category = "Police"
		set name = "Unjail"
		set desc="To jail a unrulely character"
		M.loc= locate(178,150,1)
		usr << "You have Unjailed [M]"
		M << "You have been Unjailed by [usr]"
		M.OOC = 1
		M.jailed=0
		M.SaveK()

	Teleport(obj/M as obj|mob in world)
		set popup_menu = 0
		set category = "Police"
		set desc = "Teleport to an obj or mob"
		M << "GM [usr] teleports next to you"
		usr << "You teleport next to [M]"
		usr.loc = locate(M.x,M.y-1,M.z)

	Mute(mob/M as mob in world,msg as text)
		set category = "Police"
		M.OOC = 0
//		world << "<font color=silver><font size=1><B>[src] mutes [M] for [msg]"
		text2file("[time2text(world.realtime)]: [M] was muted by [usr] for [msg]<BR>","GMlog.html")
		M.SaveK()


	Unmute(mob/M as mob in world)
		set category = "Police"
		M.OOC = 1
//		world << "<font color=silver><font size=1><B>[src] unmutes [M]"
		text2file("[time2text(world.realtime)]: [M] was unmuted by [usr]<BR>","GMlog.html")
		M.SaveK()


/**********/

var
	hokage = ""
	kazekage = ""
	mizukage = ""
	tsuchikage = ""
	raikage = ""



