this is a patch i've been cooking for a while and after a few all nighters it's finally done. inspired by modern fire emblems stat descriptions r-text this patch will show a  breakdown any skill system's related stat bonus or debuff's values and their sources in the stat's r-text help box.

bonuses and penalties that are tracked by default include: rallies, items and weapons with stat bonuses or penalties assigned through FEBuilder's stat booster table, weapons with debuffs assigned, seal skills and if you have my terrain bonus stat screen display or tonic system installed it will display those as well. right now it doesn't support enfeeble for my fates staves patch but that will change in the future.

since FEBuilder skillsys doesn't store the source that applied negative value debuffs i had to reserve a free RAM region for this patch to track those. i cannot confirm the RAM region i reserved isn't used by any other community patches so if you have any doubts double check before installing.

there's are a few configuration options in the installer.event but almost all of them are for advanced users with a lot of custom modifications to their project's ROM and aren't necessary to alter for the average FEBuilder user. only mess with those if you know you have another patch installed that messes with RAM region allocation and/or extended modular save or you've messed with either of those yourself.

<img width="970" height="647" alt="{701AAFD6-4F57-47A4-9077-0A79CE2BC62C}" src="https://github.com/user-attachments/assets/54d384c6-1cf5-4dad-be98-25e52aad8aba" />
