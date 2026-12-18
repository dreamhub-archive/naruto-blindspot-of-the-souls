mob
	proc
		AutoGenin()
			if(src.rank=="Student"&&src.maxhealth>=1.00000e+006&&src.Mchakra>=1.00000e+006&&src.level>=200)
				world<<"[src] is now a <font color=green>Genin"
				src.rank = "Genin"
				src.cap = Gcap
				var/obj/Headband/B = new/obj/Headband
				B.loc = src

mob
	proc
		AutoJounin()
			if(src.rank=="Chuunin"&&src.maxhealth>=6.00000e+006&&src.Mchakra>=6.00000e+006&&src.level>=10000)
				src.seals=100
				world<<"[src] is now a <font color=red>Jounin"
				src.rank = "Jounin"
				src.cap = Jcap
				var/obj/Jouninsuit/B = new/obj/Jouninsuit
				B.loc = src

mob
	proc
		MainElementCheck()
			if(src.hasmainelement == 0)
				src.random = rand(1,5)
				if(src:random == 1)
					src.FirstElement = "Katon"
					src.hasmainelement = 1
				if(src:random == 2)
					src.FirstElement = "Raiton"
					src.hasmainelement = 1
				if(src:random == 3)
					src.FirstElement = "Doton"
					src.hasmainelement = 1
				if(src:random == 4)
					src.FirstElement = "Fuuton"
					src.hasmainelement = 1
				if(src:random == 5)
					src.FirstElement = "Suiton"
					src.hasmainelement = 1

mob
	proc
		SubElementCheck()
			if(src.hassubelement == 0)
				src.random = rand(1,5)
				if(src:random == 1)
					src.SecondElement = "Katon"
					src.hassubelement = 1
				if(src:random == 2)
					src.SecondElement = "Raiton"
					src.hassubelement = 1
				if(src:random == 3)
					src.SecondElement = "Doton"
					src.hassubelement = 1
				if(src:random == 4)
					src.SecondElement = "Fuuton"
					src.hassubelement = 1
				if(src:random == 5)
					src.SecondElement = "Suiton"
					src.hassubelement = 1

mob
	proc
		AutoMissingRankD()
			if(src.rank=="Missing Rank-E"&&src.Village=="None"&&src.kills>=25)
				world<<"[src] is now a <font color=red>Missing Rank-D"
				src.Village="None"
				src.rank="Missing Rank-D"

mob
	proc
		AutoMissingRankC()
			if(src.rank=="Missing Rank-D"&&src.Village=="None"&&src.kills>=50)
				world<<"[src] is now a <font color=red>Missing Rank-C"
				src.Village="None"
				src.rank="Missing Rank-C"

mob
	proc
		AutoMissingRankB()
			if(src.rank=="Missing Rank-C"&&src.Village=="None"&&src.kills>=100)
				world<<"[src] is now a <font color=red>Missing Rank-B"
				src.Village="None"
				src.rank="Missing Rank-B"

mob
	proc
		AutoMissingRankA()
			if(src.rank=="Missing Rank-B"&&src.Village=="None"&&src.kills>=400)
				world<<"[src] is now a <font color=red>Missing Rank-A"
				src.Village="None"
				src.rank="Missing Rank-A"

mob
	proc
		AutoMissingRankS()
			if(src.rank=="Missing Rank-A"&&src.Village=="None"&&src.kills>=600)
				world<<"[src] is now a <font color=red>Missing Rank-S"
				src.Village="None"
				src.rank="Missing Rank-S"