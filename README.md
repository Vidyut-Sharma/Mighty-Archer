<img width="2560" height="1440" alt="Mighty Archer banner" src="https://github.com/user-attachments/assets/b9c81065-b2c2-48e1-8a34-007222f79cb4" />

Mighty Archer is my 2nd game on Godot, and it is a really simple platformer where you kill goblins, collect coins, collect orbs to get more arrows, and finish the game without diying.!

The goblins follwo you if you get too cose to them, and dont leave you until you either kill them or escape them. 

Each goblin dies after 3 hits from the player's arrow, and the player dies after 5 colisions with the goblin. 

## Demo Link-  https://vidyut-sharma.itch.io/mighty-archer

## Why I made this Game-

Iam mostley a hardware person, and never tried gamedev before..So i wanted to make a simple yet fun game whcih should be light on code and goes easy for beigners. 

## Controls-

 Use W A S D to move the player, Space Bar to Jump, and left click to shoot the arrows. Do remeber that a tap = 1 arrow and holding it shoots multiple arrows.

## Ai delcaration-

* Ai assisted code was used to fix the bug inside goblin.gd, whcih was actually only about 6-10 lines of code.
* To be presice, i gave my goblin.gd file and other files to claude and asked it to identidy the part in teh code which caused the bug. Then i fixed that particular part of the code.
* Ai was NOT used to generate any art or assets.
* Ai was also used for generral guidance when i was stuck.
* Iam really confident that I used AI way under the 30% allowance.

# The bug from before...what caused it?-

I used a mechanism where if a body named "arrow" colides with the gobin, its health gets decreased, BUT when i shoot an arrow and it does not hit the goblin, it just kept on flying ahead, godot assigned a differnet name for that scene ( the arrow ) everytime i fired it and hence the goblin didnt take damage sometimes! this took me 3-4 hrs to figure out, and in the process i got soo fustrated and i re-wrote 70% of the code agian. Even after that the problem still stayed so i consulted the great claude sama. though the bug was only a few lines of code 😭

## Images- 

<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/39353cd0-63b4-4e08-a75d-5fc68551403b" />
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/0faa7b7e-d2a9-40be-8ddc-c5bcd7ac5d68" />
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/c03db555-4fe3-4c81-ba5f-187178ee3841" />

### old version.
<img width="1392" height="856" alt="Screenshot 2026-12-22 at 8 18 19 PM" src="https://github.com/user-attachments/assets/b36a2149-7cfc-4177-b2e9-d9f38be52714" />
<img width="1380" height="841" alt="Screenshot 2026-12-22 at 8 19 13 PM" src="https://github.com/user-attachments/assets/b30ddbd3-efeb-4707-bd27-6bbbb3d9c6cc" />

# ⭐️ Note for the reviwer ⭐️

* from the 30.5 tracked hours, iam confident that i actively worked on building and improving the game, and didnt track idle time.
* the files are not organized inside this repo in a clean manner becasue if i change the file structure, a lot of the code needs to be corrected, and it would look like iniflating time on purpose, so i left them un organized.
* web journaals are posted for ~2 hrs of work, and the same goes with commits. ( sorry i couldnt post every hr because that in itself takes alot of time ToT...)
* All the assets drawn in the lapse/lookout recordngs have been used inside the game.
* all the bugs mentioned by the previous reviewer are fixed COMPLETELY....FOREVER.
* fixing those bugs and adding features took me ~6 hrs as i had to rewrite the code from scratch make some changes to the map and add sound effects for everything!
* Also, mr/mrs reviewer complained that the game could not be finished, but this time it can be finished..it just takes some SKILLS...i hope you have those SKILLS 👀.
* also plesae think 2x before deflating 😭 I really worked hard for it. 

## personal note- 

I didnt intend to make this game a hyper polished and " really really fun to play game ", but as a game to learn more about godot, and GD script, so many parts of the game are really "not smooth " and when i went to make the movement better by trying too add coyote jump or stuff like that, i kept on getting errors, got scared that the code that i put my heart and soul to write will be destroyed, so i kept the game really simple!


## Credits

All the assets except the player and the goblin were hand drawn, and the goblin,the archer assets and the christmas decoration assets were used from these creator on itch.io-

https://luizmelo.itch.io/huntress-2
https://finalgatestudios.itch.io/undead-sprite-pack
https://0-mem0ry.itch.io/xmas-decorations-free

All the SFX were used from various online sources, which didnt require giving credits on readme. 



Thankyou for reading my readme till the end! Happy new year!

<img width="165" height="165" alt="image" src="https://github.com/user-attachments/assets/7ea2aa46-937f-4115-bb95-a36850e753af" />


