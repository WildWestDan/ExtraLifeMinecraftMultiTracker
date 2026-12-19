![An in-game screenshot of a donation alert with fundraising totals, goals, and milestones on the right side of the screen.](https://github.com/user-attachments/assets/12e3b876-06e7-4b2e-8b57-42edbbb3f7dd)

# Extra Life Minecraft Multiplayer Tracker

A Java Minecraft datapack (26.x/1.21.11+) designed to get your Extra Life campaign total and milestones into your Minecraft worlds scoreboard system for up to 16 simultaneous fudraisers! There are no OP permissions required after setup, works automatically in group or solo mode and handles dollars and cents. The only command you need is `trigger ExtraLifeMMT` and everything else is easily done through a series of on-screen menu dialogs.

## Features
* **Group Display:** a server-wide Group Display that calculates all individual totals into a server-wide total. You can also create server-wide milestones for fun challenges or events when the group total grows!
* **16 Customizable Player Displays:** 16 Individual Player Displays showing each fundraisers current campaign total, campaign goal, and upcoming milestones, with options for stretch goals as well.
  * **NOTE:** *Due to Minecraft limitations, if you're in "Group & Individual" mode, then each participant has to choose a color for themselves. We are using the "team' system in Minecraft to make this work, so your name will change color in chat, in the tab menu and above your head for anyone who is fundraising. I did add a "give all players a random color" button to prevent arguments over purple...I mean any colors.*
* **Stretch Goal Support:** Full support for stretch goals on top of your regular campaign goal, so people can see what's coming up even if you hit your goal before the year is out!
* **Simple Controls:** On screen buttons and clickable chat messages to log donations, update milestones, change displays and more.
* **Manual Control:** This datapack does NOT work in conjunction with DonorDrive or Tiltify. You will need to update your totals and milestones yourself. Plenty of room to edit if you make mistakes though!
* **Extra Life Hardcore Mode:** A separate ELHC menu can be enabled by server configuration. Individual players can also enable "ELHC Totals" to rename their personal total to "Campaign Total" and add a "My ELHC Total" line that combines on-server and offline campaign donations.
* **Guided Setup:** Lots of in-game prompts to help you set up your own campaign and/or a group campaign (hopefully) without having to check back here too often!
* **Easy Trigger:** Easily open the menu to perform all functions by typing `trigger ExtraLifeMMT` in chat (OP not required) which will open the menu dialog and from there you can control the entire datapack.
  * **Optional:** Two add-on datapacks listed below either add a button to Minecraft's main menu (pause menu) or lets you assign a keyboard shortcut to open the menu dialogs as well. *(Or install both!)*
* **Fully Removable: ** I tried as hard as I could to provide an easy push-button "Remove Datapack" function to clean ALL the information off your world if you decide it's not for you, or you just want to start over fresh. (OP Required on servers)

- [Installation](#installation)
- [Add-On Datapacks](#add-on-datapacks)
- [Initial Configuration](#initial-configuration)
- [User Guide](#user-guide)
  - [Choose Your Color](#choose-your-color)
  - [Creating Goals & Milestones](#creating-your-goals-and-milestones)
  - [Editing Your Goals & Milestones](#editing-your-goals--milestones)
  - [Choosing Your Milestones](#choosing-your-milestones)
- [Adding & Subtracting Donations](#adding-and-subtracting-donations)
- [Switching Displays](#switching-displays)
- [Group Config](#group-config)
- [AI Disclosure](#contains-ai-generated-code)

## Installation
1. Download the latest `.zip` from the **Releases** tab.
2. Drop the file into your world's `datapacks/` folder.
3. **Singleplayer:** Save and Quit to Title. **Multiplayer Server:** fully restart your server. `/reload` will NOT work yet.
4. Type `/reload` after you reconnect. I know I said that wouldn't work, but now that you reconnected it's different.

**NOTE:** *On a Singleplayer world, you will get a warning every time you load the world because the "dialog" menus are still considered experimental (as of writing this). I would definitely backup the first time, but you should be fine even without it.*

![Minecraft warning message when loading a singleplayer world that uses the dialog feature](https://github.com/user-attachments/assets/3cae02b7-36bb-4376-847f-634d73d4606a)

## Add-On Datapacks
Installed separately.
#### [Pause Button Add-On](https://modrinth.com/datapack/mmt_pauseaddon)
- Adds a pause button to the Minecraft Main (Pause) Menu to open this datapack's menus easier.
![Minecraft's Game Menu with the Extra Life Minecraft Multi Tracker button added.](https://github.com/user-attachments/assets/c7225663-014e-455a-8a0d-734710ea14e9)
#### [Quick Actions Add-On](https://modrinth.com/datapack/mmt_quickaddon)
- Let you use your quick actions button in Minecraft to open this datapack's menus easier.


## Initial Configuration

When you first initialize the datapack, it will start a series of menu dialogs and clickable-chat messages that should walk you through most of setting up. But if you get stuck, it's spelled out in my usual overly-wordy descriptions below.

- After restart, log into to your singleplayer world or server and type `/reload`
  - *You must have commands enabled on a singleplayer world or be OP on a server*.
- Click the [Initialize] text in the chat window to run the initial setup function for the datapack.
![Minecraft chat message with the Initialize text button](https://github.com/user-attachments/assets/e19703b3-a792-45e0-88b3-c8664c3b93c8)
- Confirm the command execution (mmt:init) to actually start the initialize
  - *This is the part that requires op on the server. Regular server members can't run functions directly. Once the initialization is complete everything else is done with triggers which are open to all players. The more you know!*
![Command Execution warning with Run Command and Back buttons.](https://github.com/user-attachments/assets/5a3c4c07-74ba-4505-b119-a405d709c201)
- Next decide which mode you are planning to use the tracker in.
  - **Solo Fundraiser**
    - Are you a *solo fundraiser* on a singleplayer world, or the only one fundraising on a multiplayer server? Choose "Solo Fundraiser" and you'll be able to see your own totals and milestones etc. but no one else on the server needs to!
  - **Group Total Only**
    - Are you a server full of Extra Lifers *all working towards one goal* but you don't care about seeing your own campaign information? Choose "Group Total Only" and there's only one global display that everyone shares.
  - **Group & Individual Displays**
    - Are you a server full of Extra Lifers and you have a group goal but *ALSO* want to have your own campaign information right in front of you? Choose "Group & Individual Displays" to be able to switch back and forth between looking at your own campaign information, the group information, or nothing at all. All without affecting what the other fundraisers are showing!
![Initial setup menu with three buttons to let players choose what mode they want to use the datapack in](https://github.com/user-attachments/assets/61ae9c1f-9005-45b0-845d-a82359bf0c8e)

## User Guide
### Choose Your Color
- From the main menu (`trigger ExtraLifeMMT`) or one of the add-on methods listed below) select "Personal Config."
![The Main Menu dialog window with the 8 buttons available](https://github.com/user-attachments/assets/88d0bfcb-1cb3-4563-92a8-76257db7917e)
- Select "Choose Fundraiser Color."
![The Personal Config menu that lets you choose/remove a fundraiser color or create/edit milestones and more.](https://github.com/user-attachments/assets/7481862e-382c-4424-8105-60b90f284736)
- Pick your favorite color that's not already taken.
  - If you're a Solo Fundraiser on a multiplayer server, you can choose "White" so you don't stand out. Or choose to stand out, I'm not your dad!
  - There can only be one fundraiser per color. Some of these are easier to read than others, so there's a "Remove Fundraiser Color" there as well.
  - **NOTE:** *Removing your color will delete all your campaign data, so try a few colors before getting too far down the next steps!*
![The Choose Your Team Color menu with one button for all 16 Minecraft color options.](https://github.com/user-attachments/assets/1232403f-48fe-4c8e-9e0f-466fa5da1e21)

### Creating Your Goals and Milestones
DO NOT SIGN THE BOOK

*This next part is going to move into a written book. I cannot emphasize enough how much you DO NOT want to sign this book. If you sign the book, any typing and editing you put into that book was wasted and you'll have to do it again. I'm gonna say that again later.*

This process is the same for individual fundraisers goals & milestones and the server group goals & milestones as a whole. The only difference is which save button you push
- The datapack just dropped a partially filled out book as a template for how to set your goals, stretch goals *(optional)* and milestones *(optional)* into your inventory.

- Open the book. You know you want to. Also you have to or we're not getting any further!
#### Page One
![Page one of the personal milestones book. Described in more detail below](https://github.com/user-attachments/assets/950c7ab2-dd70-40f4-8805-31a5af738cbb)

- The book is very specifically formatted to let the datapack read from it.
  - The top two lines on each page *MUST* be the same as what is in the book now.
  - The first page is unique, but all other pages after that are exactly the same.
  - This first page is for your overall campaign goal (how much you want to raise this year) on line 1 followed by your stretch goal, if you have one, on line 2.
  - The top line will always require a dollar sign ($) followed by numerals only. *(Sorry French-Canadian fundraisers, it can't be the other way around!)*
  - On the first page, the second line is the same format.

#### All Other Pages
![Page Two of either milestone book showing the first example milestone. Described in more detail below.](https://github.com/user-attachments/assets/5104dcd6-b189-4a06-a426-523dd8d109c2)

- All the rest of the pages (Pages 2+) are for your Campaign Milestones. You enter one milestone per page in ascending order.
  - The top line is your monetary milestone and will always require a dollar sign ($) followed by numerals only.
  - The second line is a short description of what happens when you raise the amount of money from line 1.
  - There's technically not a limit to how long you can make your description except the longer it is, the more screen space the display will take up.
    - Generally try to fit it onto one line in the book and it won't be too obnoxious.
  - Fill out as many milestones as you have (if any) on their own pages and then close it.
 
 !! DO NOT SIGN THE BOOK !!

 - If you still see the chat message with the "Save Book" text, you can simply click that and it will save whichever book you're working on.
![A Minecraft chat message with the Save Book text](https://github.com/user-attachments/assets/4afe0a9d-2214-4ab9-a176-1e3bb91cf894)

- If that text has scrolled away, you can save from the Personal Config Menu (`Main Menu > Personal Config`) menu or the Group Config Menu (`Main Menu > Group Config (OP)`) menu. The buttons are the same color on each.
  - You can trash that book now. We'll see how to get it back in the next section.
![The Personal Config menu with the Save/Update button](https://github.com/user-attachments/assets/09e2c8bf-15b2-47ee-b091-e8fae1a441ad)

### Editing Your Goals & Milestones
- In the image above, you see the "Create / Edit Milestones" button? Any time you want to change a goal, click that and the datapack will give you a new book with all your current goals and milestones pre-filled out. Follow the same steps to save your updates.
  - **NOTE:** *Saving the book completely overwrites ALL goals and milestones, so don't just fill out one page trying to add it to the end of your current milestones.*
 
!! I REALLY WANT YOU TO NOT SIGN THE BOOK !!

### Choosing your Milestones
*This is something that won't be important right away, but I'm putting it here just to keep it all together.*
- Click the "Select Visible Milestone" button on the main menu (`trigger ExtraLifeMMT`) or group menu (`Main Menu > Group Config (OP)`) and a chat message will appear.
- All of the dollar amounts for the milestones you put in your book will appear here.
  - Select the dollar amount that is next highest above your current total collected for the year. That will put that milestone and the next two (or less) milestones on your display.
  - **NOTE:** *It should automatically change the text at the bottom of your display from "Goal" to "Stretch" when you activate the milestone that would have the stretch goal next. If not, there's are menu buttons to swap them back and forth.*
![The Milestone switching chat message with multiple dollar amounts that you can click on](https://github.com/user-attachments/assets/ff08e460-9311-4f33-9f52-183c6f14b449)

### Adding and Subtracting Donations
It sorta feels like this should have been first, right? But we got here in the end. Honestly, if you're still reading this, you're a champ!
- Open the Main Menu (`trigger ExtraLifeMMT`) or one of the [Add-On](add-on-datapacks-for-this-tracker) datapacks listed above) and click the "Add / Remove Donation" button on the top. If you made it to here and this is the step you got stuck on, I'm almost impressed.
- There are two text fields here. The top field is for dollars, and the bottom field is for cents.
  - BOTH OF THESE FIELDS CAN ONLY ACCEPT NUMBERS
    - *Ok, technically they can accept anything, but anything that's not a number will break everything.*
  - The Dollars field can have as many numbers as you want *(until Minecraft crashes)*
  - The Cents field MUST HAVE TWO DIGITS AT ALL TIMES!!
    - The math will not math right if it's only 1 digit or blank. You can't go over 2, so that's not a worry.
  - Push the "Add Amount" button to increase your total by that amount.
    -  This will add that amount to your total as well as the group total, if active.
  - Push the Subtract Amount if you made an error and you are correcting it. It should not let you go negative.
    - This will not send out an alert to the whole server, so no one will know you can't do math.
![The Donations Menu with it's two number fields and Add and Subtract buttons.](https://github.com/user-attachments/assets/c54e1a6a-eab1-45df-90b2-ca51b9991f8a)

### Switching Displays

![The personal Display with Group and Personal Totals as well as two milestones and an active Stretch Goal](https://github.com/user-attachments/assets/0c3e86ba-8496-4a5a-8d6a-b44a3034cb66)

There are three display modes:
- **Personal Display**
  - This is your own campaign Display. It has your personal campaign's current total, your milestones (if you set any), and your goal/stretch goal (if you set one).
  - It can also show the group total for everyone on the server if you're using the datapack on a server with others who have selected a color for their own campaigns.
  - If you are the only fundraiser on a multiplayer server, you can also turn this on for everyone else to see it in the Personal Config Menu (`Main Menu > Personal Config`) menu with the "Show/Hide Global Display (Solo)" buttons.
    - By default it does NOT show your campaign Display to the rest of the server when in Solo Mode.
- **Global Display**
  - This is the Server-Wide Display. It has the total for everyone raising money on the server as well as any group milestones you or your admin team set during setup.
  - This will show when there is more than one player who picked a color or if the datapack was set to Group Total Only mode.
- **No Display (Hide)**
  - This will hide your display. I'm not sure what else to say about it.

To switch your Display, click one of the buttons in the Main Menu (`trigger ExtraLifeMMT`).
- **NOTE:** *Swapping Displays only affects YOUR view and not the view of everyone else on the server EXCEPT in Group Total Only Mode.*
![The Main Menu with the ](https://github.com/user-attachments/assets/e8b5e933-51e4-4f02-a9b5-19829ee9a50e)

### Group Config
The person who ran the initialization function is automatically given permission to access the Group Config menu. 
- To give access to others (or yourself if you didn't initialize) to the Group Config menu, type `tag <player> add mmt_grant_group_config` in chat. That will give them permanent access to the Group Config Menu.
- To remove it type `tag <player> remove mmt_grant_group_config`

#### Contains AI-generated code
<details>
<summary>About half of this is vibe-coded, even though I wanted to do more myself.</summary>

* I'm not great at the storage and macro logic. That's a shame because this entire project is literally storing and recalling data.
* I'm also bad at loops. I've tried for 30 years to wrap my head around them, and I just can't. So iterating through the 16 teams/colors broke my brain.
* But I will argue that the logic itself is mine. I can read and edit the whole datapack, I just couldn't come up with the systems themselves.
* This is based on an earlier datapack that I had made just for the server I play on which was WAY simpler and made completely by me.
* I DID write this entire readme by hand though. You can tell because it's SUPER long and I talk a lot...
* For what it's worth, it does feel a little icky, but use the tools available to you I guess? It's for a good cause at least.
</details>
