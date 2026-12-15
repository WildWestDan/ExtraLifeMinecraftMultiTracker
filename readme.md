<!--<p align="center">
  <img. src="assets/logo.png" alt="Datapack Logo" width="200">
</p>-->

# Extra Life Multiplayer Tracker

A Minecraft datapack designed for 1-16 players to get your Extra Life campaign total and milestones into your Minecraft worlds scoreboard system!

<img width="448" height="283" alt="A custom Minecraft scoreboard showing fundraising group and individual totals as well as Milestones and a campaign goal." src="https://github.com/user-attachments/assets/a2b85571-b9e6-4d12-afd0-438b4df1aaf5" />

## Features
* **Group Display:** a server-wide Group Display that calculates all individual totals into a server-wide total. You can also create server-wide milestones for fun challenges or events when the group total grows!
* **16 Customizable Player Displays:** 16 Individual Player Displays showing each fundraisers current campaign total, campaign goal, and upcoming milestones, with options for stretch goals as well.
* **Simple Controls:** On screen buttons and clickable chat messages to log donations, update milestones, change displays and more.


## Installation
1. Download the latest `.zip` from the **Releases** tab.
2. Drop the file into your world's `datapacks/` folder.
3. Save and Quit to Title in your Singleplayer world or fully restart your server. `/reload` will NOT work (See below).

**NOTE:** On a Singleplayer world, you will get a warning when you open because the "dialog" menus are still considered experimental (as of writing this). If it's a world you love, I'd ALWAYS backup first, but you do you!

<img width="1820" height="417" alt="Minecraft warning message when loading a singleplayer world that uses the dialog feature." src="https://github.com/user-attachments/assets/3cae02b7-36bb-4376-847f-634d73d4606a" />

## Configuration
* After restart, log into to your singleplayer world or server and type `/reload` *(you must have commands enabled on singleplayer or be OP on the server)*.
* Click the [Initialize] text in the chat window to run the initial setup function for the datapack.
<img width="1006" height="232" alt="Minecraft chat message with the Initialize text button" src="https://github.com/user-attachments/assets/e19703b3-a792-45e0-88b3-c8664c3b93c8" />
* Confirm the command execution (mmt:init) to actually start the initialize
  * *This is the part that requires op on the server. Regular server members can't run functions directly. Once the initialization is complete everything else is done with triggers which are open to all players. The more you know!*
<img width="1180" height="378" alt="Command Execution warning with Run Command and Back buttons." src="https://github.com/user-attachments/assets/5a3c4c07-74ba-4505-b119-a405d709c201" />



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
* But I will argue that the logic itself is mine, and this is based on an earlier datapack that I had made just for the server I play on which was WAY simpler and made completely by me.
* For what it's worth, it does feel a little icky, but use the tools available to you I guess? It's for a good cause at least.


</details>
