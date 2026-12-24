# Poptracker for Rain World AP
This is a poptracker implementation for the [Rain World Archipelago Randomiser](https://github.com/SaltiestSyrup/ArchipelagoRW/releases/latest). 
The basis of this tracker was forked from ThePirateJaz's [original implementation](https://github.com/ThePirateJaz/Rain-World-PopTracker).

## Installation
1. Download the required release from the [GitHub Releases](https://github.com/jdmccork/Rain-World-PopTracker/releases/latest)
2. Move the downloaded .zip file into your PopTracker packs
3. Launch PopTracker and select Rain World Poptracker Pack x.x.x
4. To connect to an Archipelago host for auto-tracking, click on the AP button in the top bar and enter the host details

## Features
* Summary views for all 10 slugcats
* Individual map views for each slugcat showing only their relevant regions
* Passage views for 9 vanillia and MSC slugcats (Watcher coming soon)
* Auto map switching as you move between regions while connected via Archipelago
* Full archipelago support

### Artificer's Summary
![Screenshot of the artificer summary page](images/screenshots/Arti%20summary.png)

### Artificer's Industrial Complex Map
![Screenshot of the Industrial Complex map for Artificer](images/screenshots/Arti%20map.png)

### Watcher's Summary
![Screenshot of the Watcher summary page](images/screenshots/Watcher%20summary.png)

## Settings
![Screenshot of the Settings page](images/screenshots/Settings.png)
### Basic Settings
Most of these settings are visible in the settings menu and at the bottom of the tracker. The settings menu will always show all of the settings, while the bottom will only show those that are relevant for the current slugcat's campaign.

##### Slugcat Campaign
Displays the campaign that is currently selected and allows you to change the current campaign

##### Vanilla Settings
These are the settings that have no DLC requirement to activate. These settings, from left to right, include
* Changing the behaviour of gates
* Changing the logical requirement to navigate through dark regions
* If shelters are checks
* If you need Survivor before you can get passage checks
* If staticly placed Karma Flowers are a check

##### MSC Settings
These are the settings that require MSC to be active. These settings, from left to right, include
* Enabling Food Quest/Expanded Food Quest + including extreme threats like vultures and red lizards (3 settings)
* Enabling Dev Token checks
* Changing accesibility requirements for Metropolis and Submerged Superstructure (3 settings)

##### Watcher Settings
These are the settings that require The Watcher to be active. Only the DLC toggle has an impact on the 9 vanilla slugcats. These settings, from left to right, include
* If Daemon/Spinning Top require keys to access their warps (2 settings)
* If Weaver encounters are checks
* If spreading rot is a check
* If Weaver ability items are randomised
* The degree to which you are required to go through rotted regions

##### Enabled Expedition Perks
There are the perks which have been included in the generation. Some of these are required for other settings to activate such as Submerged checks requiring the Aquatic perk to generate. The same image is used to represent when the perk is useable outside of the settings menu.

## Planned (if possible)
* Watcher passages
* The ability to click on a gate to switch to that map
* Indicator to represent where the player currently is

### Spawn Settings
![Screenshot of the Spawn Settings page](images/screenshots/Spawn%20settings.png)
Use the Spawn Settings tab to set your spawn point. Some regions have been split into multiple due to logical constraints so use the hover text to help understand where each region lies.

This is my first project of this nature. Please reach out if you have any suggestions or encounter any issues.

## AI Disclosure
This project currently has no AI generated code (to the best of my knowledge), nor has it been used in any way to assist development.
This project contains zero assets made with generative AI.
If this were to ever change in the future, I will update this disclosure.

## More Info

Check out PopTrackers Documentation on packs [here](https://github.com/black-sliver/PopTracker/blob/master/doc/PACKS.md).

Still having trouble realizing your pack and looking for help or just want more information about everything PopTracker? Check out the ['Unofficial' PopTracker Discord Server](https://discord.com/invite/gwThqMCPgK)!

## License
MIT License. Feel free to make alterations to this project however you want!