turf/Tournament
	Tournament_Safe_Transfer
	density = 1


mob
	Mowner
		verb
			Force_Entry(mob/M in world)
				if(Entries.Find(M))
					return
				Entries.Add(M)
				M.tourny=1
				M.loc=locate(118,168,2)
			Check_Entries()
				var/tmp/C=0
				for(var/mob/M in Entries)
					C+=1
					usr<<M
				usr<<"[C] people in the tournament"
	Mowner
		verb
			Start_Tournament()
				switch(input("Would you like to begin a 1v1 or 2v2?","?") in list ("One Versus One","Two Versus Two","Free For All","Cancel"))
					if("One Versus One")
						Begin()
					if("Two Versus Two")
						Team_Begin()
					if("Free For All")
						Free_For_All_Tournament_AI()
					if("Cancel")
						return

var/Tournament=0
var/list/Entries = list()
mob/var/tmp/tourny1=0

proc
	Begin()
		if(Tournament == 1)
			return
		spawn(10)
			Tournament=1
			for(var/mob/M in world)
				if(M.client)
					M.verbs+=typesof(/mob/tournyverb/verb)
			world<<"<center><B>A One-vs-One Tournament Has Been Started!</center></b>"
			sleep(800)
			if(!Entries.len)
				for(var/mob/P in world)
					if(P.client)
						P.verbs-=typesof(/mob/tournyverb/verb)
				world<<"<center><B>0 Players entered, tournament cancelled.</center></B>"
				Tournament = 0
				return
			world<<"<center><B>Tournament Entries are now over. Tournament Begining.</center></B>"
			for(var/mob/M in world)
				if(M.client)
					M.verbs-=/mob/tournyverb/verb/Join
			Tournament_AI()

proc
	Team_Begin()
		if(Tournament == 1)
			return
		spawn(300)
			Tournament=1
			for(var/mob/M in world)
				if(M.client)
					M.verbs+=typesof(/mob/tournyverb/verb)
			world<<"<center><B>A Tag-Team Tournament Has Been Started!</center></b>"
			sleep(300)
			if(!Entries.len)
				for(var/mob/P in world)
					if(P.client)
						P.verbs-=typesof(/mob/tournyverb/verb)
				world<<"<center><B>0 Players entered, tournament cancelled.</center></B>"
				Tournament = 0
				return
			world<<"<center><B>Tournament Entries are now over. Tournament Begining.</center></B>"
			for(var/mob/M in world)
				if(M.client)
					M.verbs-=/mob/tournyverb/verb/Join
			Team_Tournament_AI()

mob
	tournyverb
		verb
			Join()
				set category="Tournament"
				if(usr.tourny)
					usr<<"You're already in the tournament!"
					return
				Entries.Add(usr)
				usr.tourny=1
				usr<<"You entered the tournament!"
				usr.loc=locate(118,168,2)
				usr.health = usr.maxhealth
			Specatate(M in Entries)
				set category="Tournament TV"
				usr.client.eye = M
				usr<<"Spectating [M]"
			Unspectate()
				set category="Tournament TV"
				usr.client.eye = usr
				usr<<"Viewing stopped"
mob
	Logout()
		src.verbs-=typesof(/mob/tournyverb/verb)
		if(src.tourny)
			Entries.Remove(src)

proc
	Free_For_All_Tournament_AI()
		if(Entries.len==1)
			Tournament = 0
			world<<"<center><B>Tournament over, winner is:<center></b>"
			for(var/mob/M in world)
				if(M.tourny)
					world<<"<center><b>[M]</center></b>"
					M<<"You win talk to owner for your prize!"
					M.loc=locate(11,320,3)
					spawn(3000)
						M.loc=locate(11,320,3)
						M<<"<center><b> Staff: Times Up</center></b>"
					Entries.Remove(M)
			for(var/mob/M in world)
				if(M.client)
					M.verbs-=typesof(/mob/tournyverb/verb)
					M.tourny=0
			return
		else
			Free_For_All()

proc
	Free_For_All()
		for(var/mob/X in Entries)
			if(X.health >= 0)
				Entries.Remove(X)
				X.loc=locate(11,320,3)
				X.tourny=0
				X<<"[X] Has been killed in The Tournament!"
		spawn(1)
			Free_For_All_Tournament_AI()

proc
	Tournament_AI()
		if(Entries.len==1)
			Tournament = 0
			world<<"<center><B>Tournament over, winner is:<center></b>"
			for(var/mob/M in world)
				if(M.tourny)
					world<<"<center><b>[M]</center></b>"
					M<<"You win talk to owner for your prize!"
					M.loc=locate(11,320,3)
					spawn(3000)
						M.loc=locate(11,320,3)
						M<<"<center><b> Staff: Times Up</center></b>"
					Entries.Remove(M)
			for(var/mob/M in world)
				if(M.client)
					M.verbs-=typesof(/mob/tournyverb/verb)
					M.tourny=0
			return
		doit
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.tourny)
					var/A=pick(Entries)
					var/B=pick(Entries)
					if(A==B)
						goto doit
					sleep(10)
					M<<"<center><B>Tournament Announcer: Okay lets start this match!</center></B>"
					sleep(20)
					M<<"<center><B>Tournament Announcer: This match will be...</center></B>"
					sleep(30)
					M<<"<center><B>Tournament Announcer: [A] .VS. [B]!</center></B>"
					B:loc=locate(118,168,2)
					A:loc=locate(118,168,2)
					Fight(A,B)
					B:dir=WEST
					A:dir=EAST
					sleep(50)
					M<<"<center><b>Fight!"
					return

proc
	Fight(mob/A,mob/B)
		begin
			if(A.health <= 0)
				world<<"[B] has won against [A]!"
				B.loc=locate(118,168,2)
				A.tourny = 0
				A.loc=locate(11,320,3)
				A.health = A.maxhealth
				B.health = B.maxhealth
				Entries.Remove(A)
				Tournament_AI()
				return
			if(B.health <= 0)
				world<<"[A] has won against [B]!"
				A.loc=locate(118,168,2)
				B.loc=locate(11,320,3)
				B.tourny = 0
				A.health = A.maxhealth
				B.health = B.maxhealth
				Entries.Remove(B)
				Tournament_AI()
				return
			else
				spawn(1)
					goto begin


proc
	Team_Tournament_AI()
		if(Entries.len==2)
			Tournament = 0
			world<<"<center><B>Tournament over, winners are:<center></b>"
			for(var/mob/M in world)
				if(M.tourny)
					world<<"<center><b>[M]</center></b>"
					M<<"You win talk to owner for your prize!"
					M.loc=locate(11,320,3)
					spawn(3000)
						M.loc=locate(11,320,3)
						M<<"<center><b> Staff: Times Up</center></b>"
					Entries=null
			for(var/mob/M in world)
				if(M.client)
					M.verbs-=typesof(/mob/tournyverb/verb)
					M.tourny=0
			return
		doit
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.tourny)
					var/A=pick(Entries)
					var/B=pick(Entries)
					var/C=pick(Entries)
					var/D=pick(Entries)
					if(A==B||A==C||A==D||B==C||B==D||D==C)
						goto doit
					sleep(10)
					M<<"<center><B>Tournament Announcer: Okay lets start this match!</center></B>"
					sleep(20)
					M<<"<center><B>Tournament Announcer: This match will be...</center></B>"
					sleep(30)
					M<<"<center><B>Tournament Announcer: [A] & [D].VS. [B] & [C]!</center></B>"
					B:loc=locate(105,190,2)
					A:loc=locate(50,61,48)
					C:loc=locate(105,191,2)
					D:loc=locate(50,61,48)
					Team_Fight(A,B,C,D)
					B:dir=WEST
					C:dir=WEST
					A:dir=EAST
					D:dir=EAST


					sleep(50)
					M<<"<center><b>Fight!"
					return

proc
	Team_Fight(mob/A,mob/B,mob/C,mob/D)
		begin
			if(A.health <= 0&&D.health <= 0)
				world<<"[B] and [C] has won against [A] and [D]!"
				B.loc=locate(118,168,2)
				C.loc=locate(118,168,2)
				A.tourny = 0
				D.tourny = 0
				A.loc=locate(11,320,3)
				D.loc=locate(11,320,3)
				A.health = A.maxhealth
				B.health = B.maxhealth
				C.health = C.maxhealth
				D.health = D.maxhealth
				Entries.Remove(A)
				Entries.Remove(D)
				Team_Tournament_AI()
				return
			if(B.health <= 0&&C.health <= 0)
				world<<"[A] [D] has won against [B] and [C]!"
				A.loc=locate(118,168,2)
				D.loc=locate(118,168,2)
				B.loc=locate(11,320,3)
				C.loc=locate(11,320,3)
				B.tourny = 0
				C.tourny = 0
				A.health = A.maxhealth
				B.health = B.maxhealth
				C.health = C.maxhealth
				D.health = D.maxhealth
				Entries.Remove(B)
				Entries.Remove(C)
				Team_Tournament_AI()
				return
			else
				spawn(1)
					goto begin