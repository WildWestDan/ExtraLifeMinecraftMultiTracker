<!--<p align="center">
  <img. src="assets/logo.png" alt="Datapack Logo" width="200">
</p>-->

# Extra Life Multiplayer Tracker

A Minecraft datapack designed for 1-16 players to get your Extra Life campaign total and milestones into your Minecraft worlds scoreboard system!

![A custom Minecraft scoreboard showing fundraising group and individual totals as well as Milestones and a campaign goal.](https://github.com/user-attachments/assets/a2b85571-b9e6-4d12-afd0-438b4df1aaf5)

## Features
* **Group Display:** a server-wide Group Display that calculates all individual totals into a server-wide total. You can also create server-wide milestones for fun challenges or events when the group total grows!
* **16 Customizable Player Displays:** 16 Individual Player Displays showing each fundraisers current campaign total, campaign goal, and upcoming milestones, with options for stretch goals as well.
  * **NOTE:** *Due to Minecraft limitations, if you're in "Group & Individual" mode, then each participant has to choose a color for themselves. We are using the "team' system in Minecraft to make this work, so your name will change color in chat, in the tab menu and above your head for anyone who is fundraising. I did add a "give all players a random color" button to prevent arguments over purple...I mean any colors.*
* **Stretch Goal Support:** Full support for stretch goals on top of your regular campaign goal, so people can see what's coming up even if you hit your goal before the year is out!
* **Simple Controls:** On screen buttons and clickable chat messages to log donations, update milestones, change displays and more.
* **Manual Control:** This datapack does NOT work in conjunction with DonorDrive or Tiltify. You will need to update your totals and milestones yourself. Plenty of room to edit mistakes though!
* **Guided Setup:** Lots of in-game prompts to help you set up your own campaign and/or a group campaign (hopefully) without having to check back here too often!
* **Easy Trigger:** Easily open the menu to perform all functions by typing `/trigger ExtraLifeMMT` in chat (OP not required) which will open the menu dialog and from there you can control the entire datapack.
  * **Optional:** Two add-on datapacks listed below configuration add a button to the game's main menu (pause menu) or let you assign a keyboard shortcut to open the menu dialogs as well.
* **Fully Removable: ** I tried as hard as I could to provide an easy push-button "Remove Datapack" function to clean ALL the information off your world if you decide it's not for you, or you just want to start over fresh. (OP Required on servers)


## Installation
1. Download the latest `.zip` from the **Releases** tab.
2. Drop the file into your world's `datapacks/` folder.
3. **Singleplayer:** Save and Quit to Title. **Multiplayer Server:** fully restart your server. `/reload` will NOT work (See below).

**NOTE:** *On a Singleplayer world, you will get a warning every time you load the world because the "dialog" menus are still considered experimental (as of writing this). I would definitely backup the first time, but you should be fine even without it.*

![Minecraft warning message when loading a singleplayer world that uses the dialog feature](https://github.com/user-attachments/assets/3cae02b7-36bb-4376-847f-634d73d4606a)

## Configuration
### - Initialization
- After restart, log into to your singleplayer world or server and type `/reload`
  - *You must have commands enabled on a singleplayer world or be OP on a server*.
- Click the [Initialize] text in the chat window to run the initial setup function for the datapack.
![Minecraft chat message with the Initialize text button](https://github.com/user-attachments/assets/e19703b3-a792-45e0-88b3-c8664c3b93c8)
- Confirm the command execution (mmt:init) to actually start the initialize
  - *This is the part that requires op on the server. Regular server members can't run functions directly. Once the initialization is complete everything else is done with triggers which are open to all players. The more you know!*
![Command Execution warning with Run Command and Back buttons.](https://github.com/user-attachments/assets/5a3c4c07-74ba-4505-b119-a405d709c201)
- Next decide which mode you are planning to use the tracker in.
  - Are you a *solo fundraiser* on a singleplayer world, or the only one fundraising on a multiplayer server? Choose "Solo Fundraiser" and you'll be able to see your own totals and milestones etc. but no one else on the server needs to!
  - Are you a server full of Extra Lifers *all working towards one goal* but you don't care about seeing your own campaign information? Choose "Group Total Only" and there's only one global display that everyone shares.
  - Are you a server full of Extra Lifers and you have a group goal but *ALSO* want to have your own campaign information right in front of you? Choose "Group & Individual Displays" to be able to switch back and forth between looking at your own campaign information, the group information, or nothing at all. All without affecting what the other fundraisers are showing!
![Initial setup menu with three buttons to let players choose what mode they want to use the datapack in](https://github.com/user-attachments/assets/61ae9c1f-9005-45b0-845d-a82359bf0c8e)
### - Your Campaign Information
- From the main menu (`/trigger ExtraLifeMMT` or one of the add-on methods) select "Personal Config."
![The Main Menu dialog window with the 8 buttons available](https://github.com/user-attachments/assets/88d0bfcb-1cb3-4563-92a8-76257db7917e)

![The Personal Config menu that lets you choose/remove a fundraiser color or create/edit milestones and more.](https://github.com/user-attachments/assets/7481862e-382c-4424-8105-60b90f284736)

![]()

## Add-On Datapacks for this tracker:
* [Pause Button Add-On](https://github.com/WildWestDan/ExtraLifeMMT_PauseAddOn)
* [Quick Actions Add-On](https://github.com/WildWestDan/ELMMT_QuickActionAddOn)

## Commands & Configuration
<details>
<summary>Click to view available triggers and commands</summary>

* `/trigger menu` — Opens the configuration book.
* `/function namespace:reset` — Resets all timers and scores.

</details>

#### *Contains AI-generated code
<details>
<summary>About half of this is vibe-coded, even though I wanted to do more myself.</summary>

* I'm not great at the storage and macro logic. That's a shame because this entire project is literally storing and recalling data.
* I'm also bad at loops. I've tried for 30 years to wrap my head around them, and I just can't. So iterating through the 16 teams/colors broke my brain.
* But I will argue that the logic itself is mine. I can read and edit the whole datapack, I just couldn't come up with the systems themselves.
* This is based on an earlier datapack that I had made just for the server I play on which was WAY simpler and made completely by me.
* For what it's worth, it does feel a little icky, but use the tools available to you I guess? It's for a good cause at least.
</details>
