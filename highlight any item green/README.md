<img width="986" height="655" alt="greenitem" src="https://github.com/user-attachments/assets/4c403029-3807-41c5-a9d4-792e19f4ba6c" />

have you ever wanted to distribute an item drop from a named enemy through an event using flags (mainly so that it didn’t have to be a the bottom of their inventory to drop)
but were annoyed that there was no indication on the stat screen that they would drop? well have i got the patch for you!

this is a small routine that allows the user to configure a specific item to be highlighted green in an enemy’s inventory regardless of inventory slot or droppable item flag.
you can define the chapter ID, enemy character ID and item ID in the included installer.event but to be entirely clear the items defined there will not actually drop on death
so if you want to distribute them to the player you will have to do so with flags through always events.

the modular stat screen patch that comes bundled with skill systems modifies where highlighting is drawn from and i was too lazy to get this to work with vanilla so the most up
to date version of skill systems for FEBuilder must be installed on your rom to use this one.
