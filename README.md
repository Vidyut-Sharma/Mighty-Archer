<img width="2560" height="1440" alt="Mighty Archer banner" src="https://github.com/user-attachments/assets/b9c81065-b2c2-48e1-8a34-007222f79cb4" />



Mighty Archer is my 2nd game on Godot, and it is a really simple platformer where you kill goblins, collect coins, collect orbs to get more arrows, and finish the game without diying.!

Each goblin dies after 3 hits from the player's arrow, and the player dies after 5 colisions with the goblin. 

You can play my game on itch.io through this link- https://vidyut-sharma.itch.io/mighty-archer ( do leave a comment 😋)

# Controls-

WASD to Move and left click to shoot. 

## Credits

All the assets except the player and the goblin were hand drawn, and the goblin,the archer assets and the christmas decoration assets were used from these creator on itch.io-

https://luizmelo.itch.io/huntress-2
https://finalgatestudios.itch.io/undead-sprite-pack
https://0-mem0ry.itch.io/xmas-decorations-free

All the SFX were used from various online sources, which didnt require giving credits on readme. 

## Ai delcaration-
Very Little AI was used to make this project..a lot of youtube totorials were refered for many aspects of the game such as the camera shake effect and animating the platforms/goblin movements. 

As iam new to gd script, there was a bug with the part where teh arrow codies with the goblin and it deducts health from the goblin. Even after a long time, i could not find the bug, so i gave the entire goblin.gd to claude and asked it to identify the bug and solve it. thats the only major AI use in this game. 

## Images- 

<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/39353cd0-63b4-4e08-a75d-5fc68551403b" />
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/0faa7b7e-d2a9-40be-8ddc-c5bcd7ac5d68" />
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/c03db555-4fe3-4c81-ba5f-187178ee3841" />

### old version.
<img width="1392" height="856" alt="Screenshot 2026-12-22 at 8 18 19 PM" src="https://github.com/user-attachments/assets/b36a2149-7cfc-4177-b2e9-d9f38be52714" />
<img width="1380" height="841" alt="Screenshot 2026-12-22 at 8 19 13 PM" src="https://github.com/user-attachments/assets/b30ddbd3-efeb-4707-bd27-6bbbb3d9c6cc" />


## personal note- 

I didnt intend to make this game a hyper polished and " really really fun to play game ", but as a game to learn more about godot, and GD script, so many parts of the game are really "not smooth " and when i went to make the movement better by trying too add coyote jump or stuff like that, i kept on getting errors, got scared that the code that i put my heart and soul to write will be destroyed, so i kept the game really simple!


# The bug from before...what caused it?-

I used a mechanism where if a body named "arrow" colides with teh gobin, its health gets decreased, BUT when i shoot an arrow and it does not hit the goblin, it just kept on flying ahead, godot assigned a differnet name for that scene ( the arrow ) everytime i pired it and hence the goblin didnt take damage sometimes! this took me 3-4 hrs to figure out, and in the process i got soo fustrated and i rerote 70% of the code agian. Even after that the problem still stayed so i conculted the great old claude sama. though it only changed a few lines 😭


Thankyou for reading my readme till the end!



