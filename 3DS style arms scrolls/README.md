
#configuration and installation instructions

1. open up installer.event in your notepad app and then replace the ?? in the screen shot below with the item ID from the item list for your arms scroll. mine is DC so i would replace it like this. 

![find your item ID|381x144](upload://gJWMzAwYf4Bc3Z4HoqaxsayWnRz.png)

![replace ?? with your arms scroll item ID|690x44](upload://kSggH2vdV1lJ1nPXgrpNBZvMBUp.png)

![this is what it looks like in mine|690x34](upload://AmebQSYRlr60aqLKCGwaKE3YPmA.png)

2. go to the FEBuilder patches menu and search "IER" and navigate to the entry titled "IERevamp_Table" which should look like the screenshot below.

![IER table in the patch menu|690x383](upload://oXvKRxf3e25fzGxvlZTfEdA9qgB.png)

scroll down until you find the empty section that starts at entry # 39. 39 is the first free entry so if you haven't used IER for anything else it will the one you use. do the same thing that you did for the item ID in the installer.event but with this free IER entry. 

![replace ?? with your desired IER entry number|690x71](upload://qBWgN6Kz6GkrueD2Oed9Pw8K8SX.png)

![mine is 39|690x68](upload://qi4Pfbm13BEl91PiidOaSaaooWI.png)

3. make a entry in the text editor that will appear in the pop up when the arms scroll is used, mine is 1587 and says "Weapon Rank Increased!" do the same thing you did with the item ID and IER entry in the installer.event.

![this will appear in the pop up when used|615x170](upload://cAvHpQwfU0DpfnSFESyeKb3yMeK.png)

![replace ???? with your desired text editor ID|690x37](upload://cz1LhgxrhAZ7EE2rYBafR8p8TQV.png)

4. if you are using the patch that allows S rank in multiple weapon types change the 0 here to 1, if you're not then leave it as is.

![0 for no multi s rank, 1 for yes multi s rank|690x55](upload://5Xf6bEbm3kvFyn9tcJ9h7zZWmiu.png)

so now the section at the top should look like this albeit with your own item id, IER entry and text entry ID.

![this is what mine looks like|690x241](upload://fi0z9Eil4ZZrQPG9wO9hpuDoIqr.png)

5. configuration is now done so save your changes in installer.event and navigate to the advanced editor menu in FEBuilder. click the insert EA button near the bottom left.

![insert ea|411x160](upload://neUllKiaorsciUxbyyBfmImvptz.png)

select installer.event from your file explorer in the select file section and then click the big "Load Script" button and wait for the confirmation that the patch was installed. 

6. final thing you have to do to make sure your arms scrolls work correctly is to go their entry in the item list and change the "When Used" and "IER Byte" boxes to the IER entry you defined in installer.event. mine was 39 so that's what i put there.

![change when used and IER byte to what you defined the IER entry as in installer.event|664x62](upload://41wrAOe5z90ZIiW2xfeI1tmyUoS.png)

that's it! if you followed the instructions correctly the item you defined in the installer.event should now be usable as a 3DS style arms scroll:D
