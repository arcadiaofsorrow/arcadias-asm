this is a patch i've been cooking for a while and after a few all nighters it's finally done. inspired by modern fire emblems stat descriptions r-text this patch will show a breakdown any skill system's related stat bonus or debuff's values and their sources in the stat's r-text help box.

bonuses and penalties that are tracked by default include: pure water/barrier, rallies, items and weapons with stat bonuses or penalties assigned through FEBuilder's stat booster table, weapon weight, seal skills, weapons with debuffs assigned, resolve skill, defiant skills and if you have my terrain bonus stat screen display, tonic system or enfeeble from fates staves installed it will display those as well.

since FEBuilder skillsys doesn't store the source that applied negative value debuffs i had to reserve a free RAM region for this patch to track those. i cannot confirm the RAM region i reserved isn't used by any other community patches so if you have any doubts double check before installing.

there's are a few configuration options in the installer.event but almost all of them are for advanced users with a lot of custom modifications to their project's ROM and aren't necessary to alter for the average FEBuilder user. only mess with those if you know you have another patch installed that messes with RAM region allocation and/or extended modular save or you've messed with either of those yourself.

i've also included a FEBuilder patch file that allows the weapon debuff table to be still be edited since stat screen breakdown alone conflicts with it. simply place the file titled PATCH_defWeaponDebuffsTable_20220120.txt in FOLDERYOUINSTALLEDFEBUILDERTO\config\patch2\FE8U\skill20220120 and your weapon debuff table will be editable again.

<img width="971" height="643" alt="{4AE2B9D6-F77F-4308-A591-859FD806AEE6}" src="https://github.com/user-attachments/assets/eded96d3-8bac-49dd-a2ad-f7a64b7286ab" />
