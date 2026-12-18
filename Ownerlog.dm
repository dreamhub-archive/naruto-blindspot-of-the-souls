obj
	Owner_Log
		icon = 'Landscapes.dmi'
		icon_state = "Owner Log"
		density = 1
		var/HIT=0
		verb
			Punch()
				set name = "Log Train"
				set category = "Training"
				set src in oview(1)
				if (usr.resting)
					usr<<"You cant train while your resting"
					return
				if (usr.meditating)
					usr<<"You cant train while your meditating"
					return
				if(usr.health<5)
					usr<<"You can no longer train your too tired - Rest."
					return
				if(src.HIT>=650000)
					view(3)<<"CRACK, CRUNCH! The log fell apart from being hit to many times."
					del(src)
				if(!usr.doing&&usr.health >= 1)
					if(usr.Mtai < usr.cap)
						usr.random = rand(1,6)
						if(usr.random == 6)
							usr.taiexp += rand(80000000,9000000000)
							usr<<"You kick the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(80000000,9000000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							src.HIT++
							usr.Skills()
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 2)
							usr.taiexp += rand(400000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 4)
							usr.taiexp += rand(70000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(70000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=6 && usr.random!=2 && usr.random!=4)
							usr.taiexp += rand(70000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(70000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
					else
						usr.random = rand(1,17)
						if(usr.random == 5)
							usr.taiexp += rand(70000000,900000000)
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(70000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 1)
							usr.taiexp += rand(100000000,600000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 3)
							usr.taiexp += rand(500000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=1 && usr.random!=5 && usr.random!=3)
							usr<<"You've kicked the log."
							usr.exp += rand(500000000,900000000)
							usr.Levelup()
							usr.health -= 5
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
				if(!usr.doing&&usr.health >= 5&&usr.Weights&&usr.Mtai>=500)
					if(usr.Mtai < usr.cap)
						usr.random = rand(1,6)
						if(usr.random == 6)
							usr.taiexp += rand(500000000,900000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000000,900000000)
							usr.Levelup()
							src.HIT++
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 2)
							usr.taiexp += rand(400000000,1000000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000000,2000000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 4)
							usr.taiexp += rand(400000000,1000000000)
							usr<<"You've kicked the log."
							usr.taiup()
						else
							usr.exp += rand(400000000,1000000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=6 && usr.random!=2 && usr.random!=4)
							usr.taiexp += rand(400000000,1000000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(400000000,1000000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
							usr.Skills()
							src.HIT++
							sleep(1)
							if(usr)
								usr.doing = 0
							else
								return
					else
						usr.random = rand(1,15)
						if(usr.random == 5)
							usr.taiexp += rand(500000000,1000000000)
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(100000000,1000000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 1)
							usr.taiexp += rand(100000000,600000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(500000000,1000000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random == 3)
							usr.taiexp += rand(500000000,1000000000)
							usr<<"You've kicked the log."
							usr.taiup()
							src.HIT++
						else
							usr.exp += rand(1000000000,1000000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0
							else
								return
						if(usr.random!=1 && usr.random!=5 && usr.random!=3)
							usr<<"You've kicked the log."
							usr.exp += rand(1100000000,1000000000)
							usr.Levelup()
							usr.health -= 100
							usr.doing = 1
//							usr.Skills()
							src.HIT++
							sleep(10)
							if(usr)
								usr.doing = 0