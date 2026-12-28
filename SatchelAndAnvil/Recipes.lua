local _, FF = ...

-- Recipes, materials and sources for WoW Forever 1.60.1. Built from two open databases:
--   AllTheThings, https://github.com/ATTWoWAddon/AllTheThings, Copyright (c) 2026 AllTheThings WoW Addon
--   pfQuest, https://github.com/shagu/pfQuest, Copyright (c) 2017-2021 Eric Mauser (Shagu)
-- Both under the MIT License: see LICENSES.txt.

-- Where recipes are learned: type (T trainer, V vendor, Q quest, D drop, W world drop, w example enemy), side (A, H or -), text.
-- Then @map:x:y for the spot, or #map:x:y for the entrance of a dungeon. A ~ in a name stands for a comma.
FF.recipeSources = {
"T-Any Alchemy trainer",
"D-Gnarlpine Gardener (level 5-6), Teldrassil@1438:67.4:60.5",
"D-Kul Tiras Sailor (level 5-6), Durotar@1411:55.7:57.5",
"QAQuest: Camping 101: Alchemy, Dun Morogh, from Eric Brighthammer@1426:46.7:53.9",
"QAQuest: Camping 101: Alchemy, Elwynn Forest, from Sam Sarsaparilla@1429:44.9:63.3",
"QHQuest: Camping 101: Alchemy, Tirisfal Glades, from Eleanor Shackleton@1420:57.2:55.6",
"QHQuest: Camping 101: Alchemy, Durotar, from Brakk@1411:52.0:47.4",
"QHQuest: Camping 101: Alchemy, Mulgore, from Kaga Wildhoof@1412:46.2:67.2",
"QAQuest: Camping 101: Alchemy, Teldrassil, from Lyreena Duskblade@1438:57.6:56.6",
"Q-Quest: Camping 101: Alchemy, Zephras Isle, from Raan Wildwind@2521:41.6:44.8",
"D-Young Wendigo (level 5-6), Dun Morogh@1426:41.8:54.5",
"D-Venture Co. Hireling (level 5-6), Mulgore@1412:52.0:69.3",
"D-Gnarlpine Mystic (level 6-7), Teldrassil@1438:69.7:55.2",
"D-Tirisfal Farmer (level 6-7), Tirisfal Glades@1420:38.0:51.9",
"D-Kobold Geomancer (level 7-8), Elwynn Forest@1429:64.5:56.7",
"D-Dustwind Harpy (level 7-8), Durotar@1411:47.7:30.2",
"D-Bloodfeather Harpy (level 8-9), Teldrassil@1438:36.8:38.9",
"D-Windfury Wind Witch (level 8-9), Mulgore@1412:63.4:72.8",
"D-Murloc Forager (level 9-10), Elwynn Forest@1429:79.5:50.7",
"D-Vile Fin Muckdweller (level 9-10), Tirisfal Glades@1420:70.4:27.1",
"W-World drop: enemies around level 6 to 19. Good ones:",
"w-Loch Frenzy (level 12-13), Loch Modan@1432:49.1:17.4",
"w-Sunscale Screecher (level 13-15), The Barrens@1413:55.9:14.1",
"w-Young Fleshripper (level 10-11), Westfall@1436:54.2:39.8",
"QHQuest: Wild Eyes, Silverpine Forest, from Quinn Yorick@1421:53.4:12.6",
"QAQuest: My First Real Potion, Westfall, from Odd Child@1436:41.0:79.0",
"VAXandar Goodbeard, Loch Modan, limited stock@1432:82.6:63.2",
"VADefias Profiteer, Westfall, limited stock@1436:43.4:66.8",
"VHHagrus, Orgrimmar, limited stock@1454:46.2:46.6",
"V-Ranik, The Barrens, limited stock@1413:61.9:38.7",
"W-World drop: enemies around level 6 to 20. Good ones:",
"w-Vile Fin Tidehunter (level 13-14), Silverpine Forest@1421:61.7:14.2",
"w-Armored Scorpid (level 7-8), Durotar@1411:40.1:45.3",
"VHApothecary Durelle, The Barrens, 45 Merchant's Favor@1413:49.8:29.6",
"VANina Surefire, Redridge Mountains, 45 Merchant's Favor@1433:10.8:72.6",
"D-Stormscale Siren (level 16-17), Darkshore@1439:55.0:37.0",
"D-Theramore Preserver (level 16-17), The Barrens@1413:63.1:56.8",
"D-Blackwood Totemic (level 17-18), Darkshore@1439:51.2:34.9",
"D-Witchwing Windcaller (level 17-18), The Barrens@1413:38.2:16.4",
"D-Drops in The Barrens",
"D-Raging Rot Hide (level 18-19), Silverpine Forest@1421:66.3:25.1",
"V-Kzixx, Duskwood, limited stock@1431:81.8:19.8",
"VHHula'mahi, The Barrens, limited stock@1413:51.4:30.2",
"W-World drop: enemies around level 16 to 28. Good ones:",
"w-Silithid Creeper (level 20-21), The Barrens@1413:44.9:72.6",
"w-Grimtotem Geomancer (level 25-27), Thousand Needles@1441:33.1:35.4",
"w-Bloodfury Windcaller (level 24-25), Stonetalon Mountains@1442:29.7:63.6",
"D-Bloodfury Harpy (level 23-24), Stonetalon Mountains@1442:29.7:63.6",
"w-Lesser Felguard (level 23-24), Ashenvale@1440:25.3:63.4",
"w-Grimtotem Bandit (level 25-26), Thousand Needles@1441:33.1:35.4",
"w-Hecklefang Stalker (level 22-23), The Barrens@1413:45.1:77.4",
"D-Galak Mauler (level 27-28), Thousand Needles@1441:44.1:35.4",
"VHChristoph Jeffcoat, Hillsbrad Foothills, limited stock@1424:62.2:19.0",
"VAHarklan Moongrove, Ashenvale, limited stock@1440:50.8:67.0",
"W-World drop: enemies around level 21 to 34. Good ones:",
"w-Mannoroc Lasher (level 29-30), Ashenvale@1440:81.1:79.8",
"w-Gritjaw Basilisk (level 31-32), Desolace@1443:71.1:31.4",
"W-World drop: probably enemies around level 25 to 36 (my estimate)",
"D-Xavian Hellcaller (level 29-30), Ashenvale@1440:77.6:46.2",
"D-Kolkar Centaur (level 30-31), Desolace@1443:69.3:46.8",
"D-Splinter Fist Firemonger (level 28-29), Duskwood@1431:37.1:82.4",
"D-Splinter Fist Fire Weaver (level 26-27), Duskwood@1431:36.3:75.2",
"D-Mudsnout Shaman (level 27-28), Hillsbrad Foothills@1424:63.0:63.7",
"W-World drop: enemies around level 22 to 35. Good ones:",
"w-Splinter Fist Firemonger (level 28-29), Duskwood@1431:37.1:82.4",
"w-Mudsnout Shaman (level 27-28), Hillsbrad Foothills@1424:63.0:63.7",
"w-Horde Peon (level 26-27), Ashenvale@1440:85.6:58.2",
"D-Shadethicket Oracle (level 30), Ashenvale@1440:66.7:82.2",
"VASoolie Berryfizz, Ironforge, limited stock@1455:66.6:54.6",
"VAUlthir, Darnassus, limited stock@1457:55.8:24.5",
"VHKor'geld, Orgrimmar, limited stock@1454:56.2:34.2",
"V-Vendor-Tron 1000, Desolace@1443:60.2:38.0",
"VHApothecary Durelle, The Barrens, Friendly with Durotar Supply and Logistics, 120 Merchant's Favor@1413:49.8:29.6",
"VANina Surefire, Redridge Mountains, Friendly with Azeroth Commerce Authority, 120 Merchant's Favor@1433:10.8:72.6",
"VANandar Branson, Hillsbrad Foothills, limited stock@1424:50.9:57.1",
"VHJeeda, Stonetalon Mountains, limited stock@1442:47.6:61.6",
"V-Bliztik, Duskwood@1431:18.0:54.4",
"VHMontarr, Thousand Needles@1441:45.2:50.6",
"W-World drop: enemies around level 27 to 39. Good ones:",
"w-Whirlwind Shredder (level 32-34), Desolace@1443:61.6:80.1",
"w-Felguard (level 29-30), Ashenvale@1440:81.1:79.8",
"w-Saltstone Crystalhide (level 32-33), Thousand Needles@1441:77.9:90.2",
"W-Rarely fished up in high-level zones",
"QHQuest: Badlands Reagent Run II, Badlands, from Jarkal Mossmeld@1418:2.6:46.0",
"QAQuest: Badlands Reagent Run II, Loch Modan, from Ghak Healtouch@1432:37.1:49.4",
"W-World drop: enemies around level 32 to 44. Good ones:",
"w-Steeljaw Snapper (level 42-43), Tanaris@1446:68.8:39.1",
"w-Grimtotem Shaman (level 43-44), Feralas@1444:69.0:40.7",
"w-Elder Thunder Lizard (level 37-38), Desolace@1443:62.4:76.4",
"V-Gorhak, Desolace, Friendly with Magram Clan Centaur, 15 Carved Centaur Totem@1443:66.2:79.4",
"V-Molkar, Desolace, Friendly with Gelkis Clan Centaur, 60 Carved Centaur Totem@1443:35.6:92.0",
"Q-Quest: A New Need for Shadow Protection, Desolace, from Mirda@1443:70.5:70.4",
"Q-Inside Smokywood Pastures Special Gift, during Winter Veil",
"QAQuest: A Ticking Present, Ironforge, during Winter Veil@1455:33.6:66.5",
"QHQuest: A Ticking Present, Orgrimmar, during Winter Veil@1454:52.0:69.5",
"VADrovnar Strongbrew, Arathi Highlands, limited stock@1417:46.4:47.0",
"V-Glyx Brewright, Stranglethorn Vale, limited stock@1434:28.0:78.0",
"VHBronk, Feralas, limited stock@1444:76.0:43.4",
"VALogannas, Feralas, limited stock@1444:32.6:44.0",
"V-Alchemist Pestlezugg, Tanaris, limited stock@1446:50.8:27.0",
"W-World drop: enemies around level 31 to 44. Good ones:",
"w-Giant Darkfang Spider (level 40-41), Dustwallow Marsh@1445:52.6:62.0",
"w-Dread Flyer (level 36-37), Desolace@1443:58.5:50.9",
"D-Nether Sorceress (level 39-40), Desolace@1443:51.8:84.7",
"V-Bro'kin, Alterac Mountains, limited stock@1416:38.0:38.0",
"Q-A goblin engineer can make you the recipe",
"W-World drop: enemies around level 36 to 49. Good ones:",
"w-Coast Crawl Snapclaw (level 44-45), Feralas@1444:37.2:50.0",
"w-Mudrock Borer (level 42-43), Dustwallow Marsh@1445:60.9:65.6",
"Q-Quest: Liquid Stone, Badlands, from Lucien Tosselwrench@1418:25.8:44.2",
"V-Alchemist Pestlezugg, Tanaris@1446:50.8:27.0",
"D-Trolls, Stranglethorn Vale",
"D-Trolls, The Hinterlands",
"D-Vilebranch Witch Doctor (level 46-47), The Hinterlands@1425:68.5:70.3",
"W-World drop: enemies around level 42 to 55. Good ones:",
"w-Centipaar Wasp (level 47-48), Tanaris@1446:33.3:44.4",
"w-Storm Bay Warrior (level 51-52), Azshara@1447:87.6:33.4",
"w-Dust Stormer (level 55-57), Silithus@1451:19.7:27.0",
"D-Spitelash Screamer (level 47-48), Azshara@1447:31.0:55.1",
"W-World drop: enemies around level 44 to 54. Good ones:",
"w-Diemetradon (level 51-52), Un'Goro Crater@1449:48.9:65.0",
"w-Mosshoof Courser (level 52-53), Azshara@1447:49.6:80.8",
"w-Southsea Pirate (level 44-45), Tanaris@1446:71.5:48.1",
"D-Skeletal Flayer (level 50-51), Western Plaguelands@1422:49.9:80.6",
"D-Slavering Ghoul (level 50-52), Western Plaguelands@1422:49.9:80.6",
"D-Northspring Roguefeather (level 48-49), Feralas@1444:37.4:15.6",
"w-Spitelash Warrior (level 46-47), Azshara@1447:31.0:55.1",
"w-Gorishi Wasp (level 51-52), Un'Goro Crater@1449:48.3:81.5",
"w-Hazzali Stinger (level 49-50), Tanaris@1446:55.4:70.3",
"Q-Quest: Running Firewater, Azshara@1447:57.7:21.0",
"D-Dark Iron Slaver (level 45-46), Searing Gorge@1427:42.9:36.4",
"D-Dark Iron Taskmaster (level 47-48), Searing Gorge@1427:42.9:36.4",
"D-Dark Iron Watchman (level 44-45), Searing Gorge@1427:62.3:62.4",
"VAMaria Lumere, Stormwind City, limited stock@1453:55.6:85.6",
"VHAlgernon, Undercity, limited stock@1458:51.8:74.6",
"VHApothecary Durelle, The Barrens, Honored with Durotar Supply and Logistics, 180 Merchant's Favor@1413:49.8:29.6",
"VANina Surefire, Redridge Mountains, Honored with Azeroth Commerce Authority, 180 Merchant's Favor@1433:10.8:72.6",
"w-Coast Crawl Deepseer (level 43-44), Feralas@1444:37.6:48.7",
"w-Nethergarde Foreman (level 46-48), Swamp of Sorrows@1435:44.2:65.5",
"T-Odd Child, Westfall@1436:41.2:79.0",
"VANina Lightbrew, Blasted Lands, limited stock@1419:66.8:18.6",
"VHRartar, Swamp of Sorrows, limited stock@1435:45.4:57.0",
"D-Blackrock Slayer (level 56-57), Burning Steppes@1428:51.5:54.5",
"VAUlthir, Darnassus@1457:55.8:24.5",
"D-Scarlet Cleric (level 54-55 elite), Eastern Plaguelands@1423:69.9:69.7",
"D-Scarlet Enchanter (level 53-55 elite), Eastern Plaguelands@1423:72.0:70.3",
"D-Scarlet Curate (level 55-56 elite), Eastern Plaguelands@1423:76.3:71.0",
"Q-Quest: Dadanga is Hungry!, Un'Goro Crater, from Dadanga@1449:43.6:7.2",
"V-Quartermaster Miranda Breechlock, Eastern Plaguelands, Honored with Argent Dawn@1423:71.8:50.2",
"W-World drop: enemies around level 49 to 56. Good ones:",
"w-Sand Skitterer (level 55-56), Silithus@1451:58.5:27.7",
"w-Frenzied Pterrordax (level 52-54), Un'Goro Crater@1449:23.7:59.9",
"w-Plaguehound Runt (level 53-54), Eastern Plaguelands@1423:14.7:66.2",
"V-Meilosh, Felwood, Friendly with Timbermaw Hold@1448:65.6:2.8",
"D-Felguard Sentinel, Mount Hyjal",
"D-Mazzogore, Mount Hyjal",
"W-World drop: enemies around level 50 to 58. Good ones:",
"w-Twilight Avenger (level 58-59), Silithus@1451:25.2:36.0",
"w-Carrion Grub (level 54-55), Eastern Plaguelands@1423:48.1:46.9",
"W-World drop: enemies around level 49 to 58. Good ones:",
"w-Plaguebat (level 53-55), Eastern Plaguelands@1423:14.7:66.2",
"w-Ice Thistle Yeti (level 55-56), Winterspring@1452:67.2:43.3",
"V-Magnus Frostwake, Western Plaguelands@1422:68.0:77.6",
"W-World drop: enemies around level 50 to 59. Good ones:",
"w-Twilight Geolord (level 59-60), Silithus@1451:25.2:36.0",
"w-Elder Diemetradon (level 54-55), Un'Goro Crater@1449:37.9:71.3",
"D-Legashi Rogue (level 51-53), Azshara@1447:62.6:23.4",
"D-Jadefire Rogue (level 50-51), Felwood@1448:37.0:69.1",
"W-World drop: enemies around level 51 to 60. Good ones:",
"w-Shade of Ambermoon (level 58), Silithus@1451:62.8:50.9",
"w-Carrion Devourer (level 56-57), Eastern Plaguelands@1423:55.9:25.6",
"QAQuest: Gettin' Buzzed, Azshara, from Berdun Cliffbrew@1447:12.4:77.2",
"QHQuest: Gettin' Buzzed, Azshara, from Kurll@1447:21.8:52.0",
"W-World drop: enemies around level 52 to 59. Good ones:",
"w-Shatterspear Troll (level 52-58), Darkshore@1439:68.1:23.6",
"D-Cobalt Mageweaver (level 57-58 elite), Winterspring@1452:57.4:53.0",
"D-Firebrand Invoker, Blackrock Spire#1428:32.8:30.4",
"D-Firebrand Pyromancer, Blackrock Spire#1428:32.8:30.4",
"D-Frostmaul Giant (level 59-60 elite), Winterspring@1452:60.0:70.2",
"D-Rotting Behemoth (level 55-56), Western Plaguelands@1422:62.5:37.5",
"D-Decaying Horror (level 56-57), Western Plaguelands@1422:61.6:36.2",
"D-Dark Adept (level 58-59), Eastern Plaguelands@1423:33.7:42.6",
"D-Shadowmage (level 59-60), Eastern Plaguelands@1423:33.7:42.6",
"VHApothecary Durelle, The Barrens, Honored with Durotar Supply and Logistics, 240 Merchant's Favor@1413:49.8:29.6",
"VANina Surefire, Redridge Mountains, Honored with Azeroth Commerce Authority, 240 Merchant's Favor@1433:10.8:72.6",
"D-Darkmaster Gandling, Scholomance#1422:69.1:73.0",
"D-Ras Frostwhisper, Scholomance#1422:69.1:73.0",
"D-Gyth, Blackrock Spire#1428:32.8:30.4",
"D-Balnazzar, Stratholme#1423:26.2:11.2",
"Q-Quest: A Useful Concoction, Mount Hyjal, from Aisarra Nightmeadow@2482:71.0:51.2",
"W-World drop: enemies around level 53 to 60. Good ones:",
"w-Death Singer (level 57-59), Eastern Plaguelands@1423:72.0:34.0",
"D-General Drakkisath, Blackrock Spire#1428:32.8:30.4",
"D-Frost Elemental, Barrow Deeps",
"D-Forlorn Sentinel, Barrow Deeps",
"D-Deepscar Wendigo, Barrow Deeps",
"T-Any Blacksmithing trainer",
"QAQuest: Camping 101: Blacksmithing, Dun Morogh, from Eric Brighthammer@1426:46.7:53.9",
"QAQuest: Camping 101: Blacksmithing, Elwynn Forest, from Sam Sarsaparilla@1429:44.9:63.3",
"QHQuest: Camping 101: Blacksmithing, Tirisfal Glades, from Eleanor Shackleton@1420:57.2:55.6",
"QHQuest: Camping 101: Blacksmithing, Durotar, from Brakk@1411:52.0:47.4",
"QHQuest: Camping 101: Blacksmithing, Mulgore, from Kaga Wildhoof@1412:46.2:67.2",
"QAQuest: Camping 101: Blacksmithing, Teldrassil, from Lyreena Duskblade@1438:57.6:56.6",
"Q-Quest: Camping 101: Blacksmithing, Zephras Isle, from Raan Wildwind@2521:41.6:44.8",
"QAQuest: Supplying the Front, Ironforge, from Tormus Deepforge@1455:48.5:43.0",
"W-World drop: enemies around level 6 to 15. Good ones:",
"w-Servant of Azora (level 8-9), Elwynn Forest@1429:64.8:70.6",
"w-Ravenous Darkhound (level 9-10), Tirisfal Glades@1420:87.0:45.3",
"w-Venture Co. Supervisor (level 9-10), The Barrens@1413:37.3:51.0",
"w-Lake Frenzy (level 15-16), Silverpine Forest@1421:71.1:14.4",
"VHGor'mak, The Barrens, 30 Merchant's Favor@1413:49.8:29.6",
"VAStondry Darkhammer, Redridge Mountains, 30 Merchant's Favor@1433:10.4:74.6",
"V-Vayn Moongaze, Zephras Isle, Friendly with Nightclaw Druids@2521:63.8:36.0",
"QAQuest: The Quarry's Smith, Dun Morogh, from Frast Dokner@1426:68.8:55.8",
"QHQuest: This Is Spinal Axe, Orgrimmar, from Ug'thok@1454:80.6:23.4",
"W-World drop: enemies around level 11 to 25. Good ones:",
"w-Ghoul (level 14-15), Westfall@1436:40.5:68.0",
"w-Raging Reef Crawler (level 20-21), Darkshore@1439:55.3:17.1",
"w-Clattering Crawler (level 19-20), Ashenvale@1440:12.9:30.7",
"V-Vayn Moongaze, Zephras Isle, Honored with Nightclaw Druids@2521:63.8:36.0",
"D-Bosses in Ragefire Chasm, The Deadmines, Wailing Caverns and Shadowfang Keep",
"W-World drop: probably enemies around level 14 to 26 (my estimate)",
"D-Bosses in The Deadmines, Wailing Caverns, Shadowfang Keep and The Stockade",
"D-Dark Strand Enforcer (level 20-21), Ashenvale@1440:31.8:31.5",
"W-World drop: enemies around level 16 to 29. Good ones:",
"w-Wrathtail Sea Witch (level 19-20), Ashenvale@1440:12.1:30.0",
"w-Dalaran Warder (level 16-17), Silverpine Forest@1421:63.4:65.5",
"QAQuest: Gearing Redridge, Ironforge, from Tormus Deepforge@1455:48.6:43.0",
"w-Shadethicket Wood Shaper (level 23-24), Ashenvale@1440:32.7:70.2",
"w-Blackrock Grunt (level 19-20), Redridge Mountains@1433:73.5:78.5",
"W-World drop: probably enemies around level 18 to 30 (my estimate)",
"w-Mosshide Brute (level 24-25), Wetlands@1437:35.4:27.5",
"w-Horde Scout (level 26-28), Ashenvale@1440:87.0:59.4",
"w-Grimtotem Stomper (level 26-27), Thousand Needles@1441:33.1:35.4",
"w-Scorpashi Snapper (level 30-31), Desolace@1443:70.8:28.9",
"W-World drop: enemies around level 21 to 35. Good ones:",
"w-Thundering Boulderkin (level 28-29), Feralas@1444:91.5:48.7",
"D-Bosses in The Stockade, Blackfathom Deeps, Gnomeregan, Razorfen Kraul and Scarlet Monastery",
"w-Warsong Shredder (level 27-28), Ashenvale@1440:84.6:61.3",
"w-Elder Shadowhorn Stag (level 26-27), Ashenvale@1440:57.9:38.9",
"w-Galak Windchaser (level 24-25), Thousand Needles@1441:44.4:38.4",
"w-Hulking Gritjaw Basilisk (level 35-36), Desolace@1443:57.3:48.9",
"D-Bleakheart Hellcaller (level 26-27), Ashenvale@1440:82.4:51.7",
"VAJannos Ironwill, Arathi Highlands, limited stock@1417:46.0:47.7",
"V-Jazzrik, Badlands@1418:42.4:52.5",
"VHMuuran, Desolace, limited stock@1443:55.6:56.6",
"QHQuest: Barbaric Battlements, Orgrimmar, from Orokk Omosh@1454:79.4:22.4",
"QHQuest: On Iron Pauldrons, Orgrimmar, from Orokk Omosh@1454:79.4:22.4",
"W-World drop: enemies around level 26 to 39. Good ones:",
"w-Mudrock Burrower (level 39-40), Dustwallow Marsh@1445:56.4:45.8",
"w-Scorpashi Lasher (level 34-35), Desolace@1443:68.8:59.1",
"w-Murkgill Warrior (level 35-36), Stranglethorn Vale@1434:34.3:24.2",
"VAKaita Deepforge, Stormwind City, limited stock@1453:63.2:37.6",
"V-Jutak, Stranglethorn Vale, limited stock@1434:27.5:77.5",
"VHSumi, Orgrimmar, limited stock@1454:82.4:23.8",
"w-Bloodfen Scytheclaw (level 37-38), Dustwallow Marsh@1445:40.2:52.4",
"w-Pesterhide Snarler (level 28-29), Thousand Needles@1441:64.8:52.8",
"w-Silithid Hive Drone (level 33-34), Thousand Needles@1441:68.9:87.3",
"w-Writhing Mage (level 31-32), Hillsbrad Foothills@1424:16.3:82.2",
"w-Dying Kodo (level 35-36), Desolace@1443:51.4:59.0",
"D-Screeching Roguefeather (level 29-30), Thousand Needles@1441:26.0:52.8",
"QHQuest: Horns of Frenzy, Orgrimmar, from Orokk Omosh@1454:79.4:22.4",
"W-World drop: enemies around level 30 to 38. Good ones:",
"w-Torn Fin Oracle (level 30-31), Hillsbrad Foothills@1424:40.7:69.2",
"D-Syndicate Highwayman (level 30-31), Arathi Highlands@1417:31.0:29.8",
"w-Darkfang Lurker (level 36-37), Dustwallow Marsh@1445:42.1:43.1",
"w-Shadethicket Bark Ripper (level 26-27), Ashenvale@1440:65.2:80.1",
"QHQuest: Trampled Under Foot, Orgrimmar, from Orokk Omosh@1454:79.4:22.4",
"V-Zarena Cromwind, Stranglethorn Vale, limited stock@1434:28.3:75.5",
"QHQuest: Joys of Omosh, Orgrimmar, from Orokk Omosh@1454:79.4:22.4",
"D-Slitherblade Naga (level 32-33), Desolace@1443:38.5:23.7",
"V-Jaquilina Dramet, Stranglethorn Vale, limited stock@1434:35.8:10.7",
"VHVharr, Stranglethorn Vale, limited stock@1434:32.2:28.0",
"w-Swamp Ooze (level 37-39), Dustwallow Marsh@1445:40.5:53.4",
"w-Gelkis Marauder (level 35-36), Desolace@1443:39.9:94.0",
"D-Saltstone Crystalhide (level 32-33), Thousand Needles@1441:77.9:90.2",
"V-Krinkle Goodsteel, Tanaris, limited stock@1446:51.5:28.8",
"D-Kurzen Jungle Fighter (level 32-33), Stranglethorn Vale@1434:46.2:12.6",
"Q-Quest: Big~ No~ MASSIVE Iron Axes, Desolace, from Grolkar@1443:69.6:78.0",
"W-World drop: enemies around level 31 to 42. Good ones:",
"w-Torn Fin Tidehunter (level 31-32), Hillsbrad Foothills@1424:41.1:67.9",
"w-Woodpaw Trapper (level 41-42), Feralas@1444:71.3:55.0",
"w-Raging Thunder Lizard (level 33-34), Desolace@1443:70.3:59.0",
"w-Witherbark Headhunter (level 34-35), Arathi Highlands@1417:67.7:77.1",
"w-Dustbelcher Mauler (level 41-42), Badlands@1418:9.5:75.9",
"w-Acidic Swamp Ooze (level 39-41), Dustwallow Marsh@1445:49.3:55.5",
"D-Dustbelcher Warrior (level 35-37), Badlands@1418:67.8:24.7",
"V-Archmage Alvareaux, Alterac Mountains, Friendly with Kirin Tor@1416:14.0:63.2",
"VHSutara Plainstalker, Mulgore, Friendly with Earthen Ring@1412:34.6:22.8",
"W-World drop: enemies around level 33 to 43. Good ones:",
"w-Glasshide Basilisk (level 42-43), Tanaris@1446:46.5:35.0",
"w-Greater Rock Elemental (level 42-44), Badlands@1418:5.6:80.1",
"w-Bloodscalp Berserker (level 36-37), Stranglethorn Vale@1434:21.0:13.5",
"D-Crushridge Ogre (level 34-35), Alterac Mountains@1416:51.1:40.3",
"VHGor'mak, The Barrens, Friendly with Durotar Supply and Logistics, 60 Merchant's Favor@1413:49.8:29.6",
"VAStondry Darkhammer, Redridge Mountains, Friendly with Azeroth Commerce Authority, 60 Merchant's Favor@1433:10.4:74.6",
"w-Grimtotem Raider (level 42-43), Feralas@1444:69.0:40.7",
"QAQuest: The Origins of Smithing, Stormwind City, from Hank the Hammer@1453:63.0:36.4",
"D-Mirefin Coastrunner (level 36-37), Dustwallow Marsh@1445:58.4:15.9",
"w-Elder Murk Thresher (level 43-45), Dustwallow Marsh@1445:66.9:65.8",
"w-Felpaw Scavenger (level 49-50), Felwood@1448:49.6:33.6",
"VHGharash, Swamp of Sorrows, limited stock@1435:45.6:51.6",
"VAHarggan, The Hinterlands, limited stock@1425:13.4:44.1",
"W-World drop: enemies around level 37 to 49. Good ones:",
"w-Bloodpetal Lasher (level 48-49), Un'Goro Crater@1449:67.0:30.1",
"VAMartha Wellsworth, Riverglades@2548:64.2:84.0",
"QHQuest: Step Two: More Rock, Riverglades, from Hamur@2548:67.2:21.6",
"w-Bloodfen Lashtail (level 40-41), The Barrens@1413:54.4:88.2",
"w-Hazzali Worker (level 47-48), Tanaris@1446:53.9:72.3",
"VHGor'mak, The Barrens, 60 Merchant's Favor@1413:49.8:29.6",
"VAStondry Darkhammer, Redridge Mountains, 60 Merchant's Favor@1433:10.4:74.6",
"D-Stonevault Bonesnapper (level 39-40), Badlands@1418:52.4:68.0",
"D-Woodpaw Mongrel (level 40-41), Feralas@1444:71.3:55.0",
"Q-Quest: The Great Silver Deceiver, Stranglethorn Vale, from Galvan the Ancient@1434:50.6:20.4",
"Q-Quest: Smelt On~ Smelt Off, Stranglethorn Vale, from Galvan the Ancient@1434:50.6:20.4",
"D-Outcast Necromancer (level 39-40), Desolace@1443:63.9:90.5",
"D-Magram Necromancer, Desolace",
"D-Daggerspine Sorceress (level 39-40), Arathi Highlands@1417:21.9:89.9",
"Q-A gnomish engineer can make you the plans",
"D-Bosses in Scarlet Monastery, Razorfen Downs and Uldaman",
"Q-Quest: The Art of the Imbue, Stranglethorn Vale, from Galvan the Ancient@1434:50.6:20.4",
"D-Stonevault Shaman (level 40-41), Badlands@1418:49.5:69.9",
"W-World drop: enemies around level 36 to 50. Good ones:",
"w-Searing Lava Spider (level 45-47), Searing Gorge@1427:53.4:70.4",
"w-Theramore Deserter (level 37), Dustwallow Marsh@1445:36.1:54.6",
"w-Skullsplitter Beastmaster (level 41-42), Stranglethorn Vale@1434:45.0:44.3",
"W-World drop: enemies around level 43 to 55. Good ones:",
"w-Hatecrest Siren (level 42-43), Feralas@1444:29.1:53.7",
"D-Lost One Hunter (level 36-37), Swamp of Sorrows@1435:57.9:26.2",
"D-Gordunni Brute (level 42-43), Feralas@1444:76.2:29.9",
"w-Spitelash Screamer (level 47-48), Azshara@1447:31.0:55.1",
"D-Naga Explorer (level 43-44), Stranglethorn Vale@1434:24.5:64.4",
"w-Centipaar Swarmer (level 49-50), Tanaris@1446:33.3:44.4",
"w-Timberweb Recluse (level 47-48), Azshara@1447:30.7:49.2",
"W-World drop: enemies around level 43 to 54. Good ones:",
"w-Centipaar Worker (level 48-49), Tanaris@1446:35.6:44.8",
"w-Angerclaw Mauler (level 49-50), Felwood@1448:43.0:63.7",
"w-Firegut Ogre (level 50-51), Burning Steppes@1428:78.3:45.3",
"D-Southsea Pirate (level 44-45), Tanaris@1446:71.5:48.1",
"D-Witherbark Sadist (level 44-45), The Hinterlands@1425:31.9:70.2",
"T-Armorsmith",
"VHGor'mak, The Barrens, Honored with Durotar Supply and Logistics, 90 Merchant's Favor@1413:49.8:29.6",
"VAStondry Darkhammer, Redridge Mountains, Honored with Azeroth Commerce Authority, 90 Merchant's Favor@1433:10.4:74.6",
"W-World drop: enemies around level 48 to 58. Good ones:",
"W-World drop: enemies around level 47 to 59. Good ones:",
"w-Makrinni Razorclaw (level 54-55), Azshara@1447:64.6:71.9",
"QHQuest: The Old Ways, Orgrimmar, from Aturk the Anvil@1454:80.6:23.2",
"W-World drop: enemies around level 47 to 58. Good ones:",
"w-Arkkoran Clacker (level 53-54), Azshara@1447:77.5:37.2",
"w-Noxious Plaguebat (level 54-56), Eastern Plaguelands@1423:42.0:53.9",
"w-Anguished Highborne (level 55-56), Winterspring@1452:51.9:44.9",
"T-Weaponsmith",
"D-Dark Iron Lookout (level 47-48), Searing Gorge@1427:32.8:55.1",
"D-Highborne Lichling (level 46-47), Azshara@1447:16.6:71.7",
"D-Grizzle, Blackrock Depths#1428:29.8:28.7",
"Q-Quest: Imperial Plate Belt, Tanaris, from Derotain Mudsipper@1446:51.4:28.7",
"Q-Quest: Imperial Plate Shoulders, Tanaris, from Derotain Mudsipper@1446:51.4:28.7",
"Q-Quest: The Mithril Kid, Tanaris, from Trenton Lighthammer@1446:51.4:28.7",
"D-Deadwood Pathfinder (level 49-50), Felwood@1448:47.4:93.4",
"D-Lies on the ground, Blackrock Depths#1428:29.8:28.7",
"Q-Quest: Imperial Plate Bracer, Tanaris, from Derotain Mudsipper@1446:51.4:28.7",
"Q-Quest: The World At Your Feet, Tanaris, from Trenton Lighthammer@1446:51.4:28.7",
"Q-Quest: A Good Head On Your Shoulders, Tanaris, from Trenton Lighthammer@1446:51.4:28.7",
"w-Thunderhead Patriarch (level 52-54), Azshara@1447:67.0:28.2",
"D-Hammered Patron, Blackrock Depths#1428:29.8:28.7",
"D-Ribbly's Crony, Blackrock Depths#1428:29.8:28.7",
"Q-Quest: Snakestone of the Shadow Huntress, Winterspring, from Kilram@1452:61.2:37.0",
"D-Bosses in Zul'Farrak, Maraudon, Sunken Temple, Blackrock Depths and the end of Uldaman",
"w-Stonelash Scorpid (level 54-55), Silithus@1451:58.5:27.7",
"Q-Quest: Corruption, Winterspring, from Seril Scourgebane@1452:61.2:37.2",
"D-Jadefire Betrayer (level 52-53), Felwood@1448:42.2:18.7",
"Q-Quest: Sweet Serenity, Winterspring, from Lilith the Lithe@1452:61.2:37.2",
"D-Blood Elf Reclaimer (level 52-53), Azshara@1447:58.3:31.0",
"D-Ribbly Screwspigot, Blackrock Depths#1428:29.8:28.7",
"Q-Quest: The Demon Forge, Winterspring, from Lorax@1452:63.8:73.8",
"D-Crimson Hammersmith, Stratholme#1423:26.2:11.2",
"D-Anvilrage Soldier, Blackrock Depths#1428:29.8:28.7",
"D-Black Guard Swordsmith, Stratholme#1423:26.2:11.2",
"W-World drop: probably enemies around level 52 to 60 (my estimate)",
"Q-Quest: Fiery Plate Gauntlets, Winterspring, from Malyfous Darkhammer@1452:61.0:38.8",
"D-Volchan (level 60 elite), Burning Steppes@1428:77.0:31.2",
"VHGor'mak, The Barrens, 90 Merchant's Favor@1413:49.8:29.6",
"VAStondry Darkhammer, Redridge Mountains, 90 Merchant's Favor@1433:10.4:74.6",
"D-Plaguebat (level 53-55), Eastern Plaguelands@1423:14.7:66.2",
"D-Raging Owlbeast (level 54-56), Winterspring@1452:56.6:32.1",
"V-Pexmit, Mount Hyjal@2482:58.8:41.8",
"QAQuest: Back to the Grind, Mount Hyjal, from Trigg Ironhand@2482:15.6:50.4",
"Q-Quest: Imperial Plate Boots, Tanaris, from Derotain Mudsipper@1446:51.4:28.7",
"Q-Quest: Imperial Plate Helm, Tanaris, from Derotain Mudsipper@1446:51.4:28.7",
"w-Frenzied Plaguehound (level 57-58), Eastern Plaguelands@1423:42.7:32.0",
"w-Berserk Owlbeast (level 58-59), Winterspring@1452:63.0:21.5",
"Q-Quest: Imperial Plate Chest, Tanaris, from Derotain Mudsipper@1446:51.4:28.7",
"D-Scarlet Cavalier (level 57-58 elite), Western Plaguelands@1422:41.7:15.4",
"D-Strashaz Serpent Guard (level 59-61 elite), Dustwallow Marsh@1445:76.3:19.5",
"Q-Quest: Imperial Plate Leggings, Tanaris, from Derotain Mudsipper@1446:51.4:28.7",
"W-World drop: enemies around level 55 to 60. Good ones:",
"D-Strashaz Warrior (level 59-60 elite), Dustwallow Marsh@1445:77.3:20.1",
"V-Vargus, Silithus, Friendly with Cenarion Circle@1451:51.2:38.8",
"D-Strashaz Myrmidon (level 60-61 elite), Dustwallow Marsh@1445:77.1:19.5",
"D-Tidelord Rrurgaz (level 62 elite), Dustwallow Marsh@1445:76.5:19.5",
"D-Scarlet Smith (level 59), Western Plaguelands@1422:43.0:12.8",
"V-Vargus, Silithus, Honored with Cenarion Circle@1451:51.2:38.8",
"w-Diseased Flayer (level 58-59), Eastern Plaguelands@1423:68.1:38.9",
"D-Quartermaster Zigris, Blackrock Spire#1428:32.8:30.4",
"D-Goraluk Anvilcrack, Blackrock Spire#1428:32.8:30.4",
"D-Bannok Grimaxe, Blackrock Spire#1428:32.8:30.4",
"V-Meilosh, Felwood, Honored with Timbermaw Hold@1448:65.6:2.8",
"D-Legashi Summoner, Blackmaw Hold#1447:38.8:33.6",
"Q-Decoded True Believer Clippings, Silithus",
"VHGor'mak, The Barrens, Honored with Durotar Supply and Logistics, 120 Merchant's Favor@1413:49.8:29.6",
"VAStondry Darkhammer, Redridge Mountains, Honored with Azeroth Commerce Authority, 120 Merchant's Favor@1433:10.4:74.6",
"D-Foreman Marcrid (level 58), Western Plaguelands@1422:44.4:34.4",
"V-Aisarra Nightmeadow, Mount Hyjal@2482:71.0:51.2",
"V-Quartermaster Miranda Breechlock, Eastern Plaguelands, Revered with Argent Dawn@1423:71.8:50.2",
"D-Maleki the Pallid, Stratholme#1423:26.2:11.2",
"D-Cannon Master Willey, Stratholme#1423:26.2:11.2",
"W-World drop: probably enemies around level 54 to 60 (my estimate)",
"D-Gordok Brute, Dire Maul#1444:58.0:44.5",
"D-Golem Lord Argelmach, Blackrock Depths#1428:29.8:28.7",
"D-Bloodaxe Veteran, Blackrock Spire#1428:32.8:30.4",
"T-Any Cooking trainer",
"VACatherine Leland, Stormwind City@1453:55.0:69.6",
"VHLizbeth Cromwell, Undercity@1458:81.0:30.8",
"VAGretta Ganter, Dun Morogh@1426:31.6:44.6",
"VATharynn Bouden, Elwynn Forest@1429:41.8:67.0",
"VAKhara Deepwater, Loch Modan@1432:40.4:39.4",
"VHMartine Tramblay, Tirisfal Glades@1420:65.8:59.6",
"VHSewa Mistrunner, Thunder Bluff@1456:55.8:47.0",
"VHHarn Longcast, Mulgore@1412:46.7:59.1",
"VHAbigail Shiel, Tirisfal Glades@1420:61.0:52.4",
"VAKhole Jinglepocket, Stormwind City, during Winter Veil@1453:62.8:70.2",
"VAWulmort Jinglepocket, Ironforge, during Winter Veil@1455:33.4:67.0",
"VHPenney Copperpinch, Orgrimmar, during Winter Veil@1454:53.0:66.0",
"VHSeersa Copperpinch, Thunder Bluff, during Winter Veil@1456:43.8:59.2",
"VHNardstrum Copperpinch, Undercity, during Winter Veil@1458:68.4:39.8",
"VATansy Puddlefizz, Ironforge@1455:47.8:6.6",
"VAKriggon Talsone, Westfall@1436:36.2:90.0",
"VHZansoa, Durotar@1411:56.0:73.4",
"VANessa Shadowsong, Teldrassil@1438:56.2:92.4",
"V-Nyalah Brightfire, Zephras Isle@2521:60.7:72.7",
"QAQuest: Recipe of the Kaldorei, Teldrassil, from Zarrin@1438:57.0:61.2",
"VHGrimtak, Durotar@1411:51.2:42.6",
"VAKendor Kabonka, Stormwind City@1453:76.4:53.0",
"QAQuest: Beer Basted Boar Ribs, Dun Morogh, from Ragnar Thunderbrew@1426:46.8:52.4",
"D-Frostmane Seer (level 8-9), Dun Morogh@1426:42.2:36.6",
"Q-Quest: Restocking the Larders, Zephras Isle, from Zerril Softbreeze@2521:43.8:43.8",
"D-Mottled Raptor (level 22-23), Wetlands@1437:24.2:48.3",
"D-Sunscale Screecher (level 13-15), The Barrens@1413:55.9:14.1",
"VHAza'bek, The Barrens, 30 Merchant's Favor@1413:49.6:29.2",
"VAKalsey Sanden, Redridge Mountains, 30 Merchant's Favor@1433:10.8:72.8",
"Q-Quest: Crab Season, Zephras Isle, from Nyalah Brightfire@2521:60.6:72.6",
"VHWunna Darkmane, Mulgore@1412:45.6:61.7",
"VADrac Roughcut, Loch Modan@1432:35.6:49.1",
"VHAndrew Hilbert, Silverpine Forest@1421:43.2:40.6",
"VALaird, Darkshore@1439:36.8:44.3",
"QAQuest: Goretusk Liver Pie, Westfall, from Salma Saldean@1436:56.4:30.6",
"VHKillian Sanatha, Silverpine Forest@1421:33.0:17.8",
"VHNaal Mistrunner, Thunder Bluff@1456:51.0:52.5",
"VANyoma, Teldrassil@1438:57.2:61.2",
"V-Several trade vendors",
"VHTari'qa, The Barrens@1413:51.6:30.0",
"QAQuest: Easy Strider Living, Darkshore, from Alanndarian Nightsong@1439:37.7:40.7",
"QAQuest: Thelsamar Blood Sausages, Loch Modan, from Vidra Hearthstove@1432:34.8:49.3",
"V-Smudge Thunderwood, Alterac Mountains@1416:86.0:79.6",
"QAQuest: Klaven's Tower, Westfall, from Agent Kearnen@1436:68.5:70.2",
"QHQuest: Mission: Possible But Not Probable, The Barrens, from Taskmaster Fizzule@1413:55.4:5.6",
"D-Dire Condor (level 18-19), Redridge Mountains@1433:59.8:76.1",
"QHQuest: Changing Tastes, Orgrimmar, from Borstan@1454:57.4:53.4",
"QAQuest: Westfall Stew, Westfall, from Salma Saldean@1436:56.4:30.6",
"QAQuest: Crocolisk Hunting, Loch Modan, from Marek Ironheart@1432:81.8:61.8",
"D-Drops in Westfall",
"D-Blackrock Outrunner (level 20-21), Redridge Mountains@1433:74.4:78.8",
"D-Black Dragon Whelp (level 17-18), Redridge Mountains@1433:61.4:78.6",
"D-Redridge Basher (level 19-20), Redridge Mountains@1433:28.8:25.6",
"VAHeldan Galesong, Darkshore@1439:37.0:56.4",
"QHQuest: Dig Rat Stew, The Barrens, from Grub@1413:55.3:31.8",
"D-Lord Serpentis, Wailing Caverns#1413:45.9:35.7",
"QAQuest: Selling Fish, Redridge Mountains, from Dockmaster Baren@1433:22.6:47.4",
"QAQuest: Redridge Goulash, Redridge Mountains, from Chef Breanna@1433:17.6:43.8",
"D-Windshear Geomancer (level 20-21), Stonetalon Mountains@1442:73.2:61.0",
"QAQuest: Seasoned Wolf Kabobs, Duskwood, from Chef Grual@1431:73.8:43.5",
"VAUlthaan, Ashenvale@1440:50.0:66.6",
"V-Super-Seller 680, Desolace@1443:40.6:79.2",
"QHQuest: The Rescue, Hillsbrad Foothills, from Krusk@1424:63.2:20.7",
"QAQuest: Dusky Crab Cakes, Duskwood, from Chef Grual@1431:73.8:43.5",
"D-Drops in Loch Modan",
"QAQuest: Apprentice's Duties, Wetlands, from James Halloran@1437:8.5:55.7",
"VHZargh, The Barrens@1413:52.6:29.8",
"QHQuest: Elixir of Pain, Hillsbrad Foothills, from Apothecary Lydon@1424:61.5:19.1",
"D-Torn Fin Oracle (level 30-31), Hillsbrad Foothills@1424:40.7:69.2",
"VHKeena, Arathi Highlands@1417:74.0:32.6",
"VHNerrist, Stranglethorn Vale@1434:32.6:29.2",
"QAQuest: Ormer's Revenge, Wetlands, from Ormer Ironbraid@1437:38.0:51.2",
"D-Cookie, The Deadmines#1436:42.2:82.6",
"VHOgg'marr, Dustwallow Marsh@1445:36.6:31.0",
"QAQuest: Costly Menace, Hillsbrad Foothills, from Darren Malvew@1424:52.4:56.0",
"VANarj Deepslice, Arathi Highlands@1417:45.6:47.6",
"Q-Quest: Barbecued Buzzard Wings, Badlands, from Rigglefuzz@1418:42.4:52.9",
"D-Ashenvale Bear (level 21-22), Ashenvale@1440:43.1:62.9",
"VHBanalash, Swamp of Sorrows@1435:44.6:56.8",
"VHKireena, Desolace@1443:51.0:53.4",
"V-Kelsey Yance, Stranglethorn Vale@1434:28.2:74.4",
"D-Lost One Cook (level 37), Swamp of Sorrows@1435:62.6:21.6",
"D-Henry Stern, Razorfen Downs#1413:50.0:92.0",
"VHSheendra Tallgrass, Feralas@1444:74.6:42.8",
"VAVivianna, Feralas@1444:31.2:43.4",
"VACorporal Bluth, Stranglethorn Vale@1434:38.0:3.0",
"VALindea Rabonne, Hillsbrad Foothills@1424:50.6:61.0",
"VAStuart Fleming, Wetlands@1437:8.0:58.3",
"VHShankys, Orgrimmar@1454:66.6:41.6",
"VHWik'Tar, Ashenvale@1440:11.8:34.0",
"VAJanet Hommers, Desolace@1443:66.2:6.6",
"VAHelenia Olden, Dustwallow Marsh@1445:66.4:51.4",
"VAHammon Karwn, Arathi Highlands@1417:46.5:47.4",
"D-Drops in Hillsbrad Foothills",
"VHAza'bek, The Barrens, Friendly with Durotar Supply and Logistics, 60 Merchant's Favor@1413:49.6:29.2",
"VAKalsey Sanden, Redridge Mountains, Friendly with Azeroth Commerce Authority, 60 Merchant's Favor@1433:10.8:72.8",
"D-Venomhide Ravasaur (level 50-51), Un'Goro Crater@1449:67.5:50.5",
"D-Woodpaw Mystic (level 42-43), Feralas@1444:69.9:55.8",
"QHQuest: Paletusk Harvesting, Riverglades, from Na'zok@2548:70.6:28.0",
"Q-Quest: A Taste of the Sea, Riverglades, from Fimbo Greasemitz@2548:78.8:54.2",
"D-Searing Hatchling (level 41-42), Dustwallow Marsh@1445:42.3:75.1",
"D-Slavecrusher Grox, Krol'dok Stronghold",
"D-Marsh Oracle (level 44-45), Swamp of Sorrows@1435:66.4:83.1",
"VHBale, Felwood@1448:34.8:53.2",
"VAMalygen, Felwood@1448:62.2:25.6",
"V-Himmik, Winterspring@1452:61.2:39.0",
"D-Lies on the ground, Deadwind Pass@1430:52.4:34.4",
"D-Bloodfen Lashtail (level 40-41), Dustwallow Marsh@1445:34.2:68.6",
"V-Qia, Winterspring@1452:61.2:37.2",
"VHUthok, Stranglethorn Vale@1434:31.6:28.0",
"V-Gikkix, Tanaris@1446:66.6:22.1",
"V-Innkeeper Zizplink, Riverglades@2548:78.8:54.0",
"VATruk Wildbeard, The Hinterlands@1425:14.4:42.3",
"V-Dirge Quikcleave, Tanaris@1446:52.6:28.0",
"V-Innkeeper Fizzgrimble, Tanaris@1446:52.4:27.8",
"V-Grizzek, Riverglades@2548:76.6:53.3",
"V-Jabbey, Tanaris, limited stock@1446:67.0:22.0",
"D-Deadwind Ogre Mage (level 55-57), Deadwind Pass@1430:52.6:61.2",
"VHAza'bek, The Barrens, Honored with Durotar Supply and Logistics, 90 Merchant's Favor@1413:49.6:29.2",
"VAKalsey Sanden, Redridge Mountains, Honored with Azeroth Commerce Authority, 90 Merchant's Favor@1433:10.8:72.8",
"D-Monstrous Plaguebat (level 56-58), Eastern Plaguelands@1423:44.8:31.1",
"D-Rabid Shardtooth (level 59-60), Winterspring@1452:58.7:74.0",
"D-Spitelash Enchantress (level 54-55), Azshara@1447:70.5:87.5",
"D-Ghostfang Alpha, Mount Hyjal",
"D-Ravasaur Hunter, The Shaper's Terrace#1449:48.2:6.0",
"D-Ravasaur Matriarch, The Shaper's Terrace#1449:48.2:6.0",
"D-Ravasaur Juvenile, The Shaper's Terrace#1449:48.2:6.0",
"D-Pusillin, Dire Maul#1444:58.0:44.5",
"D-Child of Tortolla, Mount Hyjal",
"QAQuest: Now We're Cooking, Mount Hyjal, from Hnaz Blunderflame@2482:15.6:50.2",
"QHQuest: Now We're Cooking, Mount Hyjal, from Ortak Lomgok@2482:13.0:52.8",
"V-Dala Fairmaw, Mount Hyjal, Friendly with Barkskin Burrow, 5 Deadwood Tribal Beads@2482:21.0:78.6",
"D-Frostsaber Pride Watcher (level 59-60), Winterspring@1452:48.3:9.5",
"Q-Quest: Sharing the Knowledge, Silithus@1451:37.9:45.3",
"T-Any Enchanting trainer",
"D-Vance Undergloom (level 31), Tirisfal Glades@1420:61.6:51.4",
"D-Eaysaa Brightgust, Zephras Isle@2521:59.2:76.2",
"w-Muck Frenzy (level 14-15), The Barrens@1413:68.4:48.7",
"w-Bloodtalon Scythemaw (level 8-10), Durotar@1411:53.2:16.0",
"w-Murloc Minor Oracle (level 13-14), Westfall@1436:38.3:15.3",
"QAQuest: Camping 101: Enchanting, Dun Morogh, from Eric Brighthammer@1426:46.7:53.9",
"QAQuest: Camping 101: Enchanting, Elwynn Forest, from Sam Sarsaparilla@1429:44.9:63.3",
"QHQuest: Camping 101: Enchanting, Tirisfal Glades, from Eleanor Shackleton@1420:57.2:55.6",
"QHQuest: Camping 101: Enchanting, Durotar, from Brakk@1411:52.0:47.4",
"QHQuest: Camping 101: Enchanting, Mulgore, from Kaga Wildhoof@1412:46.2:67.2",
"QAQuest: Camping 101: Enchanting, Teldrassil, from Lyreena Duskblade@1438:57.6:56.6",
"QHQuest: Camping 101: Enchanting, Zephras Isle, from Raan Wildwind@2521:41.6:44.8",
"w-Vile Fin Lakestalker (level 18-19), Silverpine Forest@1421:70.6:19.4",
"w-Savannah Huntress (level 11-12), The Barrens@1413:52.0:26.1",
"w-Bloodfeather Matriarch (level 11), Teldrassil@1438:32.8:30.5",
"W-World drop: probably enemies around level 10 to 22 (my estimate)",
"w-Wild Buck (level 18-19), Ashenvale@1440:20.5:33.0",
"VHLilly, Silverpine Forest@1421:43.0:50.8",
"VHKithas, Orgrimmar, limited stock@1454:53.6:38.0",
"D-Wrathtail Sea Witch (level 19-20), Ashenvale@1440:12.1:30.0",
"D-Dark Strand Cultist (level 18-19), Ashenvale@1440:30.3:31.8",
"w-Deepmoss Webspinner (level 19-20), Stonetalon Mountains@1442:75.7:47.7",
"w-Zhevra Charger (level 17-18), The Barrens@1413:52.6:48.9",
"w-Murloc Oracle (level 17-18), Westfall@1436:27.8:74.5",
"VATilli Thistlefuzz, Ironforge, limited stock@1455:60.8:44.2",
"VHLeo Sarn, Silverpine Forest@1421:54.0:82.2",
"VHNata Dawnstrider, Thunder Bluff, limited stock@1456:44.9:37.7",
"w-Torn Fin Coastrunner (level 29-30), Hillsbrad Foothills@1424:29.8:72.8",
"w-Shadethicket Raincaller (level 22-23), Ashenvale@1440:32.7:70.2",
"VADalria, Ashenvale, limited stock@1440:35.1:52.1",
"VHKulwia, Stonetalon Mountains@1442:45.4:59.4",
"w-Horde Shaman (level 28-29), Ashenvale@1440:86.4:60.3",
"w-Felslayer (level 22-23), Ashenvale@1440:25.2:61.0",
"V-Zixil, Hillsbrad Foothills, limited stock@1424:60.8:19.8",
"VAAlynsia, Redridge Mountains, 45 Merchant's Favor@1433:11.1:71.6",
"VHBeneris, The Barrens, 45 Merchant's Favor@1413:49.6:29.8",
"W-World drop: enemies around level 22 to 34. Good ones:",
"w-Elder Razormaw (level 29), Wetlands@1437:69.3:32.9",
"D-Shade of the Archmage, City of Dalaran#1416:9.1:60.0",
"V-Gorhak, Desolace, Friendly with Magram Clan Centaur, 60 Carved Centaur Totem@1443:66.2:79.4",
"V-Molkar, Desolace, Friendly with Gelkis Clan Centaur, 15 Carved Centaur Totem@1443:35.6:92.0",
"QAQuest: Mysterious Mysticism, Desolace, from Halea@1443:35.5:92.2",
"D-Torn Fin Coastrunner (level 29-30), Hillsbrad Foothills@1424:29.8:72.8",
"D-Torn Fin Muckdweller (level 28-29), Hillsbrad Foothills@1424:29.8:73.6",
"D-Torn Fin Tidehunter (level 31-32), Hillsbrad Foothills@1424:41.1:67.9",
"D-Withered Ancient (level 26-27), Ashenvale@1440:54.8:35.0",
"D-Crazed Ancient (level 27-28), Ashenvale@1440:58.2:41.4",
"D-Charred Ancient (level 25-26), Stonetalon Mountains@1442:34.1:67.6",
"D-Blackened Ancient (level 27-28), Stonetalon Mountains@1442:30.9:64.7",
"D-Vengeful Ancient (level 30), Stonetalon Mountains@1442:33.4:63.0",
"D-Dark Iron Tunneler (level 29-30 elite), Wetlands@1437:48.0:18.8",
"D-Dark Iron Saboteur (level 28-29 elite), Wetlands@1437:48.1:18.6",
"D-Dark Iron Dwarf (level 27-28 elite), Wetlands@1437:59.9:25.4",
"VAMicha Yance, Hillsbrad Foothills, limited stock@1424:49.0:55.2",
"w-Darkmist Silkspinner (level 38-39), Dustwallow Marsh@1445:34.8:22.8",
"w-Noxious Flayer (level 35-36), Dustwallow Marsh@1445:55.6:19.0",
"w-Horde Grunt (level 29-30), Ashenvale@1440:90.8:58.4",
"D-Boulderfist Magus (level 36-37), Arathi Highlands@1417:54.2:77.7",
"D-Mage Hunter (level 38-39), Desolace@1443:56.7:77.9",
"W-World drop: enemies around level 32 to 43. Good ones:",
"w-Wastewander Shadow Mage (level 42-43), Tanaris@1446:61.8:35.5",
"w-Hatecrest Warrior (level 42-43), Feralas@1444:29.1:53.7",
"w-Daggerspine Raider (level 38-39), Arathi Highlands@1417:22.6:87.1",
"D-Nimar the Slayer (level 37), Arathi Highlands@1417:66.0:60.2",
"D-Witherbark Headhunter (level 34-35), Arathi Highlands@1417:67.7:77.1",
"D-Witherbark Shadow Hunter (level 35-36), Arathi Highlands@1417:67.0:82.3",
"D-Firemane Scout (level 41-42 elite), Dustwallow Marsh@1445:43.2:69.5",
"VAAlynsia, Redridge Mountains, Friendly with Azeroth Commerce Authority, 120 Merchant's Favor@1433:11.1:71.6",
"VHBeneris, The Barrens, Friendly with Durotar Supply and Logistics, 120 Merchant's Favor@1413:49.6:29.8",
"w-Timbermaw Warrior (level 47-48), Azshara@1447:34.3:41.2",
"w-Marsh Oracle (level 44-45), Blasted Lands@1419:73.4:18.4",
"D-Dustbelcher Ogre Mage (level 43-44), Badlands@1418:8.6:91.0",
"D-Venture Co. Strip Miner (level 40-41), Stranglethorn Vale@1434:42.0:46.3",
"D-Hatecrest Sorceress (level 43-44), Feralas@1444:26.3:67.7",
"w-Hazzali Swarmer (level 49-50), Tanaris@1446:55.4:70.3",
"w-Tangled Horror (level 40-41), Swamp of Sorrows@1435:11.4:34.7",
"w-Timbermaw Pathfinder (level 46-47), Azshara@1447:34.3:42.1",
"D-Syndicate Assassin (level 38-39), Alterac Mountains@1416:39.2:19.2",
"D-Wastewander Assassin (level 44-45), Tanaris@1446:63.3:37.4",
"D-Wastewander Scofflaw (level 45), Tanaris",
"D-Tangled Horror (level 40-41), Swamp of Sorrows@1435:11.4:34.7",
"D-Swampwalker (level 38-39), Swamp of Sorrows@1435:16.9:38.8",
"D-Swampwalker Elder (level 39-40), Swamp of Sorrows@1435:11.4:34.7",
"w-Nethergarde Soldier (level 49-50), Blasted Lands@1419:63.7:19.0",
"w-Nethergarde Engineer (level 47-48), Swamp of Sorrows@1435:58.0:71.2",
"VHBanalash, Swamp of Sorrows, limited stock@1435:44.6:56.8",
"VAMythrin'dir, Darnassus, limited stock@1457:61.0:17.7",
"w-Angerclaw Bear (level 47-48), Felwood@1448:46.4:77.2",
"w-Southsea Freebooter (level 44-45), Tanaris@1446:71.5:48.1",
"w-Thunderhead Skystormer (level 50-52), Azshara@1447:57.1:19.3",
"D-Deadwood Gardener (level 48-49), Felwood@1448:48.3:91.4",
"w-Hazzali Wasp (level 47-48), Tanaris@1446:55.4:70.3",
"w-Gordunni Battlemaster (level 45-46), Feralas@1444:60.8:68.7",
"D-Muculent Ooze (level 48-50), Un'Goro Crater@1449:67.9:36.4",
"D-Spitelash Myrmidon (level 50-51), Azshara@1447:45.5:54.0",
"w-Deadwood Avenger (level 54-55), Felwood@1448:61.5:11.1",
"w-Spitelash Myrmidon (level 50-51), Azshara@1447:45.5:54.0",
"w-Scorpok Stinger (level 50-51), Blasted Lands@1419:46.7:20.9",
"V-Kania, Silithus@1451:52.0:39.7",
"D-Vilebranch Shadowcaster (level 47-48 elite), The Hinterlands@1425:63.7:71.4",
"w-Centipaar Sandreaver (level 49-50), Tanaris@1446:35.6:44.8",
"D-Mother Smolderweb, Blackrock Spire#1428:32.8:30.4",
"D-Atal'ai Witch Doctor, Sunken Temple#1435:69.2:54.8",
"VHDaniel Bartlett, Undercity, limited stock@1458:64.0:37.4",
"D-Pyromancer Loregrain, Blackrock Depths#1428:29.8:28.7",
"D-Mor Grayhoof, Blackrock Spire#1428:32.8:30.4",
"D-Pyroguard Emberseer, Blackrock Spire#1428:32.8:30.4",
"D-Lord Roccor, Blackrock Depths#1428:29.8:28.7",
"VAAlynsia, Redridge Mountains, Honored with Azeroth Commerce Authority, 180 Merchant's Favor@1433:11.1:71.6",
"VHBeneris, The Barrens, Honored with Durotar Supply and Logistics, 180 Merchant's Favor@1413:49.6:29.8",
"w-Scarlet Medic (level 52-54), Western Plaguelands@1422:38.7:56.0",
"V-Qia, Winterspring, limited stock@1452:61.2:37.2",
"D-Scarlet Warder (level 53-54 elite), Eastern Plaguelands@1423:70.2:70.0",
"V-Lorelae Wintersong, Moonglade, limited stock@1450:48.2:40.0",
"D-Anguished Highborne (level 55-56), Winterspring@1452:51.9:44.9",
"D-Spectral Tutor, Scholomance#1422:69.1:73.0",
"V-Lorelae Wintersong, Moonglade@1450:48.2:40.0",
"D-Blackhand Elite, Blackrock Spire#1428:32.8:30.4",
"w-Dredge Crusher (level 57-58), Silithus@1451:32.8:41.1",
"D-Thuzadin Acolyte, Stratholme#1423:26.2:11.2",
"D-Deadwind Warlock (level 57-58), Deadwind Pass@1430:62.8:77.1",
"D-Spirestone Mystic, Blackrock Spire#1428:32.8:30.4",
"V-Dala Fairmaw, Mount Hyjal, Honored with Barkskin Burrow, 10 Deadwood Tribal Beads@2482:21.0:78.6",
"D-Thuzadin Shadowcaster, Stratholme#1423:26.2:11.2",
"D-Nanaya, The Shaper's Terrace#1449:48.2:6.0",
"D-Crimson Sorcerer, Stratholme#1423:26.2:11.2",
"D-Scholomance Adept, Scholomance#1422:69.1:73.0",
"VAAlynsia, Redridge Mountains, Honored with Azeroth Commerce Authority, 240 Merchant's Favor@1433:11.1:71.6",
"VHBeneris, The Barrens, Honored with Durotar Supply and Logistics, 240 Merchant's Favor@1413:49.6:29.8",
"Q-Quest: Dust to Dust, Mount Hyjal, from Aisarra Nightmeadow@2482:71.0:51.2",
"D-Scarlet Spellbinder (level 57-58), Western Plaguelands@1422:54.9:23.6",
"D-Spectral Researcher, Scholomance#1422:69.1:73.0",
"D-Spirestone Warlord, Blackrock Spire#1428:32.8:30.4",
"D-Drops in Barrow Deeps",
"D-Drops in Hyjal Summit",
"T-Any Engineering trainer",
"QAQuest: Camping 101: Engineering, Dun Morogh, from Eric Brighthammer@1426:46.7:53.9",
"QAQuest: Camping 101: Engineering, Elwynn Forest, from Sam Sarsaparilla@1429:44.9:63.3",
"QHQuest: Camping 101: Engineering, Tirisfal Glades, from Eleanor Shackleton@1420:57.2:55.6",
"QHQuest: Camping 101: Engineering, Durotar, from Brakk@1411:52.0:47.4",
"QHQuest: Camping 101: Engineering, Mulgore, from Kaga Wildhoof@1412:46.2:67.2",
"QAQuest: Camping 101: Engineering, Teldrassil, from Lyreena Duskblade@1438:57.6:56.6",
"Q-Quest: Camping 101: Engineering, Zephras Isle, from Raan Wildwind@2521:41.6:44.8",
"VHFizzlefuse, The Barrens, 45 Merchant's Favor@1413:49.8:29.6",
"VAFritz Fizzle, Redridge Mountains, 45 Merchant's Favor@1433:10.4:74.4",
"QAQuest: Harvesting the Harvesters, Westfall, from Ozwin Ironsprocket@1436:51.6:32.2",
"D-Decrepit Harvester, Tirisfal Glades@1420:52.0:55.0",
"D-Mekgineer Thermaplugg, Gnomeregan#1426:18.4:38.6",
"w-Barrens Giraffe (level 15-16), The Barrens@1413:52.4:42.8",
"w-Grimtotem Sorcerer (level 15-16), Stonetalon Mountains@1442:76.1:87.0",
"w-Mystlash Flayer (level 20-21), Ashenvale@1440:6.9:21.0",
"w-Riverpaw Mystic (level 18-19), Westfall@1436:61.8:77.8",
"w-Greymist Oracle (level 18-19), Darkshore@1439:31.5:87.9",
"VAFradd Swiftgear, Wetlands, limited stock@1437:26.4:25.8",
"V-Jinky Twizzlefixxit, Thousand Needles, limited stock@1441:77.7:77.8",
"w-Wrathtail Priestess (level 20-21), Darkshore@1439:25.8:98.7",
"D-Crowd Pummeler 9-60, Gnomeregan#1426:18.4:38.6",
"VAGearcutter Cogspinner, Ironforge, limited stock@1455:67.8:43.0",
"Q-Quest: Small Rockets, Moonglade, from Fariel Starsong, during the Lunar Festival@1450:53.8:35.3",
"Q-Quest: Gizmo for Warug, Desolace, from Warug@1443:74.8:68.0",
"D-Found in Matrix Punchograph 3005-B, Gnomeregan#1426:18.4:38.6",
"D-Sneed, The Deadmines#1436:42.2:82.6",
"w-Searing Infernal (level 29-30), Ashenvale@1440:81.1:79.8",
"D-Scarlet Scout (level 29-30 elite), Tirisfal Glades@1420:84.5:34.0",
"VADarian Singh, Stormwind City, limited stock@1453:42.6:76.8",
"V-Crazk Sparks, Stranglethorn Vale, limited stock@1434:28.2:76.6",
"V-Gagsprocket, The Barrens, limited stock@1413:62.7:36.3",
"VHSovik, Orgrimmar, limited stock@1454:75.6:25.2",
"D-Dark Iron Demolitionist (level 30-31 elite), Wetlands@1437:62.5:29.0",
"V-Rizz Loosebolt, Alterac Mountains, limited stock@1416:47.3:35.2",
"D-Found in Matrix Punchograph 3005-D, Gnomeregan#1426:18.4:38.6",
"V-Veenix, Stonetalon Mountains@1442:58.2:51.6",
"w-Drywallow Crocolisk (level 35-36), Dustwallow Marsh@1445:41.4:21.4",
"VHFizzlefuse, The Barrens, Friendly with Durotar Supply and Logistics, 180 Merchant's Favor@1413:49.8:29.6",
"VAFritz Fizzle, Redridge Mountains, Friendly with Azeroth Commerce Authority, 180 Merchant's Favor@1433:10.4:74.4",
"w-Whirlwind Stormwalker (level 35-37), Desolace@1443:41.1:51.0",
"Q-Quest: Large Rockets, Moonglade, from Fariel Starsong, during the Lunar Festival@1450:53.8:35.3",
"D-Venture Co. Miner (level 34-35), Stranglethorn Vale@1434:28.3:8.1",
"V-Mazk Snipeshot, Stranglethorn Vale@1434:28.5:75.1",
"w-Stranglethorn Tigress (level 37-38), Stranglethorn Vale@1434:38.7:38.6",
"w-Crushridge Brute (level 35-36), Alterac Mountains@1416:52.1:44.0",
"Q-Quest: Flash Bomb Recipe, Badlands, from Rigglefuzz@1418:42.4:52.9",
"D-Boulderfist Shaman (level 38-39 elite), Arathi Highlands@1417:20.2:69.2",
"V-Fizzix Boomshot, Riverglades@2548:78.6:53.6",
"V-Blizrik Buckshot, Tanaris, limited stock@1446:50.8:27.6",
"D-Shadowforge Geologist, Uldaman#1418:49.1:13.7",
"V-Zan Shivsproket, Alterac Mountains, limited stock@1416:86.0:80.0",
"V-Gnaz Blunderflame, Stranglethorn Vale, limited stock@1434:51.0:35.2",
"T-Gnomish engineer",
"T-Goblin engineer",
"Q-In the gift you get by mail when you renew your Gnome Engineer membership",
"Q-In the gift you get by mail when you renew your Goblin Engineer membership",
"V-Yuka Screwspigot, Burning Steppes, limited stock@1428:66.0:22.0",
"V-Knaz Blunderflame, Stranglethorn Vale, limited stock@1434:51.0:35.2",
"D-Wastewander Thief (level 40-41), Tanaris@1446:63.4:29.3",
"D-Dark Iron Geologist (level 43-44), Searing Gorge@1427:62.3:62.4",
"w-Mudrock Snapjaw (level 41-42), Dustwallow Marsh@1445:60.4:57.5",
"w-Felpaw Wolf (level 47-48), Felwood@1448:49.7:82.1",
"Q-Quest: Cluster Rockets, Moonglade, from Fariel Starsong, during the Lunar Festival@1450:53.8:35.3",
"VHFizzlefuse, The Barrens, Honored with Durotar Supply and Logistics, 270 Merchant's Favor@1413:49.8:29.6",
"VAFritz Fizzle, Redridge Mountains, Honored with Azeroth Commerce Authority, 270 Merchant's Favor@1433:10.4:74.4",
"Q-Quest: Firework Launcher, Moonglade, from Fariel Starsong, during the Lunar Festival@1450:53.8:35.3",
"w-Venture Co. Foreman (level 42), Stranglethorn Vale@1434:42.1:46.2",
"W-World drop: enemies around level 38 to 50. Good ones:",
"V-Jubie Gadgetspring, Azshara@1447:45.2:90.8",
"D-Jade Ooze (level 47-48), The Hinterlands@1425:57.4:43.6",
"D-Dunemaul Brute (level 47-48), Tanaris@1446:42.5:55.9",
"V-Ruppo Zipcoil, The Hinterlands, limited stock@1425:34.2:37.8",
"V-Zorbin Fandazzle, Feralas@1444:44.8:43.4",
"V-Xizzer Fizzbolt, Winterspring, limited stock@1452:60.8:38.6",
"w-Crypt Fiend (level 53-54), Eastern Plaguelands@1423:9.5:26.6",
"D-Crushridge Warmonger (level 39-40 elite), Alterac Mountains@1416:36.3:55.0",
"D-Weapon Technician, Blackrock Depths#1428:29.8:28.7",
"D-Plugger Spazzring, Blackrock Depths#1428:29.8:28.7",
"W-World drop: enemies around level 49 to 59. Good ones:",
"D-Spitelash Siren (level 51-52), Azshara@1447:43.7:50.9",
"Q-Quest: Cluster Launcher, Moonglade, from Fariel Starsong, during the Lunar Festival@1450:53.8:35.3",
"D-Doomforge Craftsman, Blackrock Depths#1428:29.8:28.7",
"Q-Quest: Large Cluster Rockets, Moonglade, from Fariel Starsong, during the Lunar Festival@1450:53.8:35.3",
"D-Found in Gordok Tribute Chest, Dire Maul#1444:58.0:44.5",
"V-Kor'gar, Riverglades@2548:77.6:50.8",
"D-Firegut Ogre (level 50-51), Burning Steppes@1428:78.3:45.3",
"D-Thaurissan Firewalker (level 53-55), Burning Steppes@1428:65.7:40.1",
"VHGelvas Grimegate, Mulgore, 40 Darkmoon Prize Tickets, during the Darkmoon Faire@1412:37.3:37.7",
"VHGelvas Grimegate, Elwynn Forest, 40 Darkmoon Prize Tickets, during the Darkmoon Faire@1429:41.6:68.8",
"T-Zap Farflinger, Winterspring@1452:61.2:37.6",
"D-Scourge Guard (level 57-58), Eastern Plaguelands@1423:57.9:33.0",
"T-Jhordy Lapforge, Tanaris@1446:52.2:27.9",
"D-Solakar Flamewreath, Blackrock Spire#1428:32.8:30.4",
"D-Doomforge Arcanasmith, Blackrock Depths#1428:29.8:28.7",
"D-Crimson Inquisitor, Stratholme#1423:26.2:11.2",
"D-Fras Siabi, Stratholme#1423:26.2:11.2",
"W-World drop: enemies around level 52 to 60. Good ones:",
"QAQuest: Itching for a Fixing, Mount Hyjal, from Hnaz Blunderflame@2482:15.6:50.2",
"D-Blackmaw Headhunter, Azshara",
"D-Abomination (level 59-60), Eastern Plaguelands@1423:28.9:50.2",
"D-Jaedenar Legionnaire (level 55), Felwood@1448:38.6:50.9",
"D-Mossflayer Shadowhunter (level 58-59), Eastern Plaguelands@1423:62.7:11.5",
"D-Deathvenom Spider, Barrow Deeps",
"D-Ice Elemental, Barrow Deeps",
"VHFizzlefuse, The Barrens, Honored with Durotar Supply and Logistics, 360 Merchant's Favor@1413:49.8:29.6",
"VAFritz Fizzle, Redridge Mountains, Honored with Azeroth Commerce Authority, 360 Merchant's Favor@1433:10.4:74.4",
"Q-Quest: Choice Ammunition, Mount Hyjal, from Aisarra Nightmeadow@2482:71.0:51.2",
"Q-Quest: A Yeti of Your Own, Winterspring, from Umi Rumplesnicker@1452:60.8:37.6",
"T-Any First Aid trainer",
"QAQuest: Camping 101: First Aid, Dun Morogh, from Eric Brighthammer@1426:46.7:53.9",
"QAQuest: Camping 101: First Aid, Elwynn Forest, from Sam Sarsaparilla@1429:44.9:63.3",
"QHQuest: Camping 101: First Aid, Tirisfal Glades, from Eleanor Shackleton@1420:57.2:55.6",
"QHQuest: Camping 101: First Aid, Durotar, from Brakk@1411:52.0:47.4",
"QHQuest: Camping 101: First Aid, Mulgore, from Kaga Wildhoof@1412:46.2:67.2",
"QAQuest: Camping 101: First Aid, Teldrassil, from Lyreena Duskblade@1438:57.6:56.6",
"Q-Quest: Camping 101: First Aid, Zephras Isle, from Raan Wildwind@2521:41.6:44.8",
"w-Dragonmaw Bonewarder (level 27-28), Wetlands@1437:47.8:47.4",
"D-Defias Enchanter (level 26-27), Duskwood@1431:21.3:73.4",
"D-Commander Springvale, Shadowfang Keep#1421:36.6:65.6",
"D-Syndicate Mercenary (level 31-32), Arathi Highlands@1417:32.3:31.2",
"VADeneb Walker, Arathi Highlands@1417:27.0:58.8",
"VHBalai Lok'Wein, Dustwallow Marsh@1445:36.4:30.4",
"D-Shadowforge Tunneler (level 35-36), Badlands@1418:54.1:34.1",
"D-Syndicate Sentry (level 36-37), Alterac Mountains@1416:55.5:26.4",
"D-Lost One Muckdweller (level 36-37), Swamp of Sorrows@1435:61.2:25.3",
"D-Gordunni Shaman (level 44-45), Feralas@1444:60.8:68.7",
"D-Scarlet Trainee, Scarlet Monastery#1420:82.6:32.4",
"QHQuest: A Rest Without Pain, Mount Hyjal, from Ortak Lomgok@2482:13.0:52.8",
"Q-Quest: Transmuted Tincture, Azshara, from Elder Bramblesnap@1447:41.6:19.6",
"D-Doctor Theolen Krastinov, Scholomance#1422:69.1:73.0",
"QAQuest: Camping 101: Fishing, Dun Morogh, from Eric Brighthammer@1426:46.7:53.9",
"QAQuest: Camping 101: Fishing, Elwynn Forest, from Sam Sarsaparilla@1429:44.9:63.3",
"QHQuest: Camping 101: Fishing, Tirisfal Glades, from Eleanor Shackleton@1420:57.2:55.6",
"QHQuest: Camping 101: Fishing, Durotar, from Brakk@1411:52.0:47.4",
"QHQuest: Camping 101: Fishing, Mulgore, from Kaga Wildhoof@1412:46.2:67.2",
"QAQuest: Camping 101: Fishing, Teldrassil, from Lyreena Duskblade@1438:57.6:56.6",
"Q-Quest: Camping 101: Fishing, Zephras Isle, from Raan Wildwind@2521:41.6:44.8",
"D-Gelihast, Blackfathom Deeps#1440:14.0:11.1",
"D-Jammal'an the Prophet, Sunken Temple#1435:69.2:54.8",
"QAQuest: Camping 101: Herbalism, Dun Morogh, from Eric Brighthammer@1426:46.7:53.9",
"QAQuest: Camping 101: Herbalism, Elwynn Forest, from Sam Sarsaparilla@1429:44.9:63.3",
"QHQuest: Camping 101: Herbalism, Tirisfal Glades, from Eleanor Shackleton@1420:57.2:55.6",
"QHQuest: Camping 101: Herbalism, Durotar, from Brakk@1411:52.0:47.4",
"QHQuest: Camping 101: Herbalism, Mulgore, from Kaga Wildhoof@1412:46.2:67.2",
"QAQuest: Camping 101: Herbalism, Teldrassil, from Lyreena Duskblade@1438:57.6:56.6",
"Q-Quest: Camping 101: Herbalism, Zephras Isle, from Raan Wildwind@2521:41.6:44.8",
"D-Shadetooth, Excavation Site (Wetlands)#1437:48.1:56.4",
"D-Tendris Warpwood, Dire Maul#1444:58.0:44.5",
"T-Any Leatherworking trainer",
"QAQuest: Camping 101: Leatherworking, Dun Morogh, from Eric Brighthammer@1426:46.7:53.9",
"QAQuest: Camping 101: Leatherworking, Elwynn Forest, from Sam Sarsaparilla@1429:44.9:63.3",
"QHQuest: Camping 101: Leatherworking, Tirisfal Glades, from Eleanor Shackleton@1420:57.2:55.6",
"QHQuest: Camping 101: Leatherworking, Durotar, from Brakk@1411:52.0:47.4",
"QHQuest: Camping 101: Leatherworking, Mulgore, from Kaga Wildhoof@1412:46.2:67.2",
"QAQuest: Camping 101: Leatherworking, Teldrassil, from Lyreena Duskblade@1438:57.6:56.6",
"Q-Quest: Camping 101: Leatherworking, Zephras Isle, from Raan Wildwind@2521:41.6:44.8",
"VASaenorion, Darnassus@1457:63.7:22.3",
"QHQuest: Beasts of Thunder Ridge, Orgrimmar, from Kamari@1454:63.2:44.4",
"VAGranny Finespindle, Ironforge@1455:39.3:33.7",
"QHQuest: Kodo Hide Bag, Thunder Bluff, from Veren Tallstrider@1456:44.0:44.6",
"w-Murloc Coastrunner (level 12-13), Westfall@1436:47.4:9.9",
"w-Dreadmaw Crocolisk (level 9-11), The Barrens@1413:63.2:26.0",
"w-Coastal Frenzy (level 14-16), Darkshore@1439:33.5:69.3",
"w-Vile Fin Tidecaller (level 17-18), Silverpine Forest@1421:78.4:32.6",
"VADaniel Stitchsong, Redridge Mountains, 30 Merchant's Favor@1433:10.0:72.6",
"VHPawani, The Barrens, 30 Merchant's Favor@1413:49.6:29.6",
"V-Kalldan Felmoon, The Barrens@1413:45.9:35.7",
"QAQuest: Moonglow Vest, Darnassus, from Lotherias@1457:64.4:22.2",
"VHAndrew Hilbert, Silverpine Forest, limited stock@1421:43.2:40.6",
"VAGina MacGregor, Westfall, limited stock@1436:57.6:53.8",
"VAMavralyn, Darkshore@1439:37.0:41.2",
"D-Defias Pirate, The Deadmines#1436:42.2:82.6",
"VAClyde Ranthal, Redridge Mountains, limited stock@1433:83.9:70.9",
"VAAmy Davenport, Redridge Mountains, limited stock@1433:24.0:47.3",
"w-Spined Crawler (level 20-21), Ashenvale@1440:9.9:16.3",
"w-Pygmy Venom Web Spider (level 18-19), Duskwood@1431:10.6:55.5",
"w-Horde Deforester (level 27-28), Ashenvale@1440:83.1:61.1",
"VAJillian Tanner, Stormwind City, limited stock@1453:71.7:62.6",
"Q-Quest: Deviate Eradication, The Barrens, from Ebru@1413:46.0:35.7",
"w-Vile Fin Oracle (level 19-20), Silverpine Forest@1421:72.9:18.6",
"VAWenna Silkbeard, Wetlands, limited stock@1437:25.6:25.8",
"D-Shadethicket Raincaller (level 22-23), Ashenvale@1440:32.7:70.2",
"w-Kolkar Battle Lord (level 32-33), Desolace@1443:72.9:46.7",
"VABombus Finespindle, Ironforge, limited stock@1455:40.2:33.4",
"VHTamar, Orgrimmar, limited stock@1454:63.0:45.2",
"D-Razorclaw the Butcher, Shadowfang Keep#1421:36.6:65.6",
"VHJoseph Moore, Undercity, limited stock@1458:70.1:58.4",
"VASaenorion, Darnassus, limited stock@1457:63.7:22.3",
"VHGeorge Candarte, Hillsbrad Foothills, limited stock@1424:92.0:38.6",
"VHMahu, Thunder Bluff@1456:43.8:45.1",
"w-Muckshell Clacker (level 39-40), Dustwallow Marsh@1445:55.9:43.7",
"VAAndrod Fadran, Arathi Highlands, limited stock@1417:45.1:46.8",
"VHTunkk, Arathi Highlands, limited stock@1417:74.8:34.6",
"VAHammon Karwn, Arathi Highlands, limited stock@1417:46.5:47.4",
"VHKeena, Arathi Highlands, limited stock@1417:74.0:32.6",
"VALardan, Ashenvale, limited stock@1440:34.8:49.8",
"VHJandia, Thousand Needles, limited stock@1441:46.0:51.6",
"W-World drop: enemies around level 27 to 37. Good ones:",
"D-Kurzen Commando (level 34-35), Stranglethorn Vale@1434:45.9:8.7",
"D-Captain Halyndor (level 30), Wetlands@1437:15.4:23.6",
"w-Darkfang Spider (level 35-36), Dustwallow Marsh@1445:52.2:27.2",
"V-Rikqiz, Stranglethorn Vale, limited stock@1434:28.4:76.0",
"VHJangdor Swiftstrider, Feralas, limited stock@1444:74.4:42.8",
"VAPratt McGrubben, Feralas, limited stock@1444:30.6:42.6",
"VAHelenia Olden, Dustwallow Marsh, limited stock@1445:66.4:51.4",
"D-Bloodsail Raider (level 40-41), Stranglethorn Vale@1434:28.9:70.7",
"W-World drop: enemies around level 33 to 41. Good ones:",
"w-Shadowmaw Panther (level 37-38), Stranglethorn Vale@1434:38.7:38.6",
"w-Magram Wrangler (level 33-34), Desolace@1443:70.0:76.8",
"w-Boulderfist Brute (level 35-36), Arathi Highlands@1417:52.0:76.9",
"W-World drop: enemies around level 33 to 45. Good ones:",
"w-Bloodfen Raptor (level 35-36), Dustwallow Marsh@1445:47.5:17.6",
"w-Swamp Jaguar (level 36-37), Swamp of Sorrows@1435:40.1:41.0",
"w-Woodpaw Mystic (level 42-43), Feralas@1444:69.9:55.8",
"w-Giant Yeti (level 33-34), Alterac Mountains@1416:40.4:67.0",
"VADaniel Stitchsong, Redridge Mountains, Friendly with Azeroth Commerce Authority, 60 Merchant's Favor@1433:10.0:72.6",
"VHPawani, The Barrens, Friendly with Durotar Supply and Logistics, 60 Merchant's Favor@1413:49.6:29.6",
"D-Eric \"The Swift\", Uldaman#1418:49.1:13.7",
"w-Woodpaw Mongrel (level 40-41), Feralas@1444:71.3:55.0",
"w-Bloodfen Razormaw (level 39-40), Dustwallow Marsh@1445:34.2:68.6",
"w-Skullsplitter Witch Doctor (level 41-42), Stranglethorn Vale@1434:45.0:44.3",
"Q-Quest: Leather Technique, Desolace, from Talra@1443:34.5:87.0",
"VANioma, The Hinterlands, limited stock@1425:13.3:43.4",
"w-Deathstrike Tarantula (level 40-41), Swamp of Sorrows@1435:59.6:65.9",
"w-Muckshell Scrabbler (level 42-43), Dustwallow Marsh@1445:56.2:65.0",
"D-Wastewander Shadow Mage (level 42-43), Tanaris@1446:61.8:35.5",
"D-Wastewander Bandit (level 41-42), Tanaris@1446:63.4:29.3",
"D-Drops in Feralas",
"D-Mordresh Fire Eye, Razorfen Downs#1413:50.0:92.0",
"D-Bristleback Nomad, Shen'dralas",
"D-Bristleback Thornweaver, Shen'dralas",
"D-Bristleback Skullcrusher, Shen'dralas",
"D-Wastewander Rogue (level 43-44), Tanaris@1446:63.3:37.4",
"w-Northspring Roguefeather (level 48-49), Feralas@1444:37.4:15.6",
"w-Bloodpetal Trapper (level 52-53), Un'Goro Crater@1449:35.5:38.3",
"D-Andre Firebeard (level 45), Tanaris@1446:73.4:47.1",
"T-Dragonscale leatherworker",
"VADaniel Stitchsong, Redridge Mountains, Honored with Azeroth Commerce Authority, 90 Merchant's Favor@1433:10.0:72.6",
"VHPawani, The Barrens, Honored with Durotar Supply and Logistics, 90 Merchant's Favor@1413:49.6:29.6",
"T-Tribal leatherworker",
"D-Rage Scar Yeti (level 46-47), Feralas@1444:54.4:33.1",
"T-Elemental leatherworker",
"D-Dunemaul Ogre (level 45-46), Tanaris@1446:41.5:70.5",
"VANioma, The Hinterlands@1425:13.3:43.4",
"VHJangdor Swiftstrider, Feralas@1444:74.4:42.8",
"VAMasat T'andr, Swamp of Sorrows@1435:26.5:31.4",
"D-Highborne Apparition (level 45-46), Azshara@1447:16.6:71.7",
"VHWerg Thickblade, Tirisfal Glades, limited stock@1420:83.2:69.6",
"VALeonard Porter, Western Plaguelands, limited stock@1422:43.0:84.3",
"D-Deadwood Warrior (level 48-49), Felwood@1448:48.5:94.0",
"D-Incendosaur (level 47-49), Searing Gorge@1427:44.6:24.9",
"V-Blimo Gadgetspring, Azshara@1447:45.2:90.8",
"D-Portal Seeker (level 51-53), Blasted Lands@1419:45.2:35.2",
"D-Ravasaur (level 48-49), Un'Goro Crater@1449:62.7:76.3",
"D-Deadwood Shaman (level 53-54), Felwood@1448:61.5:11.1",
"D-Drops in Sunken Temple",
"V-Gigget Zipcoil, The Hinterlands, limited stock@1425:34.4:38.6",
"D-Firegut Brute (level 52-53), Burning Steppes@1428:80.4:45.1",
"w-Storm Bay Oracle (level 54-55), Azshara@1447:63.1:74.1",
"D-Swamp Talker (level 50), Swamp of Sorrows",
"w-Crypt Horror (level 57-58), Eastern Plaguelands@1423:8.9:28.0",
"D-Blackrock Soldier (level 55-56), Burning Steppes@1428:45.0:56.8",
"D-Jaedenar Cultist (level 51-52), Felwood@1448:39.0:62.2",
"VHWerg Thickblade, Tirisfal Glades@1420:83.2:69.6",
"VALeonard Porter, Western Plaguelands@1422:43.0:84.3",
"D-Groddoc Thunderer (level 49-50), Feralas@1444:41.8:21.6",
"D-Primal Ooze (level 50-52), Un'Goro Crater@1449:56.1:67.3",
"D-Tar Creeper (level 51-52), Un'Goro Crater@1449:59.9:24.9",
"D-Skeletal Sorcerer (level 51-52), Western Plaguelands@1422:37.5:59.5",
"w-Rock Stalker (level 57-58), Silithus@1451:41.4:83.4",
"w-Living Decay (level 55-56), Eastern Plaguelands@1423:66.7:53.0",
"D-Shadowsworn Cultist (level 51-52), Blasted Lands@1419:66.0:34.5",
"V-Zannok Hidepiercer, Silithus, limited stock@1451:81.8:17.8",
"w-Hive'Zora Wasp (level 58-59), Silithus@1451:23.4:61.7",
"D-Blood Elf Surveyor (level 51-52), Azshara@1447:58.3:31.0",
"D-Blood Elf Defender (level 51), Azshara@1447:59.5:31.4",
"D-Jaedenar Adept (level 51-52), Felwood@1448:39.0:62.2",
"QHQuest: Leather for Inclement Weather, Mount Hyjal, from Zet'gan@2482:14.0:54.8",
"D-Jadefire Trickster (level 52-53), Felwood@1448:42.2:18.7",
"D-Scarlet Hunter (level 52-53), Western Plaguelands@1422:38.7:56.0",
"D-Winterfall Den Watcher (level 55-56), Winterspring@1452:68.1:35.6",
"D-Arkkoran Oracle (level 54-55), Azshara@1447:77.0:41.4",
"D-Shadowsworn Adept (level 52-53), Blasted Lands@1419:66.0:34.5",
"D-Carrion Vulture (level 50-52), Western Plaguelands@1422:32.3:62.4",
"D-Firebrand Grunt, Blackrock Spire#1428:32.8:30.4",
"D-Entropic Beast (level 51-52), Felwood@1448:41.6:41.4",
"V-Plugger Spazzring, Blackrock Depths",
"V-Nergal, Un'Goro Crater, limited stock@1449:43.2:7.8",
"D-Devilsaur (level 54-55 elite), Un'Goro Crater@1449:57.4:62.0",
"D-Vilebranch Hideskinner (level 48-49 elite), The Hinterlands@1425:63.6:73.1",
"V-Jase Farlane, Eastern Plaguelands, limited stock@1423:70.9:48.1",
"D-Scorching Elemental, The Shaper's Terrace#1449:48.2:6.0",
"D-Scorching Elemental (level 53-54), Un'Goro Crater@1449:50.4:48.1",
"w-Crypt Walker (level 55-56), Eastern Plaguelands@1423:10.1:26.5",
"D-Anvilrage Marshal, Blackrock Depths#1428:29.8:28.7",
"D-Cliff Breaker (level 54-55 elite), Azshara@1447:77.2:18.5",
"D-Spitelash Battlemaster (level 53-54), Azshara@1447:70.5:87.5",
"D-Unliving Mossflayer (level 54-55), Eastern Plaguelands@1423:23.2:74.9",
"D-Winterfall Totemic (level 54-55), Winterspring@1452:32.4:37.7",
"D-Son of Arkkoroc (level 54-55 elite), Azshara@1447:56.4:57.8",
"D-Putrid Gargoyle (level 54-56), Eastern Plaguelands@1423:50.2:51.3",
"D-Scourge Soldier (level 53-54), Eastern Plaguelands@1423:17.0:24.6",
"W-World drop: enemies around level 55 to 61. Good ones:",
"w-Twilight Overlord (level 60-61), Silithus@1451:67.6:16.9",
"D-Flamekin Sprite (level 51-53), Burning Steppes@1428:77.5:51.0",
"D-Ghoul Ravener, Stratholme#1423:26.2:11.2",
"D-Blackrock Battlemaster (level 57-58), Burning Steppes@1428:39.2:35.0",
"D-Plaguehound (level 55-56), Eastern Plaguelands@1423:46.1:48.4",
"D-Sky Shadow (level 55-56), Deadwind Pass@1430:40.9:41.3",
"D-Firebrand Legionnaire, Blackrock Spire#1428:32.8:30.4",
"V-Aendel Windspear, Silithus, Friendly with Cenarion Circle@1451:62.6:49.8",
"D-Scholomance Dark Summoner, Scholomance#1422:69.1:73.0",
"D-Crimson Battle Mage, Stratholme#1423:26.2:11.2",
"V-Aendel Windspear, Silithus, Honored with Cenarion Circle@1451:62.6:49.8",
"D-Anvilrage Captain, Blackrock Depths#1428:29.8:28.7",
"D-Glutinous Ooze (level 52-54), Un'Goro Crater@1449:34.5:36.8",
"D-Winterfall Ursa (level 57-58), Winterspring@1452:67.1:39.9",
"D-Found in Knot Thimblejack's Cache, Dire Maul#1444:58.0:44.5",
"V-Meilosh, Felwood, Revered with Timbermaw Hold@1448:65.6:2.8",
"D-Blackhand Assassin, Blackrock Spire#1428:32.8:30.4",
"D-Azurepetal Trapper, The Shaper's Terrace#1449:48.2:6.0",
"D-Azurepetal Flayer, The Shaper's Terrace#1449:48.2:6.0",
"D-Quickpetal Lasher, The Shaper's Terrace#1449:48.2:6.0",
"D-Gordok Ogre-Mage (level 52-53 elite), Feralas@1444:59.2:43.0",
"D-Warpwood Treant, Dire Maul#1444:58.0:44.5",
"D-Vectus, Scholomance#1422:69.1:73.0",
"V-Aisarra Nightmeadow, Mount Hyjal, 6 Malleable Essence of Nature@2482:71.0:51.2",
"V-Aisarra Nightmeadow, Mount Hyjal, 8 Malleable Essence of Nature@2482:71.0:51.2",
"D-Blackmaw Druid, Blackmaw Hold#1447:38.8:33.6",
"D-Eldreth Seether, Dire Maul#1444:58.0:44.5",
"QAQuest: The Journey Has Just Begun, Stormwind City, from Major Mattingly@1453:67.0:85.0",
"QHQuest: The Journey Has Just Begun, Orgrimmar, from Overlord Runthak@1454:52.2:75.8",
"T-Any Mining trainer",
"QAQuest: Camping 101: Mining, Dun Morogh, from Eric Brighthammer@1426:46.7:53.9",
"QAQuest: Camping 101: Mining, Elwynn Forest, from Sam Sarsaparilla@1429:44.9:63.3",
"QHQuest: Camping 101: Mining, Tirisfal Glades, from Eleanor Shackleton@1420:57.2:55.6",
"QHQuest: Camping 101: Mining, Durotar, from Brakk@1411:52.0:47.4",
"QHQuest: Camping 101: Mining, Mulgore, from Kaga Wildhoof@1412:46.2:67.2",
"QAQuest: Camping 101: Mining, Teldrassil, from Lyreena Duskblade@1438:57.6:56.6",
"Q-Quest: Camping 101: Mining, Zephras Isle, from Raan Wildwind@2521:41.6:44.8",
"D-Relic Guardian, Excavation Site (Wetlands)#1437:48.1:56.4",
"Q-Quest: The Spectral Chalice, Blackrock Depths",
"D-Ambassador Flamelash, Blackrock Depths#1428:29.8:28.7",
"T-Any Poisons trainer",
"QHQuest: Hinott's Assistance, Hillsbrad Foothills, from Serge Hinott@1424:61.6:19.2",
"QAQuest: Camping 101: Skinning, Dun Morogh, from Eric Brighthammer@1426:46.7:53.9",
"QAQuest: Camping 101: Skinning, Elwynn Forest, from Sam Sarsaparilla@1429:44.9:63.3",
"QHQuest: Camping 101: Skinning, Tirisfal Glades, from Eleanor Shackleton@1420:57.2:55.6",
"QHQuest: Camping 101: Skinning, Durotar, from Brakk@1411:52.0:47.4",
"QHQuest: Camping 101: Skinning, Mulgore, from Kaga Wildhoof@1412:46.2:67.2",
"QAQuest: Camping 101: Skinning, Teldrassil, from Lyreena Duskblade@1438:57.6:56.6",
"Q-Quest: Camping 101: Skinning, Zephras Isle, from Raan Wildwind@2521:41.6:44.8",
"D-Lady Anacondra, Wailing Caverns#1413:45.9:35.7",
"D-The Beast, Blackrock Spire#1428:32.8:30.4",
"D-Houndmaster Loksey, Scarlet Monastery#1420:82.6:32.4",
"T-Any Tailoring trainer",
"VALohgan Eva, Duskwood, limited stock@1431:75.7:44.7",
"QHQuest: Camping 101: Tailoring, Tirisfal Glades, from Eleanor Shackleton@1420:57.2:55.6",
"QHQuest: Camping 101: Tailoring, Durotar, from Brakk@1411:52.0:47.4",
"QHQuest: Camping 101: Tailoring, Mulgore, from Kaga Wildhoof@1412:46.2:67.2",
"QHQuest: Camping 101: Tailoring, Zephras Isle, from Raan Wildwind@2521:41.6:44.8",
"QAQuest: Camping 101: Tailoring, Dun Morogh, from Eric Brighthammer@1426:46.7:53.9",
"QAQuest: Camping 101: Tailoring, Elwynn Forest, from Sam Sarsaparilla@1429:44.9:63.3",
"QAQuest: Camping 101: Tailoring, Teldrassil, from Lyreena Duskblade@1438:57.6:56.6",
"QAQuest: Camping 101: Tailoring, Zephras Isle, from Raan Wildwind@2521:41.6:44.8",
"w-Surf Crawler (level 7-8), Durotar@1411:67.3:75.5",
"w-Bristleback Interloper (level 9-10), The Barrens@1413:36.8:39.5",
"VATharynn Bouden, Elwynn Forest, limited stock@1429:41.8:67.0",
"VHConstance Brisboise, Tirisfal Glades, limited stock@1420:52.6:55.6",
"VHBorya, Orgrimmar, limited stock@1454:63.0:51.2",
"VAValdaron, Darkshore@1439:38.1:40.6",
"VHWrahk, The Barrens, limited stock@1413:52.2:31.6",
"VADrake Lindgren, Elwynn Forest, limited stock@1429:83.2:66.7",
"VAElynna, Darnassus, limited stock@1457:64.6:21.6",
"VHMahu, Thunder Bluff, limited stock@1456:43.8:45.1",
"D-Pyrewood Tailor (level 14-15 elite), Silverpine Forest@1421:45.8:71.4",
"D-Moonrage Tailor (level 14-15 elite), Silverpine Forest@1421:46.3:72.4",
"D-Defias Looter (level 13-14), Westfall@1436:43.0:70.8",
"VHJim'bek, The Barrens, 30 Merchant's Favor@1413:49.6:29.6",
"VAMivin Shadowweave, Redridge Mountains, 30 Merchant's Favor@1433:10.0:72.8",
"w-Legion Hound (level 29-30), Ashenvale@1440:78.9:84.7",
"VAAlexandra Bolero, Stormwind City, limited stock@1453:53.2:81.6",
"VHMallen Swain, Hillsbrad Foothills, limited stock@1424:62.0:21.0",
"VHYonada, The Barrens, limited stock@1413:45.0:59.2",
"w-Murloc Tidehunter (level 18-19), Westfall@1436:27.8:74.5",
"w-Riverpaw Taskmaster (level 17-18), Westfall@1436:61.8:73.0",
"w-Gogger Geomancer (level 16-17), Desolace@1443:85.8:19.1",
"w-Venture Co. Logger (level 18-19), Stonetalon Mountains@1442:66.0:52.1",
"w-Greymist Tidehunter (level 19-20), Darkshore@1439:31.5:87.9",
"VHMillie Gregorian, Undercity, limited stock@1458:70.6:30.1",
"VASheri Zipstitch, Duskwood, limited stock@1431:75.6:45.4",
"VARann Flamespinner, Loch Modan, limited stock@1432:36.0:46.0",
"VAJennabink Powerseam, Wetlands, limited stock@1437:8.1:55.8",
"D-Hillsbrad Tailor (level 24-25), Hillsbrad Foothills@1424:35.4:43.6",
"D-Defias Renegade Mage (level 18-19), Westfall@1436:37.1:82.0",
"w-Wildthorn Venomspitter (level 24-25), Ashenvale@1440:55.8:73.7",
"w-Thistlefur Totemic (level 23-24), Ashenvale@1440:41.1:34.8",
"VADanielle Zipstitch, Duskwood, limited stock@1431:75.8:45.4",
"VHKireena, Desolace, limited stock@1443:51.0:53.4",
"D-Burning Blade Augur (level 30-31), Desolace@1443:55.9:27.4",
"D-Dark Strand Voidcaller (level 28-29), Darkshore@1439:56.2:26.4",
"Q-Quest: I Need a Tailor, Desolace, from Molkar@1443:35.6:92.0",
"D-Seeker Aqualon (level 21), Redridge Mountains@1433:46.2:59.6",
"V-Xizk Goodstitch, Stranglethorn Vale, limited stock@1434:28.7:76.9",
"w-Galak Marauder (level 26-27), The Barrens@1413:49.3:97.9",
"W-World drop: enemies around level 28 to 37. Good ones:",
"VHJun'ha, Arathi Highlands, limited stock@1417:72.8:36.6",
"VABrienna Starglow, Feralas, limited stock@1444:89.0:45.8",
"w-Mage Hunter (level 38-39), Desolace@1443:56.7:77.9",
"D-Gravelsnout Surveyor (level 29-30), Thousand Needles@1441:66.4:49.3",
"w-Darkfang Creeper (level 38-39), Dustwallow Marsh@1445:40.5:53.4",
"w-Whirlwind Ripper (level 32-34), Desolace@1443:47.8:34.5",
"D-Unstable Sentinel, City of Dalaran#1416:9.1:60.0",
"VAOutfitter Eric, Ironforge, limited stock@1455:43.0:29.2",
"D-Witherbark Troll (level 30-31), Arathi Highlands@1417:35.1:46.2",
"W-World drop: enemies around level 32 to 45. Good ones:",
"w-Grimtotem Naturalist (level 41-42), Feralas@1444:69.0:40.7",
"D-Shadowy Assassin (level 37-38), Alterac Mountains",
"D-Theramore Infiltrator (level 35-36), Dustwallow Marsh@1445:41.7:26.7",
"D-Slitherblade Sea Witch (level 35-36), Desolace@1443:30.7:11.0",
"D-Skeletal Fiend (level 24-25), Duskwood@1431:20.6:46.3",
"D-Shadowhide Darkweaver (level 25-26), Redridge Mountains@1433:80.0:49.8",
"w-Woodpaw Reaver (level 42-43), Feralas@1444:69.9:55.8",
"w-Elder Crag Coyote (level 39-40), Badlands@1418:35.0:64.3",
"w-Ridge Stalker (level 36-37), Badlands@1418:36.1:43.3",
"w-Darkmist Recluse (level 36-37), Dustwallow Marsh@1445:34.9:23.1",
"D-Bloodscalp Mystic (level 34-35), Stranglethorn Vale@1434:25.5:13.4",
"VHJim'bek, The Barrens, Friendly with Durotar Supply and Logistics, 60 Merchant's Favor@1413:49.6:29.6",
"VAMivin Shadowweave, Redridge Mountains, Friendly with Azeroth Commerce Authority, 60 Merchant's Favor@1433:10.0:72.8",
"V-Narkk, Stranglethorn Vale, limited stock@1434:28.1:74.4",
"D-Mirefin Murloc (level 35-36), Dustwallow Marsh@1445:57.2:20.5",
"D-Saltscale Oracle (level 36-37 elite), Stranglethorn Vale@1434:24.6:25.0",
"VHGhok'kah, Dustwallow Marsh, limited stock@1445:35.2:30.8",
"W-World drop: enemies around level 34 to 42. Good ones:",
"w-Skullsplitter Warrior (level 39-40), Stranglethorn Vale@1434:46.0:37.9",
"V-Vizzklick, Riverglades@2548:77.3:51.3",
"V-Vizzklick, Tanaris, limited stock@1446:51.0:27.3",
"D-Dustbelcher Mystic (level 36-37), Badlands@1418:64.7:25.6",
"w-Zanzil Naga (level 44), Stranglethorn Vale@1434:38.7:56.7",
"w-Hazzali Sandreaver (level 49-50), Tanaris@1446:53.9:72.3",
"D-Maraudine Stormer (level 39-40), Desolace@1443:29.3:55.5",
"w-Skullsplitter Hunter (level 41-42), Stranglethorn Vale@1434:45.0:44.3",
"w-Zukk'ash Tunneler (level 45-46), Feralas@1444:76.5:66.6",
"w-Dreadmaul Ogre Mage (level 46-47), Blasted Lands@1419:43.3:15.4",
"V-Cowardly Crosby, Stranglethorn Vale, limited stock@1434:27.0:82.5",
"w-Plague Lurker (level 54-55), Western Plaguelands@1422:58.8:50.5",
"Q-Quest: The Undermarket, Searing Gorge, from Nilith Lokrav@1427:41.0:75.0",
"D-Firemane Flamecaller (level 43-44 elite), Dustwallow Marsh@1445:52.8:75.4",
"D-Glassweb Spider (level 43-45), Searing Gorge@1427:63.5:50.8",
"Q-Quest: Festive Recipes, Moonglade, from Fariel Starsong, during the Lunar Festival@1450:53.8:35.3",
"D-Hatecrest Serpent Guard (level 44-45), Feralas@1444:26.1:68.7",
"w-Spitelash Battlemaster (level 53-54), Azshara@1447:70.5:87.5",
"D-Twilight Fire Guard (level 48-49 elite), Searing Gorge@1427:20.7:35.9",
"D-Vilebranch Soothsayer (level 46-47), The Hinterlands@1425:49.2:68.3",
"D-Inferno Elemental (level 47-49), Searing Gorge@1427:39.8:58.3",
"w-Northspring Harpy (level 48-49), Feralas@1444:37.4:15.6",
"D-Haldarr Trickster (level 45-47), Azshara@1447:19.2:63.9",
"D-Ice Thistle Yeti (level 55-56), Winterspring@1452:67.2:43.3",
"V-Darnall, Moonglade, limited stock@1450:51.6:33.2",
"V-Vizzklick, Tanaris@1446:51.0:27.3",
"D-Lingering Highborne (level 48-50), Azshara@1447:39.4:50.3",
"w-Timbermaw Ursa (level 51-52), Azshara@1447:44.2:24.4",
"w-Scarlet Hunter (level 52-53), Western Plaguelands@1422:38.7:56.0",
"w-Gorishi Tunneler (level 52-53), Un'Goro Crater@1449:47.9:84.1",
"D-Elder Rage Scar (level 48-49), Feralas@1444:54.5:33.9",
"D-Unseen Servant (level 55-56), Eastern Plaguelands@1423:52.4:61.6",
"w-Ragged Owlbeast (level 53-55), Winterspring@1452:44.8:38.3",
"D-Dark Summoner (level 55-56), Eastern Plaguelands@1423:52.7:60.1",
"VHJim'bek, The Barrens, Honored with Durotar Supply and Logistics, 90 Merchant's Favor@1413:49.6:29.6",
"VAMivin Shadowweave, Redridge Mountains, Honored with Azeroth Commerce Authority, 90 Merchant's Favor@1433:10.0:72.8",
"D-Overmaster Pyron (level 52 elite), Blackrock Mountain",
"D-Skeletal Terror (level 52-54), Western Plaguelands@1422:45.0:52.0",
"w-Rabid Shardtooth (level 59-60), Winterspring@1452:58.7:74.0",
"w-Wailing Spectre (level 58-60), Deadwind Pass@1430:54.5:79.6",
"D-Irontree Stomper (level 52-53), Felwood@1448:51.0:24.9",
"D-Spectral Citizen, Stratholme#1423:26.2:11.2",
"D-Suffering Highborne (level 54-55), Winterspring@1452:51.9:44.9",
"D-Dreadmaul Warlock (level 54-55), Blasted Lands@1419:48.6:45.9",
"QHQuest: Threading a Solution, Mount Hyjal, from Kal'tinzan@2482:13.6:53.0",
"D-Magister Kalendris, Dire Maul#1444:58.0:44.5",
"D-Tortured Druid (level 55-56), Silithus@1451:62.7:52.8",
"D-Plague Ravager (level 55-56), Eastern Plaguelands@1423:54.0:70.1",
"D-Dark Caster (level 56-57), Eastern Plaguelands@1423:51.6:60.2",
"D-Searing Ghoul (level 55-56), Western Plaguelands@1422:44.6:68.7",
"D-Withered Protector (level 55-56), Felwood@1448:51.6:24.9",
"w-Frostsaber (level 56-57), Winterspring@1452:54.5:17.2",
"w-Stitched Horror (level 57-58), Eastern Plaguelands@1423:27.9:21.2",
"w-Suffering Highborne (level 54-55), Winterspring@1452:51.9:44.9",
"V-Shen'dralar Provisioner, Dire Maul",
"D-Wildspawn Hellcaller, Dire Maul#1444:58.0:44.5",
"D-Found in Journal of Jandice Barov, Scholomance#1422:69.1:73.0",
"Q-Quest: Sacred Cloth, Felwood, from Meilosh@1448:65.6:2.8",
"V-Mishta, Silithus, Friendly with Cenarion Circle@1451:49.8:36.4",
"V-Mishta, Silithus, Honored with Cenarion Circle@1451:49.8:36.4",
"D-Venom Belcher, Stratholme#1423:26.2:11.2",
"D-Baroness Anastari, Stratholme#1423:26.2:11.2",
}

-- skill;name;spell;item made;sources;materials
FF.recipeData = {
["Alchemy"] = [[
1;Elixir of Minor Defense;7183;5997;1;765x1,2447x1,3371x1
1;Elixir of Minor Force;1245250;247755;1;765x1,3371x1
1;Minor Arcane Elixir;1245246;247754;1;2447x1,3371x1
15;Elixir of Minor Spirit;1250793;250344;2,3;2447x1,2449x2,3371x1
15;Elixir of Minor Strength;2329;2454;1;765x1,2449x1,3371x1
15;Minor Troll's Blood Elixir;3170;3382;1;2447x1,2449x2,3371x1
20;Mana Well;1230564;279956;4,5,6,7,8,9,10;2447x1,3371x1
25;Minor Mageblood Elixir;1250788;250339;11,12;785x2,3371x1
25;Minor Mana Potion;2331;2455;1;785x1,2447x1,3371x1
30;Minor Mender's Potion;1251741;250944;13,14;785x2,2453x1,3371x1
35;Minor Spellblasting Potion;1251729;250932;15,16;765x1,2447x1,3371x1
40;Cerulean Dye;1249630;249409;1;3371x1,249399x2
40;Minor Frenzy Potion;1251735;250938;17,18;765x1,2449x1,3371x1
40;Minor Rejuvenation Potion;2332;2456;1;785x2,2447x1,3371x1
40;Sulfuric Acid;1249633;249410;1;3371x1,249391x2
45;Minor Cleric's Elixir;1250779;250330;19,20;785x2,2453x1,3371x1
50;Elixir of Minor Agility;3230;2457;21,22,23,24;765x1,2452x1,3371x1
50;Elixir of Minor Fortitude;2334;2458;1;2447x1,2449x2,3371x1
50;Minor Discolored Healing Potion;4508;4596;25,26;730x1,2447x1,3371x1
55;Lesser Discolored Healing Potion;1244645;247239;1;730x1,2450x1,3371x1
60;Rage Potion;6617;5631;27,28,29,30;2450x1,3371x1,5635x1
60;Swiftness Potion;2335;2459;31,32,33,24;2450x1,2452x1,3371x1
65;Elixir of Lesser Spirit;1250794;250345;34,35;785x1,3355x2,3371x1
75;Lesser Mageblood Elixir;1250789;250340;34,35;3356x3,3371x1
80;Blackmouth Oil;7836;6370;1;3371x1,6358x2
80;Lesser Mender's Potion;1251742;250945;36,37;3356x2,3357x2,3372x1
85;Lesser Spellblasting Potion;1251730;250933;38,39;765x2,785x1,3371x1
90;Draught of Water Breathing;7179;5996;1;3371x1,3820x1,6370x2
90;Elixir of Giant Growth;8240;6662;40;2449x1,3371x1,6522x1
90;Elixir of Wisdom;3171;3383;1;785x1,2450x2,3371x1
90;Lesser Frenzy Potion;1251736;250939;41;2449x2,2450x1,3371x1
95;Elixir of Lesser Intellect;1250801;250353;34,35;3356x3,3372x1
95;Lesser Cleric's Elixir;1250780;250331;34,35;3356x2,3357x2,3372x1
100;Holy Protection Potion;7255;6051;42,27,43;2452x1,2453x1,3371x1
100;Swim Speed Potion;7841;6372;1;2452x1,3371x1,6370x1
110;Discolored Healing Potion;1244646;247240;1;730x1,2453x1,3372x1
110;Minor Magic Resistance Potion;3172;3384;44,45,46,47;785x3,3355x1,3371x1
115;Elixir of Spirit;1250795;250346;48;3356x1,3358x3,3372x1
120;Lesser Arcane Elixir;1250791;250342;34,35;3356x4,3372x1
120;Lesser Mana Potion;3173;3385;1;785x1,3371x1,3820x1
120;Magenta Dye;1249631;249430;1;3372x1,249424x2
120;Potion of Poison Cleansing;3174;3386;44,49,50,51;1288x1,2453x1,3372x1
125;Lesser Troll's Blood Elixir;3176;3388;1;2450x2,2453x2,3372x1
130;Elixir of Lesser Defense;3177;3389;1;3355x1,3372x1,3820x1
130;Fire Oil;7837;6371;1;3371x1,6359x2
130;Mender's Potion;1251743;250946;34,35;3372x1,3819x2,4625x2
135;Elixir of Intellect;1250802;250354;52;3358x3,3372x1
135;Shadow Protection Potion;7256;6048;53,54;3356x1,3369x1,3372x1
135;Spellblasting Potion;1251731;250934;34,35;3355x1,3369x1,3371x1
140;Elixir of Fire Power;7845;6373;1;3356x1,3372x1,6371x2
140;Elixir of Lesser Agility;2333;3390;55,56,46,57;2452x1,3355x1,3372x1
140;Fermenter;1263005;279970;58;2452x1,3356x1,3372x1
140;Frenzy Potion;1251737;250940;34,35;2450x2,3372x1,3818x2
145;Cleric's Elixir;1250781;250332;59;3372x1,3819x2,4625x2
150;Elixir of Fortitude;1250783;250334;60;3372x1,3821x4
150;Elixir of Ogre Strength;3188;3391;61,62,63,64,65,66,67;2449x1,3356x1,3372x1
150;Elixir of Strength;1250798;250349;68;3355x3,3372x1,3821x1
150;Free Action Potion;6624;5634;69,70,71,72;3372x1,3820x1,6370x2
155;Greater Discolored Healing Potion;1244647;247241;1;730x1,3356x1,3372x1
160;Mana Potion;3452;3827;1;3356x1,3372x1,3820x1
165;Elixir of Greater Spirit;1250796;250347;73,74;8831x2,8836x2,8925x1
165;Fire Protection Potion;7257;6049;75,76;3372x1,4402x1,6371x1
165;Lesser Invisibility Potion;3448;3823;1;3355x1,3372x1,3818x1
165;Shadow Oil;3449;3824;77,72,78;3369x4,3372x1,3818x4
175;Elixir of Lesser Fortitude;3450;3825;79,80,81,82;3355x1,3372x1,3821x1
175;Great Rage Potion;6618;5633;70,29,72;3356x1,3372x1,5637x1
175;Greater Mageblood Elixir;1250790;250341;73,74;8836x1,8839x2,8925x1
180;Draught of Water Walking;11447;8827;83;3357x1,3372x1,6370x1
180;Greater Mender's Potion;1251744;250947;84,85;8831x1,8836x2,8925x1
180;Troll's Blood Elixir;3451;3826;86,87,88,89;2453x1,3357x1,3372x1
185;Elixir of Agility;11449;8949;1;3372x1,3820x1,3821x1
185;Greater Spellblasting Potion;1251732;250935;90,91,92;3356x2,3372x1,3818x1
190;Elixir of Frost Power;21923;17708;93,94,95;3358x1,3372x1,3819x2
190;Frost Protection Potion;7258;6050;96,97;3372x1,3819x1,3821x1
190;Greater Frenzy Potion;1251738;250941;90,91,92;3372x1,3818x2,4625x3
190;Nature Protection Potion;7259;6052;97,98,99,100;3357x1,3372x1,3820x1
195;Draught of Detect Lesser Invisibility;3453;3828;101,102,103,87;3358x1,3372x1,3818x1
195;Draught of Predatory Senses;1250776;250327;104;3372x1,3818x2,3821x2
195;Elixir of Defense;11450;8951;1;3355x1,3372x1,3821x1
195;Greater Cleric's Elixir;1250782;250333;73,74;8831x1,8836x2,8925x1
200;Catseye Draught;12609;10592;1;3372x1,3818x1,3821x1
200;Elixir of Greater Fortitude;1250784;250335;73,74;8838x3,8925x1
200;Frost Oil;3454;3829;105;3358x4,3372x1,3819x2
205;Greater Mana Potion;11448;6149;1;3358x1,3372x1,3821x1
205;Oil of Immolation;11451;8956;1;3821x1,4625x1,8925x1
210;Goblin Rocket Fuel;11456;9061;106;3372x1,4625x1,9260x1
210;Magic Resistance Potion;11453;9036;107,108,109,87;3358x1,8831x1,8925x1
215;Draught of Greater Water Breathing;22808;18294;1;7972x1,8831x2,8925x1
215;Lesser Stoneshield Potion;4942;4623;110;3372x1,3821x1,3858x1
215;Superior Discolored Healing Potion;1244648;247242;1;730x1,8838x1,8925x1
215;Viridian Dye;1249632;249431;1;8925x1,249274x2
225;Philosopher's Stone;11459;9149;111;3575x4,4625x4,8831x4,9262x1
225;Transmute: Iron to Gold;11479;3577;111;3575x1
225;Transmute: Mithril to Truesilver;11480;6037;100;3860x1
225;Wildvine Potion;11458;9144;112,113;8153x1,8831x1,8925x1
230;Dreamless Sleep Potion;15833;12190;1;8831x3,8925x1
230;Elixir of Detect Undead;11460;9154;1;8836x1,8925x1
230;Superior Mender's Potion;1251745;250948;114;8836x1,8838x2,8925x1
235;Arcane Elixir;11461;9155;1;3821x1,8839x1,8925x1
235;Elixir of Greater Intellect;11465;9179;1;3358x1,8839x1,8925x1
235;Invisibility Potion;11464;9172;115,116,117,118;8838x1,8845x1,8925x1
235;Superior Spellblasting Potion;1251733;250936;119;3358x2,3372x1,3819x2
240;Draught of Dream Vision;11468;9197;120,121,122,123;8831x3,8925x1
240;Elixir of Greater Agility;11467;9187;1;3821x1,8838x1,8925x1
240;Gift of Arthas;11466;9088;124,125;8836x1,8839x1,8925x1
240;Superior Frenzy Potion;1251739;250942;126;4625x2,8839x3,8925x1
245;Dragonfire Potion;1251751;250953;73,74;4625x2,8925x1,13465x2
245;Elixir of Greater Strength;11472;9206;115,127,128,129;8838x1,8846x1,8925x1
245;Ghost Dye;11473;9210;98,99;4342x1,8845x2,8925x1
250;Distilled Firewater;1244421;246948;130;3372x1,3819x4,8846x1
250;Draught of Detect Demon;11478;9233;1;8846x2,8925x1
250;Elixir of Holy Power;26277;21546;131,132,133;4625x3,6371x3,8925x1
250;Elixir of Shadow Power;11476;9264;134,135;8845x2,8925x1
250;Elixir of the Phalanx;1250778;250329;136,137;8838x2,8925x1,13464x2
250;Limited Invulnerability Potion;3175;3387;115,138,139,87;8839x2,8845x1,8925x1
250;Major Discolored Healing Potion;1231583;241650;140;730x1,8925x1,13466x1
250;Potion of Demonslaying;11477;9224;141,142;8845x1,8846x1,8925x1
250;Stonescale Oil;17551;13423;1;3372x1,13422x1
255;Mighty Rage Potion;17552;13442;143;8846x2,8925x1
260;Superior Mana Potion;17553;13443;135,144;8838x1,8839x1,8925x1
265;Caustic Smog Potion;1251749;250951;136,137;3369x2,8845x2,8925x1
265;Elixir of Greater Defense;17554;13445;69,71;8838x1,8925x1,13423x2
270;Elixir of the Sages;17555;13447;145,146,147;8925x1,13463x1,13466x2
275;Elixir of Brute Force;17557;13453;148;8846x2,8925x1,13466x2
275;Elixir of Cunning;1250777;250328;136,137;8846x1,8925x1,13463x3
275;Elixir of Ferocity;1250799;250350;136,137;8845x1,8846x2,8925x1
275;Elixir of Sages;1250787;250338;136,137;8925x1,13463x3,13464x2
275;Elixir of the Whale;1250797;250348;136,137;8846x1,8925x1,13463x2
275;Potion of Venomous Blood;1251748;250950;136,137;8846x3,8925x1,13466x2
275;Transmute: Air to Fire;17559;7078;149;7082x1
275;Transmute: Arcanite;17187;12360;111;12359x1,12363x1
275;Transmute: Earth to Life;17566;12803;150,151,152,153;7076x1
275;Transmute: Earth to Water;17561;7080;154;7076x1
275;Transmute: Legionite;1317279;251290;155,156;248819x1,251291x1
275;Transmute: Life to Earth;17565;7076;157,158,121,159;12803x1
275;Transmute: Undeath to Water;17563;7080;160,121,161,162;12808x1
275;Transmute: Water to Air;17562;7082;163;7080x1
275;Transmute: Water to Undeath;17564;12808;164,165,166,159;7080x1
280;Elixir of the Mongoose;17571;13452;167,168;8925x1,13465x2,13466x2
280;Elixir of the Owl;1250786;250337;136,137;8925x1,13463x3,13465x2
280;Greater Stoneshield Potion;17570;13455;169,170,152,171;8925x1,10620x1,13423x3
280;Major Mender's Potion;1251747;250949;136,137;8838x1,8925x1,13463x2
280;Potion of Beast Culling;1251753;250955;172,173;8846x2,13466x2,18256x1
280;Potion of Elemental Siphoning;1251752;250954;136,137;3819x2,4625x2,8925x1
285;Elixir of Nature Power;1250792;250343;136,137;8838x1,8925x1,13464x3
285;Elixir of Wicked Regeneration;1250785;250336;136,137;8925x1,13463x1,13464x3
285;Greater Arcane Elixir;17573;13454;174,158,166,161;8925x1,13463x2,13465x1
285;Major Spellblasting Potion;1251734;250937;136,137;8925x1,13463x2,13465x1
285;Purification Potion;17572;13462;169,165,175,166;8925x1,13466x2,13467x2
290;Greater Arcane Protection Potion;17577;13461;176;8925x1,11176x1,13463x1
290;Greater Fire Protection Potion;17574;13457;177,178;7068x1,8925x1,13463x1
290;Greater Frost Protection Potion;17575;13456;179;7070x1,8925x1,13463x1
290;Greater Nature Protection Potion;17576;13458;180,181;7067x1,8925x1,13463x1
290;Greater Shadow Protection Potion;17578;13459;182,183;3824x1,8925x1,13463x1
290;Major Frenzy Potion;1251740;250943;184,185;8839x2,8925x1,13466x2
295;Major Mana Potion;17580;13444;163,186;8925x1,13463x2,13467x1
300;Alchemy Laboratory;1263078;279990;187;8925x1,13463x2,273125x1
300;Elixir of the Grizzly;1250800;250351;184,185;8839x1,8846x2,8925x1
300;Flask of Chromatic Resistance;17638;13513;188;8925x1,13465x6,13467x20,13468x1
300;Flask of Distilled Wisdom;17636;13511;189;8925x1,13463x20,13467x6,13468x1
300;Flask of Natural Accuracy;1293559;274273;190;13464x9,18256x1,248821x12,248822x1
300;Flask of Natural Aggression;1293560;274274;190;13465x6,18256x1,248821x18,248822x1
300;Flask of Natural Precision;1293561;274275;190;13463x9,18256x1,248822x1,248823x12
300;Flask of Natural Swiftness;1293562;274276;190;13467x6,18256x1,248822x1,248823x18
300;Flask of Petrification;17634;13506;191,165,192,162;8925x1,13423x30,13465x10,13468x1
300;Flask of Supreme Power;17637;13512;187;8925x1,13463x20,13465x6,13468x1
300;Flask of the Titans;17635;13510;193;8846x20,8925x1,13423x6,13468x1
300;Major Rejuvenation Potion;22732;18253;194,195,196;10286x1,13463x4,13464x4,18256x1
]],
["Blacksmithing"] = [[
1;Copper Bracers;2663;2853;197;2840x2
1;Copper Rod;1245287;6217;197;2840x1
1;Rough Copper Vest;12260;10421;197;2840x4
1;Rough Sharpening Stone;2660;2862;197;2835x1
1;Rough Weightstone;3115;3239;197;2835x1
15;Copper Chain Pants;2662;2852;197;2840x4
15;Copper Mace;2737;2844;197;2589x2,2840x6,2880x1
20;Copper Axe;2738;2845;197;2589x2,2840x6,2880x1
20;Copper Chain Boots;3319;3469;197;2840x8
20;Sharpening Wheel;1230171;279944;198,199,200,201,202,203,204;2835x1,2840x1
25;Copper Claymore;9983;7955;197;2318x1,2840x10,2880x2,3470x1
25;Copper Dagger;8880;7166;197;2318x1,2840x6,2880x1,3470x1
25;Copper Shortsword;2739;2847;197;2589x2,2840x6,2880x1
25;Rough Grinding Stone;3320;3470;197;2835x2
30;Copper Battle Axe;3293;3488;197;774x2,2318x2,2840x12,2880x2,3470x2
30;Copper Chain Belt;2661;2851;197;2840x6
30;Copper Chain Vest;3321;3471;205,206,207,208,209;774x1,2840x8,3470x2
35;Gemmed Copper Boots;1252229;250620;197;774x2,818x2,2318x4,2840x2
35;Gemmed Copper Gauntlets;3325;3474;21,210,22,23;774x1,818x1,2840x8
35;Glowing Copper Boots;1252231;250482;197;2318x2,2840x2,10938x4
35;Runed Copper Gauntlets;3323;3472;197;2840x8,3470x2
35;Runed Copper Pants;3324;3473;197;2320x3,2840x8,3470x3
35;Strange Copper Boots;1252230;250621;197;2318x2,2840x2,10940x4
40;Coarse Sharpening Stone;2665;2863;197;2836x1
40;Coarse Weightstone;3116;3240;197;2836x1
40;Heavy Copper Maul;7408;6214;197;2318x2,2840x12,2880x2
45;Acolyte's Chain Belt;1252265;250516;211,212;2840x12,3470x4,10940x2,249427x2
45;Crusader's Chain Belt;1252266;250517;211,212;2840x12,3470x4,10938x2,249427x2
45;Guard's Chain Belt;1252263;250514;211,212;1210x2,2840x12,3470x4,249427x2
45;Protector's Chain Belt;1252264;250515;211,212;818x2,2840x12,3470x4,249427x2
45;Runed Copper Belt;2666;2857;197;2840x10
45;Thick War Axe;3294;3489;197;2318x2,2840x10,2842x2,2880x2,3470x2
45;Veteran's Chain Belt;1252262;250513;211,212;2840x12,3470x4,5498x2,249427x2
50;Azure Skyforged Chain;1301448;277019;213;2840x6
50;Azure Skyforged Wristguards;1301446;277017;213;2840x5
50;Cloudy Skyforged Chain;1301424;276995;213;2840x6
50;Cloudy Skyforged Wristguards;1301422;276993;213;2840x5
50;Coarse Grinding Stone;3326;3478;197;2836x2
50;Rough Copper Chain Boots;1302598;277672;214,215;2840x9
55;Azure Skyforged Gauntlets;1301447;277018;213;2840x7
55;Azure Skyforged Greaves;1301450;277021;213;2840x7
55;Cloudy Skyforged Gauntlets;1301423;276994;213;2840x7
55;Cloudy Skyforged Greaves;1301426;276997;213;2840x7
55;Runed Copper Breastplate;2667;2864;216,217,218,219;1210x1,2840x12,3470x2
60;Azure Skyforged Chainmail;1301445;277016;220;2840x8,2880x1
60;Azure Skyforged Legguards;1301449;277020;220;2840x8,2880x1
60;Cloudy Skyforged Chainmail;1301421;276992;220;2840x8,2880x1
60;Cloudy Skyforged Legguards;1301425;276996;220;2840x8,2880x1
65;Runed Copper Bracers;2664;2854;197;2840x10,3470x3
70;Heavy Copper Broadsword;3292;3487;197;818x2,2319x2,2840x14,2880x2
70;Rough Bronze Boots;7817;6350;197;2841x6,3470x6
75;Silver Rod;7818;6338;197;2842x1,3470x2
75;Silver Skeleton Key;19666;15869;197;2842x1,3470x1
80;Acolyte's Chain Shirt;1252240;250491;221;2841x4,3470x2,10940x2
80;Acolyte's Gloves;1252260;250511;211,212;2841x10,3470x4,10940x3,249410x2
80;Big Bronze Knife;3491;3848;197;818x1,2319x1,2841x6,2880x4,3470x2
80;Brass Knuckles;1252351;250602;222;1210x2,2319x1,2841x6,2880x4,3470x2
80;Crusader's Chain Shirt;1252241;250492;221;2841x4,3470x2,10938x2
80;Crusader's Gloves;1252261;250512;211,212;2841x10,3470x4,10938x3,249410x2
80;Guard's Chain Shirt;1252238;250489;221;1210x2,2841x4,3470x2
80;Guard's Gloves;1252258;250509;211,212;1210x3,2841x10,3470x4,249410x2
80;Protector's Chain Shirt;1252239;250490;221;818x2,2841x4,3470x2
80;Protector's Gloves;1252259;250510;211,212;818x3,2841x10,3470x4,249410x2
80;Rough Bronze Cuirass;2670;2866;197;2841x7
80;Rough Bronze Leggings;2668;2865;197;2841x6
80;Veteran's Chain Shirt;1252237;250488;221;2841x4,3470x2,5498x2
80;Veteran's Gloves;1252257;250508;211,212;2841x10,3470x4,5498x3,249410x2
85;Acolyte's Boots;1252255;250506;211,212;2841x12,3478x2,10940x5,249427x4
85;Bronze Mace;2740;2848;197;2319x1,2841x6,2880x4
85;Crusader's Boots;1252256;250507;211,212;2841x12,3478x2,10938x5,249427x4
85;Guard's Boots;1252253;250504;211,212;1210x5,2841x12,3478x2,249427x4
85;Pearl-handled Dagger;6517;5540;197;2841x6,3466x1,3478x2,5498x2
85;Protector's Boots;1252254;250505;211,212;818x5,2841x12,3478x2,249427x4
85;Rough Bronze Shoulders;3328;3480;197;1210x1,2841x5,3478x1
85;Veteran's Boots;1252252;250503;211,212;2841x12,3478x2,5498x5,249427x4
90;Bronze Axe;2741;2849;197;2319x1,2841x7,2880x4
95;Acolyte's Chain Leggings;1252245;250496;223;2841x6,3478x2,10940x4
95;Acolyte's Silvered Chain Helm;1252280;250531;211,212;2841x15,2842x4,3478x6,10940x6,249427x4
95;Bronze Dory;1252352;250603;224;2319x1,2841x8,2880x4
95;Bronze Shortsword;2742;2850;197;2319x2,2841x5,2880x4
95;Crusader's Chain Leggings;1252246;250497;223;2841x6,3478x2,10938x4
95;Crusader's Silvered Chain Helm;1252281;250532;211,212;2841x15,2842x4,3478x6,10938x6,249427x4
95;Guard's Chain Leggings;1252243;250494;223;1210x4,2841x6,3478x2
95;Guard's Silvered Chain Helm;1252278;250529;211,212;1210x6,2841x15,2842x4,3478x6,249427x4
95;Patterned Bronze Bracers;2672;2868;197;2841x5,3478x2
95;Protector's Chain Leggings;1252244;250495;223;818x4,2841x6,3478x2
95;Protector's Silvered Chain Helm;1252279;250530;211,212;818x6,2841x15,2842x4,3478x6,249427x4
95;Veteran's Chain Leggings;1252242;250493;223;2841x6,3478x2,5498x4
95;Veteran's Silvered Chain Helm;1252277;250528;211,212;2841x15,2842x4,3478x6,5498x6,249427x4
100;Bronze Warhammer;9985;7956;197;2319x1,2841x8,3466x1
100;Deadly Bronze Poniard;3295;3490;225,226,227,46;1210x2,2319x2,2459x1,2841x4,3466x1,3478x2
100;Heavy Grinding Stone;3337;3486;197;2838x3
100;Heavy Sharpening Stone;2674;2871;197;2838x1
100;Heavy Weightstone;3117;3241;197;2838x1
100;Ironforge Breastplate;8367;6731;228;818x2,2840x16,3470x3
100;Silvered Bronze Shoulders;3330;3481;44,229,230,46;2841x8,2842x2,3478x2
100;Sterling Silver Boots;1252232;250483;231;2319x2,2840x2,2842x6,3478x2
105;Bronze Greatsword;9986;7957;197;2319x2,2841x12,3466x2
105;Heavy Bronze Mace;3296;3491;197;1206x1,1210x1,2319x2,2841x8,3466x1,3478x2
105;Silvered Bronze Boots;3331;3482;197;2841x6,2842x1,3478x2
105;Silvered Bronze Breastplate;2673;2869;225,229,232,46;1705x1,2841x10,2842x2,3478x2
105;Sterling Silver Gauntlet;1252234;250485;231;2840x2,2842x6,3478x2
105;Sterling Silver Leggings;1252233;250484;231;2840x3,2842x10,3478x3
110;Acolyte's Silvered Chain Shirt;1252270;250521;211,212;2841x20,2842x5,3478x6,10940x8,249427x6
110;Bronze Battle Axe;9987;7958;197;2319x2,2841x14,3466x1
110;Cracked Blacksmith Hammer;1317962;285279;211,212;818x1,2841x18,2842x2
110;Crusader's Silvered Chain Shirt;1252271;250522;211,212;2841x20,2842x5,3478x6,10938x8,249427x6
110;Guard's Silvered Chain Shirt;1252268;250519;211,212;1210x8,2841x20,2842x5,3478x6,249427x6
110;Protector's Silvered Chain Shirt;1252269;250520;211,212;818x8,2841x20,2842x5,3478x6,249427x6
110;Silvered Bronze Gauntlets;3333;3483;197;2841x8,2842x1,3478x2
110;Sterling Silver Shoulders;1252235;250486;231;2840x2,2842x6,3478x2
110;Veteran's Silvered Chain Shirt;1252267;250518;211,212;2841x20,2842x5,3478x6,5498x8,249427x6
115;Iridescent Hammer;6518;5541;55,233,234,57;2319x2,2841x10,3466x1,3478x2,5500x1
120;Green Iron Boots;3334;3484;55,46,81,235;1705x2,2605x1,3478x2,3575x4
120;Mighty Iron Hammer;3297;3492;236,237,46,81;1705x2,2319x2,3391x1,3466x2,3478x2,3575x6
120;Shining Silver Breastplate;2675;2870;197;1206x2,1705x2,2841x20,2842x4,5500x2
125;Acolyte's Chain Helm;1252250;250501;238;2841x8,3478x2,10940x6
125;Acolyte's Silvered Chain Leggings;1252275;250526;211,212;2841x20,2842x6,3478x8,10940x8,249427x6
125;Crusader's Chain Helm;1252251;250502;238;2841x8,3478x2,10938x6
125;Crusader's Silvered Chain Leggings;1252276;250527;211,212;2841x20,2842x6,3478x8,10938x8,249427x6
125;Golden Rod;14379;11128;197;3478x2,3577x1
125;Golden Skeleton Key;19667;15870;197;3486x1,3577x1
125;Green Iron Gauntlets;3336;3485;55,239,46,57;2605x1,3478x2,3575x4,5498x2
125;Guard's Chain Helm;1252248;250499;238;1210x6,2841x8,3478x2
125;Guard's Silvered Chain Leggings;1252273;250524;211,212;1210x8,2841x20,2842x6,3478x8,249427x6
125;Iron Buckle;8768;7071;197;3575x1
125;Iron Shield Spike;7221;6042;236,240,241,242;3478x4,3575x6
125;Protector's Chain Helm;1252249;250500;238;818x6,2841x8,3478x2
125;Protector's Silvered Chain Leggings;1252274;250525;211,212;818x8,2841x20,2842x6,3478x8,249427x6
125;Sterling Silver Breastplate;1252236;250487;58;2840x4,2842x12,3478x3
125;Veteran's Chain Helm;1252247;250498;238;2841x8,3478x2,5498x6
125;Veteran's Silvered Chain Leggings;1252272;250523;211,212;2841x20,2842x6,3478x8,5498x8,249427x6
130;Green Iron Leggings;3506;3842;197;2605x1,3486x1,3575x8
130;Iron Fists;1252353;250604;243;2842x2,3466x2,3486x1,3575x6,4234x2
130;Silvered Bronze Leggings;12259;10423;55,67,46,57;2841x12,2842x4,3478x2
130;Solid Iron Maul;3494;3851;244,245,246;2842x4,3466x2,3486x1,3575x8,4234x2
135;Barbaric Iron Breastplate;9813;7914;247;3486x4,3575x20
135;Barbaric Iron Shoulders;9811;7913;248;1210x2,3486x2,3575x8,5635x4
135;Green Iron Shoulders;3504;3840;249,250,251,252;2605x1,3486x1,3575x7
135;Hardened Iron Shortsword;3492;3849;253,254,255;1705x2,3466x2,3486x1,3575x6,4234x3
140;Anvil;1263041;279988;58;2319x2,2841x5,3478x2
140;Green Iron Bracers;3501;3835;197;2605x1,3575x6
140;Iron Counterweight;7222;6043;79,256,242,257;1705x1,3478x2,3575x4
145;Golden Iron Destroyer;3495;3852;249,258,250,259;1705x2,3466x2,3486x2,3575x10,3577x4,4234x2
145;Golden Scale Leggings;3507;3843;249,260,252,56;3486x1,3575x10,3577x2
145;Green Iron Helm;3502;3836;197;2605x1,3575x12,3864x1
145;Hard Gold Cuirass;1252282;250533;261;3486x2,3577x12,3859x3
150;Barbaric Iron Helm;9814;7915;262;3575x10,5635x2,5637x2
150;Golden Scale Shoulders;3505;3841;263,264,235,82;3486x1,3577x2,3859x6
150;Hard Gold Boots;1252283;250534;265;3486x2,3577x6,3859x2,4234x2
150;Jade Serpentblade;3493;3850;249,266,267,234;1529x2,3466x2,3486x2,3575x8,4234x3
155;Barbaric Iron Boots;9818;7916;268;818x4,3486x2,3575x12,5637x4
155;Glinting Steel Dagger;15972;12259;197;1206x1,3466x2,3859x10,4234x1,7067x1
155;Green Iron Hauberk;3508;3844;197;1206x2,1529x2,3486x4,3575x20,4255x1
155;Moonsteel Broadsword;3496;3853;269;1705x3,3466x2,3486x2,3859x8,4234x3
160;Barbaric Iron Gloves;9820;7917;270;3486x3,3575x14,5637x2
160;Golden Scale Bracers;7223;6040;197;3486x2,3859x5
160;Hard Gold Bracers;1252284;250535;271;3486x2,3577x6,3859x1
160;Massive Iron Axe;3498;3855;272,273;3466x2,3486x2,3575x14,3577x4,4234x2
160;Polished Steel Boots;3513;3846;86,274,275,87;1705x1,3486x2,3859x8,3864x1
160;Steel Spear;1252354;250605;276;3466x2,3486x4,3859x10,4234x1,7069x1
165;Edge of Winter;21913;17704;93,94,95;3829x1,3859x10,4234x2,7069x2,7070x2
165;Golden Scale Coif;3503;3837;277;3486x2,3577x2,3859x8
165;Hard Gold Leggings;1252285;250536;278;3486x2,3577x10,3859x2
165;Iron Morningstar;1252355;250606;90,91,279;3466x2,3486x2,3575x14,3864x4,4234x2
165;Searing Golden Blade;15973;12260;280,281,282,57;3577x4,3859x10,4234x2,7068x2
165;Steel Weapon Chain;7224;6041;280,283,284,285;3486x2,3859x8,4234x4
170;Golden Scale Cuirass;3511;3845;86,286,87,88;1529x2,3486x4,3577x2,3859x12
170;Hard Gold Coif;1252286;250537;287;3486x2,3577x10,3859x2
175;Azure Skyforged Helm;1301534;277048;288;3486x5,3575x18,7909x1
175;Azure Skyforged Pauldrons;1301535;277049;288;3486x3,3575x14,7909x1
175;Cloudy Skyforged Helm;1301526;277040;289;3486x5,3575x18,5498x1
175;Cloudy Skyforged Pauldrons;1301527;277041;289;3486x3,3575x14,5498x1
175;Frost Tiger Blade;3497;3854;86,87,88,103;1529x2,3466x2,3486x2,3829x1,3859x8,4234x4
175;Golden Scale Boots;3515;3847;290,291,292,293;3486x4,3577x4,3859x10,3864x1
175;Hard Gold Gauntlet;1252287;250538;90,91,279;3486x2,3577x8,3859x2
175;Hard Gold Pauldrons;1252288;250539;294;3486x2,3577x8,3859x2
175;Justicar's Gauntlet;1252319;250570;295,296;3486x4,3859x10,7079x2,249410x2,249432x4
175;Officer's Gauntlet;1252315;250566;295,296;1529x4,3486x4,3859x10,249410x2,249432x4
175;Prefect's Gauntlet;1252318;250569;295,296;3486x4,3859x10,13926x1,249410x2,249432x4
175;Sentinel's Gauntlet;1252316;250567;295,296;3486x4,3859x10,8831x4,249410x2,249432x4
175;Shadow Crescent Axe;3500;3856;86,256,87,297;3466x2,3486x3,3824x1,3859x10,3864x2,4234x3
175;Solid Grinding Stone;9920;7966;197;7912x4
175;Solid Sharpening Stone;9918;7964;197;7912x1
175;Solid Weightstone;9921;7965;197;7912x1
175;Steel Breastplate;9916;7963;197;3486x3,3859x16
175;Truesilver Rod;14380;11144;197;3486x1,6037x1
175;Truesilver Skeleton Key;19668;15871;197;6037x1,7966x1
175;Warder's Gauntlet;1252317;250568;295,296;3486x4,3859x10,7971x2,249410x2,249432x4
180;Golden Scale Gauntlets;11643;9366;298;3486x4,3577x4,3859x10,3864x1
180;Heavy Mithril Gauntlet;9928;7919;197;3860x6,4338x4
180;Heavy Mithril Shoulder;9926;7918;197;3860x8,4234x6
180;Mithril Shortsword;1252356;250607;299;1705x4,3466x2,3486x2,3860x8,4234x2
185;Heavy Mithril Axe;9993;7941;197;3860x12,3864x2,4234x4,7966x1
185;Heavy Mithril Pants;9933;7921;107,300,87,301;1705x2,3860x10
185;Mithril Plate Pants;9931;7920;197;3860x12
190;Mithril Plate Bracers;9937;7924;302,303;3860x8,3864x2
190;Mithril Shield Spike;9939;7967;304,87,301,305;3860x4,6037x2,7966x4
190;Mithril Warhammer;1252357;250608;306,307;3860x12,3864x2,4234x4,7966x1
190;Steel Plate Helm;9935;7922;197;3859x14,7966x1
195;Blue Glittering Axe;9995;7942;107,308,309,301;3860x16,4304x4,7909x2,7966x1
195;Mithril Blacksmith Hammer;1317963;285280;310,311;3577x2,3860x10,7910x1
195;Mithril Claws;1252358;250609;312;1529x1,3860x8,4234x2,7966x1
195;Mithril Claymore;1252359;250610;313;3577x6,3860x16,4234x4,7966x2
195;Ornate Mithril Gloves;9950;7927;314;3860x10,4338x6,6037x1,7966x1
195;Ornate Mithril Pants;9945;7926;315;3860x12,6037x1,7909x1,7966x1
195;Shining Mithril Breastplate;1252289;250540;316,317;3486x2,3860x8,6037x9,7971x2
195;Shining Mithril Pauldrons;1252290;250541;318;3486x2,3860x6,4304x2,6037x3
200;Inlaid Mithril Cylinder;11454;9060;319;3577x1,3860x5,6037x1
200;Justicar's Boots;1252299;250550;320;3486x4,3859x4,7079x4
200;Officer's Boots;1252295;250546;320;1529x4,3486x4,3859x4
200;Ornate Mithril Shoulders;9952;7928;321;3860x12,4304x6,6037x1
200;Prefect's Boots;1252298;250549;320;3486x4,3859x4,13926x1
200;Sentinel's Boots;1252296;250547;320;3486x4,3859x4,8831x4
200;Shining Mithril Boots;1252291;250542;322;3486x2,3860x4,4304x4,6037x3
200;Warder's Boots;1252297;250548;320;3486x4,3859x4,7971x4
200;Wicked Mithril Blade;9997;7943;323,324,325,326;3860x14,4304x2,6037x4,7966x1
205;Big Black Mace;10001;7945;197;1210x4,3860x16,4304x2,7966x1,7971x1
205;Heavy Mithril Breastplate;9959;7930;197;3860x16
205;Mithril Coif;9961;7931;197;3860x10,4338x6
210;Heavy Mithril Boots;9968;7933;197;3860x14,4304x4
210;Justicar's Pauldrons;1252329;250580;295,296;3860x12,7079x4,7966x2,11139x1,249410x4,249432x6
210;Mithril Plate Shoulders;9966;7932;327,166,301,159;3860x14,3864x4,4304x4
210;Mithril Spurs;9964;7969;115,309,328,118;3860x4,7966x3
210;Mithril Stiletto;1252360;250611;329;1210x6,3577x2,3860x16,7966x1
210;Officer's Pauldrons;1252325;250576;295,296;1529x8,3860x12,7966x2,11139x1,249410x4,249432x6
210;Prefect's Pauldrons;1252328;250579;295,296;3860x12,7966x2,11139x1,13926x1,249410x4,249432x6
210;Sentinel's Pauldrons;1252326;250577;295,296;3860x12,7966x2,8831x8,11139x1,249410x4,249432x6
210;Warder's Pauldrons;1252327;250578;295,296;3860x12,7966x2,7971x4,11139x1,249410x4,249432x6
215;Charged Mithril Battleaxe;1252361;250612;330;3860x20,4234x4,7082x6,7966x4
215;Dazzling Mithril Rapier;10005;7944;115,129,331,118;1206x2,1705x2,3860x14,4338x2,7909x1,7966x1
215;Shining Mithril Helm;1252292;250543;332;3486x2,3860x8,6037x9,7075x1
220;Heavy Mithril Helm;9970;7934;115,333,334,118;3860x14,7909x1
220;Runed Mithril Hammer;10009;7946;335,336,337,338;3860x18,4304x4,7075x2,7966x1
220;Shining Mithril Gauntlet;1252294;250545;339;3486x2,3860x5,6037x6,7909x2
220;Shining Mithril Pants;1252293;250544;340;3486x2,3860x6,6037x9,7075x1
220;Truesilver Gauntlets;9954;7938;341;3860x10,3864x3,5966x1,6037x8,7909x3,7966x2
225;Dense Grinding Stone;16639;12644;197;12365x4
225;Dense Sharpening Stone;16641;12404;197;12365x1
225;Dense Weightstone;16640;12643;197;12365x1
225;Justicar's Wristguards;1252334;250585;342,343;7079x3,7966x2,11139x1,12359x10,249410x4,249432x6
225;Officer's Wristguards;1252330;250581;342,343;1529x6,7966x2,11139x1,12359x10,249410x4,249432x6
225;Prefect's Wristguards;1252333;250584;342,343;7966x2,11139x1,12359x10,13926x1,249410x4,249432x6
225;Sentinel's Wristguards;1252331;250582;342,343;7966x2,8831x6,11139x1,12359x10,249410x4,249432x6
225;Thorium Armor;16642;12405;344,158,152,301;11188x4,12359x16,12361x1
225;Thorium Belt;16643;12406;345,346,165,152;11186x4,12359x12
225;Warder's Wristguards;1252332;250583;342,343;7966x2,7971x3,11139x1,12359x10,249410x4,249432x6
230;Ebon Shiv;10013;7947;163;3860x12,4304x2,6037x6,7910x2,7966x1
230;Orcish War Leggings;9957;7929;347;3860x12,7067x1
230;Thorium Bracers;16644;12408;348,349,158,152;11184x4,12359x12
235;Radiant Belt;16645;12416;344,151,350,351;7077x2,12359x10
235;The Shatterer;10003;7954;352;1529x5,3860x24,3864x5,4304x4,6037x6,7075x4,7966x4
240;Blessed Plate Boots;1252336;250587;353;8170x6,12359x24,12361x1
240;Blessed Plate Pauldrons;1252335;250586;354;8170x6,12359x20,12361x1
240;Dark Iron Pulverizer;15292;11608;355;7077x4,11371x18
240;Imperial Plate Belt;16647;12424;356;7909x1,8170x6,12359x22
240;Imperial Plate Shoulders;16646;12428;357;3864x2,8170x6,12359x24
240;Justicar's Sabatons;1252314;250565;342,343;7079x3,7966x3,12359x12,249410x4,249427x4,249432x4
240;Officer's Sabatons;1252310;250561;342,343;1529x6,7966x3,12359x12,249410x4,249427x4,249432x4
240;Ornate Mithril Breastplate;9972;7935;358;3860x16,6037x6,7077x1,7966x1
240;Prefect's Sabatons;1252313;250564;342,343;7966x3,12359x12,13926x1,249410x4,249427x4,249432x4
240;Sentinel's Sabatons;1252311;250562;342,343;7966x3,8831x6,12359x12,249410x4,249427x4,249432x4
240;Truesilver Breastplate;9974;7939;341;3860x12,6037x24,7910x4,7966x2,7971x4
240;Warder's Sabatons;1252312;250563;342,343;7966x3,7971x3,12359x12,249410x4,249427x4,249432x4
245;Blessed Plate Gauntlet;1252337;250588;359;12359x20,12361x2
245;Dark Iron Mail;15293;11606;360;7077x2,11371x10
245;Imperial Plate Bracers;16649;12425;361;7910x1,12359x20
245;Ornate Mithril Boots;9979;7936;362;3860x14,4304x4,6037x2,7909x1,7966x1
245;Ornate Mithril Helm;9980;7937;363;3860x16,6037x2,7966x1,7971x1
245;Phantom Blade;10007;7961;352;3823x2,3860x28,4304x2,6037x8,7081x6,7909x6,7966x4
245;Radiant Breastplate;16648;12415;345,364,165,152;7077x2,7910x1,12359x18
250;Arcanite Rod;20201;16206;197;12360x3,12644x1
250;Arcanite Skeleton Key;19669;15872;197;12360x1,12644x1
250;Blight;10011;7959;352;3860x28,4304x6,6037x10,7966x6,7972x10
250;Dark Iron Sunderer;15294;11607;365,366;7077x4,11371x26
250;Dawn's Edge;16970;12774;367;7910x4,8170x4,12359x30,12361x4,12644x2,12655x4
250;Justicar's Gloves;1252304;250555;368;7079x4,7966x4,12359x8
250;Justicar's Waistguard;1252324;250575;342,343;7079x5,7966x4,12359x16,249410x6,249432x6
250;Officer's Gloves;1252300;250551;368;1529x4,7966x4,12359x8
250;Officer's Waistguard;1252320;250571;342,343;1529x10,7966x4,12359x16,249410x6,249432x6
250;Ornate Thorium Handaxe;16969;12773;163;8170x4,12359x20,12644x2,12799x2
250;Prefect's Gloves;1252303;250554;368;7966x4,12359x8,13926x1
250;Prefect's Waistguard;1252323;250574;342,343;7966x4,12359x16,13926x1,249410x6,249432x6
250;Sentinel's Gloves;1252301;250552;368;7966x4,8831x4,12359x8
250;Sentinel's Waistguard;1252321;250572;342,343;7966x4,8831x10,12359x16,249410x6,249432x6
250;Thorium Cestus;1252363;250614;342,343;7082x4,12359x12,12644x1,249726x10,251291x6
250;Thorium Greatmace;1252362;250613;342,343;7076x4,12359x18,12644x2,249726x10,251291x4
250;Thorium Shield Spike;16651;12645;160,369,337,350;7076x2,12359x4,12644x4
250;Warder's Gloves;1252302;250553;368;7966x4,7971x4,12359x8
250;Warder's Waistguard;1252322;250573;342,343;7966x4,7971x5,12359x16,249410x6,249432x6
255;Blazing Rapier;16978;12777;370;7077x4,7078x4,12644x2,12655x10,12800x2
255;Blessed Plate Bracers;1252339;250590;371;12359x16,12361x1
255;Dark Iron Shoulders;15295;11605;360;7077x1,11371x6
255;Enchanted Battlehammer;16973;12776;372;8170x4,12359x20,12364x2,12655x6,12804x4
255;Huge Thorium Battleaxe;16971;12775;163;8170x6,12359x40,12644x6
255;Imperial Plate Gauntlets;1252338;250589;373;7910x1,12359x24
255;Thorium Boots;16652;12409;169,165,152,122;8170x8,11185x4,12359x20
255;Thorium Helm;16653;12410;169,165,166,171;7910x1,11188x4,12359x24
260;Dark Iron Plate;15296;11604;374;7077x8,11371x20
260;Demon Forged Breastplate;16667;12628;375;7910x4,12359x40,12361x4,12662x10
260;Radiant Gloves;16654;12418;169,349,165,152;7077x4,12359x18
260;Serenity;16983;12781;376;12360x2,12361x2,12364x1,12655x6,12799x2,12804x4
260;Thorium Poleaxe;1252364;250615;377;8170x4,12359x20,12803x4,249726x10,251291x6
260;Truesilver Champion;10015;7960;352;3860x30,4304x6,6037x16,7081x4,7910x6,7966x8
265;Corruption;16985;12782;378;8170x4,12359x40,12360x2,12361x2,12644x2,12662x16,12808x8
265;Dawnbringer Shoulders;16660;12625;379;7080x2,12359x20,12360x4,12364x2
265;Fiery Plate Gauntlets;16655;12631;380;7078x2,7910x4,12359x20,12655x6
265;Girdle of the Dawn;23632;19051;149;6037x6,12359x8,12811x1
265;Radiant Boots;16656;12419;169,165,175,121;7077x4,12359x14
265;Volcanic Hammer;16984;12792;381;7077x4,7910x4,8170x4,12359x30
270;Arcanite Blacksmith Hammer;1317964;285281;382,383;11371x4,12360x1,12361x1
270;Blessed Plate Belt;1252341;250592;384;7071x1,8170x6,12359x18,12361x1
270;Blessed Plate Leggings;1252340;250591;385;12359x40,12361x2
270;Bold Dirk;1252365;250616;386,387;7082x4,8170x4,12359x30,249726x10
270;Imperial Plate Boots;16657;12426;388;7909x1,7910x1,12359x34
270;Imperial Plate Helm;16658;12427;389;7910x2,12359x34
270;Radiant Circlet;16659;12417;174,158,390,391;7077x4,12359x18
275;Imperial Plate Chest;16663;12422;392;7910x2,12359x40
275;Runic Plate Boots;16665;12611;393;2842x10,12359x20,12360x2
275;Runic Plate Shoulders;16664;12610;394;3577x6,12359x20,12360x2
275;Thorium Leggings;16662;12414;169,165,175,152;11186x4,12359x26
280;Imperial Plate Leggings;16730;12429;395;7910x2,12359x44
280;Radiant Leggings;16725;12420;396,165,171,351;7077x4,12359x20
280;Runic Plate Helm;16726;12612;397;6037x2,12359x30,12360x2,12364x1
285;Clutchlord's Grips;1297141;275625;398;7076x3,12359x7,12655x5,18567x1
285;Goregasher Grips;1297138;275622;398;7078x3,12359x7,12655x5,18567x1
285;Runic Breastplate;16731;12613;399,400;7910x1,12359x40,12360x2
285;Runic Plate Leggings;16732;12614;401;7910x1,12359x40,12360x2
290;Clutchlord's Support;1297142;275626;402;7076x3,12359x11,12655x5,18567x1
290;Goregasher Support;1297139;275623;402;7078x3,12359x11,12655x5,18567x1
290;Whitesoul Helm;16724;12633;169,165,152,403;3577x6,6037x6,12359x20,12655x4,12800x2
295;Clutchlord's Stompers;1297143;275627;402;7076x3,12359x9,12655x5,18567x1
295;Goregasher Stompers;1297140;275624;402;7078x3,12359x9,12655x5,18567x1
300;Annihilator;16991;12798;404;12359x40,12360x12,12364x8,12644x2,12808x10,12810x4
300;Arcanite Champion;16990;12790;405;12360x15,12644x2,12799x4,12800x8,12810x8,12811x1
300;Arcanite Reaper;16994;12784;406;12360x20,12644x2,12810x6
300;Bagh Nakh;1252367;250618;407;7910x4,12361x4,249726x10,251290x10,251291x10
300;Breastplate of Salvation;1252350;250601;408;12359x80,12361x10,12662x20,12800x4,251290x12
300;Darkrune Breastplate;24914;20550;409;6037x10,12359x20,20520x10
300;Darkrune Gauntlets;24912;20549;409;6037x6,12359x12,12810x2,20520x6
300;Darkrune Helm;24913;20551;409;6037x8,11754x1,12359x16,20520x8
300;Enriched Thorium Breastplate;1252344;250595;410,411;7078x4,7082x4,249726x4,251290x8,251291x16
300;Enriched Thorium Helm;1252346;250597;410,411;7078x6,249726x3,251290x6,251291x10
300;Enriched Thorium Leggings;1252345;250596;410,411;7082x6,249726x3,251290x10,251291x12
300;Frostguard;16992;12797;412;7080x4,12360x18,12361x8,12644x2,12800x8,12810x4
300;Gauntlets of Glory;1292982;273945;413;12360x2,18567x1,251291x12,274030x3
300;Gloves of the Dawn;23633;19057;414;6037x10,12360x2,12811x1
300;Greaves of Glory;1292984;273947;413;12360x2,18567x1,251291x12,274030x3
300;Hammer of the Titans;16988;12796;415;7076x10,12359x50,12360x15,12809x4,12810x6
300;Handguards of Glory;1292986;273949;413;12360x2,18567x1,251291x12,274030x3
300;Heartseeker;16995;12783;416;7910x6,12360x10,12644x4,12655x10,12799x6,12800x6,12810x2
300;Justice Epaulets;1292951;273914;413;12360x2,18567x1,251291x12,274030x3
300;Justice Gauntlets;1292946;273909;413;12360x2,18567x1,251291x12,274030x3
300;Justice Gloves;1292950;273913;413;12360x2,18567x1,251291x12,274030x3
300;Justice Greaves;1292948;273911;413;12360x2,18567x1,251291x12,274030x3
300;Justice Handguards;1292954;273917;413;12360x2,18567x1,251291x12,274030x3
300;Justice Leggings;1292945;273908;413;12360x4,18567x1,251291x18,274030x5
300;Justice Legguards;1292953;273916;413;12360x4,18567x1,251291x18,274030x5
300;Justice Legplates;1292949;273912;413;12360x4,18567x1,251291x18,274030x5
300;Justice Pauldrons;1292955;273918;413;12360x2,18567x1,251291x12,274030x3
300;Justice Sabatons;1292956;273919;413;12360x2,18567x1,251291x12,274030x3
300;Justice Spaulders;1292947;273910;413;12360x2,18567x1,251291x12,274030x3
300;Justice Treads;1292952;273915;413;12360x2,18567x1,251291x12,274030x3
300;Legguards of Glory;1292985;273948;413;12360x4,18567x1,251291x18,274030x5
300;Legionite Glaive;1252368;250619;410,411;248820x4,248822x1,249726x10,251290x15,251291x6
300;Legplates of Glory;1292981;273944;413;12360x4,18567x1,251291x18,274030x5
300;Lionheart Helm;16729;12640;417;8146x40,12359x80,12360x12,12361x10,12800x4
300;Martyr's Legplates;1252349;250600;418;7078x10,13511x2,251290x12,251291x20
300;Master Forge;1263073;279955;419;8170x2,12359x5,273127x1
300;Masterwork Stormhammer;16993;12794;405;7076x6,12364x8,12655x20,12799x8,12810x4
300;Pauldrons of Glory;1292987;273950;413;12360x2,18567x1,251291x12,274030x3
300;Persuader;27830;22384;417;11371x10,12360x15,12753x2,12808x20,15417x10,20520x20
300;Sabatons of Glory;1292988;273951;413;12360x2,18567x1,251291x12,274030x3
300;Sageblade;27832;22383;417;12360x12,12810x4,13512x2,20725x2
300;Shoulders of Glory;1292983;273946;413;12360x2,18567x1,251291x12,274030x3
300;Stalwart Helm;1252348;250599;420;7910x10,7971x20,12359x80,12800x4,251290x12
300;Stormcarver;1252366;250617;407;12644x2,249726x10,251290x20
300;Stronghold Gauntlets;16741;12639;417;7076x10,12360x15,12361x4,12655x20,12799x4
]],
["Cooking"] = [[
1;Basic Campfire Kit;1229737;279981;421;4470x1
1;Brilliant Smallfish;7751;6290;422,423,424,425,426,427,428,429;6291x1
1;Charred Wolf Meat;2538;2679;421;2672x1
1;Crispy Bat Wing;15935;12224;430;2678x1,12223x1
1;Gingerbread Cookie;21143;17197;431,432,433,434,435;6889x1,17194x1
1;Herb Baked Egg;8604;6888;421;2678x1,6889x1
1;Roasted Boar Meat;2540;2681;421;769x1
1;Slitherskin Mackerel;7752;787;436,427,437,438,439,440;6303x1
10;Kaldorei Spider Kabob;6412;5472;441;5465x1
10;Spiced Wolf Meat;2539;2680;421;2672x1,2678x1
20;Scorpid Surprise;6413;5473;442;5466x1
25;Beer Basted Boar Ribs;2795;2888;443,444;2886x1,2894x1
25;Peace Tea;1249957;249865;445;159x1,2447x2
25;Skywall Souffle;1270633;263509;446;2678x1,6889x1
25;Tasty Raptor Bites;1250156;250079;447,448;2678x4,3685x1
25;Venomous Smoothie;1249963;249871;449,450;159x1,1475x1,2678x1
35;Egg Nog;21144;17198;431,432,433,434,435;1179x1,6889x1,17194x1,17196x1
35;Pincer Bites;1270635;263512;451;2675x1,2678x1
35;Roasted Kodo Meat;6414;5474;452;2678x1,5467x1
40;Smoked Bear Meat;8607;6890;453,454;3173x1
50;Boiled Clams;6499;5525;421;159x1,5503x1
50;Coyote Steak;2541;2684;421;2673x1
50;Fillet of Frenzy;6415;5476;455;2678x1,5468x1
50;Goretusk Liver Pie;2542;724;443,456;723x1,2678x1
50;Loch Frenzy Delight;7754;6316;426;2678x1,6317x1
50;Longjaw Mud Snapper;7753;4592;436,423,425,426,457,458,429,459;6289x1
50;Rainbow Fin Albacore;7827;5095;460;6361x1
50;Strider Stew;6416;5477;461,462;4536x1,5469x1
60;Blood Sausage;3371;3220;443,463;3172x1,3173x1,3174x1
60;Thistle Tea;9513;7676;464,465,466;159x1,2452x1
75;Breakfast Omelette;1250157;250080;467;2678x4,6889x1
75;Crab Cake;2544;2683;421;2674x1,2678x1
75;Twice-Spiced Raptor Slice;1250154;250077;468;2678x2,12184x1
75;Westfall Stew;2543;733;443,469;729x1,730x1,731x1
80;Crocolisk Steak;3370;3662;443,470;2678x1,2924x1
80;Dry Pork Ribs;2546;2687;421;2677x1,2678x1
80;Smoked Sagefish;25704;21072;460;2678x1,21071x1
85;Cooked Crab Claw;2545;2682;443,471;2675x1,2678x1
85;Savory Deviate Delight;8238;6657;40;2678x1,6522x1
85;Savory Whimsyfin Delight;1252566;251525;472,473,474;2678x1,251524x1
90;Clam Chowder;6501;5526;437,475;1179x1,2678x1,5503x1
90;Dig Rat Stew;6417;5478;476;5051x1
90;Journeyman Campfire;1283400;279961;477;11291x1
90;Murloc Fin Soup;3372;3663;443,478;1468x2,2692x1
100;Bristle Whisker Catfish;7755;4593;460;6308x1
100;Crispy Lizard Tail;6418;5479;461;2692x1,5470x1
100;Redridge Goulash;2547;1082;443,479;1080x1,1081x1
100;Royal Tea;1249958;249866;480;785x2,1179x1
100;Seasoned Wolf Kabob;2549;1017;443,481;1015x2,2678x1
100;Slimy Smoothie;1249964;249872;449,450;1179x1,2678x2,3174x1
110;Big Bear Steak;3397;3726;482,483,484;2692x1,3730x1
110;Gooey Spider Cake;3377;3666;443,485;2251x2,2692x1
110;Lean Venison;6419;5480;482,72;2678x4,5471x1
110;Succulent Pork Ribs;2548;2685;443,486;2677x2,2692x1
120;Crocolisk Gumbo;3373;3664;443,487;2692x1,3667x1
125;Goblin Deviled Clams;6500;5527;421;2692x1,5504x1
125;Hot Lion Chops;3398;3727;72,488,489;2692x1,3731x1
125;Lean Wolf Steak;15853;12209;483;1015x1,2678x1
125;Mrrggl Smrrthle;1249965;249873;449,450;1205x1,1468x1,2692x2
125;Root Tea;1249959;249867;490;1205x1,3357x2
130;Curiously Tasty Omelet;3376;3665;443,491,492,493;2692x1,3685x1
140;Cookie's Feast;1262978;279957;494;3713x1,12037x2,12204x1
150;Heavy Crocolisk Stew;24418;20074;495;3667x2,3713x1
150;Tasty Lion Steak;3399;3728;496;3713x1,3731x2
175;Barbecued Buzzard Wing;4094;4457;497,483,498;2692x1,3404x1
175;Bear Brisket;1250151;250074;499;2692x3,3730x2
175;Carrion Surprise;15863;12213;500,501,72,495;2692x1,12037x1
175;Giant Clam Scorcho;7213;6038;502;2692x1,4655x1
175;Giant Scrambled Eggs;1250155;250078;503;2692x4,12207x2
175;Goldthorn Tea;13028;10841;504;159x1,3821x1
175;Hot Wolf Ribs;15856;13851;483,505,506;2692x1,12203x1
175;Jungle Stew;15861;12212;507,492,72;159x1,4536x2,12202x1
175;Mithril Headed Trout;20916;8364;436,423,508,502,509,510,511,475;8365x1
175;Mystery Stew;15865;12214;512,483,513;2596x1,12037x1
175;Roast Raptor;15855;12210;514,491,507,492,72,513,495;2692x1,12184x1
175;Rockscale Cod;7828;4594;436,423,508,502,509,510,511,475;6362x1
175;Sagefish Delight;25954;21217;460;2692x1,21153x1
175;Soothing Turtle Bisque;3400;3729;515;3712x1,3713x1
180;Calcified Smoothie;1249966;249874;516,517;1708x1,2692x3,5637x1
180;Raging Raptor Ribs;1250150;250073;518;2692x3,12184x2
180;Triage Tea;1249960;249868;519;1708x1,3818x2
185;Plain Ol' Paletusk;1295834;274976;306,520;769x2,2678x1
200;Briny Seafood Stew;1295805;274971;521;730x2,2692x1,12206x1
200;Dragonbreath Chili;15906;12217;522;2692x1,4402x1,12037x1
200;Expert Campfire;1291341;279974;523;272941x1
200;Heavy Kodo Stew;15910;12215;512,501,72;159x1,3713x1,12204x2
200;Spicy Smoothie;1249967;249875;516,517;1645x1,3713x3,4402x1
200;Spider Sausage;21175;17222;421;12205x2
200;Sunny Tea;1249961;249869;524;1645x1,8838x2
225;Cooked Glossy Mightfish;18239;13927;502;3713x1,13754x1
225;Filet of Redgill;18241;13930;502;13758x1
225;Monster Omelet;15933;12218;525,526,527;3713x2,12207x1
225;Plated Armorfish;1319313;286152;528;3713x1,13890x1
225;Raptor Rouladen;1250153;250076;529;2692x4,12184x2
225;Savory Stag Sliders;1250142;250065;530;2692x3,5471x2
225;Spiced Chili Crab;15915;12216;531,500,437;2692x2,12206x1
225;Spotted Yellowtail;18238;6887;532;4603x1
225;Tender Wolf Steak;22480;18045;533,534,535,536;3713x1,12208x1
225;Undermine Clam Chowder;20626;16766;537,538;1179x1,2692x1,7974x2
240;Grilled Squid;18240;13928;532;3713x1,13755x1
240;Hot Smoked Bass;18242;13929;502;2692x2,13756x1
250;Nightfin Soup;18243;13931;532;159x1,13759x1
250;Poached Sunscale Salmon;18244;13932;532;13760x1
250;Sage's Tea;1249962;249870;539;8766x1,13465x2
250;Wicked Smoothie;1249968;249876;540,541;3713x4,8146x1,8766x1
275;Baked Salmon;18247;13935;505,506;3713x1,13889x1
275;Bat Hachee;1250144;250067;542;3713x2,12223x3
275;Bear Bruscitti;1250147;250070;543;3713x3,3730x3
275;Clam Linguine;1250158;250081;544;3713x4,7974x3
275;Flank au Poivre;1250146;250069;545;3713x3,12203x3
275;Lobster Stew;18245;13933;505,506;159x1,13888x1
275;Mightfish Steak;18246;13934;505,506;2692x1,3713x1,13893x1
275;Prehistoric Pulled Raptor;1250152;250075;546,547,548;3713x4,12184x3
275;Runn Tum Tuber Surprise;22761;18254;549;3713x1,18255x1
275;Savory Turtle Stew;1250145;250068;550;3712x3,3713x3
275;Steaming Stag Steak;1250148;250071;551,552;3713x4,5471x3
275;Sweetpaw Jam;1294014;267341;553;3713x1,249796x3
275;Swiftstrike Steak;1250149;250072;554;3713x2,12202x3
285;Smoked Desert Dumplings;24801;20452;555;3713x1,20424x1
300;Iron Oven;1263067;279982;404;159x5,3713x4,10284x10
]],
["Enchanting"] = [[
1;Dust to Motes;1245320;247786;556;10940x1
1;Enchant Bracer - Inferior Stamina;7418;0;556;
1;Enchant Bracer - Minor Deflect;7428;0;556;
1;Novice's Practice Wand;1245321;247789;556;4470x1,247786x1
1;Runed Copper Rod;7421;6218;556;6217x1,247786x1
5;Minor Wizard Oil;25124;20744;460;3371x1,10940x1,17034x1
10;Lesser Magic Wand;14293;11287;556;4470x1,10938x1
15;Enchant Chest - Inferior Stamina;7420;0;556;
20;Enchant Chest - Minor Intellect;7443;0;460,557,558,21,559,560,561;
20;Enchanted Lute;1230643;279976;562,563,564,565,566,567,568;4470x1,10940x1
40;Enchant Chest - Minor Absorption;7426;0;556;
45;Enchant Cloak - Minor Resistance;7454;0;556;
50;Enchant Bracer - Minor Stamina;7457;0;556;
60;Enchant Bracer - Minor Spirit;7766;0;216,569,570,571;
60;Enchant Chest - Lesser Stamina;7748;0;556;
70;Enchant Bracer - Minor Intellect;1248458;0;572;
70;Enchant Cloak - Minor Protection;7771;0;556;
70;Greater Magic Wand;14807;11288;556;4470x1,10938x2
80;Enchant Bracer - Minor Agility;7779;0;556;
80;Enchant Bracer - Minor Strength;7782;0;216,573,569,218;
80;Enchant Chest - Lesser Intellect;7776;0;574,575,576;
90;Enchant Bracer - Minor Healing Power;1248459;0;577;
90;Enchant Weapon - Minor Beastslayer;7786;0;216,578,579,580;
90;Enchant Weapon - Minor Striking;7788;0;556;
100;Enchant 2H Weapon - Lesser Intellect;7793;0;581,582,575,583;
100;Enchant 2H Weapon - Minor Impact;7745;0;556;
100;Runed Silver Rod;7795;6339;556;1210x1,6338x1,10938x4,10940x3
105;Enchant Shield - Minor Stamina;13378;0;556;
110;Enchant 2H Weapon - Lesser Spirit;13380;0;225,584,585,569;
110;Enchant Cloak - Minor Agility;13419;0;586,587,225,56,46,51;
115;Enchant Cloak - Lesser Protection;13421;0;556;
115;Enchant Shield - Lesser Protection;13464;0;225,588,46,51;
120;Enchant Bracer - Lesser Spirit;7859;0;225,589,46,51;
120;Enchant Chest - Stamina;7857;0;556;
125;Enchant Boots - Minor Agility;7867;0;590,583;
125;Enchant Boots - Minor Stamina;7863;0;556;
125;Enchant Cloak - Lesser Fire Resistance;7861;0;556;
130;Enchant Bracer - Lesser Stamina;13501;0;556;
130;Enchant Shield - Lesser Spirit;13485;0;556;
130;Mystic Mushroom;1248752;249396;591,592;4605x1,10939x2,10940x5,10978x1
130;Polished Driftwood Icon;1248755;249398;591,592;4470x1,10939x2,10940x3,11084x1
130;Tenets of the Silver Hand;1248754;249397;591,592;3013x5,10939x1,10940x2,11084x1
135;Enchant Cloak - Lesser Shadow Resistance;13522;0;593,67,241,594;
140;Arcane Salvager;1263056;279985;595,58;11137x2,11174x1
140;Enchant Bracer - Lesser Agility;1248460;0;596,597,598;
140;Enchant Bracer - Lesser Strength;13536;0;586,587;
140;Enchant Chest - Lesser Absorption;13538;0;556;
140;Enchant Weapon - Insight;1248757;0;591,592;
140;Enchant Weapon - Lesser Striking;13503;0;556;
140;Enchant Weapon - Recovery;1248760;0;591,592;
140;Enchant Weapon - Revelation;1248805;0;591,592;
140;Glimmering Staff;1248703;249392;591,592;10940x5,10978x2,11082x1,11084x4,11291x4,249391x3
140;Orb of Mystic Insight;1248745;249394;591,592;10940x5,10978x2,11082x2
140;Orb of Souls;1248748;249395;591,592;10978x2,11082x2,11083x2
140;Soulstaff;1248739;249393;591,592;1210x2,10978x1,11082x1,11083x6,11084x2,11291x4
145;Enchant 2H Weapon - Lesser Impact;13529;0;556;
145;Enchant Chest - Intellect;13607;0;556;
145;Enchant Gloves - Fishing;13620;0;599,600,601;
145;Enchant Gloves - Herbalism;13617;0;602,603,604,605,606;
145;Enchant Gloves - Mining;13612;0;607,608,609;
150;Enchant Bracer - Lesser Intellect;13622;0;556;
150;Enchant Chest - Minor Stats;13626;0;556;
150;Minor Mana Oil;25125;20745;460;3372x1,11083x1,17034x2
150;Runed Golden Rod;13628;11130;556;5500x1,11082x1,11083x1,11128x1
155;Enchant Cloak - Defense;13635;0;556;
155;Enchant Shield - Lesser Stamina;13631;0;556;
155;Lesser Mystic Wand;14809;11289;556;11134x1,11291x1
160;Enchant Boots - Lesser Agility;13637;0;556;
160;Enchant Chest - Greater Stamina;13640;0;556;
165;Enchant Bracer - Spirit;13642;0;556;
170;Enchant Boots - Lesser Stamina;13644;0;556;
170;Enchant Bracer - Lesser Deflection;13646;0;491,610;
170;Enchant Bracer - Stamina;13648;0;556;
175;Enchant Cloak - Fire Resistance;13657;0;556;
175;Enchant Weapon - Lesser Beastslayer;13653;0;79,81,57,611;
175;Greater Mystic Wand;14810;217287;556;11134x1,11137x1,11291x1
175;Lesser Elemental Slayer;13655;0;249,612,613,234;
180;Enchant Bracer - Strength;13661;0;556;
180;Enchant Shield - Spirit;13659;0;556;
185;Enchant Chest - Greater Intellect;13663;0;556;
185;Twisted Nether Wand;1248461;249144;614;11174x1,11176x1,11291x1
190;Enchant Boots - Lesser Spirit;13687;0;86,611,87,88;
190;Enchant Bracer - Agility;1248497;0;615;
190;Winter's Might;21931;0;93,94,95;
195;Enchant Shield - Lesser Block;13689;0;616,617,618,619;
195;Enchant Weapon - Striking;13693;0;556;
200;Enchant 2H Weapon - Impact;13695;0;556;
200;Enchant Chest - Lesser Stats;13700;0;556;
200;Enchant Gloves - Skinning;13698;0;620,621,622;
200;Lesser Wizard Oil;25126;20746;460;3372x1,11137x1,17035x2
200;Runed Truesilver Rod;13702;11145;556;7971x1,11135x1,11137x1,11144x1
205;Enchant Bracer - Lesser Healing Power;1248498;0;596,597,598;
205;Enchant Cloak - Greater Defense;13746;0;556;
205;Enchant Cloak - Resistance;13794;0;556;
210;Enchant 2H Weapon - Lesser Agility;1248510;0;623;
210;Enchant Bracer - Intellect;13822;0;556;
210;Enchant Gloves - Agility;13815;0;556;
210;Enchant Necklace - Agility;1249059;0;624,625;
210;Enchant Necklace - Deflection;1249060;0;624,625;
210;Enchant Necklace - Healing Power;1249058;0;624,625;
210;Enchant Necklace - Spell Power;1249057;0;624,625;
210;Enchant Necklace - Strength;1249019;0;624,625;
210;Enchant Shield - Stamina;13817;0;304,626,627,87;
210;Libram of Invocation;1249006;249442;624,625;2289x4,11175x3,11176x4,11178x2,249409x1,249430x2
210;Talons of Wrath;1248974;249441;624,625;11175x4,11176x6,11178x2,11291x1,249409x1,249430x2
210;Totem of Ancestral Protection;1249015;249443;624,625;11175x2,11176x2,11178x2,11291x2,249410x2,249432x4
215;Dreambough Wand;1248509;249234;628;11137x1,11174x2,11291x1
215;Enchant Boots - Stamina;13836;0;556;
215;Enchant Gloves - Advanced Mining;13841;0;629;
220;Dreamstaff;1249064;249454;624,625;11175x6,11176x8,11177x2,11178x4,11291x4,249409x2,249430x2
220;Enchant 2H Weapon - Lesser Strength;1248511;0;630;
220;Enchant Bracer - Greater Spirit;13846;0;323,631,632,633;
220;Enchant Chest - Absorption;1249071;0;624,625;
220;Enchant Chest - Superior Stamina;13858;0;556;
220;Radiant Staff;1249061;249453;624,625;11175x4,11176x6,11177x2,11178x4,11291x4,249409x2,249430x2
220;Truesilver Conduit;1249069;249455;624,625;11175x2,11176x3,11177x2,11178x3,11291x2,249409x1,249430x2
220;Twisting Essence Jar;1249070;249456;624,625;6037x4,11135x12,11175x12,249409x1,249430x2
225;Enchant Boots - Minor Speed;13890;0;556;
225;Enchant Cloak - Lesser Agility;13882;0;634,635,636;
225;Enchant Gloves - Advanced Herbalism;13868;0;637,638,639;
225;Enchant Gloves - Strength;13887;0;556;
230;Enchant Chest - Superior Intellect;13917;0;556;
230;Enchant Shield - Greater Spirit;13905;0;556;
230;Enchant Weapon - Demonslaying;13915;0;115,336,640,641;
235;Enchant Boots - Agility;13935;0;556;
235;Enchant Bracer - Deflection;13931;0;642,643;
235;Enchant Shield - Frost Resistance;13933;0;120,644,645,646;
240;Enchant 2H Weapon - Greater Impact;13937;0;556;
240;Enchant Bracer - Greater Agility;1248500;0;647;
240;Enchant Bracer - Greater Strength;13939;0;556;
245;Enchant Bracer - Greater Stamina;13945;0;115,331,648,649;
245;Enchant Chest - Stats;13941;0;556;
245;Enchant Weapon - Greater Striking;13943;0;556;
245;Lesser Eternal Wand;1248505;249232;650;11176x1,11291x1,16202x1
250;Enchant Gloves - Advanced Skinning;1248528;0;651;
250;Enchant Gloves - Minor Haste;13948;0;556;
250;Enchant Gloves - Riding Skill;13947;0;335,652,653,654;
250;Enchanted Leather;17181;12810;556;8170x1,16202x1
250;Enchanted Thorium Bar;17180;12655;556;11176x3,12359x1
250;Lesser Mana Oil;25127;20747;655;8831x1,8925x1,11176x1
255;Enchant Bracer - Greater Intellect;20008;0;656;
260;Enchant Boots - Greater Stamina;20020;0;345,657,128,165;
265;Dormant Heart of the Mountain;1249114;249473;658;7080x1,11382x1,14343x3
265;Enchant Cloak - Greater Resistance;20014;0;659;
265;Enchant Shield - Greater Stamina;20017;0;660,643;
265;Enchant Weapon - Fiery Weapon;13898;0;661;
265;Frozen Heart of the Mountain;1249107;249469;662;11382x1,12808x1,14343x3
265;Molten Heart of the Mountain;1249112;249470;663;7076x1,11382x1,14343x3
265;Smoking Heart of the Mountain;15596;11811;664;7078x1,11382x1,14343x3
270;Enchant Bracer - Superior Spirit;20009;0;348,364,158,152;
270;Enchant Gloves - Greater Agility;20012;0;167;
275;Brilliant Wand;1248650;249385;665,666;11291x1,14344x2,16203x1,16204x3
275;Enchant Boots - Spirit;20024;0;345,667,165,175;
275;Enchant Chest - Major Stamina;20026;0;668;
275;Wizard Oil;25128;20750;655;4625x2,8925x1,16204x3
280;Enchant Boots - Speed;1328948;0;665,666;
280;Enchant Shield - Superior Spirit;20016;0;669;
285;Enchant Cloak - Superior Defense;20015;0;670;
285;Icy Chill;20029;0;671;
290;Enchant 2H Weapon - Agility;27837;0;154;
290;Enchant 2H Weapon - Strength;1248668;0;672;
290;Enchant Bracer - Mana Regeneration;23801;0;149;
290;Enchant Chest - Major Intellect;20028;0;146;
290;Enchant Weapon - Agility;23800;0;407;
290;Runed Arcanite Rod;20051;16207;673;13926x1,14343x4,14344x2,16203x4,16204x10,16206x1
295;Enchant 2H Weapon - Superior Impact;20030;0;674;
295;Enchant Boots - Greater Agility;20023;0;169,675,175,152;
295;Enchant Bracer - Superior Agility;1248599;0;676;
295;Enchant Bracer - Superior Strength;20010;0;677;
295;Enchant Gloves - Greater Strength;20013;0;678;
295;Enchant Gloves - Lotus Claw;1294054;0;679;
295;Enchant Weapon - Unholy Weapon;20033;0;680;
300;Arcane Forge;1263082;279987;681;14344x2,16203x4,273128x1
300;Enchant 2H Weapon - Major Intellect;20036;0;682;
300;Enchant 2H Weapon - Major Spirit;20035;0;683;
300;Enchant 2H Weapon - Mighty Healing Power;1248636;0;684,685;
300;Enchant 2H Weapon - Mighty Spell Power;1248607;0;684,685;
300;Enchant 2H Weapon - Spellblasting;1219580;0;684,685;
300;Enchant Bracer - Greater Spellpower;1220624;0;684,685;
300;Enchant Bracer - Healing Power;23802;0;414;
300;Enchant Bracer - Superior Deflection;1248665;0;684,685;
300;Enchant Bracer - Superior Intellect;1248661;0;684,685;
300;Enchant Bracer - Superior Stamina;20011;0;396,165,171,351;
300;Enchant Chest - Greater Stats;20025;0;417;
300;Enchant Cloak - Agility;1219587;0;684,685;
300;Enchant Cloak - Greater Fire Resistance;25081;0;655;
300;Enchant Cloak - Greater Nature Resistance;25082;0;655;
300;Enchant Gloves - Arcane Power;1213626;0;684,685;
300;Enchant Gloves - Holy Power;1213622;0;684,685;
300;Enchant Gloves - Natural Power;1248645;0;684,685;
300;Enchant Gloves - Superior Strength;1248640;0;684,685;
300;Enchant Off-Hand - Excellent Spirit;1219578;0;686;
300;Enchant Off-Hand - Superior Intellect;1219577;0;686;
300;Enchant Off-Hand - Wisdom;1219579;0;684,685;
300;Enchant Shield - Critical Strike;1220623;0;686;
300;Enchant Shield - Excellent Stamina;1219581;0;686;
300;Enchant Weapon - Crusader;20034;0;687;
300;Enchant Weapon - Lifestealing;20032;0;688;
300;Enchant Weapon - Superior Striking;20031;0;689;
300;Idol of the Dream;1249128;220606;684,685;11291x4,14344x2,16203x4,16204x6,249409x2,249430x2,249431x4
300;Libram of Holy Alacrity;1249152;228175;684,685;10308x4,14344x4,16203x3,16204x4,249409x2,249430x2,249431x4
300;Libram of Infusion;1306522;279248;690,691;16203x2,16204x12,20725x1,274030x1
300;Totem of Thunder;1249154;228176;684,685;11291x4,14344x1,16203x8,16204x10,249409x2,249430x2,249431x4
]],
["Engineering"] = [[
1;Crafted Light Shot;3920;8067;692;2840x1,4357x1
1;Rough Blasting Powder;3918;4357;692;2835x1
1;Rough Dynamite;3919;4358;692;2589x1,4357x1
20;Reagent Bot;1230656;279950;693,694,695,696,697,698,699;4359x1,4361x1
25;SAF-T Dynamite;1266905;260792;700,701;2589x1,4357x2
25;SAF-T Tabs;1266893;260784;700,701;2589x1,249409x1
30;Handful of Copper Bolts;3922;4359;692;2840x1
30;Rough Copper Bomb;3923;4360;692;2589x1,2840x1,4357x2,4359x1
50;Arclight Spanner;7430;6219;692;2840x6
50;Copper Tube;3924;4361;692;2840x2,2880x1
50;Rough Boomstick;3925;4362;692;4359x1,4361x1,4399x1
55;SAF-T Copper Bomb;1266906;260793;700,701;2589x1,2840x1,4357x2,4359x1,260784x2
60;Crude Scope;3977;4405;692;774x1,4359x1,4361x1
65;Copper Modulator;3926;4363;692;2589x2,2840x1,4359x2
65;Harvester Override Signalcaster;1302161;277132;702,703;4363x2,4405x1,255007x4
75;Coarse Blasting Powder;3929;4364;692;2836x1
75;Coarse Dynamite;3931;4365;692;2589x1,4364x3
75;Crafted Heavy Shot;3930;8068;692;2840x1,4364x1
75;Mechanical Squirrel;3928;4401;704,31,560,705,706;774x2,2840x1,4359x1,4363x1
85;Satchel of Copper Bombs;1317958;285275;700,701;2318x6,4359x4,4360x20
85;Target Dummy;3932;4366;692;2592x1,2841x1,4359x2,4363x1
90;Silver Contact;3973;4404;692;2842x1
100;EZ-Thro Dynamite;8339;6714;704,216,707,578,708;2589x1,4364x3,260794x1
100;EZ-Thro Wrap;1266907;260794;700,701;2592x1,249410x1
100;Flying Tiger Goggles;3934;4368;692;818x2,2318x6
100;Practice Lock;8334;6712;692;2841x1,2880x1,4359x2
100;Small Seaforium Charge;3933;4367;704,216,573,210,709;159x1,2318x1,4363x1,4364x2
105;Bronze Tube;3938;4371;692;2841x2,2880x1
105;Deadly Blunderbuss;3936;4369;692;2319x2,4359x4,4361x2,4399x1
105;Large Copper Bomb;3937;4370;692;2840x3,4364x4,4404x1
110;Standard Scope;3978;4406;692;1206x1,4371x1
120;Lovingly Crafted Boomstick;3939;4372;710,711;1206x3,4359x2,4371x2,4400x1
120;Sandpaper;1249634;249432;692;2996x1,249425x2
120;Shadow Goggles;3940;4373;704,225,712,707,46;1210x2,2319x4
120;Small Bronze Bomb;3941;4374;692;2592x1,2841x2,4364x4,4404x1
125;9-60 Battery Pack;1293088;274048;713;3575x1,249391x1,249409x1
125;Crafted Solid Shot;3947;8069;692;2841x1,4377x1
125;Flame Deflector;3944;4376;704;4375x1,4402x1
125;Gnomish Universal Remote;9269;7506;714,711;774x1,814x2,818x1,2841x6,4375x1
125;Heavy Blasting Powder;3945;4377;692;2838x1
125;Heavy Dynamite;3946;4378;692;2592x1,4377x2
125;Small Blue Rocket;26416;21558;715;2319x1,4364x1
125;Small Green Rocket;26417;21559;715;2319x1,4364x1
125;Small Red Rocket;26418;21557;715;2319x1,4364x1
125;Whirring Bronze Gizmo;3942;4375;692;2592x1,2841x2
130;EZ-Thro Copper Bomb XL;1266908;260795;700,701;2840x3,4364x4,4404x1,260794x1
130;Goblin Rocket Boots;8895;7189;704;4234x4,9061x2,10026x1,10559x2,10560x1
130;Silver-plated Shotgun;3949;4379;692;2842x3,4371x2,4375x2,4400x1
135;Ornate Spyglass;6458;5507;692;1206x1,4363x1,4371x2,4375x2
140;Big Bronze Bomb;3950;4380;692;2841x3,4377x2,4404x1
140;Hoof-Shaped Foot Pedal;1286796;269902;90,91,716;4234x4,4382x2,4387x3,4389x1,10558x1
140;Minor Recombobulator;3952;4381;710,717;1206x1,2319x2,4371x1,4375x2
140;Repair Bot;1263034;279949;718;4234x1,4371x1,4375x2
145;Bronze Framework;3953;4382;692;2319x1,2592x1,2841x2
145;Moonsight Rifle;3954;4383;704,236,46,719,235;1705x2,4371x3,4375x3,4400x1
145;No Slip SAF-T Padding;1266909;260796;700,701;4234x1,249430x1
145;SAF-T Bronze Bomb;1266910;260797;720;2592x1,2841x2,4364x4,4404x1,260796x1
150;Aquadynamic Fish Attractor;9271;6533;692;2841x2,4364x1,6530x1
150;Blue Firework;23067;9312;714,721;4234x1,4377x1
150;Explosive Sheep;3955;4384;692;2592x2,4375x1,4377x2,4382x1
150;Gold Power Core;12584;10558;692;3577x1
150;Green Firework;23068;9313;722,723;4234x1,4377x1
150;Green Tinted Goggles;3956;4385;692;1206x2,2319x4,4368x1
150;Red Firework;23066;9318;724;4234x1,4377x1
150;SAF-T Jumbo Dynamite;1266911;260798;725;2592x1,4377x2,260796x1
155;Ice Deflector;3957;4386;726,483;3829x1,4375x1
160;Discombobulator Ray;3959;4388;727,704;1529x1,4306x2,4371x1,4375x3
160;Iron Strut;3958;4387;692;3575x2
165;Goblin Jumper Cables;9273;7148;42,590,483,728;814x2,1210x2,3575x6,4306x2,4375x2,7191x1
165;Portable Bronze Mortar;3960;4403;704,79,729,81,242;2319x4,4371x4,4377x4,4387x1
165;Satchel of Bronze Bombs;1317959;285276;730,731;2319x6,4375x1,4380x20
170;Gyrochronatom;3961;4389;692;3575x1,10558x1
175;Bright-Eye Goggles;12587;10499;249,732,234,719;3864x2,4234x6
175;Clanking Cord;1308180;280308;730,731;2319x4,4363x1,4371x2
175;Compact Harvest Reaper Kit;3963;4391;692;4234x4,4382x1,4387x2,4389x2
175;Gizmo Girdle;1308179;280307;730,731;2319x4,4375x2,4382x1
175;Gyromatic Micro-Adjustor;12590;10498;692;3859x4
175;Iron Grenade;3962;4390;692;3575x1,4306x1,4377x1
175;Large Blue Rocket;26420;21589;733;4234x1,4377x1
175;Large Green Rocket;26421;21590;733;4234x1,4377x1
175;Large Red Rocket;26422;21592;733;4234x1,4377x1
175;SAF-T Bell;1266912;260799;730,731;2841x2,249432x1
175;Shafety Sheep;1266913;260800;734;2592x2,4375x1,4377x2,4382x1,260799x1
175;Solid Blasting Powder;12585;10505;692;7912x2
175;Solid Dynamite;12586;10507;692;4306x1,10505x1
175;Whimsical Waistwrap;1308178;280306;730,731;4305x2,4375x1,4382x2
180;Accurate Scope;3979;4407;735,483;1529x1,3864x1,4371x1
185;Advanced Target Dummy;3965;4392;692;4234x4,4382x1,4387x1,4389x1
185;Craftsman's Monocle;3966;4393;704,616,87,736,737;3864x2,4234x6
185;Flash Bomb;8243;4852;738,704;4306x1,4377x1,4611x1
190;Big Iron Bomb;3967;4394;692;3575x3,4377x3,4404x1
190;Centaur Banner Deployment Device;1286792;269900;90,91,716;4234x30,4387x6,4389x2,10558x4
190;EZ-Thro Bronze Mortar;1266915;260802;739;2319x4,4371x4,4377x4,4387x1,260801x1
190;EZ-Thro Fireproof Fuse;1266914;260801;730,731;4404x1,249428x1
190;Snowmaster 9000;21940;17716;93,94,95;3829x1,3860x8,4389x4,17202x4
195;Goblin Land Mine;3968;4395;704,86,260,325,87;3575x2,4377x3,4389x1
195;Mithril Tube;12589;10559;692;3860x3
200;Bent Goggles;1308184;280311;730,731;4234x8,4389x1,5507x1
200;Dented Goggles;1308186;280313;730,731;3860x2,4389x1,5507x1
200;EZ-Thro Dynamite II;23069;18588;740,741;4306x1,10505x1,260801x1
200;EZ-Thro Grenade;1266916;260803;742;3575x1,4306x1,4377x1,260801x1
200;Floppy Goggles;1308183;280310;730,731;4339x2,4389x1,5507x1
200;Gnomish Cloaking Device;3971;4397;743;1529x2,1705x2,3864x2,4389x4,7191x1
200;Large Seaforium Charge;3972;4398;704,86,286,87,88;159x1,4234x2,10505x2
200;Mechanical Dragonling;3969;4396;744;3864x2,4382x1,4387x4,4389x4,7191x1
200;Mechanical Repair Kit;15255;11590;692;3860x1,4338x1,10505x1
200;Stuckbutton Goggles;1308185;280312;730,731;4234x8,4389x1,5507x1
200;Unstable Trigger;12591;10560;692;3860x1,4338x1,10505x1
205;Fire Goggles;12594;10500;692;3864x2,4234x4,4385x1,7068x2
205;Gnomish Shrink Ray;12899;10716;745;1529x2,3860x4,8151x4,10559x1,10560x1
205;Goblin Construction Helmet;12718;10543;746;3860x8,3864x1,7068x4
205;Goblin Mining Helmet;12717;10542;746;3860x8,3864x1,7067x4
205;Goblin Rocket Fuel Recipe;12715;10644;746;10647x1,10648x1
205;Goblin Sapper Charge;12760;10646;746;4338x1,10505x3,10560x1
205;Inlaid Mithril Cylinder Plans;12895;10713;745;10647x1,10648x1
205;Lil' Smoky;15633;11826;747;3860x2,4389x2,6037x1,7075x1,7191x1
205;Mithril Blunderbuss;12595;10508;692;3860x4,4400x1,7068x2,10559x1,10560x1
205;Pet Bombling;15628;11825;748;3860x6,4394x1,7077x1,7191x1
210;Deadly Scope;12597;10546;749,750;4304x2,7909x2,10559x1
210;Gnomish Goggles;12897;10545;745;4234x2,8151x2,10500x1,10558x2,10559x1
210;Gnomish Net-o-Matic Projector;12902;10720;745;3860x4,4337x4,10285x2,10505x2,10559x1
210;Hi-Impact Mithril Slugs;12596;10512;692;3860x1,10505x1
215;Gnomish Harm Prevention Belt;12903;10721;745;3860x4,6037x2,7387x1,7909x2,10560x1
215;Mithril Casing;12599;10561;692;3860x3
215;Mithril Frag Bomb;12603;10514;692;10505x1,10560x1,10561x1
215;SAF-T Bomb;1266918;260805;751;3575x3,4377x3,4404x1,260804x1
215;SAF-T Casing;1266917;260804;752;4234x1,10561x1
220;Catseye Ultra Goggles;12607;10501;107,309,753,301;4304x4,7909x2,10592x1
220;Mithril Heavy-bore Rifle;12614;10510;323,640,87,754;3860x6,3864x2,4400x1,10559x2,10560x1
225;Blue Rocket Cluster;26423;21571;755;4304x1,10505x1
225;Compact Critter Carrier;1266920;260807;756,757;4234x10,10558x1,10559x10,11175x2
225;Emergency Field Cloak;1266919;260806;756,757;4397x1,260804x1
225;Firework Launcher;26442;21569;758;9060x2,9061x2,10560x2,10561x1
225;Gnomish Rocket Boots;12905;10724;745;4234x4,4389x4,10026x1,10505x8,10559x2
225;Green Rocket Cluster;26424;21574;755;4304x1,10505x1
225;Parachute Cloak;12616;10518;107,759,87,301;4339x4,10285x2,10505x4,10560x1
225;Red Rocket Cluster;26425;21576;755;4304x1,10505x1
225;Spellpower Goggles Xtreme;12615;10502;760,87,301,331;4304x4,7910x2
230;Deepdive Helmet;12617;10506;761;774x4,818x4,3860x8,6037x1,10561x1
230;Gnomish Battle Chicken;12906;10725;745;1529x2,3860x6,6037x6,9060x2,10558x1,10561x1
230;Goblin Bomb Dispenser;12755;10587;746;4407x2,6037x6,10505x4,10560x1,10561x2
230;Rose Colored Goggles;12618;10503;692;4304x6,7910x2
230;Satchel of Iron Bombs;1317960;285277;756,757;4304x6,4389x1,4394x20
235;Gnomish Mind Control Cap;12907;10726;745;3860x10,4338x4,6037x4,7910x2,10558x1
235;Hi-Explosive Bomb;12619;10562;692;10505x2,10560x1,10561x2
235;The Big One;12754;10586;746;9061x1,10507x6,10560x1,10561x1
240;EZ-Thro Tru-Trigger;1266921;260808;762;6037x1,249431x1
240;Gnomish Death Ray;12759;10645;745;7972x4,9060x1,10559x2,10560x1,12808x1
240;Goblin Dragon Gun;12908;10727;746;3860x6,6037x6,9061x4,10559x2,10560x1
240;Sniper Scope;12620;10548;327,152,645,338;6037x2,7910x1,10559x1
240;Tru-Trigger Frag Bomb;1266922;260809;763;10505x1,10560x1,10561x1,260808x1
245;Goblin Rocket Helmet;12758;10588;746;3860x4,9061x4,10543x1,10560x1
245;Green Lens;12622;10504;692;1529x3,4304x8,7909x3,8153x2,10286x2
245;Mithril Gyro-Shot;12621;10513;692;3860x2,10505x2
250;Dense Blasting Powder;19788;15992;692;12365x2
250;Dense Dynamite;23070;18641;692;14047x3,15992x2
250;Gnomish Army Knife;1266924;260811;756,757;10558x1,10561x1,15994x2
250;Mithril Mechanical Dragonling;12624;10576;764;3860x14,6037x4,7077x4,7910x2,9060x2,9061x2
250;SAF-T Disposable Parachute;1266923;260810;756,757;10518x1,260804x1
250;Salt Shaker;19567;15846;692;10558x1,10560x4,10561x1,12359x6
250;Snake Burst Firework;23507;19026;765;8150x1,14047x2,15992x2
260;Gyrofreeze Ice Reflector;23077;18634;766;3829x2,7078x4,12361x2,13467x4,15994x6,18631x2
260;Thorium Grenade;19790;15993;714,724;12359x3,14047x3,15992x3,15994x1
260;Thorium Rifle;19792;15995;345,767,165,152;10546x1,10559x2,10561x2,12359x4,15994x2
260;Thorium Widget;19791;15994;714,724;12359x3,14047x1
260;Truesilver Transformer;23071;18631;735;6037x2,7067x2,7069x1
260;Unsanctified Grenade;1317270;284869;768;12359x1,14047x2,15992x3,18631x1
260;World Enlarger;23129;18660;769;3864x1,10558x1,10560x1,10561x1,15994x2
265;Gnomish Alarm-o-Bot;23096;18645;769;7191x1,7910x1,8170x4,12359x4,15994x2
265;Goblin Jumper Cables XL;23078;18587;770;7191x2,7910x2,14227x2,15994x2,18631x2
265;Lifelike Mechanical Toad;19793;15996;771,165,121,153;8170x1,10558x1,12803x1,15994x4
270;Spellpower Goggles Xtreme Plus;19794;15999;772;7910x4,10502x1,12810x2,14047x8
275;Cluster Launcher;26443;21570;773;9060x3,9061x3,10561x1,18631x1
275;Dark Iron Rifle;19796;16004;774;8170x4,10546x2,11371x6,12361x2,12799x2,16000x2
275;Large Blue Rocket Cluster;26426;21714;775;8170x1,15992x1
275;Large Green Rocket Cluster;26427;21716;775;8170x1,15992x1
275;Large Red Rocket Cluster;26428;21718;775;8170x1,15992x1
275;Loot-A-Rang;1266925;260812;756,757;12359x5,16203x5
275;Major Recombobulator;23079;18637;776;14047x2,16000x2,18631x1
275;Masterwork Target Dummy;19814;16023;777,766;6037x1,8170x2,10561x1,14047x4,15994x2,16000x1
275;Powerful Seaforium Charge;23080;18594;766;159x1,8170x2,15992x3,15994x2
275;SAF-T Clever Dynamite;1266927;260814;778;14047x3,15992x2,260813x1
275;SAF-T Tube;1266926;260813;779;12359x1,249726x1
275;Steam Tonk Controller;28327;22728;780,781;10558x1,10561x1,15994x2
275;Thorium Tube;19795;16000;777,766;12359x6
285;Dark Iron Bomb;19799;16005;769;11371x1,14047x3,15992x3,15994x2
285;Delicate Arcanite Converter;19815;16006;766;12360x1,14227x1
285;Dimensional Ripper - Everlook;23486;18984;782;3860x10,7077x4,7910x2,10586x1,18631x1
285;EZ-Thro Shell;1266928;260815;677;12359x2,249429x1
285;EZ-Thro Thorium Grenade;1266929;260816;783;12359x3,14047x3,15992x3,15994x1,260815x1
285;Satchel of Dark Iron Bombs;1317961;285278;756,757;8170x6,10560x1,16005x20
285;Thorium Shells;19800;15997;169,165,152,171;12359x2,15992x1
285;Ultrasafe Transporter - Gadgetzan;23489;18986;784;3860x12,7075x4,7079x2,7909x4,9060x1,18631x2
290;Hyper-Radiant Flame Reflector;23081;18638;785;7080x6,7910x4,11371x4,12800x2,18631x3
290;Master Engineer's Goggles;19825;16008;786;10500x1,12364x2,12810x4
290;Voice Amplification Modulator;19819;16009;787;10558x1,12799x1,15994x1,16006x2
300;Anarchist's Workbench;1263083;279989;788;15994x2,273129x1
300;Arcane Bomb;19831;16040;789,165,153,162;12359x3,14047x1,16006x1
300;Arcanite Dragonling;19830;16022;176;10558x4,10576x1,12655x10,12810x6,15994x6,16006x8
300;Dimensional Transporter - Mt. Hyjal;1266936;260823;386,790;3860x10,7075x4,7082x4,18631x1,251290x2
300;EZ and SAF Field Transporter: Mt. Hyjal;1266934;260821;791;260813x1,260815x1,260823x1
300;EZ-Thro Dark Bomb;1266930;260817;792;11371x1,14047x3,15992x3,15994x2,260815x1
300;EZ-Thro Field Transporter: Gadgetzan;1266932;260819;672;18986x1,260815x1
300;EZ-Thro Mana Bomb;1266931;260818;793;12359x3,14047x1,16006x1,260815x1
300;Field Repair Bot 74A;22704;18232;360;7067x2,7068x1,7191x1,8170x4,12359x12
300;Flawless Arcanite Rifle;19833;16007;794;7076x2,7078x2,12360x10,12800x2,12810x2,16000x2
300;Force Reactive Disk;22797;18168;194,795,796;7076x8,7082x8,12360x6,12803x12,16006x2
300;Gnomish Poultryizer;1266937;260824;797,798;14344x2,16204x10,249726x2,251290x2
300;SAF-T Emergency Ripper: Everlook;1266933;260820;787;18984x1,260813x2
300;Stealthman 52;1266940;260827;797,798;15992x2,15994x2,16204x2
300;Swiftfeather Arrow;1293849;274387;799;7069x1,17056x5,251291x8
300;Swiftstrike Shot;1293850;274388;799;7067x1,12365x8,251291x8
300;Ultra-Flash Shadow Reflector;23082;18639;787;11371x8,12799x2,12800x2,12803x6,12808x4,18631x4
300;Ultralight Goblin Glider;1266938;260825;797,798;12359x6,249429x8,249431x2,249726x2
300;Ultrasafe Rechargeable Battery;1266935;260822;797,798;3860x1,12359x2,248822x1,249410x2,249426x1,249431x1
320;Tranquil Mechanical Yeti;26011;21277;800;7079x2,10558x1,15407x1,15994x4,18631x2
]],
["First Aid"] = [[
1;Linen Bandage;3275;1251;801;2589x1
1;Minor Healing Potion;1244431;118;801;2447x1,2678x1,3371x1
20;First Aid Kit;1230117;279968;802,803,804,805,806,807,808;159x1,1251x3
40;Heavy Linen Bandage;3276;2581;801;2589x2
55;Lesser Healing Potion;1244432;858;801;2450x1,2678x2,3371x1
80;Anti-Venom;7934;6452;801;1475x1
80;Wool Bandage;3277;3530;801;2592x1
90;Simple Poultice;1259342;255716;801;2678x1,2723x1,3174x1
110;Healing Potion;1244433;929;801;2453x1,2692x1,3372x1
115;Heavy Wool Bandage;3278;3531;801;2592x2
120;Woolen Tourniquet;1259347;255720;801;2321x2,2592x2
130;Strong Anti-Venom;7935;6453;55,67,809,46;1288x1
140;Clever Poultice;1259343;255717;810;1468x1,2686x1,3713x1
140;Toxin Study;1262996;279940;811;4470x2,6452x1,8544x2
150;Silk Bandage;7928;6450;801;4306x1
155;Greater Healing Potion;1244434;1710;812;2692x3,3357x1,3372x1
180;Heavy Silk Bandage;7929;6451;813,814;4306x2
200;Leather Tourniquet;1259348;255721;815;4291x2,4304x2
210;Mageweave Bandage;10840;8544;813,814;4338x1
210;Superior Poultice;1259344;255718;816;2596x1,2692x1,7070x1
215;Potent Anti-Venom;1259341;255715;817;255645x1
215;Superior Healing Potion;1244435;3928;818;3713x1,8838x1,8925x1
240;Heavy Mageweave Bandage;10841;8545;801;4338x2
260;Runecloth Bandage;18629;14529;801;14047x1
265;Surgical Tourniquet;1259349;255722;819;8170x2,8343x2,14047x2
275;Major Healing Potion;1244436;13446;386,820;3713x3,8925x1,13464x1
280;Powerful Poultice;1259345;255719;821;2594x1,2692x1,7080x1
290;Heavy Runecloth Bandage;18630;14530;801;14047x2
300;Plague Doctor's Laboratory;1263001;279951;822;4470x2,6453x2,14530x5
300;Powerful Anti-Venom;23787;19440;149;19441x1
]],
["Fishing"] = [[
20;Fish Bowl;1229745;279967;823,824,825,826,827,828,829;3371x1,6291x1
140;Fishing Rack;1262990;279965;830;4470x2,8365x2,8925x1
300;Fishing Hut;1262998;279966;831;4470x5,14048x2,273295x1
]],
["Herbalism"] = [[
20;Incense Candle;1229705;279962;832,833,834,835,836,837,838;765x1,2447x1
140;Greenhouse;1262980;279964;839;4470x2,8831x1,8836x1
300;Seed Hybridizer;1263070;279947;840;8925x1,13465x4,14047x2
]],
["Leatherworking"] = [[
1;Handstitched Leather Boots;2149;2302;841;2318x2,2320x1
1;Handstitched Leather Bracers;9059;7277;841;2318x2,2320x3
1;Handstitched Leather Cloak;9058;7276;841;2318x2,2320x1
1;Handstitched Leather Vest;7126;5957;841;2318x3,2320x1
1;Light Armor Kit;2152;2304;841;2318x1
1;Light Leather;2881;2318;841;2934x3
15;Handstitched Leather Pants;2153;2303;841;2318x4,2320x1
20;Camp Tent;1229432;279978;842,843,844,845,846,847,848;2318x5
25;Handstitched Leather Belt;3753;4237;841;2318x6,2320x1
25;Light Leather Quiver;9060;7278;841;2318x4,2320x2
25;Small Leather Ammo Pouch;9062;7279;841;2318x3,2320x4
30;Cured Light Hide;3816;4231;841;783x1,4289x1
30;Light Leather Reagent Bag;1302604;277715;849,850;2318x8,2320x3,4231x1
30;Rugged Leather Pants;9064;7280;21,570,210,24;2318x5,2320x5
35;Black Whelp Slippers;1255146;252424;851;2318x12,4231x2,7286x2
35;Dark Leather Boots;1255145;252425;851;2318x24,4231x2,4340x1
35;Embossed Leather Vest;2160;2300;841;2318x8,2320x4
35;Kodo Hide Bag;5244;5081;852;2318x4,2320x1,5082x3
35;Moonglow Boots;1255143;252427;851;2318x12,4231x2,5498x1
35;Murloc Scale Shoes;1255144;252426;851;2318x12,4231x2,5784x4
40;Embossed Leather Cloak;2162;2310;841;2318x5,2320x2
40;Embossed Leather Gloves;3756;4239;841;2318x3,2320x2
40;White Leather Jerkin;2163;2311;31,570,560,853;2318x8,2320x2,2324x1
45;Light Leather Bracers;9065;7281;841;2318x6,2320x4
50;Azure Gustwoven Belt;1301454;277025;213;2318x5,2320x3
50;Azure Gustwoven Bracers;1301452;277023;213;2318x4,2320x3
50;Azure Windraveled Armguards;1301458;277029;213;2318x4,2320x3
50;Azure Windraveled Strap;1301460;277031;213;2318x5,2320x3
50;Cloudy Gustwoven Belt;1301430;277001;213;2318x5,2320x3
50;Cloudy Gustwoven Bracers;1301428;276999;213;2318x4,2320x3
50;Cloudy Windraveled Armguards;1301434;277005;213;2318x4,2320x3
50;Cloudy Windraveled Strap;1301436;277007;213;2318x5,2320x3
50;Embossed Leather Boots;2161;2309;841;2318x8,2320x5
50;Embossed Leather Pants;3759;4242;841;2318x6,2320x2,4231x1
50;Fine Leather Cloak;2159;2308;841;2318x10,2321x2
50;Fine Leather Gloves;2164;2312;31,854,855,856;2318x4,2320x2,4231x1
55;Azure Gustwoven Boots;1301456;277027;213;2318x6,2320x3
55;Azure Gustwoven Gloves;1301453;277024;213;2318x6,2320x4
55;Azure Windraveled Footwraps;1301462;277033;213;2318x6,2320x3
55;Azure Windraveled Mitts;1301459;277030;213;2318x6,2320x4
55;Cloudy Gustwoven Boots;1301432;277003;213;2318x6,2320x3
55;Cloudy Gustwoven Gloves;1301429;277000;213;2318x6,2320x4
55;Cloudy Windraveled Footwraps;1301438;277009;213;2318x6,2320x3
55;Cloudy Windraveled Mitts;1301435;277006;213;2318x6,2320x4
55;Fine Leather Belt;3763;4246;841;2318x6,2320x2
60;Azure Gustwoven Harness;1301451;277022;220;2318x7,2320x2,4231x1
60;Azure Gustwoven Trousers;1301455;277026;220;2318x7,2320x2
60;Azure Windraveled Jerkin;1301457;277028;220;2318x7,2320x2,4231x1
60;Azure Windraveled Pants;1301461;277032;220;2318x7,2320x2
60;Brawler's Leather Belt;1255142;252428;857,858;1210x1,2318x10,2320x1,4231x2,249427x2
60;Cloudy Gustwoven Harness;1301427;276998;220;2318x7,2320x2,4231x1
60;Cloudy Gustwoven Trousers;1301431;277002;220;2318x7,2320x2
60;Cloudy Windraveled Jerkin;1301433;277004;220;2318x7,2320x2,4231x1
60;Cloudy Windraveled Pants;1301437;277008;220;2318x7,2320x2
60;Defender's Leather Belt;1255140;252430;857,858;2318x10,2320x1,2458x1,4231x2,249427x2
60;Fine Leather Tunic;3761;4243;841;2318x6,2320x4,4231x3
60;Stormrider's Leather Belt;1255138;252432;857,858;2318x10,2320x1,4231x2,249409x1,249427x2
60;Totemic Leather Belt;1255139;252431;857,858;2318x10,2320x1,4231x2,249410x1,249427x2
60;Trapper's Leather Belt;1255141;252429;857,858;2318x10,2320x1,4231x2,6470x1,249427x2
60;Wisdom's Leather Belt;1255137;252433;857,858;2318x10,2320x1,4231x2,5498x1,249427x2
65;Deviate Scale Cloak;7953;6466;859;2321x1,4231x1,6470x8
65;Fine Leather Boots;2158;2307;31,210,570,561;2318x7,2320x2
65;Moonglow Vest;8322;6709;860;2318x6,2320x4,4231x1,5498x1
65;Murloc Scale Belt;6702;5780;861,862,863;2318x6,2321x1,5784x8
70;Light Leather Pants;9068;7282;841;2318x10,2321x1,4231x1
70;Murloc Scale Breastplate;6703;5781;861,862,863,864;2318x8,2321x1,4231x1,5784x12
75;Black Whelp Cloak;9070;7283;865;2319x4,2321x1,7286x12
75;Black Whelp Tunic;24940;20575;866,473;2319x8,2321x2,4231x1,7286x8
75;Brawler's Leather Armor;1255136;252490;221;1210x1,2318x16,4231x2
75;Brawler's Leather Gloves;1255130;252494;857,858;1210x2,2318x12,2321x1,4231x3,249427x2
75;Cured Medium Hide;3817;4233;841;4232x1,4289x1
75;Dark Leather Boots;2167;2315;841;2319x4,2321x2,4340x1
75;Dark Leather Tunic;2169;2317;216,712,867,23;2319x6,2321x1,4340x1
75;Defender's Leather Armor;1255134;252434;221;2318x16,2458x1,4231x2
75;Defender's Leather Gloves;1255128;252496;857,858;2318x12,2321x1,2458x2,4231x3,249427x2
75;Hillman's Leather Vest;3762;4244;216,22,868,580;2320x2,4231x2,4243x1
75;Medium Armor Kit;2165;2313;841;2319x4,2320x1
75;Medium Leather;20648;2319;841;2318x4
75;Stormrider's Leather Armor;1255132;252492;221;2318x16,4231x2,249409x1
75;Stormrider's Leather Gloves;1255126;252498;857,858;2318x12,2321x1,4231x3,249409x1,249427x2
75;Totemic Leather Armor;1255133;252435;221;2318x16,4231x2,249410x1
75;Totemic Leather Gloves;1255127;252497;857,858;2318x12,2321x1,4231x3,249410x1,249427x2
75;Trapper's Leather Armor;1255135;252491;221;2318x16,4231x2,6470x1
75;Trapper's Leather Gloves;1255129;252495;857,858;2318x12,2321x1,4231x3,6470x2,249427x2
75;Wisdom's Leather Armor;1255131;252493;221;2318x16,4231x2,5498x1
75;Wisdom's Leather Gloves;1255125;252499;857,858;2318x12,2321x1,4231x3,5498x2,249427x2
80;Deviate Scale Gloves;7954;6467;859;2321x2,6470x6,6471x2
80;Fine Leather Pants;7133;5958;44,712,869,46;2319x8,2321x1,2997x1
80;Forceful Medium Armor Kit;1255123;252437;460,870;2313x1,2454x2,10940x2
80;Mystic Medium Armor Kit;1255124;252436;460,870;2313x1,2455x2,10940x2
85;Brawler's Leather Boots;1255121;252439;857,858;1210x3,2318x14,2321x1,4231x4,249427x3
85;Dark Leather Cloak;2168;2316;841;2319x8,2321x1,4340x1
85;Defender's Leather Boots;1255119;252441;857,858;2318x14,2321x1,2458x3,4231x4,249427x3
85;Stormrider's Leather Boots;1255117;252443;857,858;2318x14,2321x1,4231x4,249409x1,249427x3
85;Totemic Leather Boots;1255118;252442;857,858;2318x14,2321x1,4231x4,249410x2,249427x3
85;Trapper's Leather Boots;1255120;252440;857,858;2318x14,2321x1,4231x4,6470x3,249427x3
85;Wisdom's Leather Boots;1255116;252444;857;2318x14,2321x1,4231x4,5498x3,249427x3
90;Dark Leather Pants;7135;5961;841;2319x12,2321x1,4340x1
90;Deviate Scale Belt;7955;6468;871;2321x2,6470x10,6471x10
95;Dark Leather Gloves;3765;4248;55,46,81,57;2312x1,2321x1,4233x1,4340x1
95;Hillman's Belt;3767;4250;225,589,872,46;2319x8,2321x2,3383x1
95;Nimble Leather Gloves;9074;7285;841;2319x6,2321x1,2457x1
95;Red Whelp Gloves;9072;7284;873;2319x4,2321x1,7287x6
95;Toughened Leather Armor;2166;2314;841;2319x10,2321x2,4231x2
100;Brawler's Leather Hood;1255109;252504;857,858;1210x4,2319x8,2321x2,4233x2,249427x4
100;Brawler's Leather Pants;1255115;252500;223;1210x2,2319x8,4231x4
100;Dark Leather Belt;3766;4249;841;2321x2,4233x1,4246x1,4340x1
100;Defender's Leather Hood;1255107;252447;857,858;2319x8,2321x2,2458x4,4233x2,249427x4
100;Defender's Leather Pants;1255113;252445;223;2319x8,2458x2,4231x4
100;Fletcher's Gloves;9145;7348;841;2319x8,2321x2,5116x4
100;Stormrider's Leather Hood;1255105;252506;857,858;2319x8,2321x2,4233x2,249409x1,249427x4
100;Stormrider's Leather Pants;1255111;252502;223;2319x8,4231x4,249409x1
100;Totemic Leather Hood;1255106;252448;857,858;2319x8,2321x2,4233x2,249410x2,249427x4
100;Totemic Leather Pants;1255112;252446;223;2319x8,4231x4,249410x2
100;Trapper's Leather Hood;1255108;252505;857,858;2319x8,2321x2,4233x2,6470x4,249427x4
100;Trapper's Leather Pants;1255114;252501;223;2319x8,4231x4,6470x2
100;Wisdom's Leather Hood;1255104;252507;857,858;2319x8,2321x2,4233x2,5498x4,249427x4
100;Wisdom's Leather Pants;1255110;252503;223;2319x8,4231x4,5498x2
105;Hillman's Shoulders;3768;4251;841;2319x4,2321x1,4233x1
110;Brawler's Leather Tunic;1255102;252508;857,858;1210x6,2319x10,2321x3,4233x3,249427x6
110;Defender's Leather Tunic;1255100;252450;857,858;2319x10,2321x3,2458x6,4233x3,249427x6
110;Earthen Leather Shoulders;9147;7352;590;2319x6,2321x2,7067x1
110;Herbalist's Gloves;9146;7349;874;2319x8,2321x2,3356x4
110;Hillman's Leather Boots;1255103;252449;231;2319x6,2321x1,4233x1
110;Stormrider's Leather Tunic;1255098;252510;857,858;2319x10,2321x3,4233x3,249409x1,249427x6
110;Totemic Leather Tunic;1255099;252451;857,858;2319x10,2321x3,4233x3,249410x3,249427x6
110;Toughened Leather Gloves;3770;4253;841;2319x4,2321x2,3182x2,3389x2,4233x2
110;Trapper's Leather Tunic;1255101;252509;857,858;2319x10,2321x3,4233x3,6470x6,249427x6
110;Wisdom's Leather Tunic;1255097;252511;857,858;2319x10,2321x3,4233x3,5498x6,249427x6
115;Dark Leather Shoulders;3769;4252;55,81,46,235;2319x12,2321x2,3390x1,4340x1
115;Pilferer's Gloves;9148;7358;55,46,81,57;2319x10,2321x2,5373x2
120;Heavy Earthen Gloves;9149;7359;55,264,233,46;2319x12,2321x2,2997x2,7067x2
120;Hillman's Leather Gloves;3764;4247;841;2319x14,2321x4
125;Barbaric Gloves;3771;4254;55,875,46,81;2321x1,4234x6,5637x2
125;Brawler's Leather Helm;1255093;252512;238;1210x3,2319x12,4233x2
125;Brawler's Leather Legguards;1255087;252516;857,858;1210x8,2319x12,2321x3,4233x4,249427x8
125;Cured Heavy Hide;3818;4236;841;4235x1,4289x3
125;Defender's Leather Helm;1255091;252455;238;2319x12,2458x3,4233x2
125;Defender's Leather Kilt;1255085;252457;857,858;2319x12,2321x3,2458x8,4233x4,249427x8
125;Heavy Armor Kit;3780;4265;841;2321x1,4234x5
125;Heavy Leather;20649;4234;841;2319x5
125;Heavy Leather Ammo Pouch;9194;7372;841;2321x2,4234x8
125;Heavy Leather Ball;23190;18662;876,877;2321x1,4234x2
125;Heavy Quiver;9193;7371;841;2321x2,4234x8
125;Hillman's Cloak;3760;3719;841;2321x2,4234x5
125;Stormrider's Leather Helm;1255089;252514;238;2319x12,4233x2,249409x1
125;Stormrider's Leather Kilt;1255083;252518;857,858;2319x12,2321x3,4233x4,249409x1,249427x8
125;Tanning Rack;1263031;279941;878;2319x5,2321x3,4470x2
125;Totemic Leather Helm;1255090;252456;238;2319x12,4233x2,249410x3
125;Totemic Leather Leggings;1255084;252458;857,858;2319x12,2321x3,4233x4,249410x4,249427x8
125;Trapper's Leather Helm;1255092;252513;238;2319x12,4233x2,6470x3
125;Trapper's Leather Legguards;1255086;252517;857,858;2319x12,2321x3,4233x4,6470x8,249427x8
125;Wisdom's Leather Helm;1255088;252515;238;2319x12,4233x2,5498x3
125;Wisdom's Leather Leggings;1255082;252519;857,858;2319x12,2321x3,4233x4,5498x8,249427x8
130;Barbaric Bracers;23399;18948;879,880;4234x8,4236x2,4461x1,5498x4,5637x4
130;Green Leather Armor;3772;4255;881,873,72;2321x4,2605x2,4234x9
135;Forceful Heavy Armor Kit;1255095;252453;849,882;4265x1,6662x2,11083x2
135;Green Leather Belt;3774;4257;841;2321x1,2605x1,4234x5,4236x1,7071x1
135;Guardian Pants;7147;5962;841;2321x2,4234x12,4305x2
135;Mystic Heavy Armor Kit;1255096;252452;849,882;3385x2,4265x1,11083x2
140;Dusky Leather Leggings;9195;7373;249,883,234,57;2321x2,2325x1,4234x10
140;Raptor Hide Belt;4097;4456;884;2321x2,4234x4,4461x4
140;Raptor Hide Harness;4096;4455;885;2321x2,4234x4,4461x6
145;Barbaric Leggings;7149;5963;886,887,888,72,889;1206x1,2321x2,4234x10
145;Guardian Belt;3775;4258;890,56,235,257;2321x1,4234x4,4236x2,7071x1
145;Thick Murloc Armor;6704;5782;53,610,891,892;2321x3,4234x10,4236x1,5785x12
150;Barbaric Shoulders;7151;5964;841;2321x2,4234x8,4236x1
150;Dusky Leather Armor;9196;7374;841;2321x2,3824x1,4234x10
150;Green Whelp Armor;9197;7375;249,286,234,242;2321x2,4234x10,7392x4
150;Guardian Armor;3773;4256;249,234,57,893;2321x2,3824x1,4234x12,4236x2
150;Mender's Leather Belt;1255075;252523;851;4233x2,4234x8,5500x1
150;Prowler's Leather Belt;1255081;252459;851;1529x1,4233x2,4234x8
150;Skirmisher's Leather Belt;1255077;252461;851;3864x1,4233x2,4234x8
150;Skulker's Leather Belt;1255080;252520;851;3182x1,4233x2,4234x8
150;Skycaller's Leather Belt;1255076;252522;851;4233x2,4234x8,7070x1
150;Stalker's Leather Belt;1255079;252521;851;4233x2,4234x8,7069x1
150;Warden's Leather Belt;1255078;252460;851;4233x2,4234x8,7067x1
155;Frost Leather Cloak;9198;7377;841;2321x2,4234x6,7067x2,7070x2
155;Green Leather Bracers;3776;4259;841;2321x1,2605x1,4234x6,4236x2
160;Dusky Bracers;9201;7378;841;2325x1,4234x16,4291x2
160;Gem-studded Leather Belt;3778;4262;894;1529x2,2321x1,3864x1,4236x4,5500x2
160;Guardian Cloak;7153;5965;86,611,87,88;4234x14,4291x2,4305x2
165;Barbaric Harness;6661;5739;841;2321x2,4234x14,7071x1
165;Centaur Hoofwarmers;1294289;274490;596,597;4304x12,8343x2
165;Gloves of the Greatfather;21943;17721;93,94,95;4234x8,4291x1,7067x4
165;Green Whelp Bracers;9202;7386;879,880,72,895,896;4234x8,4291x2,7392x6
165;Guardian Gloves;7156;5966;841;4234x4,4236x1,4291x1
165;Murloc Scale Bracers;6705;5783;897,898;4234x14,4236x1,4291x1,5785x16
170;Dusky Belt;9206;7387;841;2325x2,4234x10,4305x2,7071x1
170;Guardian Leather Bracers;3777;4260;86,87,88,89;4234x6,4236x2,4291x1
175;Azure Gustwoven Hood;1301536;277050;288;4234x15,4236x3,6260x4,8343x1
175;Azure Gustwoven Spaulders;1301537;277051;288;4234x12,4236x2,6260x3,8343x1
175;Azure Windraveled Cover;1301538;277052;288;4234x15,4236x3,6260x4,8343x1
175;Azure Windraveled Drapes;1301539;277053;288;4234x12,4236x2,6260x3,8343x1
175;Barbaric Belt;3779;4264;899,900,901,902;4096x2,4234x6,4236x2,4291x1,5633x1,7071x1
175;Cloudy Gustwoven Hood;1301528;277042;289;2324x8,4234x15,4236x3,8343x1
175;Cloudy Gustwoven Spaulders;1301529;277043;289;2324x6,4234x12,4236x2,8343x1
175;Cloudy Windraveled Cover;1301530;277044;289;2324x8,4234x15,4236x3,8343x1
175;Cloudy Windraveled Drapes;1301531;277045;289;2324x6,4234x12,4236x2,8343x1
175;Comfortable Leather Hat;10490;8174;903,123,904,905;4234x12,4236x2,4291x2
175;Cured Thick Hide;10482;8172;841;8150x1,8169x1
175;Dusky Boots;9207;7390;290,87,906,907;3824x1,4234x8,4291x2,7428x2
175;Mender's Leather Gloves;1255065;252530;908,909;4234x16,4236x2,4291x2,5500x2,249427x1,249428x2
175;Prowler's Leather Gloves;1255071;252524;908,909;1529x2,4234x16,4236x2,4291x2,249427x1,249428x2
175;Shadowskin Gloves;22711;18238;894;1210x4,4236x2,4304x6,7428x8,7971x2,8343x1
175;Skirmisher's Leather Gloves;1255067;252528;908,909;3864x2,4234x16,4236x2,4291x2,249427x1,249428x2
175;Skulker's Leather Gloves;1255070;252525;908,909;3182x2,4234x16,4236x2,4291x2,249427x1,249428x2
175;Skycaller's Leather Gloves;1255066;252529;908,909;4234x16,4236x2,4291x2,7070x1,249427x1,249428x2
175;Stalker's Leather Gloves;1255069;252526;908,909;4234x16,4236x2,4291x2,7069x1,249427x1,249428x2
175;Swift Boots;9208;7391;910,86,911,912,87;2459x2,4234x10,4291x1,4337x2
175;Thick Armor Kit;10487;8173;841;4291x1,4304x5
175;Thick Leather;20650;4304;841;4234x6
175;Warden's Leather Gloves;1255068;252527;908,909;4234x16,4236x2,4291x2,7067x1,249427x1,249428x2
180;Nightscape Headband;10507;8176;841;4291x2,4304x5
180;Nightscape Tunic;10499;8175;841;4291x2,4304x7
180;Turtle Scale Gloves;10509;8187;895,896,107,913,87,301;4304x6,8167x8,8343x1
185;Forceful Thick Armor Kit;1255073;252463;908,909;3391x2,8173x1,11137x2
185;Mystic Thick Armor Kit;1255074;252462;596,597,914;3827x2,8173x1,11137x2
185;Nightscape Shoulders;10516;8192;915,895;4291x3,4304x8,4338x6
185;Turtle Scale Bracers;10518;8198;841;4304x8,8167x12,8343x1
185;Turtle Scale Breastplate;10511;8189;841;4304x6,8167x12,8343x1
190;Big Voodoo Robe;10520;8200;107,300,916,87;4304x10,8151x4,8343x1
195;Big Voodoo Mask;10531;8201;107,633,917,87;4304x8,8151x6,8343x1
195;Tough Scorpid Bracers;10533;8205;918;4291x2,4304x10,8154x4
195;Tough Scorpid Breastplate;10525;8203;919;4291x4,4304x12,8154x12
195;Wild Leather Shoulders;10529;8210;920;4304x10,8153x1,8172x1
200;Mender's Leather Shoes;1255060;252533;320;4233x2,4234x8,5500x2
200;Mender's Mail Boots;1255008;252565;320;4233x2,4234x8,5500x2
200;Prowler's Leather Shoes;1255064;252465;921;1529x2,4233x2,4234x8
200;Quickdraw Quiver;14930;8217;841;4291x4,4304x12,8172x1,8949x1
200;Skirmisher's Mail Boots;1255009;252564;320;3864x2,4233x2,4234x8
200;Skulker's Leather Shoes;1255063;252531;320;3182x2,4233x2,4234x8
200;Skycaller's Leather Shoes;1255061;252532;320;4233x2,4234x8,7070x2
200;Skycaller's Mail Boots;1255010;252563;320;4233x2,4234x8,7070x2
200;Stalker's Mail Boots;1255011;252562;320;4233x2,4234x8,7069x2
200;Thick Leather Ammo Pouch;14932;8218;841;4291x6,4304x10,8172x1,8951x1
200;Tough Scorpid Gloves;10542;8204;751;4291x2,4304x6,8154x8
200;Warden's Leather Shoes;1255062;252466;320;4233x2,4234x8,7067x2
200;Wild Leather Helmet;10546;8214;920;4304x10,8153x2,8172x1
200;Wild Leather Vest;10544;8211;920;4304x12,8153x2,8172x1
205;Nightscape Cloak;10550;8195;922,923,924;4291x4,4304x12
205;Nightscape Pants;10548;8193;841;4291x4,4304x14
205;Turtle Scale Helm;10552;8191;841;4304x14,8167x24,8343x1
210;Mender's Leather Shoulder;1255055;252538;908,909;4236x3,4291x2,4304x10,5500x3,249427x2,249428x4
210;Mender's Mail Shoulder;1255004;252569;908,909;4236x3,4291x2,4304x10,5500x3,249427x2,249428x4
210;Nightscape Boots;10558;8197;841;4304x16,8343x2
210;Prowler's Leather Shoulder;1255059;252534;908,909;1529x3,4236x3,4291x2,4304x10,249427x2,249428x4
210;Skirmisher's Mail Shoulder;1255005;252568;908,909;3864x3,4236x3,4291x2,4304x10,249427x2,249428x4
210;Skulker's Leather Shoulder;1255058;252535;908,909;3182x3,4236x3,4291x2,4304x10,249427x2,249428x4
210;Skycaller's Leather Shoulder;1255056;252537;908,909;4236x3,4291x2,4304x10,7070x1,249427x2,249428x4
210;Skycaller's Mail Shoulder;1255006;252567;908,909;4236x3,4291x2,4304x10,7070x1,249427x2,249428x4
210;Stalker's Mail Shoulder;1255007;252566;908,909;4236x3,4291x2,4304x10,7069x1,249427x2,249428x4
210;Tough Scorpid Boots;10554;8209;925;4291x6,4304x12,8154x12
210;Turtle Scale Leggings;10556;8185;841;4304x14,8167x28,8343x1
210;Warden's Leather Shoulder;1255057;252536;908,909;4236x3,4291x2,4304x10,7067x1,249427x2,249428x4
215;Big Voodoo Cloak;10562;8216;115,926,87,118;4304x14,8152x4,8343x2
215;Big Voodoo Pants;10560;8202;115,331,927,640;4304x10,8152x6,8343x2
215;Tough Scorpid Shoulders;10564;8207;635,928,636;4304x12,8154x16,8343x2
220;Tough Scorpid Leggings;10568;8206;925;4304x14,8154x8,8343x2
220;Wild Leather Boots;10566;8213;920;4304x14,8153x4,8172x2
225;Cured Rugged Hide;19047;15407;841;8171x1,15409x1
225;Dragonscale Gauntlets;10619;8347;929;4304x24,8165x12,8172x2,8343x4
225;Mender's Leather Bracers;1255050;252543;930,931;4236x4,4304x12,5500x4,8343x2,249427x3,249428x6
225;Mender's Mail Bracers;1255000;252573;930,931;4236x4,4304x12,5500x4,8343x2,249427x3,249428x6
225;Prowler's Leather Bracers;1255054;252539;930,931;1529x4,4236x4,4304x12,8343x2,249427x3,249428x6
225;Rugged Armor Kit;19058;15564;841;8170x5
225;Rugged Leather;22331;8170;841;4304x6
225;Skirmisher's Mail Bracers;1255001;252572;930,931;3864x4,4236x4,4304x12,8343x2,249427x3,249428x6
225;Skulker's Leather Bracers;1255053;252540;930,931;3182x4,4236x4,4304x12,8343x2,249427x3,249428x6
225;Skycaller's Leather Bracers;1255051;252542;930,931;4236x4,4304x12,7070x2,8343x2,249427x3,249428x6
225;Skycaller's Mail Bracers;1255002;252571;930,931;4236x4,4304x12,7070x1,8343x2,249427x3,249428x6
225;Stalker's Mail Bracers;1255003;252570;930,931;4236x4,4304x12,7069x1,8343x2,249427x3,249428x6
225;Tough Scorpid Helm;10570;8208;635,928,636;4304x10,8154x20,8343x2
225;Warden's Leather Bracers;1255052;252541;930,931;4236x4,4304x12,7067x2,8343x2,249427x3,249428x6
225;Wild Leather Cloak;10574;8215;920;4304x16,8153x2,8172x2
225;Wild Leather Leggings;10572;8212;920;4304x16,8153x2,8172x2
225;Wolfshead Helm;10621;8345;932;4304x18,8146x8,8172x2,8343x4,8368x2
230;Charged Scorpid Belt;1254998;252575;933;8170x6,14341x1,15408x6
230;Gauntlets of the Sea;10630;8346;934;4304x20,7075x2,7079x8,8172x1,8343x4
230;Supple Scorpid Boots;1254999;252574;935;8170x12,14341x1,15408x4
235;Blue Suede Shoes;1255048;252467;132;6260x1,8170x8,14341x1
235;Forceful Rugged Armor Kit;1254965;252488;936,937;9206x2,11176x2,15564x1,248824x1,249429x1
235;Green Dragonscale Breastplate;19050;15045;938;8170x20,14341x2,15412x25
235;Mender's Leather Boots;1255043;252472;930,931;4304x16,5500x6,8172x2,8343x2,249427x4,249428x8
235;Mender's Mail Sabatons;1254994;252579;930,931;4304x16,5500x6,8172x2,8343x2,249427x4,249428x8
235;Mystic Rugged Armor Kit;1254966;252487;930,931;11176x2,13444x2,15564x1,248824x1,249429x1
235;Prowler's Leather Boots;1255047;252468;930,931;1529x6,4304x16,8172x2,8343x2,249427x4,249428x8
235;Skirmisher's Mail Sabatons;1254995;252578;930,931;3864x6,4304x16,8172x2,8343x2,249427x4,249428x8
235;Skulker's Leather Boots;1255046;252469;930,931;3182x6,4304x16,8172x2,8343x2,249427x4,249428x8
235;Skycaller's Leather Boots;1255044;252471;930,931;4304x16,7070x2,8172x2,8343x2,249427x4,249428x8
235;Skycaller's Mail Sabatons;1254996;252577;930,931;4304x16,7070x2,8172x2,8343x2,249427x4,249428x8
235;Stalker's Mail Sabatons;1254997;252576;930,931;4304x16,7069x2,8172x2,8343x2,249427x4,249428x8
235;Tooled Leather Belt;1255049;252544;939;6261x1,8170x8,14341x1
235;Warden's Leather Boots;1255045;252470;930,931;4304x16,7067x2,8172x2,8343x2,249427x4,249428x8
235;Wicked Leather Gauntlets;19049;15083;940,941;2325x1,8170x8,14341x1
240;Blue Suede Gloves;1255041;252546;942;6260x1,8170x8,14341x1
240;Charged Scorpid Helm;1254992;252581;943;7069x2,8170x4,14341x1,15408x6
240;Chimeric Gloves;19053;15074;944;8170x6,14341x1,15423x6
240;Heavy Scorpid Vest;19051;15076;945;8170x6,14341x1,15408x6
240;Supple Scorpid Leggings;1254993;252580;946;8170x9,14341x1,15408x4
240;Tooled Leather Boots;1255042;252545;947;6261x1,8170x8,14341x1
240;Wicked Leather Bracers;19052;15084;167;2325x1,8170x8,14341x1
245;Green Dragonscale Leggings;19060;15046;948;8170x20,14341x1,15412x25
245;Ironfeather Shoulders;19062;15067;949;1529x2,8170x24,14341x1,15420x80
245;Living Shoulders;19061;15061;895,896;8170x12,12803x4,14341x1
245;Runic Leather Gauntlets;19055;15091;345,165,175,152;8170x10,14047x6,14341x1
245;Volcanic Leggings;19059;15054;950;7075x1,7078x1,8170x6,14341x1
245;Wildthorn Mail;16650;12624;345,951,165,152;8153x4,8170x40,12364x1,12803x4,12810x2,14341x1
250;Charged Scorpid Shoulder;1254990;252583;952;7069x2,8170x4,14341x1,15408x8
250;Chimeric Boots;19063;15073;345,953,165,152;8170x4,14341x1,15423x8
250;Feathered Breastplate;10647;8349;932;4304x40,7971x2,8168x40,8172x4,8343x4
250;Frostsaber Boots;19066;15071;668;8170x4,14341x1,15422x6
250;Heavy Scorpid Gauntlets;19064;15078;954;8170x6,14341x1,15408x8
250;Helm of Fire;10632;8348;934;4304x40,7075x4,7077x8,8172x2,8343x4
250;Mender's Leather Gauntlets;1255036;252551;368;4304x16,5500x4,8172x2
250;Mender's Leather Waistguard;1255031;252477;930,931;5500x8,8170x12,8172x4,8343x2,249427x5,249428x10
250;Mender's Mail Belt;1254982;252591;930,931;5500x8,8170x12,8172x4,8343x2,249427x5,249428x10
250;Mender's Mail Gauntlets;1254986;252587;368;4304x16,5500x4,8172x2
250;Prowler's Leather Gauntlets;1255040;252547;368;1529x4,4304x16,8172x2
250;Prowler's Leather Waistguard;1255035;252473;930,931;1529x8,8170x12,8172x4,8343x2,249427x5,249428x10
250;Runic Leather Bracers;19065;15092;955;7971x1,8170x6,14047x6,14341x1
250;Skirmisher's Mail Belt;1254983;252590;930,931;3864x8,8170x12,8172x4,8343x2,249427x5,249428x10
250;Skirmisher's Mail Gauntlets;1254987;252586;368;3864x4,4304x16,8172x2
250;Skulker's Leather Gauntlets;1255039;252548;368;3182x4,4304x16,8172x2
250;Skulker's Leather Waistguard;1255034;252474;930,931;3182x8,8170x12,8172x4,8343x2,249427x5,249428x10
250;Skycaller's Leather Gauntlets;1255037;252550;368;4304x16,7070x2,8172x2
250;Skycaller's Leather Waistguard;1255032;252476;930,931;7070x3,8170x12,8172x4,8343x2,249427x5,249428x10
250;Skycaller's Mail Belt;1254984;252589;930,931;7070x3,8170x12,8172x4,8343x2,249427x5,249428x10
250;Skycaller's Mail Gauntlets;1254988;252585;368;4304x16,7070x2,8172x2
250;Stalker's Mail Belt;1254985;252588;930,931;7069x3,8170x12,8172x4,8343x2,249427x5,249428x10
250;Stalker's Mail Gauntlets;1254989;252584;368;4304x16,7069x2,8172x2
250;Stormshroud Pants;19067;15057;956,957;7080x2,7082x2,8170x16,14341x1
250;Supple Scorpid Bracers;1254991;252582;958;8170x7,14341x1,15408x2
250;Warbear Harness;19068;15064;154;8170x28,14341x1,15419x12
250;Warden's Leather Gauntlets;1255038;252549;368;4304x16,7067x2,8172x2
250;Warden's Leather Waistguard;1255033;252475;930,931;7067x3,8170x12,8172x4,8343x2,249427x5,249428x10
255;Blue Suede Pants;1255029;252478;959;6260x3,8170x14,14341x1,15407x1
255;Charged Scorpid Bracers;1254980;252593;960;7069x2,8170x2,14341x1,15408x4
255;Charged Scorpid Gauntlets;1254977;252596;961;7069x2,8170x4,14341x1,15408x8
255;Chimeric Leggings;19073;15072;169,962,963,152;8170x8,14341x1,15423x8
255;Dragonscale Breastplate;10650;8367;929;4304x40,8165x30,8172x4,8343x4
255;Heavy Scorpid Belt;19070;15082;169,165,152,171;8170x6,14341x1,15408x8
255;Heavy Scorpid Boots;1254979;252594;964;8170x6,14341x1,15408x8
255;Heavy Scorpid Bracers;19048;15077;965;8170x4,14341x1,15408x4
255;Runic Leather Belt;19072;15093;169,966,152,122;8170x12,14047x10,14341x1
255;Supple Scorpid Belt;1254978;252595;967,373,968;8170x9,14341x1,15408x6
255;Supple Scorpid Shoulder;1254981;252592;969;8170x9,14341x1,15408x6
255;Tooled Leather Armor;1255030;252552;386,970;6261x3,8170x16,13423x6,14341x1,15407x2
255;Wicked Leather Headband;19071;15086;971;2325x1,8170x12,14341x1
260;Blue Dragonscale Breastplate;19077;15048;944;8170x28,14341x1,15407x1,15415x30
260;Blue Suede Shoulder;1255026;252554;972;6260x2,8170x10,14341x1
260;Charged Scorpid Vest;1254975;252598;772;7069x2,8170x6,14341x1,15408x12
260;Frostsaber Leggings;19074;15069;973;8170x6,14341x1,15422x8
260;Heavy Scorpid Leggings;19075;15079;143;8170x8,14341x1,15408x12
260;Living Leggings;19078;15060;947;8170x16,12803x6,14341x1,15407x1
260;Stormshroud Armor;19079;15056;974;7080x3,7082x3,8170x16,14341x1,15407x1
260;Supple Scorpid Helm;1254976;252597;975;8170x11,14341x1,15408x10
260;Tooled Leather Gauntlets;1255027;252553;976;6261x1,8170x10,14341x1
260;Volcanic Breastplate;19076;15053;977;7076x1,7078x1,8170x8,14341x1
260;Warbear Woolies;19080;15065;154;8170x24,14341x1,15419x14
260;Wicked Leather Boots;1255028;252479;978;2325x1,8170x10,14341x1
265;Black Dragonscale Breastplate;19085;15050;979;8170x40,14341x2,15407x1,15416x60
265;Blue Suede Armor;1255024;252480;914;6260x4,8170x14,14341x2,15407x2,15415x6
265;Chimeric Vest;19081;15075;169,165,175,166;8170x10,14341x1,15423x10
265;Dawn Treaders;23705;19052;149;7080x4,8170x30,12809x2,14341x2,15407x2
265;Devilsaur Gauntlets;19084;15063;980,981;8170x30,14341x1,15417x8
265;Heavy Timbermaw Belt;23628;19043;407;7076x3,8170x12,12803x3,14341x1
265;Ironfeather Breastplate;19086;15066;982;1529x1,8170x40,14341x1,15407x1,15420x120
265;Might of the Timbermaw;23703;19044;407;8170x30,12803x4,12804x2,14341x2,15407x2
265;Runic Leather Headband;19082;15094;983;8170x14,14047x10,14341x1
265;Tooled Leather Crown;1255025;252555;984,985;6261x1,8170x14,14341x1
265;Wicked Leather Pants;19083;15087;169,986,165,175;2325x3,8170x16,14341x1,15407x1
270;Black Dragonscale Shoulders;19094;15051;987;8170x44,12810x2,14341x1,15407x1,15416x45
270;Blue Dragonscale Shoulders;19089;15049;988;8170x28,12810x2,14341x1,15407x1,15415x30
270;Blue Suede Belt;1255021;252481;989;6260x2,8170x14,14341x1
270;Charged Scorpid Leggings;1254973;252600;990;7069x2,8170x12,14341x1,15408x14
270;Frostsaber Gloves;19087;15070;991;8170x6,14341x1,15422x10
270;Heavy Scorpid Helm;19088;15080;965;8170x8,14341x1,15407x1,15408x12
270;Storm Gauntlets;16661;12632;163,789,165,192,351;7080x4,8170x20,12361x4,12810x4,14341x1
270;Stormshroud Shoulders;19090;15058;992;7080x3,7082x3,8170x12,12810x2,14341x1
270;Supple Scorpid Vest;1254974;252599;386,970;8170x20,14341x1,15408x10
270;Tooled Leather Bracers;1255022;252557;993;6261x1,8170x10,14341x1
270;Wicked Leather Shoulder;1255023;252556;994;2325x1,8170x12,14341x1,15407x1
275;Blue Suede Bracers;1255019;252559;954;6260x1,8170x10,14341x1
275;Runic Leather Pants;19091;15095;995,953,996,351;8170x18,12810x2,14047x12,14341x1
275;Tooled Leather Epaulets;1255020;252558;997;6261x1,8170x12,14341x1,15407x1
275;Wicked Leather Belt;19092;15088;998;2325x2,8170x14,14341x2
280;Blue Suede Hat;1255017;252482;973;6260x4,8170x16,14341x1
280;Charged Scorpid Boots;1254971;252602;539;7069x2,8170x12,14341x1,15408x14
280;Green Dragonscale Gauntlets;24655;20296;929;8170x20,14341x2,15407x1,15412x30
280;Heavy Scorpid Shoulders;19100;15081;999;8170x14,14341x2,15407x1,15408x14
280;Supple Scorpid Sabatons;1254972;252601;1000;8170x20,14341x1,15408x10
280;Tooled Leather Pants;1255018;252560;1001;6261x1,8170x18,14341x1,15407x1
280;Volcanic Shoulders;19101;15055;1002;7076x1,7078x1,8170x10,14341x2
280;Wicked Leather Armor;19098;15085;688;2325x4,8170x20,14256x6,14341x2,15407x2
285;Bileblister Claws;1297126;275610;1003;7082x3,8170x12,12810x3,14341x6
285;Broodwatcher's Clenchers;1297135;275619;1003;7080x3,12810x3,14341x6,15408x5
285;Hivethrasher's Claws;1297129;275613;1003;7076x3,8170x12,12810x3,14341x6
285;Runic Leather Armor;19102;15090;1004;8170x22,12810x4,14047x16,14341x2,15407x1
285;Runic Leather Shoulders;19103;15096;1005;8170x16,12810x4,14047x18,14341x2,15407x1
285;Scalegut Clenchers;1297132;275616;1003;7078x3,12810x3,14341x6,15408x5
285;Winter Boots;44953;34086;431,432,433,434,435;2840x1,2997x1,8170x4,14341x1
290;Bileblister Girdle;1297127;275611;1006;7082x3,8170x18,12810x3,14341x6
290;Black Dragonscale Leggings;19107;15052;1007;8170x40,12810x4,14341x2,15407x1,15416x60
290;Broodwatcher's Belt;1297136;275620;1006;7080x3,12810x3,14341x6,15408x7
290;Devilsaur Leggings;19097;15062;1008,959,650;8170x30,14341x1,15407x1,15417x14
290;Frostsaber Tunic;19104;15068;1009;8170x12,14341x2,15407x1,15422x12
290;Girdle of Insight;22921;18504;1010;8170x12,12804x12,14341x4,15407x2
290;Helm of the Great Chief;16728;12636;417;8168x60,8170x40,12364x2,12799x6,12810x4,14341x1
290;Hivethrasher's Girdle;1297130;275614;1006;7076x3,8170x18,12810x3,14341x6
290;Living Breastplate;19095;15059;181;8170x16,12803x8,14341x2,14342x2,15407x1
290;Mongoose Boots;22922;18506;1010;7082x6,8170x12,11754x4,14341x4,15407x2
290;Red Dragonscale Breastplate;19054;15047;193;8170x40,14341x1,15414x30
290;Scalegut Belt;1297133;275617;1006;7078x3,12810x3,14341x6,15408x7
290;Stormshroud Gloves;26279;21278;;7080x4,7082x4,12810x6,14227x2,15407x2
290;Swift Flight Bracers;22923;18508;1010;8170x12,14341x4,15407x4,15420x60,18512x8
295;Bileblister Boots;1297128;275612;1006;7082x3,8170x15,12810x3,14341x6
295;Broodwatcher's Treaders;1297137;275621;1006;7080x3,12810x3,14341x6,15408x6
295;Golden Mantle of the Dawn;23706;19058;414;12803x4,12809x4,12810x8,14341x2,15407x2
295;Heavy Timbermaw Boots;23629;19048;1011;7076x6,8170x20,12803x6,14341x1
295;Hivethrasher's Boots;1297131;275615;1006;7076x3,8170x15,12810x3,14341x6
295;Invulnerable Mail;16746;12641;405,417;12364x6,12800x6,12810x30,14341x2,249427x20,249429x10
295;Scalegut Treaders;1297134;275618;1006;7078x3,12810x3,14341x6,15408x6
295;Timbermaw Brawlers;23704;19049;1011;12803x6,12804x6,12810x8,14227x2,15407x2
300;Black Dragonscale Helm;1254968;252605;1012;8170x20,12810x12,14341x2,15407x4,15416x40,248825x20,249429x10
300;Blue Dragonscale Helm;1254969;252604;1013,1014,1015;8170x20,12810x12,14341x2,15407x6,15415x40,248825x20,249429x10
300;Blue Dragonscale Leggings;24654;20295;929;8170x28,14341x2,15407x2,15415x36
300;Chromatic Cloak;22926;18509;1010;8170x30,12607x12,14341x8,15407x5,15414x30,15416x30
300;Dawn Armor;1255015;252483;1016;7080x20,12809x10,12810x6,14341x10,15407x4,248825x20,249429x10
300;Grimstitch Boots;1292968;273931;413;14341x8,15407x2,248825x18,274030x3
300;Grimstitch Gloves;1292966;273929;413;14341x8,15407x2,248825x18,274030x3
300;Grimstitch Pants;1292965;273928;413;14341x8,15407x4,248825x24,274030x5
300;Grimstitch Spaulders;1292967;273930;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Boots;1292932;273895;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Gauntlets;1292934;273897;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Grips;1292921;273885;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Handguards;1292930;273893;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Kilt;1292925;273888;413;14341x8,15407x4,248825x24,274030x5
300;Grovekeeper Leggings;1292933;273896;413;14341x8,15407x4,248825x24,274030x5
300;Grovekeeper Legguards;1292929;273892;413;14341x8,15407x4,248825x24,274030x5
300;Grovekeeper Mantle;1292927;273890;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Mitts;1292926;273889;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Pauldrons;1292931;273894;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Sandals;1292928;273891;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Shoulderpads;1292923;273886;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Spaulders;1292935;273898;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Stompers;1292924;273887;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Treads;1292936;273899;413;14341x8,15407x2,248825x18,274030x3
300;Grovekeeper Trousers;1292920;273884;413;14341x8,15407x4,248825x24,274030x5
300;Hide of the Wild;22927;18510;1010;7080x10,8170x30,12803x12,14341x8,15407x3,18512x8
300;Ironfeather Leggings;1255012;252486;177;1529x4,8170x20,14341x4,15407x2,15420x120,248825x20,249429x10
300;Living Crown;1255016;252561;1017;7080x20,8170x20,12803x20,14341x10,15407x4,248825x20,249429x10
300;Pristine Scorpid Leggings;1254967;252606;688;8170x20,12810x12,14341x2,15407x4,15408x40,248825x20,249429x10
300;Red Dragonscale Leggings;1254970;252603;1005;8170x20,12810x12,14341x2,15407x4,15414x40,248825x20,249429x10
300;Sewing Machine;1263079;279945;1018;8170x5,14341x1,273130x1
300;Shifting Cloak;22928;18511;1010;7082x12,8170x30,12753x4,12809x8,14341x8,15407x4
300;Spiritcaller Boots;1299917;276541;1019;14341x8,15407x2,248825x18,274030x3
300;Spiritcaller Epaulets;1292975;273938;413;14341x8,15407x2,248825x18,274030x3
300;Spiritcaller Gauntlets;1292974;273937;413;14341x8,15407x2,248825x18,274030x3
300;Spiritcaller Gloves;1299915;276539;1019;14341x8,15407x2,248825x18,274030x3
300;Spiritcaller Greaves;1292976;273939;413;14341x8,15407x2,248825x18,274030x3
300;Spiritcaller Grips;1292970;273933;413;14341x8,15407x2,248825x18,274030x3
300;Spiritcaller Kilt;1299914;276538;1020;14341x8,15407x4,248825x24,274030x5
300;Spiritcaller Leggings;1292969;273932;413;14341x8,15407x4,248825x24,274030x5
300;Spiritcaller Mantle;1299916;276540;1019;14341x8,15407x2,248825x18,274030x3
300;Spiritcaller Pants;1292973;273936;413;14341x8,15407x4,248825x24,274030x5
300;Spiritcaller Spaulders;1292971;273934;413;14341x8,15407x2,248825x18,274030x3
300;Spiritcaller Treads;1292972;273935;413;14341x8,15407x2,248825x18,274030x3
300;Timbermaw Tunic;1255014;252484;1021;12803x20,12804x20,12810x6,14341x10,15407x4,248825x20,249429x10
300;Warbear Helm;1255013;252485;1022;8170x20,14341x4,15407x2,15419x20,248825x20,249429x10
300;Wildstalker's Gauntlets;1292938;273901;413;14341x8,15407x2,248825x18,274030x3
300;Wildstalker's Greaves;1292940;273903;413;14341x8,15407x2,248825x18,274030x3
300;Wildstalker's Legguards;1292937;273900;413;14341x8,15407x4,248825x24,274030x5
300;Wildstalker's Spaulders;1292939;273902;413;14341x8,15407x2,248825x18,274030x3
320;Onyxia Scale Cloak;19093;15138;1023,1024;14044x1,14341x1,15410x1
]],
["Mining"] = [[
1;Smelt Copper;2657;2840;1025;2770x1
20;Lodestone;1230161;279960;1026,1027,1028,1029,1030,1031,1032;2835x1,2840x1
65;Smelt Bronze;2659;2841;1025;2840x1,3576x1
65;Smelt Tin;3304;3576;1025;2771x1
75;Smelt Silver;2658;2842;1025;2775x1
125;Smelt Iron;3307;3575;1025;2772x1
140;Rock Garden;1262975;279948;1033;2772x1,2838x2,2842x1
155;Smelt Gold;3308;3577;1025;2776x1
165;Smelt Steel;3569;3859;1025;3575x1,3857x1
175;Smelt Mithril;10097;3860;1025;3858x1
230;Smelt Dark Iron;14891;11371;1034;11370x8
230;Smelt Truesilver;10098;6037;1025;7911x1
250;Smelt Thorium;16153;12359;1025;10620x1
300;Molten Foundry;1263071;279952;1035;6037x1,12359x5,12365x2
]],
["Poisons"] = [[
0;Blinding Powder;6510;5530;1036;3818x1
0;Crippling Poison;3420;3775;1036;2930x1,3371x1
0;Crippling Poison II;3421;3776;1036;8923x3,8925x1
0;Deadly Poison;2835;2892;1036;3372x1,5173x1
0;Deadly Poison II;2837;2893;1036;3372x1,5173x2
0;Deadly Poison III;11357;8984;1036;5173x3,8925x1
0;Deadly Poison IV;11358;8985;1036;5173x5,8925x1
0;Instant Poison;8681;6947;1037,465;2928x1,3371x1
0;Instant Poison II;8687;6949;1036;2928x3,3372x1
0;Instant Poison III;8691;6950;1036;3372x1,8924x1
0;Instant Poison IV;11341;8926;1036;8924x2,8925x1
0;Instant Poison V;11342;8927;1036;8924x3,8925x1
0;Instant Poison VI;11343;8928;1036;8924x4,8925x1
0;Mind-numbing Poison;5763;5237;1036;2928x1,2930x1,3371x1
0;Mind-numbing Poison II;8694;6951;1036;2928x4,2930x4,3372x1
0;Mind-numbing Poison III;11400;9186;1036;8923x2,8924x2,8925x1
0;Wound Poison;13220;10918;1036;2930x1,3372x1,5173x1
0;Wound Poison II;13228;10920;1036;2930x1,3372x1,5173x2
0;Wound Poison III;13229;10921;1036;5173x2,8923x1,8925x1
0;Wound Poison IV;13230;10922;1036;5173x2,8923x2,8925x1
]],
["Skinning"] = [[
20;Camp Chair;1229517;279979;1038,1039,1040,1041,1042,1043,1044;2318x3,4470x2
140;Field Guide;1262985;279969;1045;2319x3,2321x1,5784x2
300;Trapper's Workbench;1262982;279938;1046,1047;3575x1,4234x4,4470x2
]],
["Tailoring"] = [[
1;Bolt of Linen Cloth;2963;2996;1048;2589x2
1;Brown Linen Shirt;3915;4344;1048;2320x1,2996x1
1;Linen Bag;3755;4238;1048;2320x3,2996x3
1;Linen Cloak;2387;2570;1048;2320x1,2996x1
1;Simple Linen Pants;12044;10045;1048;2320x1,2996x1
1;White Linen Shirt;2393;2576;1048;2320x1,2324x1,2996x1
5;Linen Reagent Bag;1257013;253664;460,1049;2320x6,2996x6
10;Brown Linen Vest;2385;2568;1048;2320x1,2996x1
15;Linen Belt;8776;7026;1048;2320x1,2996x1
20;Faction Banner;1229504;279972;1050,1051,1052,1053;2320x1,2996x1
20;Faction Banner;1263425;279973;1054,1055,1056,1057;2320x1,2996x1
20;Simple Linen Boots;12045;10046;1048;2318x1,2320x1,2996x2
25;Blue Linen Shirt;2394;2577;1048;2320x1,2996x2,6260x1
25;Brown Linen Pants;3914;4343;1048;2320x1,2996x2
25;Brown Linen Robe;7623;6238;1048;2320x1,2996x3
25;Heavy Linen Gloves;3840;4307;1048;2320x1,2996x2
25;Red Linen Robe;2389;2572;206,1058,1059,208;2320x2,2604x2,2996x3
25;Red Linen Shirt;2392;2575;1048;2320x1,2604x1,2996x2
25;Simple Dress;8465;6786;1048;2320x1,2324x1,2996x2,6260x1
25;White Linen Robe;7624;6241;1048;2320x1,2324x1,2996x3
35;Blue Linen Vest;7630;6240;1060,1061,1062,1063,1064;2320x1,2996x3,6260x1
35;Green Linen Bracers;3841;4308;1048;2320x2,2605x1,2996x3
35;Novice Arcanist's Sash;1257368;253885;1048;2321x2,2455x2,2996x8
35;Novice Ardent's Sash;1257369;253887;1048;118x2,2321x2,2996x8
35;Red Linen Vest;7629;6239;31,24,571,570;2320x1,2604x1,2996x3
35;Reinforced Linen Cape;2397;2580;1048;2320x3,2996x2
40;Barbaric Linen Vest;2395;2578;1048;2318x1,2321x1,2996x4
40;Green Linen Shirt;2396;2579;1048;2321x1,2605x1,2996x3
40;Linen Boots;2386;2569;1048;2318x1,2320x1,2996x3
45;Blue Linen Robe;7633;6242;1065,861,1066,30,1064;2320x2,2996x4,6260x2
45;Handstitched Linen Britches;3842;4309;1048;2321x2,2996x4
50;Azure Stormsewn Cord;1301466;277037;213;2320x3,2996x3
50;Azure Stormsewn Cuffs;1301464;277035;213;2320x3,2996x3
50;Cloudy Stormsewn Cord;1301442;277013;213;2320x3,2996x3
50;Cloudy Stormsewn Cuffs;1301440;277011;213;2320x3,2996x3
50;Red Linen Bag;6686;5762;861,862,1067,1063,1068,1069,1070;2321x1,2604x1,2996x4
50;Simple Kilt;12046;10047;1048;2321x1,2996x4
50;Woolen Bag;3757;4240;1048;2321x1,2997x3
55;Azure Stormsewn Handwraps;1301465;277036;213;2320x4,2996x4
55;Azure Stormsewn Shoes;1301469;277039;213;2320x3,2996x4
55;Bolt of Woolen Cloth;2964;2997;1048;2592x3
55;Cloudy Stormsewn Handwraps;1301441;277012;213;2320x4,2996x4
55;Cloudy Stormsewn Shoes;1301444;277015;213;2320x3,2996x4
55;Soft-soled Linen Boots;3845;4312;1048;2318x2,2321x1,2996x5
55;Woolen Cape;2402;2584;1048;2321x1,2997x1
60;Azure Stormsewn Leggings;1301468;277038;220;2320x2,2996x5
60;Azure Stormsewn Vest;1301463;277034;220;2320x2,2996x5
60;Cloudy Stormsewn Leggings;1301443;277014;220;2320x2,2996x5
60;Cloudy Stormsewn Vest;1301439;277010;220;2320x2,2996x5
60;Flame Boots;1257372;253893;1071,1072;2321x2,2997x8,6371x1,249409x2
60;Green Woolen Vest;2399;2582;1048;2321x2,2605x1,2997x2
60;Heavy Woolen Gloves;3843;4310;1048;2321x1,2997x3
60;Pearly Boots;1257374;253897;1071,1072;2321x2,2997x8,5498x1,249409x2
60;Pristine Boots;1257370;253889;1071,1072;2321x2,2997x8,249409x2,249427x1
60;Shadow Boots;1257373;253895;1071,1072;1210x1,2321x2,2997x8,249409x2
60;Shining Boots;1257375;253899;1071,1072;2321x2,2997x8,249391x1,249409x2
60;Silky Boots;1257371;253891;1071,1072;2321x2,2997x8,3182x1,249409x2
70;Colorful Kilt;12047;10048;225,1073,46,51;2321x1,2604x3,2997x5
70;Pearl-clasped Cloak;6521;5542;1048;2321x2,2997x3,5498x1
70;Woolen Boots;2401;2583;1048;2318x2,2321x2,2997x4
70;Woolen Reagent Bag;1257017;253667;460,1049;2321x1,2997x3,249409x1
75;Blue Overalls;7639;6263;1074,1075,862,1062,1076;2321x2,2997x4,6260x2
75;Filigreed Flame Gown;1257378;253905;222;2321x4,2997x8,6371x2,249409x1
75;Filigreed Pearly Gown;1257380;253909;222;2321x4,2997x8,5498x2,249409x1
75;Filigreed Pristine Gown;1257376;253901;222;2321x4,2997x8,249409x1,249427x2
75;Filigreed Shadow Gown;1257379;253907;222;1210x2,2321x4,2997x8,249409x1
75;Filigreed Shining Gown;1257381;253911;222;2321x4,2997x8,249391x2,249409x1
75;Filigreed Silky Gown;1257377;253903;222;2321x4,2997x8,3182x2,249409x1
75;Flame Gloves;1257384;253917;1071,1072;2321x4,2997x6,6371x2,249409x2
75;Green Woolen Bag;3758;4241;216,1077,872,706;2321x1,2605x1,2997x5
75;Pearly Gloves;1257386;253921;1071,1072;2321x4,2997x6,5498x2,249409x2
75;Pristine Gloves;1257382;253913;1071,1072;2321x4,2997x6,249409x2,249427x2
75;Red Woolen Boots;3847;4313;216,1078,1079,1080;2318x2,2321x1,2604x2,2997x4
75;Shadow Gloves;1257385;253919;1071,1072;1210x2,2321x4,2997x6,249409x2
75;Shining Gloves;1257387;253923;1071,1072;2321x4,2997x6,249391x2,249409x2
75;Silky Gloves;1257383;253915;1071,1072;2321x4,2997x6,3182x2,249409x2
80;Gray Woolen Robe;2403;2585;225,67,46,51;2321x3,2997x4,4340x1
80;Gray Woolen Shirt;2406;2587;1048;2321x1,2997x2,4340x1
80;Heavy Woolen Cloak;3844;4311;216,570,1081,706;2321x2,2997x3,5498x2
85;Double-stitched Woolen Shoulders;3848;4314;1048;2321x2,2997x3
85;Flame Sash;1257390;253929;1071,1072;2321x4,4305x4,6371x3,249409x2
85;Heavy Woolen Pants;3850;4316;1048;2321x4,2997x5
85;Pearly Sash;1257392;253933;1071,1072;2321x4,4305x4,5498x3,249409x2
85;Pristine Sash;1257388;253925;1071,1072;2321x4,4305x4,249409x2,249427x3
85;Shadow Sash;1257391;253931;1071,1072;1210x3,2321x4,4305x4,249409x2
85;Shining Sash;1257393;253935;1071,1072;2321x4,4305x4,249391x3,249409x2
85;Silky Sash;1257389;253927;1071,1072;2321x4,3182x3,4305x4,249409x2
85;Stylish Red Shirt;3866;4330;1048;2321x1,2604x2,2997x3
85;White Woolen Dress;8467;6787;1048;2321x1,2324x4,2997x3
90;Greater Adept's Robe;7643;6264;1082,1083,1084,1085,1066,30;2321x3,2604x3,2997x5
90;Red Woolen Bag;6688;5763;1082,590,1084,866,1085,1062,1067,1063,1086,1087;2321x1,2604x1,2997x5
95;Reinforced Woolen Shoulders;3849;4315;44,1088,46,51;2319x2,2321x2,2997x6
95;Stylish Blue Shirt;7892;6384;225,230,46,81;2321x1,2997x4,4340x1,6260x2
95;Stylish Green Shirt;7893;6385;225,584,218,46;2321x1,2605x2,2997x4,4340x1
100;Bolt of Silk Cloth;3839;4305;1048;4306x4
100;Filigreed Flame Leggings;1257396;253941;231;2321x4,4305x8,6371x4,249409x1
100;Filigreed Pearly Leggings;1257398;253945;231;2321x4,4305x8,5498x4,249409x1
100;Filigreed Pristine Leggings;1257394;253937;231;2321x4,4305x8,249409x1,249427x4
100;Filigreed Shadow Leggings;1257397;253943;231;1210x4,2321x4,4305x8,249409x1
100;Filigreed Shining Leggings;1257399;253947;231;2321x4,4305x8,249391x4,249409x1
100;Filigreed Silky Leggings;1257395;253939;231;2321x4,3182x4,4305x8,249409x1
100;Flame Circlet;1257402;253953;1071,1072;2842x1,4291x2,4305x6,6371x4,249409x2
100;Pearly Circlet;1257404;253957;1071,1072;2842x1,4291x2,4305x6,5498x4,249409x2
100;Phoenix Gloves;3868;4331;44,712,1089,46;2321x4,2324x2,2997x4,5500x1
100;Phoenix Pants;3851;4317;44,233,234,51;2321x3,2997x6,5500x1
100;Pristine Circlet;1257400;253949;1071,1072;2842x1,4291x2,4305x6,249409x2,249427x4
100;Shadow Circlet;1257403;253955;1071,1072;1210x4,2842x1,4291x2,4305x6,249409x2
100;Shining Circlet;1257405;253959;1071,1072;2842x1,4291x2,4305x6,249391x4,249409x2
100;Silky Circlet;1257401;253951;1071,1072;2842x1,3182x4,4291x2,4305x6,249409x2
100;Spidersilk Boots;3855;4320;1048;2319x4,3182x4,4305x2,5500x1
105;Gloves of Meditation;3852;4318;1048;2321x3,2997x4,3383x1
110;Bright Yellow Shirt;3869;4332;1090;2321x1,4305x1,4341x1
110;Flame Gown;1257408;253965;1071,1072;2842x2,4291x2,4305x6,6371x6,249409x4
110;Lesser Wizard's Robe;6690;5766;1048;2321x2,3182x2,4305x2
110;Pearly Gown;1257410;253969;1071,1072;2842x2,4291x2,4305x6,5498x6,249409x4
110;Pristine Gown;1257406;253961;1071,1072;2842x2,4291x2,4305x6,249409x4,249427x6
110;Shadow Gown;1257409;253967;1071,1072;1210x6,2842x2,4291x2,4305x6,249409x4
110;Shining Gown;1257411;253971;1071,1072;2842x2,4291x2,4305x6,249391x6,249409x4
110;Silky Gown;1257407;253963;1071,1072;2842x2,3182x6,4291x2,4305x6,249409x4
115;Azure Silk Pants;8758;7046;1048;2321x3,4305x4,6260x2
115;Spider Silk Slippers;3856;4321;55,56,46,235;2321x2,3182x1,4305x3
120;Azure Silk Gloves;3854;4319;873,1091;2321x2,4234x2,4305x3,6260x2
120;Azure Silk Hood;8760;7048;1048;2321x1,4305x2,6260x2
120;Dark Silk Shirt;3870;4333;1083,1075,483;2321x1,4305x2,4340x2
120;Hands of Darkness;8780;7047;64,46,81,242;2321x2,4234x2,4305x3,6048x2
125;Azure Silk Vest;3859;4324;1048;4305x5,6260x4
125;Filigreed Flame Circlet;1257415;253979;58;2321x4,4305x8,6371x6,249409x1
125;Filigreed Pearly Circlet;1257417;253983;58;2321x4,4305x8,5498x6,249409x1
125;Filigreed Pristine Circlet;1257413;253975;58;2321x4,4305x8,249409x1,249427x6
125;Filigreed Shadow Circlet;1257416;253981;58;1210x6,2321x4,4305x8,249409x1
125;Filigreed Shining Circlet;1257418;253985;58;2321x4,4305x8,249391x6,249409x1
125;Filigreed Silky Circlet;1257414;253977;58;2321x4,3182x6,4305x8,249409x1
125;Flame Leggings;1257421;253991;1071,1072;2321x3,2842x2,4305x8,6371x8,249409x4
125;Pearly Leggings;1257423;253995;1071,1072;2321x3,2842x2,4305x8,5498x8,249409x4
125;Phoenix Bindings;428424;210781;1092;814x2,2321x2,2997x6
125;Pristine Leggings;1257419;253987;1071,1072;2321x3,2842x2,4305x8,249409x4,249427x8
125;Robes of Arcana;6692;5770;810,1093;2321x2,3182x2,4305x4
125;Shadow Leggings;1257422;253993;1071,1072;1210x8,2321x3,2842x2,4305x8,249409x4
125;Shining Leggings;1257424;253997;1071,1072;2321x3,2842x2,4305x8,249391x8,249409x4
125;Silk Headband;8762;7050;1048;2321x2,4305x3
125;Silk Reagent Bag;1257412;253973;596,597,1094;2321x3,4234x2,4305x3,249409x3
125;Silky Leggings;1257420;253989;1071,1072;2321x3,2842x2,3182x8,4305x8,249409x4
125;Small Silk Pack;3813;4245;1048;2321x3,4234x2,4305x3
125;Truefaith Gloves;8782;7049;1095,55,1073,46,235;929x4,2321x1,4234x2,4305x3
125;White Swashbuckler's Shirt;8483;6795;1048;2324x2,4291x1,4305x3
130;Enchanter's Cowl;3857;4322;1096,483;2321x2,4305x3,4337x2
130;Green Silk Armor;8784;7065;249,251,234,1097;2605x2,4291x1,4305x5
135;Earthen Vest;8764;7051;1048;2321x2,4305x3,7067x1
135;Formal White Shirt;3871;4334;1048;2321x1,2324x2,4305x3
135;Shadow Hood;3858;4323;1098,719,57,82;3824x1,4291x1,4305x4
140;Azure Silk Belt;8766;7052;1048;2321x2,4305x4,6260x2,7070x1,7071x1
140;Azure Silk Cloak;8786;7053;1099,1100;2321x2,4305x3,6260x2
140;Bolt of Mageweave;3865;4339;1048;4338x5
140;Boots of the Enchanter;3860;4325;249,1101,56,234;4291x1,4305x4,4337x2
140;Crimson Silk Belt;8772;7055;1048;2604x2,4291x1,4305x4,7071x1
140;Earthen Leggings;1257425;253999;1102;2321x2,4305x4,7067x1
140;Green Silk Pack;6693;5764;249,719,1103,1104;2321x3,2605x1,4234x3,4305x5
140;Red Swashbuckler's Shirt;8489;6796;1048;2604x2,4291x1,4305x3
140;Spinning Wheel;1263032;279943;1105;2321x3,4305x5,4470x2
140;Tuxedo Jacket;12093;10036;1106,1082;4339x5,8343x3
140;Tuxedo Pants;12089;10035;1106,1082;4339x4,8343x3
140;White Wedding Dress;12091;10040;1074,1067;2324x1,4339x5,8343x3
145;Crimson Silk Cloak;8789;7056;1096,483;2604x2,4291x1,4305x5,6371x2
145;Earthen Silk Slippers;1257432;254013;1107;2321x2,4234x2,4305x4,7067x1
145;Green Silken Shoulders;8774;7057;1048;4291x2,4305x5
145;Spider Belt;3863;4328;1108,883,87,1109;4305x4,4337x2,7071x1
150;Black Silk Pack;6695;5765;1110,1111;2321x4,2325x1,4305x6
150;Black Slippers;1257429;254007;1048;4339x8,7971x2,8343x4,249409x1,249430x1
150;Crimson Silk Vest;8791;7058;1048;2321x2,2604x2,4305x4
150;Earthen Silk Hood;1257433;254015;1112;2321x2,4305x4,7067x2
150;Fiery Slippers;1257428;254005;1048;4339x8,7077x2,8343x4,249409x1,249430x2
150;Frothing Slippers;1257427;254003;1048;4339x8,7079x1,8343x4,249409x1,249430x1
150;Gilded Slippers;1257426;254001;1048;3577x1,4339x8,8343x4,249409x1,249430x1
150;Golden Slippers;1257430;254009;1048;4339x8,8343x4,13926x1,249409x1,249430x1
150;Invoker's Cord;435841;215366;1066,1062,1113;1210x1,2321x1,4305x3,4340x1
150;Invoker's Mantle;435848;215365;1066,1062,1114;2321x1,4305x4,4340x4,6260x4
150;Long Silken Cloak;3861;4326;1048;3827x1,4291x1,4305x4
150;Radiant Slippers;1257431;254011;1048;4339x8,8343x4,11178x1,249409x1,249430x1
150;Rich Purple Silk Shirt;3872;4335;903,645,1115,1116;4291x1,4305x4,4342x1
155;Azure Shoulders;8795;7060;86,102,1117,87;4291x2,4305x6,6260x2,7072x2
155;Crimson Silk Shoulders;8793;7059;86,103,325,87;2604x2,4291x2,4305x5,6371x2
155;Green Holiday Shirt;21945;17723;93,94,95;2605x4,4291x1,4305x5
155;Robe of Power;8770;7054;1048;4291x2,4339x2,7067x2,7068x2,7069x2,7070x2
160;Crimson Silk Pantaloons;8799;7062;1048;2604x2,4291x2,4305x4
160;Earthen Silk Belt;8797;7061;86,1118,87,88;4234x4,4291x2,4305x5,7067x4,7071x1
160;Earthen Silk Gloves;1257434;254017;1119;4291x2,4305x5,7067x2
165;Black Handwraps;1257439;254027;1120,1121;4339x6,7971x2,8343x4,249409x1,249430x2
165;Black Swashbuckler's Shirt;3873;4336;1122;2325x1,4291x1,4305x5
165;Earthen Silk Cuffs;1257435;254019;1123;4291x1,4305x4,7067x1
165;Fiery Handwraps;1257438;254025;1120,1121;4339x6,7077x2,8343x4,249409x1,249430x2
165;Frothing Handwraps;1257437;254023;1120,1121;4339x6,7079x2,8343x4,249409x1,249430x2
165;Gilded Handwraps;1257436;254021;1124;3577x4,4339x6,8343x4,249409x1,249430x2
165;Golden Handwraps;1257440;254029;1120,1121;4339x6,8343x4,13926x1,249409x1,249430x2
165;Icy Cloak;3862;4327;610,1125;3829x1,4291x2,4337x2,4339x3
165;Radiant Handwraps;1257441;254031;1120,1121;4339x6,8343x4,11178x2,249409x1,249430x2
165;Star Belt;3864;4329;1126,905,1127,284;3864x1,4234x4,4291x1,4339x4,7071x1
170;Black Mageweave Leggings;12049;9999;1048;4291x3,4339x2
170;Black Mageweave Vest;12048;9998;1048;4291x3,4339x2
170;Crimson Silk Robe;8802;7063;1128,1129;2604x4,3827x2,4291x1,4305x8,7068x4
170;Earthen Silk Shoulders;1257442;254033;1130;4291x3,4305x6,7067x2
175;Azure Stormsewn Cowl;1301540;277054;288;4305x7,6260x4,8343x1,11134x2
175;Azure Stormsewn Epaulets;1301541;277055;288;4305x5,6260x3,8343x1,11134x1
175;Black Mageweave Robe;12050;10001;1048;4339x3,8343x1
175;Cloudy Stormsewn Cowl;1301532;277046;289;2324x8,4305x7,8343x1,11134x2
175;Cloudy Stormsewn Epaulets;1301533;277047;289;2324x6,4305x5,8343x1,11134x1
175;Crimson Silk Gloves;8804;7064;1048;2604x4,4291x2,4304x2,4305x6,6371x2,7068x2
180;Black Mageweave Gloves;12053;10003;1048;4339x2,8343x2
180;Orange Mageweave Shirt;12061;10056;1048;4339x1,6261x1,8343x1
180;Red Mageweave Pants;12060;10009;323,1131,87,301;2604x2,4339x3,8343x1
180;Red Mageweave Vest;12056;10007;323,1132,301,88;2604x2,4339x3,8343x1
180;White Bandit Mask;12059;10008;323,917,87,301;2324x1,4339x1,8343x1
185;Orange Martial Shirt;12064;10052;1066,1067;4339x2,6261x2,8343x1
185;Stormcloth Gloves;12063;10011;596,597,1094;4339x3,7079x2,8343x2
185;Stormcloth Pants;12062;10010;1133;4339x4,7079x2,8343x2
190;Black Cord;1257447;254043;320;4339x8,7971x6,8343x4,249409x2,249430x3
190;Cindercloth Robe;12069;10042;1048;4339x5,7077x2,8343x2
190;Dreamweave Gloves;12067;10019;1048;4339x4,8153x4,8343x2,10286x2
190;Dreamweave Vest;12070;10021;1048;4339x6,8153x6,8343x2,10286x2
190;Enchanted Mageweave Pouch;27658;22246;460;4339x4,8343x2,11137x4
190;Fiery Cord;1257446;254041;320;4339x8,7077x6,8343x4,249409x2,249430x3
190;Frothing Cord;1257445;254039;320;4339x8,7079x6,8343x4,249409x2,249430x3
190;Gilded Cord;1257444;254037;320;3577x6,4339x8,8343x4,249409x2,249430x3
190;Golden Cord;1257448;254045;320;4339x8,8343x4,13926x1,249409x2,249430x3
190;Lavender Mageweave Shirt;12075;10054;1106,1062;4339x2,4342x2,8343x2
190;Mageweave Bag;12065;10050;1048;4291x2,4339x4
190;Mageweave Reagent Bag;1257443;254035;1120,1121;4339x2,8343x2,249409x1,249430x1
190;Radiant Cord;1257449;254047;320;4339x8,8343x4,11178x2,249409x2,249430x3
190;Red Mageweave Gloves;12066;10018;107,1134,325,87;2604x2,4339x3,8343x2
190;Shadoweave Pants;12052;10002;1048;4339x3,8343x1,10285x2
195;Netherflame Shoulders;1257452;254053;1120,1121;4339x8,7077x4,8343x3,249409x2,249430x2
195;Netherfroth Shoulders;1257451;254051;1120,1121;4339x8,7079x4,8343x3,249409x2,249430x2
195;Nethergeld Shoulders;1257450;254049;1120,1121;3577x4,4339x8,8343x3,249409x2,249430x2
195;Netherlight Shoulders;1257455;254059;1120,1121;4339x8,8343x3,11178x2,249409x2,249430x2
195;Netherpearl Shoulders;1257453;254055;1120,1121;4339x8,7971x4,8343x3,249409x2,249430x2
195;Nethershine Shoulders;1257454;254057;1120,1121;4339x8,8343x3,13926x1,249409x2,249430x2
195;Pink Mageweave Shirt;12080;10055;1106,1062;4339x3,8343x1,10290x1
195;Red Mageweave Shoulders;12078;10029;115,1135,1136,334;2604x2,4339x4,8343x3
195;Shadoweave Robe;12055;10004;1048;4339x3,8343x1,10285x2
200;Admiral's Hat;12081;10030;1137;4339x3,4589x6,8343x2
200;Red Mageweave Headband;12084;10033;115,127,1138,87;2604x2,4339x4,8343x2
200;Shadoweave Mask;12086;10025;1139;4339x2,8343x2,10285x8
200;Simple Black Dress;12077;10053;1048;2324x1,2325x1,4339x3,8343x1
200;Stormcloth Headband;12083;10032;1140;4339x4,7079x4,8343x2
200;Stormcloth Shoulders;12087;10038;1141;4339x5,7079x6,8343x3
200;Tuxedo Shirt;12085;10034;1106,1082;4339x4,8343x2
205;Black Mageweave Boots;12073;10026;1048;4304x2,4339x3,8343x2
205;Black Mageweave Headband;12072;10024;1048;4339x3,8343x2
205;Black Mageweave Shoulders;12074;10027;1048;4339x3,8343x2
205;Festival Dress;26403;21154;1142;2604x2,4625x2,14048x4,14341x1
205;Festival Suit;26407;21542;1142;2604x2,4625x2,14048x4,14341x1
205;Netherflame Cuffs;1257458;254065;1120,1121;4339x10,7077x6,8343x3,249409x2,249430x4
205;Netherfroth Cuffs;1257457;254063;1120,1121;4339x10,7079x6,8343x3,249409x2,249430x4
205;Nethergeld Cuffs;1257456;254061;1120,1121;3577x6,4339x10,8343x3,249409x2,249430x4
205;Netherlight Cuffs;1257461;254071;1120,1121;4339x10,8343x3,11178x2,249409x2,249430x4
205;Netherpearl Cuffs;1257459;254067;1120,1121;4339x10,7971x6,8343x3,249409x2,249430x4
205;Nethershine Cuffs;1257460;254069;1120,1121;4339x10,8343x3,13926x1,249409x2,249430x4
205;Shadoweave Gloves;12071;10023;1048;4339x5,8343x2,10285x5
205;Stormcloth Boots;12090;10039;1143;4304x2,4339x6,7079x6,8343x3
210;Bolt of Runecloth;18401;14048;1048;14047x5
210;Frostweave Robe;18404;13868;348,1144,158,152;7079x2,14048x5,14341x1
210;Frostweave Tunic;18403;13869;345,165,152,301;7079x2,14048x5,14341x1
210;Red Mageweave Bag;12079;10051;1048;2604x2,4339x5,8343x2
210;Shadoweave Shoulders;12076;10028;1048;4339x5,8343x2,10285x4
215;Black Waistcord;1257469;254087;1120,1121;7971x6,8343x4,14048x4,249409x4,249430x4
215;Cindercloth Boots;12088;10044;1048;4304x2,4339x5,7077x1,8343x3
215;Cindercloth Vest;18408;14042;1145;7077x3,14048x5,14341x1
215;Earthenweave Cord;1257464;254077;1146;7076x2,14048x4,14341x1
215;Earthenweave Gloves;1257463;254075;1147;7076x1,14048x6,14341x1
215;Fiery Waistcord;1257468;254085;1120,1121;7077x6,8343x4,14048x4,249409x4,249430x4
215;Frostweave Gloves;18411;13870;345,1148,349,165;7080x1,14048x3,14341x1
215;Frothing Waistcord;1257467;254083;1120,1121;7079x6,8343x4,14048x4,249409x4,249430x4
215;Ghostweave Cord;1257462;254073;1149;9210x1,14048x4,14227x1,14341x1
215;Gilded Waistcord;1257466;254081;1120,1121;3577x6,8343x4,14048x4,249409x4,249430x4
215;Golden Waistcord;1257470;254089;1120,1121;8343x4,13926x2,14048x4,249409x4,249430x4
215;Radiant Waistcord;1257471;254091;1120,1121;8343x4,11178x2,14048x4,249409x4,249430x4
215;Runecloth Bag;18405;14046;668,1150;8170x2,14048x5,14341x1
215;Runecloth Reagent Bag;1257465;254079;1120,1121;8170x2,14048x4,14341x1,249431x1
215;Runecloth Robe;18406;13858;1151;14048x5,14227x1,14341x1
215;Runecloth Tunic;18407;13857;345,966,641,152;14048x5,14227x1,14341x1
215;Shadoweave Boots;12082;10031;1048;4304x2,4339x6,8343x3,10285x6
215;Soul Pouch;26085;21340;1128,1152;7972x2,8170x4,14048x6,14341x1
220;Dreamweave Circlet;12092;10041;1048;1529x1,4339x8,6037x1,8153x4,8343x3,10286x2
220;Ghostweave Belt;18410;14143;1153;9210x2,14048x3,14227x1,14341x1
220;Runecloth Cloak;18409;13860;1151;14048x4,14227x1,14341x1
225;Brightcloth Gloves;18415;14101;348,336,1154,1155;3577x2,14048x4,14341x1
225;Brightcloth Robe;18414;14100;345,333,1156,165;3577x2,14048x5,14341x1
225;Cindercloth Gloves;18412;14043;1145;7077x3,14048x4,14341x1
225;Earthenweave Boots;1257472;254093;1157;7076x2,8170x2,14048x4,14341x1
225;Ghostweave Gloves;18413;14142;1158,1153;9210x2,14048x4,14227x1,14341x1
225;Ghostweave Vest;18416;14141;1158;9210x4,14048x6,14227x1,14341x1
225;Runecloth Belt;18402;13856;1048;14048x3,14341x1
230;Brightcloth Cloak;18420;14103;345,175,1154,1159;3577x2,14048x4,14341x1
230;Cindercloth Cloak;18418;14044;779;7078x1,14048x5,14341x1
230;Enchanted Runecloth Bag;27659;22248;655;14048x5,14341x2,16203x2
230;Felcloth Pants;18419;14107;673;14048x5,14256x4,14341x1
230;Mooncloth;18560;14342;530;14256x2
230;Runecloth Gloves;18417;13863;668;8170x4,14048x4,14341x1
230;Wizardweave Leggings;18421;14132;1160;11176x1,14048x6,14341x1
235;Black Gloves;1257476;254101;368;7971x4,8343x4,14048x8,249409x2,249430x2
235;Black Sandals;1257482;254113;1161,1162;7971x6,8343x4,14048x6,249409x4,249427x4,249430x6
235;Cindercloth Pants;18434;14045;779;7078x1,14048x6,14341x1
235;Cloak of Fire;18422;14134;1163;7068x4,7077x4,7078x4,14048x6,14341x1
235;Fiery Gloves;1257475;254099;368;7077x4,8343x4,14048x8,249409x2,249430x2
235;Fiery Sandals;1257481;254111;1161,1162;7077x6,8343x4,14048x6,249409x4,249427x4,249430x6
235;Frostweave Pants;18424;13871;169,165,175,152;7080x1,14048x6,14341x1
235;Frothing Gloves;1257474;254097;368;7079x2,8343x4,14048x8,249409x2,249430x2
235;Frothing Sandals;1257480;254109;1161,1162;7079x6,8343x4,14048x6,249409x4,249427x4,249430x6
235;Gilded Gloves;1257473;254095;368;3577x2,8343x4,14048x8,249409x2,249430x2
235;Gilded Sandals;1257479;254107;1161,1162;3577x6,8343x4,14048x6,249409x4,249427x4,249430x6
235;Golden Gloves;1257477;254103;368;8343x4,13926x1,14048x8,249409x2,249430x2
235;Golden Sandals;1257483;254115;1161,1162;8343x4,13926x2,14048x6,249409x4,249427x4,249430x6
235;Radiant Gloves;1257478;254105;368;8343x4,11178x1,14048x8,249409x2,249430x2
235;Radiant Sandals;1257484;254117;1161,1162;8343x4,11178x2,14048x6,249409x4,249427x4,249430x6
235;Runecloth Boots;18423;13864;1151;8170x4,14048x4,14227x2,14341x1
240;Earthenweave Mantle;1257485;254119;1164;7076x1,14048x6,14341x1
240;Felcloth Boots;18437;14108;169,953,1165,165;8170x4,14048x6,14256x4,14341x1
240;Runecloth Pants;18438;13865;169,1166,165,175;14048x6,14227x2,14341x1
245;Brightcloth Pants;18439;14104;169,117,165,175;3577x4,14048x6,14227x1,14341x1
245;Earthenweave Leggings;1257488;254125;1167;7076x2,14048x6,14341x1
245;Felcloth Hood;18442;14111;169,165,175,152;14048x5,14256x4,14341x1
245;Ghostweave Pants;18441;14144;1168;9210x4,14048x6,14341x1
245;Mooncloth Leggings;18440;14137;169,165,152,350;14048x6,14341x1,14342x4
245;Robe of Winter Night;18436;14136;176;7080x4,12808x4,14048x10,14256x12,14341x1
250;Earthenweave Vest;1257486;254121;1169;7076x1,14048x8,14341x1
250;Ghostweave Mantle;1257489;254127;1170;9210x3,14048x5,14227x1,14341x1
250;Green Winter Clothes;44950;34087;435,433,434;2605x2,2997x1,14048x4,14341x1
250;Red Winter Clothes;44958;34085;431,432;2604x2,2997x1,14048x4,14341x1
250;Runecloth Cuffs;1257487;254123;386,1171;14048x5,14227x1,14341x1
250;Runecloth Headband;18444;13866;169,165,166,122;14048x4,14227x2,14341x1
255;Argent Boots;23664;19056;149;12809x2,12810x4,13926x2,14048x6,14227x2
255;Big Bag of Enchantment;27660;22249;1172;12810x4,14048x6,14227x4,14344x4
255;Earthenweave Cuffs;1257491;254131;1173;7076x1,14048x5,14341x1
255;Ghostweave Boots;1257490;254129;1174;8170x2,9210x2,14048x4,14227x1,14341x1
255;Mooncloth Bag;18445;14155;169,953,165,175;14048x4,14341x1,14342x1,249409x4,249430x2,249431x10
255;Mooncloth Reagent Bag;1257492;254133;679;14048x4,14341x1,14342x1,249409x1,249430x1,249431x10
255;Wisdom of the Timbermaw;23662;19047;407;7076x3,12803x3,14048x8,14227x2
255;Wizardweave Robe;18446;14128;1175;11176x2,14048x8,14341x1
260;Earthenweave Crown;1257494;254137;1176;7076x3,14048x6,14341x1
260;Felcloth Robe;18451;14106;995,962,171,351;12662x4,14048x8,14256x8,14341x2
260;Ghostweave Hood;1257493;254135;1177;9210x3,14048x6,14227x2,14341x1
260;Runecloth Shoulders;18449;13867;396,165,171,351;8170x4,14048x7,14227x2,14341x1
260;Wizardweave Turban;18450;14130;1175;7910x1,11176x4,14048x6,14341x1
265;Felcloth Shoulders;18453;14112;396,1178,165,171;8170x4,12662x4,14048x7,14256x6,14341x2
270;Mooncloth Vest;18447;14138;191,165,1179,1180;14048x6,14341x1,14342x4
275;Mooncloth Robe;22902;18486;1181,1182;13926x2,14048x6,14341x2,14342x4
275;Mooncloth Shoulders;18448;14139;169,165,152,403;14048x5,14341x1,14342x5
280;Cloak of Warding;22870;18413;1010;12360x1,12809x4,14048x12,14341x2
280;Felcloth Gloves;22867;18407;1010;12662x6,12808x8,14048x12,14256x20,14341x2
280;Inferno Gloves;22868;18408;1010;7078x10,7910x2,14048x12,14341x2
280;Mooncloth Circlet;18452;14140;379;12800x1,12810x2,14048x4,14341x2,14342x6
280;Mooncloth Gloves;22869;18409;1010;13926x2,14048x12,14341x2,14342x6
285;Felcloth Bag;26086;21341;1183;12810x6,14227x4,14256x12,20520x2
285;Mooncloth Boots;19435;15802;1184;7971x2,14048x6,14341x1,14342x4
285;Runed Stygian Belt;24902;20539;409;12810x2,14048x2,14227x2,14256x2,20520x6
285;Runed Stygian Boots;24903;20537;409;12810x2,14048x4,14227x2,14256x4,20520x6
285;Runed Stygian Leggings;24901;20538;409;14048x6,14227x2,14256x6,20520x8
285;Swarmtender's Gloves;1297123;275607;1185;7080x3,14048x4,14341x6,14343x1
285;Venomspew Gloves;1297120;275604;1185;7082x3,14048x4,14341x6,14343x1
290;Argent Shoulders;23665;19059;414;12809x2,14227x2,14342x5
290;Mantle of the Timbermaw;23663;19050;1011;7076x5,12803x5,14227x2,14342x5
290;Swarmtender's Cord;1297124;275608;1186;7080x3,14048x6,14341x6,14343x1
290;Venomspew Cord;1297121;275605;1186;7082x3,14048x6,14341x6,14343x1
295;Belt of the Archmage;22866;18405;1010;7078x10,7080x10,9210x8,14048x16,14341x6,14342x8,14344x4,249431x10
295;Gloves of Spell Mastery;18454;14146;417;9210x8,12364x4,12810x6,13926x4,14048x10,14341x2,14342x8,249431x10
295;Robe of the Archmage;18457;14152;178;7076x8,7078x8,7080x8,7082x8,14048x12,14341x2,249431x10
295;Robe of the Void;18458;14153;186;7078x8,12662x20,12808x8,14048x12,14256x40,14341x2,249431x10
295;Swarmtender's Footpads;1297125;275609;1186;7080x3,14048x5,14341x6,14343x1
295;Truefaith Vestments;18456;14154;189;9210x8,12811x2,13926x2,14048x12,14341x2,14342x8,249431x10
295;Venomspew Footpads;1297122;275606;1186;7082x3,14048x5,14341x6,14343x1
300;Boots of Conviction;1292964;273927;413;14048x16,14341x8,14342x2,274030x3
300;Bottomless Bag;18455;14156;417;14048x8,14341x2,14342x12,14344x2,249428x5,249429x5,249431x8
300;Bottomless Reagent Bag;1257495;254139;1187;14048x8,14341x2,14342x4,14344x2,249427x5,249428x5,249429x5
300;Demonheart Boots;1292980;273943;413;14048x16,14341x8,14342x2,274030x3
300;Demonheart Gloves;1292978;273941;413;14048x16,14341x8,14342x2,274030x3
300;Demonheart Leggings;1292977;273940;413;14048x22,14341x8,14342x3,274030x5
300;Demonheart Spaulders;1292979;273942;413;14048x16,14341x8,14342x2,274030x3
300;Gloves of Conviction;1292958;273921;413;14048x16,14341x8,14342x2,274030x3
300;Handguards of Conviction;1292962;273925;413;14048x16,14341x8,14342x2,274030x3
300;Leggings of Conviction;1292961;273924;413;14048x22,14341x8,14342x3,274030x5
300;Loom;1263080;279959;1188;4470x4,14048x4,273131x1
300;Manaflare Boots;1292944;273907;413;14048x16,14341x8,14342x2,274030x3
300;Manaflare Gloves;1292942;273905;413;14048x16,14341x8,14342x2,274030x3
300;Manaflare Mantle;1292943;273906;413;14048x16,14341x8,14342x2,274030x3
300;Manaflare Pants;1292941;273904;413;14048x22,14341x8,14342x3,274030x5
300;Mantle of Conviction;1292959;273922;413;14048x16,14341x8,14342x2,274030x3
300;Pants of Conviction;1292957;273920;413;14048x22,14341x8,14342x3,274030x5
300;Pauldrons of Conviction;1292963;273926;413;14048x16,14341x8,14342x2,274030x3
300;Rime-encrusted Boots;1306542;279268;690,691;14048x7,14342x2,274030x2
300;Treads of Conviction;1292960;273923;413;14048x16,14341x8,14342x2,274030x3
]],
}
-- Recipe scrolls: the item and the spell it teaches
FF.recipeItems = [[728:2543 2406:2158 2407:2163 2408:2164 2409:2169 2553:3230 2555:2335 2598:2389 2601:2403 2697:2542 2698:2545 2699:2547 2700:2548 2701:2549 2881:2667 2882:3330 2883:3295 2889:2795 3393:3172 3394:3174 3395:3175 3396:2333 3608:3297 3609:3321 3610:3325 3611:3334 3612:3336 3678:3370 3679:3371 3680:3372 3681:3373 3682:3376 3683:3377 3734:3397 3735:3398 3736:3399 3737:3400 3830:3450 3831:3451 3832:3453 3866:3493 3867:3495 3868:3497 3869:3500 3870:3504 3871:3505 3872:3507 3873:3511 3874:3513 3875:3515 4292:3758 4293:3762 4294:3767 4296:3769 4297:3771 4298:3775 4299:3773 4300:3777 4301:3779 4345:3847 4346:3844 4347:3849 4348:3868 4349:3851 4350:3856 4351:3858 4352:3860 4353:3863 4354:3872 4355:3862 4356:3864 4408:3928 4409:3933 4410:3940 4411:3944 4412:3954 4413:3959 4414:3960 4415:3966 4416:3968 4417:3972 4597:4508 4609:4094 4624:4942 5083:5244 5482:6412 5483:6413 5484:6414 5485:6415 5486:6416 5487:6417 5488:6418 5489:6419 5528:6501 5543:6518 5578:2673 5640:6617 5642:6624 5643:6618 5771:6686 5772:6688 5773:6692 5774:6693 5775:6695 5786:6702 5787:6703 5788:6704 5789:6705 5972:7133 5973:7149 5974:7153 6039:7213 6044:7221 6045:7222 6046:7224 6047:3503 6053:7255 6054:7256 6055:7257 6056:7258 6057:7259 6068:3449 6211:3188 6270:7630 6271:7629 6272:7633 6274:7639 6275:7643 6325:7751 6326:7752 6328:7753 6329:7754 6330:7755 6342:7443 6344:7766 6346:7776 6347:7782 6348:7786 6349:7793 6368:7827 6369:7828 6375:7859 6377:7867 6390:7892 6391:7893 6401:3870 6454:7935 6474:7953 6475:7954 6476:7955 6661:8238 6663:8240 6672:8243 6710:8322 6716:8339 6735:8367 6892:8607 7084:8793 7085:8795 7086:8797 7087:8789 7088:8802 7089:8786 7090:8784 7091:8782 7092:8780 7114:3854 7192:8895 7288:9064 7289:9070 7290:9072 7360:3765 7361:9146 7362:9147 7363:9148 7364:9149 7449:9195 7450:9197 7451:9202 7452:9207 7453:9208 7560:9269 7561:9273 7613:3772 7678:9513 7742:3971 7975:9933 7976:9939 7978:9811 7979:9813 7980:9814 7981:9818 7982:9820 7983:9945 7984:9950 7985:9952 7989:9964 7990:9970 7991:9966 7992:9995 7993:10005 7995:9937 8028:10009 8029:9997 8030:10013 8384:10490 8385:10509 8386:10520 8387:10531 8388:10550 8389:10560 8390:10562 8395:10525 8397:10533 8398:10542 8399:10554 8400:10564 8401:10568 8402:10570 8403:10529 8404:10544 8405:10546 8406:10566 8407:10572 8408:10574 8409:10516 9293:11453 9294:11458 9295:11464 9296:11466 9297:11468 9298:11472 9300:11477 9301:11476 9302:11473 9303:11459 9304:11479 9305:11480 9367:11643 10300:12056 10301:12059 10302:12060 10311:12064 10312:12066 10314:12075 10315:12078 10316:12047 10317:12080 10318:12081 10320:12084 10321:12085 10323:12089 10325:12091 10326:12093 10424:12259 10463:12086 10601:12587 10602:12597 10603:12607 10604:12614 10605:12615 10606:12616 10607:12617 10608:12620 10609:12624 10644:11456 10713:11454 10728:3873 10858:3494 11038:13380 11039:13419 11081:13464 11098:13522 11101:13536 11150:13612 11151:13617 11152:13620 11163:13646 11164:13653 11165:13655 11166:13698 11167:13687 11168:13689 11202:13817 11203:13841 11204:13846 11205:13868 11206:13882 11207:13898 11208:13915 11223:13931 11224:13933 11225:13945 11226:13947 11610:15292 11611:15294 11612:15296 11614:15293 11615:15295 11813:15596 11827:15633 11828:15628 12162:3492 12163:3496 12164:3498 12226:15935 12227:15853 12228:15855 12229:15856 12231:15861 12232:15863 12233:15865 12239:15906 12240:15910 12261:15973 12682:16642 12683:16643 12684:16644 12685:16645 12687:16646 12688:16647 12689:16648 12690:16649 12691:16650 12692:16651 12693:16652 12694:16653 12695:16654 12696:16667 12697:16656 12698:16660 12699:16655 12700:16657 12701:16658 12702:16659 12703:16661 12704:16662 12705:16663 12706:16664 12707:16665 12711:16724 12713:16725 12714:16726 12715:16730 12716:16728 12717:16729 12718:16731 12719:16732 12720:16741 12728:16746 12819:16969 12821:16970 12823:16971 12824:16973 12825:16978 12827:16983 12828:16984 12830:16985 12833:16988 12834:16990 12835:16991 12836:16992 12837:16993 12838:16994 12839:16995 12958:17187 13287:4096 13288:4097 13308:3957 13309:3939 13310:3979 13311:3969 13476:17552 13477:17553 13478:17554 13479:17555 13481:17557 13482:17559 13484:17561 13485:17562 13486:17563 13487:17564 13488:17565 13489:17566 13490:17570 13491:17571 13492:17572 13493:17573 13494:17574 13495:17575 13496:17576 13497:17577 13499:17578 13501:17580 13518:17634 13519:17635 13520:17636 13521:17637 13522:17638 13939:18238 13940:18239 13941:18241 13942:18240 13943:18242 13945:18243 13946:18244 13947:18245 13948:18246 13949:18247 14466:18403 14467:18404 14468:18405 14469:18406 14470:18407 14471:18408 14472:18409 14473:18410 14474:18411 14476:18412 14477:18413 14478:18414 14479:18415 14480:18416 14481:18417 14482:18418 14483:18419 14484:18420 14485:18421 14486:18422 14488:18423 14489:18424 14490:18434 14491:18438 14492:18437 14493:18436 14494:18439 14495:18441 14496:18442 14497:18440 14498:18444 14499:18445 14500:18446 14501:18447 14504:18449 14505:18450 14506:18451 14507:18448 14508:18453 14509:18452 14510:18455 14511:18454 14512:18456 14513:18457 14514:18458 14526:18560 14627:3869 14630:3857 14634:3454 14635:3778 14639:3952 15724:19048 15725:19049 15726:19050 15727:19051 15728:19052 15729:19053 15730:19054 15731:19055 15732:19059 15733:19060 15734:19061 15735:19062 15737:19063 15738:19064 15739:19065 15740:19066 15741:19067 15743:19070 15744:19071 15745:19072 15746:19073 15747:19074 15748:19075 15749:19076 15751:19077 15752:19078 15753:19079 15755:19081 15756:19082 15757:19083 15758:19084 15759:19085 15760:19086 15761:19087 15762:19088 15763:19089 15764:19090 15765:19091 15768:19092 15770:19094 15771:19095 15772:19097 15773:19098 15774:19100 15775:19101 15776:19102 15777:19103 15779:19104 15781:19107 16041:19790 16042:19791 16043:19792 16044:19793 16045:19794 16046:19814 16047:19795 16048:19796 16049:19799 16050:19815 16051:19800 16052:19819 16053:19825 16054:19830 16055:19831 16056:19833 16110:15933 16111:15915 16112:7929 16113:10840 16214:20008 16215:20020 16216:20014 16217:20017 16218:20009 16219:20012 16220:20024 16221:20026 16222:20016 16223:20029 16224:20015 16242:20028 16243:20051 16244:20013 16245:20023 16246:20010 16247:20030 16248:20033 16249:20036 16250:20031 16251:20011 16252:20034 16253:20025 16254:20032 16255:20035 16767:20626 17062:20916 17200:21143 17201:21144 17706:21913 17709:21923 17720:21940 17722:21943 17724:21945 17725:21931 18046:22480 18160:9513 18235:22704 18239:22711 18257:22732 18267:22761 18291:22797 18414:22866 18415:22867 18416:22868 18417:22869 18418:22870 18487:22902 18514:22921 18515:22922 18516:22923 18517:22926 18518:22927 18519:22928 18647:23066 18648:23068 18649:23067 18650:23069 18651:23071 18652:23077 18653:23078 18654:23096 18655:23079 18656:23080 18657:23081 18658:23082 18661:23129 18731:23190 18949:23399 19027:23507 19202:23628 19203:23632 19204:23629 19205:23633 19215:23662 19216:23664 19217:23665 19218:23663 19326:23703 19327:23704 19328:23705 19329:23706 19442:23787 19445:23800 19446:23801 19447:23802 20075:24418 20253:19068 20254:19080 20546:24901 20547:24903 20548:24902 20553:24912 20554:24914 20555:24913 20576:24940 20732:25081 20733:25082 20752:25125 20753:25126 20754:25127 20755:25128 20758:25124 21099:25704 21219:25954 21358:26085 21547:26277 21548:26279 21722:26403 21723:26407 21724:26416 21725:26417 21726:26418 21727:26420 21728:26421 21729:26422 21730:26423 21731:26424 21732:26425 21733:26426 21734:26427 21735:26428 21737:26443 21738:26442 22307:27658 22308:27659 22309:27660 22389:27832 22390:27830 22392:27837 22729:28327 34261:44950 34262:44953 34319:44958 211247:428424 215369:435841 215370:435848 236754:1244421 249474:1248458 249475:1248459 249476:1248752 249477:1248754 249478:1248755 249479:1248757 249480:1248760 249481:1248805 249482:1248703 249483:1248739 249484:1248745 249485:1248748 249486:1248460 249487:1248461 249488:1248497 249489:1248498 249493:1248974 249494:1249006 249495:1249015 249496:1249019 249502:1249057 249503:1249058 249504:1249059 249505:1249060 249506:1249061 249507:1249064 249508:1249069 249509:1249070 249510:1249071 249511:1248510 249512:1248509 249513:1248511 249514:1248500 249515:1248505 249516:1248528 249519:1249107 249520:1249112 249521:1249114 249523:1248668 249524:1248599 249525:1248607 249526:1248636 249529:1249128 249530:1249152 249532:1249154 249534:1213626 249535:1248645 249536:1213622 249537:1248650 249538:1248661 249539:1248665 249879:1249957 249880:1249958 249881:1249959 249882:1249960 249883:1249961 249884:1249962 249885:1249963 249886:1249964 249887:1249965 249888:1249966 249889:1249967 249890:1249968 250173:1250142 250175:1250144 250176:1250145 250177:1250146 250178:1250147 250179:1250148 250180:1250149 250181:1250150 250182:1250151 250183:1250152 250184:1250153 250185:1250154 250186:1250155 250187:1250156 250188:1250157 250189:1250158 250363:1250776 250364:1250777 250365:1250778 250366:1250779 250367:1250780 250368:1250781 250369:1250782 250370:1250783 250371:1250784 250372:1250785 250373:1250786 250374:1250787 250375:1250788 250376:1250789 250377:1250790 250378:1250791 250379:1250792 250380:1250793 250381:1250794 250382:1250795 250383:1250796 250384:1250797 250385:1250798 250386:1250799 250387:1250800 250388:1250801 250389:1250802 250976:1251729 250977:1251730 250978:1251731 250979:1251732 250980:1251733 250981:1251734 250982:1251735 250983:1251736 250984:1251737 250985:1251738 250986:1251739 250987:1251740 250988:1251741 250989:1251742 250990:1251743 250992:1251745 250993:1251747 250994:1251748 250995:1251749 250997:1251751 250998:1251752 250999:1251753 251335:1252232 251336:1252233 251337:1252234 251338:1252235 251339:1252236 251340:1252237 251341:1252238 251342:1252239 251343:1252240 251344:1252241 251345:1252242 251346:1252243 251347:1252244 251348:1252245 251349:1252246 251350:1252247 251351:1252248 251352:1252249 251353:1252250 251354:1252251 251355:1252252 251356:1252253 251357:1252254 251358:1252255 251359:1252256 251360:1252257 251361:1252258 251362:1252259 251363:1252260 251364:1252261 251365:1252262 251366:1252263 251367:1252264 251368:1252265 251369:1252266 251370:1252267 251371:1252268 251372:1252269 251373:1252270 251374:1252271 251375:1252272 251376:1252273 251377:1252274 251378:1252275 251379:1252276 251380:1252277 251381:1252278 251382:1252279 251383:1252280 251384:1252281 251385:1252282 251386:1252283 251387:1252284 251388:1252285 251389:1252286 251390:1252287 251391:1252288 251392:1252289 251393:1252290 251394:1252291 251395:1252292 251396:1252293 251397:1252294 251398:1252295 251399:1252296 251400:1252297 251401:1252298 251402:1252299 251403:1252300 251404:1252301 251405:1252302 251406:1252303 251407:1252304 251413:1252310 251414:1252311 251415:1252312 251416:1252313 251417:1252314 251418:1252315 251419:1252316 251420:1252317 251421:1252318 251422:1252319 251423:1252320 251424:1252321 251425:1252322 251426:1252323 251427:1252324 251428:1252325 251429:1252326 251430:1252327 251431:1252328 251432:1252329 251433:1252330 251434:1252331 251435:1252332 251436:1252333 251437:1252334 251438:1252335 251439:1252336 251440:1252337 251441:1252338 251442:1252339 251443:1252340 251444:1252341 251447:1252344 251448:1252345 251449:1252346 251451:1252348 251452:1252349 251453:1252350 251454:1252351 251455:1252352 251456:1252353 251457:1252354 251458:1252355 251459:1252356 251460:1252357 251461:1252358 251462:1252359 251463:1252360 251464:1252361 251465:1252362 251466:1252363 251467:1252364 251468:1252365 251469:1252366 251470:1252367 251471:1252368 251526:1252566 252761:1255146 252762:1255145 252763:1255144 252764:1255143 252765:1255142 252766:1255141 252767:1255140 252768:1255139 252769:1255138 252770:1255137 252771:1255136 252772:1255135 252773:1255134 252774:1255133 252775:1255132 252776:1255131 252777:1255130 252778:1255129 252779:1255128 252780:1255127 252781:1255126 252782:1255125 252783:1255124 252784:1255123 252786:1255121 252787:1255120 252788:1255119 252789:1255118 252790:1255117 252791:1255116 252792:1255115 252793:1255114 252794:1255113 252795:1255112 252796:1255111 252797:1255110 252798:1255109 252799:1255108 252800:1255107 252801:1255106 252802:1255105 252803:1255104 252804:1255103 252805:1255102 252806:1255101 252807:1255100 252808:1255099 252809:1255098 252810:1255097 252811:1255096 252812:1255095 252814:1255093 252815:1255092 252816:1255091 252817:1255090 252818:1255089 252819:1255088 252820:1255087 252821:1255086 252822:1255085 252823:1255084 252824:1255083 252825:1255082 252826:1255081 252827:1255080 252828:1255079 252829:1255078 252830:1255077 252831:1255076 252832:1255075 252833:1255074 252834:1255073 252836:1255071 252837:1255070 252838:1255069 252839:1255068 252840:1255067 252841:1255066 252842:1255065 252843:1255064 252844:1255063 252845:1255062 252846:1255061 252847:1255060 252848:1255059 252849:1255058 252850:1255057 252851:1255056 252852:1255055 252853:1255054 252854:1255053 252855:1255052 252856:1255051 252857:1255050 252858:1255049 252859:1255048 252860:1255047 252861:1255046 252862:1255045 252863:1255044 252864:1255043 252865:1255042 252866:1255041 252867:1255040 252868:1255039 252869:1255038 252870:1255037 252871:1255036 252872:1255035 252873:1255034 252874:1255033 252875:1255032 252876:1255031 252877:1255030 252878:1255029 252879:1255028 252880:1255027 252881:1255026 252882:1255025 252883:1255024 252884:1255023 252885:1255022 252886:1255021 252887:1255020 252888:1255019 252889:1255018 252890:1255017 252891:1255016 252892:1255015 252893:1255014 252894:1255013 252895:1255012 252896:1255011 252897:1255010 252898:1255009 252899:1255008 252900:1255007 252901:1255006 252902:1255005 252903:1255004 252904:1255003 252905:1255002 252906:1255001 252907:1255000 252908:1254999 252909:1254998 252910:1254997 252911:1254996 252912:1254995 252913:1254994 252914:1254993 252915:1254992 252916:1254991 252917:1254990 252918:1254989 252919:1254988 252920:1254987 252921:1254986 252922:1254985 252923:1254984 252924:1254983 252925:1254982 252926:1254981 252927:1254980 252928:1254979 252929:1254978 252930:1254977 252931:1254976 252932:1254975 252933:1254974 252934:1254973 252935:1254972 252936:1254971 252937:1254970 252938:1254969 252939:1254968 252940:1254967 252941:1254966 252942:1254965 253665:1257013 253668:1257017 253890:1257370 253892:1257371 253894:1257372 253896:1257373 253898:1257374 253900:1257375 253902:1257376 253904:1257377 253906:1257378 253908:1257379 253910:1257380 253912:1257381 253914:1257382 253916:1257383 253918:1257384 253920:1257385 253922:1257386 253924:1257387 253926:1257388 253928:1257389 253930:1257390 253932:1257391 253934:1257392 253936:1257393 253938:1257394 253940:1257395 253942:1257396 253944:1257397 253946:1257398 253948:1257399 253950:1257400 253952:1257401 253954:1257402 253956:1257403 253958:1257404 253960:1257405 253962:1257406 253964:1257407 253966:1257408 253968:1257409 253970:1257410 253972:1257411 253974:1257412 253976:1257413 253978:1257414 253980:1257415 253982:1257416 253984:1257417 253986:1257418 253988:1257419 253990:1257420 253992:1257421 253994:1257422 253996:1257423 253998:1257424 254000:1257425 254014:1257432 254016:1257433 254018:1257434 254020:1257435 254022:1257436 254024:1257437 254026:1257438 254028:1257439 254030:1257440 254032:1257441 254034:1257442 254036:1257443 254038:1257444 254040:1257445 254042:1257446 254044:1257447 254046:1257448 254048:1257449 254050:1257450 254052:1257451 254054:1257452 254056:1257453 254058:1257454 254060:1257455 254062:1257456 254064:1257457 254066:1257458 254068:1257459 254070:1257460 254072:1257461 254074:1257462 254076:1257463 254078:1257464 254080:1257465 254082:1257466 254084:1257467 254086:1257468 254088:1257469 254090:1257470 254092:1257471 254094:1257472 254096:1257473 254098:1257474 254100:1257475 254102:1257476 254104:1257477 254106:1257478 254108:1257479 254110:1257480 254112:1257481 254114:1257482 254116:1257483 254118:1257484 254120:1257485 254122:1257486 254124:1257487 254126:1257488 254128:1257489 254130:1257490 254132:1257491 254134:1257492 254136:1257493 254138:1257494 254140:1257495 254681:12062 254682:12063 254684:12083 254685:12087 254686:12090 255723:1244434 255724:1259343 255725:1244435 255726:1259348 255727:1259344 255728:1259341 255729:1244436 255730:1259349 255731:1259345 263511:1270633 263513:1270635 264201:1266893 264202:1266905 264203:1266906 264204:1266907 264205:1266908 264206:1266909 264207:1266910 264208:1266911 264209:1266912 264210:1266913 264211:1266914 264212:1266915 264213:1266916 264214:1266917 264215:1266918 264216:1266919 264217:1266920 264218:1266921 264219:1266922 264220:1266923 264221:1266924 264222:1266925 264223:1266926 264224:1266927 264225:1266928 264226:1266929 264227:1266930 264228:1266931 264229:1266932 264230:1266933 264231:1266934 264232:1266935 264233:1266936 264234:1266937 264235:1266938 264237:1266940 269901:1286792 269903:1286796 273085:1263005 273086:1263041 273087:1283400 273092:1263034 273096:1263031 273097:1262975 273098:1262985 273099:1263032 273101:1291341 273102:1262978 273103:1263056 273105:1262996 273106:1262980 273109:1262982 273112:1263078 273113:1263073 273115:1263067 273116:1263082 273117:1263083 273118:1263001 273119:1262998 273120:1263070 273121:1263079 273122:1263071 273124:1263080 273141:1262990 273952:1292920 273953:1292921 273954:1292923 273955:1292924 273956:1292925 273957:1292926 273958:1292927 273959:1292928 273960:1292929 273961:1292930 273962:1292931 273963:1292932 273964:1292933 273965:1292934 273966:1292935 273967:1292936 273968:1292937 273969:1292938 273970:1292939 273971:1292940 273972:1292941 273973:1292942 273974:1292943 273975:1292944 273976:1292945 273977:1292946 273978:1292947 273979:1292948 273980:1292949 273981:1292950 273982:1292951 273983:1292952 273984:1292953 273985:1292954 273986:1292955 273987:1292956 273988:1292957 273989:1292958 273990:1292959 273991:1292960 273992:1292961 273993:1292962 273994:1292963 273995:1292964 273996:1292965 273997:1292966 273998:1292967 273999:1292968 274000:1292969 274001:1292970 274002:1292971 274003:1292972 274004:1292973 274005:1292974 274006:1292975 274007:1292976 274008:1292977 274009:1292978 274010:1292979 274011:1292980 274012:1292981 274013:1292982 274014:1292983 274015:1292984 274016:1292985 274017:1292986 274018:1292987 274019:1292988 274049:1293088 274277:1293559 274278:1293560 274279:1293561 274280:1293562 274389:1293849 274390:1293850 274391:1219577 274392:1219578 274393:1219579 274394:1219580 274395:1219581 274398:1248640 274399:1219587 274400:1220623 274401:1220624 274415:1294014 274424:1294054 274491:1294289 274972:1295805 274977:1295834 275580:1297120 275581:1297121 275582:1297122 275583:1297123 275584:1297124 275585:1297125 275586:1297126 275587:1297127 275588:1297128 275589:1297129 275590:1297130 275591:1297131 275592:1297132 275593:1297133 275594:1297134 275595:1297135 275596:1297136 275597:1297137 275598:1297138 275599:1297139 275600:1297140 275601:1297141 275602:1297142 275603:1297143 276542:1299914 276543:1299915 276544:1299916 276545:1299917 276928:1301421 276929:1301422 276930:1301423 276931:1301424 276932:1301425 276933:1301426 276934:1301427 276935:1301428 276936:1301429 276937:1301430 276938:1301431 276939:1301432 276940:1301433 276941:1301434 276942:1301435 276943:1301436 276944:1301437 276945:1301438 276946:1301439 276947:1301440 276948:1301441 276949:1301442 276950:1301443 276951:1301444 276952:1301445 276953:1301446 276954:1301447 276955:1301448 276956:1301449 276957:1301450 276958:1301451 276959:1301452 276960:1301453 276961:1301454 276962:1301455 276963:1301456 276964:1301457 276965:1301458 276966:1301459 276967:1301460 276968:1301461 276969:1301462 276970:1301463 276971:1301464 276972:1301465 276973:1301466 276974:1301468 276975:1301469 276976:1301526 276977:1301527 276978:1301528 276979:1301529 276980:1301530 276981:1301531 276982:1301532 276983:1301533 276984:1301534 276985:1301535 276986:1301536 276987:1301537 276988:1301538 276989:1301539 276990:1301540 276991:1301541 277470:1302161 277673:1302598 277716:1302604 279297:1306522 279317:1306542 280321:1308178 280322:1308179 280323:1308180 280325:1308183 280326:1308184 280327:1308185 280328:1308186 284870:1317270 284871:1317279 285285:1317958 285286:1317959 285287:1317960 285288:1317961 285289:1317962 285290:1317963 285291:1317964 286153:1319313 288206:11447 289560:1328948]]

-- item = "name|where to get it" (nothing after | means: see the farming pages, or craft it)
FF.materials = {
[118]="Minor Healing Potion|Drops in Tirisfal Glades (Vile Fin Puddlejumper, Darkeye Bonecaster); Teldrassil (Bloodfeather Fury, Bloodfeather Wind Witch); Mulgore (Windfury Sorceress, Windfury Matriarch)",
[159]="Refreshing Spring Water|Sold by trade supply vendors",
[723]="Goretusk Liver|Drops in Westfall (Goretusk, Young Goretusk); Redridge Mountains (Great Goretusk); Elwynn Forest (Young Goretusk)",
[729]="Stringy Vulture Meat|Drops in Westfall (Fleshripper, Young Fleshripper); Thousand Needles (Salt Flats Vulture, Salt Flats Scavenger); Elwynn Forest (Young Fleshripper)",
[730]="Murloc Eye|Drops in Westfall (Murloc Tidehunter, Murloc Oracle); Silverpine Forest (Vile Fin Lakestalker, Vile Fin Tidecaller); Darkshore (Greymist Oracle, Greymist Tidehunter)",
[731]="Goretusk Snout|Drops in Westfall (Goretusk, Young Goretusk); Elwynn Forest (Young Goretusk)",
[765]="Silverleaf|",
[769]="Chunk of Boar Meat|Drops in Durotar (Dire Mottled Boar, Elder Mottled Boar); Elwynn Forest (Rockhide Boar, Stonetusk Boar); Dun Morogh (Large Crag Boar, Elder Crag Boar)",
[774]="Malachite|From mining Copper Vein",
[783]="Light Hide|",
[785]="Mageroyal|",
[814]="Flask of Oil|Drops in Westfall (Harvest Watcher, Harvest Golem); Wetlands (Black Ooze, Black Slime); The Barrens (Venture Co. Overseer, Boss Copperplug)",
[818]="Tigerseye|From mining Copper Vein",
[929]="Healing Potion|Sold by trade supply vendors",
[1015]="Lean Wolf Flank|Drops in Ashenvale (Ghostpaw Runner, Ghostpaw Howler); Duskwood (Young Black Ravager, Rabid Dire Wolf); Elwynn Forest (Starving Dire Wolf, Rabid Dire Wolf)",
[1080]="Tough Condor Meat|Drops in Redridge Mountains (Dire Condor)",
[1081]="Crisp Spider Meat|Drops in Arathi Highlands (Giant Plains Creeper, Plains Creeper); Hillsbrad Foothills (Giant Moss Creeper, Forest Moss Creeper); Ashenvale (Wildthorn Lurker, Wildthorn Venomspitter)",
[1179]="Ice Cold Milk|Sold by trade supply vendors",
[1205]="Melon Juice|Sold by trade supply vendors",
[1206]="Moss Agate|From mining Tin Vein, Silver Vein, Ooze Covered Silver Vein",
[1210]="Shadowgem|From mining Copper Vein, Tin Vein, Silver Vein",
[1251]="Linen Bandage|",
[1288]="Large Venom Sac|Drops in Hillsbrad Foothills (Giant Moss Creeper, Elder Moss Creeper); Ashenvale (Wildthorn Lurker, Wildthorn Venomspitter); Desolace (Scorpashi Snapper)",
[1468]="Murloc Fin|Drops in Westfall (Murloc Minor Oracle, Murloc Warrior); Wetlands (Bluegill Raider, Bluegill Murloc); Redridge Mountains (Murloc Flesheater, Murloc Scout)",
[1475]="Small Venom Sac|Drops in Stonetalon Mountains (Deepmoss Webspinner, Deepmoss Venomspitter); Duskwood (Pygmy Venom Web Spider, Venom Web Spider); Loch Modan (Forest Lurker, Cliff Lurker)",
[1529]="Jade|From mining Tin Vein, Gold Vein, Iron Deposit",
[1645]="Moonberry Juice|Sold by trade supply vendors",
[1705]="Lesser Moonstone|From mining Tin Vein, Gold Vein, Silver Vein",
[1708]="Sweet Nectar|Sold by trade supply vendors",
[2251]="Gooey Spider Leg|Drops in Arathi Highlands (Giant Plains Creeper, Plains Creeper); Hillsbrad Foothills (Giant Moss Creeper, Forest Moss Creeper); Ashenvale (Wildthorn Stalker, Wildthorn Lurker)",
[2289]="Scroll of Strength II|Sold by Super-Seller 680, Desolace; Professor Thaddeus Paleo, Elwynn Forest (Alliance). Drops in Desolace (Maraudine Windchaser, Maraudine Wrangler); Stranglethorn Vale (Skullsplitter Warrior, Skullsplitter Axe Thrower); Arathi Highlands (Highland Thrasher, Daggerspine Raider)",
[2312]="Fine Leather Gloves|",
[2313]="Medium Armor Kit|Drops from Olaf",
[2318]="Light Leather|",
[2319]="Medium Leather|Sold by Lhara, Elwynn Forest (Alliance). Drops in Feralas (Mushgog, The Razza)",
[2320]="Coarse Thread|Sold by trade supply vendors",
[2321]="Fine Thread|Sold by trade supply vendors",
[2324]="Bleach|Sold by trade supply vendors",
[2325]="Black Dye|Sold by trade supply vendors",
[2447]="Peacebloom|",
[2449]="Earthroot|",
[2450]="Briarthorn|",
[2452]="Swiftthistle|",
[2453]="Bruiseweed|",
[2454]="Elixir of Minor Strength|",
[2455]="Minor Mana Potion|Sold by Dawn Brightstar, Elwynn Forest (Alliance); Lizzarik, The Barrens. Drops in Thousand Needles (Galak Windchaser, Galak Scout); The Barrens (Galak Windchaser, Southsea Privateer); Westfall (Riverpaw Taskmaster, Riverpaw Scout)",
[2457]="Elixir of Minor Agility|",
[2458]="Elixir of Minor Fortitude|",
[2459]="Swiftness Potion|Drops from Eric \"The Swift\"",
[2589]="Linen Cloth|",
[2592]="Wool Cloth|",
[2594]="Flagon of Dwarven Honeymead|Sold by trade supply vendors",
[2596]="Skin of Dwarven Stout|Sold by trade supply vendors",
[2604]="Red Dye|Sold by trade supply vendors",
[2605]="Green Dye|Sold by trade supply vendors",
[2672]="Stringy Wolf Meat|Drops in Mulgore (Prairie Wolf Alpha, Prairie Stalker); Tirisfal Glades (Ravenous Darkhound, Decrepit Darkhound); Elwynn Forest (Prowler, Mangy Wolf)",
[2673]="Coyote Meat|Drops in Westfall (Coyote, Coyote Packleader); Elwynn Forest (Coyote)",
[2674]="Crawler Meat|Drops in Darkshore (Pygmy Tide Crawler, Tide Crawler); Ashenvale (Spined Crawler, Clattering Crawler); Westfall (Shore Crawler, Sand Crawler)",
[2675]="Crawler Claw|Drops in Darkshore (Pygmy Tide Crawler, Raging Reef Crawler); Ashenvale (Spined Crawler, Clattering Crawler); Westfall (Shore Crawler, Sand Crawler)",
[2677]="Boar Ribs|Drops in Westfall (Goretusk, Young Goretusk); Loch Modan (Mangy Mountain Boar, Mountain Boar); Redridge Mountains (Great Goretusk)",
[2678]="Mild Spices|Sold by trade supply vendors",
[2686]="Thunder Ale|Sold by Innkeeper Belm, Dun Morogh (Alliance); Yanni Stoutheart, Loch Modan (Alliance)",
[2692]="Hot Spices|Sold by trade supply vendors",
[2723]="Bottle of Dalaran Noir|Sold by trade supply vendors",
[2770]="Copper Ore|",
[2771]="Tin Ore|",
[2772]="Iron Ore|",
[2775]="Silver Ore|",
[2776]="Gold Ore|",
[2835]="Rough Stone|From mining Copper Vein",
[2836]="Coarse Stone|From mining Tin Vein",
[2838]="Heavy Stone|From mining Iron Deposit, Ooze Covered Iron Deposit",
[2840]="Copper Bar|",
[2841]="Bronze Bar|Drops from Target Dummy",
[2842]="Silver Bar|Quest: Captain Sanders' Hidden Treasure (4/4), Westfall",
[2880]="Weak Flux|Sold by trade supply vendors",
[2886]="Crag Boar Rib|Drops in Dun Morogh (Large Crag Boar, Crag Boar); Loch Modan (Scarred Crag Boar)",
[2894]="Rhapsody Malt|Sold by Innkeeper Belm, Dun Morogh (Alliance); Yanni Stoutheart, Loch Modan (Alliance)",
[2924]="Crocolisk Meat|Drops in Wetlands (Wetlands Crocolisk, Giant Wetlands Crocolisk); Durotar (Dreadmaw Crocolisk, Corrupted Dreadmaw Crocolisk); The Barrens (Dreadmaw Crocolisk, Corrupted Dreadmaw Crocolisk)",
[2928]="Dust of Decay|Sold by trade supply vendors",
[2930]="Essence of Pain|Sold by trade supply vendors",
[2934]="Ruined Leather Scraps|",
[2996]="Bolt of Linen Cloth|Drops in Thousand Needles (Galak Windchaser); The Barrens (Galak Windchaser, Bristleback Hunter); Ashenvale (Wrathtail Sea Witch, Wrathtail Sorceress)",
[2997]="Bolt of Woolen Cloth|Drops in Ashenvale (Wrathtail Sea Witch, Forsaken Intruder); Wetlands (Mosshide Fenrunner, Dragonmaw Raider); Hillsbrad Foothills (Syndicate Watchman, Hillsbrad Miner)",
[3013]="Scroll of Protection|Sold by Dawn Brightstar, Elwynn Forest (Alliance); Adair Gilroy, Stormwind City (Alliance). Drops in Tirisfal Glades (Vile Fin Minor Oracle, Scarlet Zealot); Teldrassil (Bloodfeather Matriarch, Bloodfeather Fury); The Barrens (Bristleback Interloper, Venture Co. Supervisor)",
[3172]="Boar Intestines|Drops in Westfall (Goretusk, Young Goretusk); Loch Modan (Mangy Mountain Boar, Mountain Boar); Redridge Mountains (Great Goretusk)",
[3173]="Bear Meat|Drops in Darkshore (Thistle Bear, Rabid Thistle Bear); Silverpine Forest (Ferocious Grizzled Bear, Giant Grizzled Bear); Ashenvale (Elder Ashenvale Bear, Giant Ashenvale Bear)",
[3174]="Spider Ichor|Drops in Ashenvale (Wildthorn Stalker, Wildthorn Lurker); Duskwood (Black Widow Hatchling, Venom Web Spider); Stonetalon Mountains (Deepmoss Webspinner, Deepmoss Venomspitter)",
[3182]="Spider's Silk|Drops in Arathi Highlands (Plains Creeper, Giant Plains Creeper); Hillsbrad Foothills (Elder Moss Creeper, Giant Moss Creeper); Ashenvale (Wildthorn Lurker, Wildthorn Venomspitter)",
[3355]="Wild Steelbloom|",
[3356]="Kingsblood|",
[3357]="Liferoot|",
[3358]="Khadgar's Whisker|",
[3369]="Grave Moss|",
[3371]="Empty Vial|Sold by trade supply vendors",
[3372]="Leaded Vial|Sold by trade supply vendors",
[3383]="Elixir of Wisdom|",
[3385]="Lesser Mana Potion|Sold by trade supply vendors",
[3389]="Elixir of Lesser Defense|",
[3390]="Elixir of Lesser Agility|",
[3391]="Elixir of Ogre Strength|",
[3404]="Buzzard Wing|Drops in Desolace (Dread Flyer, Dread Swoop); Tanaris (Fire Roc, Searing Roc); Arathi Highlands (Young Mesa Buzzard, Mesa Buzzard)",
[3466]="Strong Flux|Sold by trade supply vendors",
[3470]="Rough Grinding Stone|",
[3478]="Coarse Grinding Stone|",
[3486]="Heavy Grinding Stone|",
[3575]="Iron Bar|",
[3576]="Tin Bar|Quest: Ingredients for the Forge, Loch Modan",
[3577]="Gold Bar|",
[3667]="Tender Crocolisk Meat|Drops in Dustwallow Marsh (Drywallow Vicejaw, Drywallow Snapper); Wetlands (Wetlands Crocolisk, Young Wetlands Crocolisk); The Barrens (Drywallow Snapper, Drywallow Vicejaw)",
[3685]="Raptor Egg|Drops in Wetlands (Highland Razormaw, Mottled Raptor); Arathi Highlands (Highland Thrasher, Highland Strider); Stranglethorn Vale (Lashtail Raptor, Stranglethorn Raptor)",
[3712]="Turtle Meat|Drops in Dustwallow Marsh (Mudrock Tortoise, Mudrock Spikeshell); Tanaris (Steeljaw Snapper, Surf Glider); The Hinterlands (Saltwater Snapjaw)",
[3713]="Soothing Spices|Sold by trade supply vendors",
[3730]="Big Bear Meat|Drops in Hillsbrad Foothills (Elder Gray Bear, Vicious Gray Bear); Ashenvale (Elder Ashenvale Bear, Ashenvale Bear); Alterac Mountains (Elder Gray Bear, Gray Bear)",
[3731]="Lion Meat|Drops in Hillsbrad Foothills (Mountain Lion, Starving Mountain Lion); Alterac Mountains (Mountain Lion, Hulking Mountain Lion); Western Plaguelands (Hulking Mountain Lion, Mountain Lion)",
[3818]="Fadeleaf|",
[3819]="Wintersbite|",
[3820]="Stranglekelp|",
[3821]="Goldthorn|",
[3823]="Lesser Invisibility Potion|",
[3824]="Shadow Oil|",
[3827]="Mana Potion|Sold by Nandar Branson, Hillsbrad Foothills (Alliance); Bro'kin, Alterac Mountains. Drops in Thousand Needles (Galak Mauler, Galak Windchaser); The Barrens (Galak Mauler, Galak Windchaser); Dustwallow Marsh (Mirefin Muckdweller, Mirefin Warrior)",
[3829]="Frost Oil|Drops in Un'Goro Crater (Tar Creeper); Felwood (Deadwood Gardener); The Hinterlands (Vilebranch Witch Doctor)",
[3857]="Coal|Sold by trade supply vendors",
[3858]="Mithril Ore|",
[3859]="Steel Bar|",
[3860]="Mithril Bar|",
[3864]="Citrine|From mining Gold Vein, Mithril Deposit, Truesilver Deposit",
[4096]="Coarse Gorilla Hair|Drops in Stranglethorn Vale (Elder Mistvale Gorilla, Jungle Thunderer); Feralas (Groddoc Ape, Groddoc Thunderer); Un'Goro Crater (Un'Goro Gorilla)",
[4231]="Cured Light Hide|",
[4232]="Medium Hide|",
[4233]="Cured Medium Hide|",
[4234]="Heavy Leather|Sold by Lhara, Elwynn Forest (Alliance). Drops in Hillsbrad Foothills (Arados the Damned); Feralas (Mushgog, The Razza)",
[4235]="Heavy Hide|",
[4236]="Cured Heavy Hide|",
[4243]="Fine Leather Tunic|",
[4246]="Fine Leather Belt|",
[4255]="Green Leather Armor|",
[4265]="Heavy Armor Kit|Drops from Olaf",
[4289]="Salt|Sold by trade supply vendors",
[4291]="Silken Thread|Sold by trade supply vendors",
[4304]="Thick Leather|Sold by Lhara, Elwynn Forest (Alliance). Drops in Dustwallow Marsh (Searing Whelp); Hillsbrad Foothills (Wild Gryphon); Arathi Highlands (Wild Gryphon)",
[4305]="Bolt of Silk Cloth|Drops in Thousand Needles (Galak Windchaser); Stranglethorn Vale (Bloodscalp Scout, Bloodscalp Hunter); Western Plaguelands (Skeletal Executioner, Skeletal Acolyte)",
[4306]="Silk Cloth|",
[4337]="Thick Spider's Silk|Drops in Silithus (Sand Skitterer, Rock Stalker); Dustwallow Marsh (Giant Darkfang Spider, Darkfang Creeper); Western Plaguelands (Plague Lurker, Carrion Lurker)",
[4338]="Mageweave Cloth|",
[4339]="Bolt of Mageweave|Drops in Western Plaguelands (Skeletal Executioner, Skeletal Acolyte); Feralas (Shore Strider); Stranglethorn Vale (Jungle Stalker, Jungle Thunderer)",
[4340]="Gray Dye|Sold by trade supply vendors",
[4341]="Yellow Dye|Sold by trade supply vendors",
[4342]="Purple Dye|Sold by trade supply vendors",
[4357]="Rough Blasting Powder|Sold by trade supply vendors",
[4359]="Handful of Copper Bolts|Drops in Westfall (Harvest Watcher, Harvest Golem); Stonetalon Mountains (Venture Co. Engineer, Venture Co. Builder); The Barrens (Venture Co. Enforcer, Venture Co. Overseer)",
[4360]="Rough Copper Bomb|",
[4361]="Copper Tube|Sold by trade supply vendors",
[4363]="Copper Modulator|Sold by trade supply vendors",
[4364]="Coarse Blasting Powder|Sold by trade supply vendors",
[4368]="Flying Tiger Goggles|",
[4371]="Bronze Tube|Sold by trade supply vendors",
[4375]="Whirring Bronze Gizmo|Drops in Arathi Highlands (Daggerspine Raider); Western Plaguelands (Scarlet Paladin); Redridge Mountains (Blackrock Tracker)",
[4377]="Heavy Blasting Powder|Drops in Stranglethorn Vale (Venture Co. Tinkerer, Venture Co. Mechanic); Ashenvale (Warsong Shredder, Wrathtail Wave Rider); Stonetalon Mountains (Venture Co. Machine Smith)",
[4380]="Big Bronze Bomb|",
[4382]="Bronze Framework|Sold by trade supply vendors",
[4385]="Green Tinted Goggles|",
[4387]="Iron Strut|Drops in Stranglethorn Vale (Venture Co. Tinkerer, Venture Co. Mechanic)",
[4389]="Gyrochronatom|Sold by trade supply vendors",
[4394]="Big Iron Bomb|",
[4397]="Gnomish Cloaking Device|",
[4399]="Wooden Stock|Sold by trade supply vendors",
[4400]="Heavy Stock|Sold by trade supply vendors",
[4402]="Small Flame Sac|Drops in Dustwallow Marsh (Searing Hatchling, Searing Whelp); Badlands (Scalding Whelp, Scorched Guardian); Feralas (Sprite Darter, Captured Sprite Darter)",
[4404]="Silver Contact|Sold by trade supply vendors",
[4405]="Crude Scope|Drops in Westfall (Murloc Hunter, Murloc Netter); The Barrens (Bael'dun Excavator, Bael'dun Foreman); Ashenvale (Boss Copperplug)",
[4407]="Accurate Scope|",
[4461]="Raptor Hide|Drops in Dustwallow Marsh (Bloodfen Raptor, Bloodfen Screecher); Arathi Highlands (Highland Thrasher, Highland Strider); The Barrens (Bloodfen Lashtail, Bloodfen Razormaw)",
[4470]="Simple Wood|Sold by trade supply vendors",
[4536]="Shiny Red Apple|Sold by trade supply vendors",
[4589]="Long Elegant Feather|Drops in Azshara (Thunderhead Hippogryph); The Hinterlands (Trained Razorbeak, Witherbark Hideskinner); Feralas (Frayfeather Hippogryph)",
[4603]="Raw Spotted Yellowtail|",
[4605]="Red-speckled Mushroom|Sold by trade supply vendors",
[4611]="Blue Pearl|Drops in Stranglethorn Vale (Saltscale Hunter, Saltscale Warrior)",
[4625]="Firebloom|",
[4655]="Giant Clam Meat|Drops in Stranglethorn Vale",
[5051]="Dig Rat|Drops in The Barrens (Dig Rat); Dustwallow Marsh (Dig Rat)",
[5082]="Thin Kodo Leather|",
[5116]="Long Tail Feather|Drops in Stonetalon Mountains (Bloodfury Slayer, Bloodfury Harpy); Desolace (Carrion Horror, Dread Swoop); Arathi Highlands (Mesa Buzzard, Young Mesa Buzzard)",
[5173]="Deathweed|Sold by trade supply vendors",
[5373]="Lucky Charm|World drop from enemies of the right level",
[5465]="Small Spider Leg|Drops in Teldrassil (Webwood Venomfang, Webwood Lurker); Loch Modan (Forest Lurker, Cliff Lurker); Silverpine Forest (Mist Creeper, Moss Stalker)",
[5466]="Scorpid Stinger|Drops in Durotar (Clattering Scorpid, Armored Scorpid); The Barrens (Venomtail Scorpid, Armored Scorpid)",
[5467]="Kodo Meat|Drops in The Barrens (Lost Barrens Kodo, Barrens Kodo); Mulgore (Kodo Calf, Kodo Matriarch)",
[5468]="Soft Frenzy Flesh|Drops in Darkshore (Coastal Frenzy); Silverpine Forest (Lake Frenzy, Reef Frenzy); Alterac Mountains (Lake Frenzy)",
[5469]="Strider Meat|Drops in The Barrens (Greater Plainstrider, Fleeting Plainstrider); Darkshore (Foreststrider, Foreststrider Fledgling); Ashenvale (Giant Foreststrider)",
[5470]="Thunder Lizard Tail|Drops in The Barrens (Thunderhead, Stormhide); Stonetalon Mountains (Raging Cliff Stormer, Cliff Stormer); Mulgore (Thunderhead, Stormsnout)",
[5471]="Stag Meat|Drops in Ashenvale (Elder Shadowhorn Stag, Wild Buck); Azshara (Mosshoof Courser, Mosshoof Runner); Felwood (Elder Shadowhorn Stag)",
[5498]="Small Lustrous Pearl|Drops in The Barrens (Theramore Marine, Southsea Brigand); Darkshore (Greymist Tidehunter, Deep Sea Threshadon); Westfall (Murloc Netter, Murloc Hunter)",
[5500]="Iridescent Pearl|Drops in Azshara (Coralshell Lurker, Wavethrasher); Thousand Needles (Galak Windchaser); Feralas (Coast Crawl Deepseer, Hatecrest Warrior)",
[5503]="Clam Meat|Drops in Darkshore (Raging Reef Crawler, Tide Crawler); Westfall (Shore Crawler, Murloc Netter); Ashenvale (Clattering Crawler, Spined Crawler)",
[5504]="Tangy Clam Meat|Drops in Hillsbrad Foothills (Snapjaw, Torn Fin Muckdweller); Wetlands (Bluegill Raider, Bluegill Warrior); Alterac Mountains (Snapjaw, Giant Moss Creeper)",
[5507]="Ornate Spyglass|",
[5633]="Great Rage Potion|",
[5635]="Sharp Claw|Drops in The Barrens (Hecklefang Stalker, Legion Hound); Ashenvale (Legion Hound, Ghostpaw Alpha); Thousand Needles (Pesterhide Snarler, Pesterhide Hyena)",
[5637]="Large Fang|Drops in Dustwallow Marsh (Darkfang Creeper, Young Murk Thresher); Stranglethorn Vale (Shadowmaw Panther, Stranglethorn Tigress); The Barrens (Bloodfen Lashtail, Bloodfen Razormaw)",
[5784]="Slimy Murloc Scale|Drops in Westfall (Murloc Tidehunter, Murloc Hunter); Silverpine Forest (Vile Fin Lakestalker, Vile Fin Tidecaller); Wetlands (Bluegill Murloc, Bluegill Muckdweller)",
[5785]="Thick Murloc Scale|Drops in Dustwallow Marsh (Mirefin Oracle, Mirefin Coastrunner); Stranglethorn Vale (Murkgill Hunter, Murkgill Warrior); The Barrens (Mirefin Muckdweller, Mirefin Oracle)",
[5966]="Guardian Gloves|",
[6037]="Truesilver Bar|Drops from Masterwork Target Dummy",
[6048]="Shadow Protection Potion|",
[6217]="Copper Rod|Sold by trade supply vendors",
[6260]="Blue Dye|Sold by trade supply vendors",
[6261]="Orange Dye|Sold by trade supply vendors",
[6289]="Raw Longjaw Mud Snapper|",
[6291]="Raw Brilliant Smallfish|",
[6303]="Raw Slitherskin Mackerel|",
[6308]="Raw Bristle Whisker Catfish|",
[6317]="Raw Loch Frenzy|",
[6338]="Silver Rod|",
[6358]="Oily Blackmouth|",
[6359]="Firefin Snapper|",
[6361]="Raw Rainbow Fin Albacore|",
[6362]="Raw Rockscale Cod|",
[6370]="Blackmouth Oil|",
[6371]="Fire Oil|",
[6452]="Anti-Venom|",
[6453]="Strong Anti-Venom|",
[6470]="Deviate Scale|",
[6471]="Perfect Deviate Scale|Drops in The Barrens (Deviate Creeper, Deviate Slayer)",
[6522]="Deviate Fish|",
[6530]="Nightcrawlers|Sold by trade supply vendors",
[6662]="Elixir of Giant Growth|",
[6889]="Small Egg|Drops in Westfall (Fleshripper, Young Fleshripper); Teldrassil (Strigid Screecher, Strigid Owl); Mulgore (Swoop, Taloned Swoop)",
[7067]="Elemental Earth|Drops in Badlands (Rock Elemental, Lesser Rock Elemental); Arathi Highlands (Rumbling Exile); Alterac Mountains (Elemental Slave)",
[7068]="Elemental Fire|Drops in Un'Goro Crater (Scorching Elemental, Living Blaze); Searing Gorge (Magma Elemental, Blazing Elemental); Felwood (Entropic Beast, Entropic Horror)",
[7069]="Elemental Air|Drops in Desolace (Whirlwind Stormwalker, Whirlwind Shredder); Silithus (Dust Stormer, Cyclone Warrior); Thousand Needles (Swirling Vortex)",
[7070]="Elemental Water|Drops in Feralas (Sea Elemental, Sea Spray); Stranglethorn Vale (Lesser Water Elemental); Arathi Highlands (Cresting Exile, Summoned Guardian)",
[7071]="Iron Buckle|",
[7072]="Naga Scale|Drops in Arathi Highlands (Daggerspine Raider, Daggerspine Sorceress); Desolace (Slitherblade Myrmidon, Slitherblade Sea Witch); Hillsbrad Foothills (Daggerspine Siren, Daggerspine Shorehunter)",
[7075]="Core of Earth|Drops in Silithus (Desert Rumbler, Desert Rager); Burning Steppes (Greater Obsidian Elemental, Obsidian Elemental); Badlands (Greater Rock Elemental, Enraged Rock Elemental)",
[7076]="Essence of Earth|Drops in Silithus (Desert Rumbler, Desert Rager); Burning Steppes (Greater Obsidian Elemental, Obsidian Elemental); Un'Goro Crater (Stone Guardian)",
[7077]="Heart of Fire|Drops in Un'Goro Crater (Scorching Elemental, Living Blaze); Searing Gorge (Magma Elemental, Inferno Elemental); Felwood (Entropic Beast, Entropic Horror)",
[7078]="Essence of Fire|Drops in Un'Goro Crater (Scorching Elemental, Living Blaze); Felwood (Entropic Beast, Entropic Horror)",
[7079]="Globe of Water|Drops in Feralas (Sea Spray, Sea Elemental); Eastern Plaguelands (Plague Ravager, Blighted Surge); Searing Gorge (Muck Splash)",
[7080]="Essence of Water|Drops in Eastern Plaguelands (Plague Ravager, Blighted Horror); Felwood (Toxic Horror); Winterspring (Watery Invader)",
[7081]="Breath of Wind|Drops in Silithus (Dust Stormer, Cyclone Warrior); Tanaris (Gusting Vortex, Living Storm); Feralas (Dust Stormer)",
[7082]="Essence of Air|Drops in Silithus (Dust Stormer, Cyclone Warrior); Feralas (Dust Stormer); Un'Goro Crater (Dust Stormer)",
[7191]="Fused Wiring|Drops in Stranglethorn Vale (Venture Co. Shredder)",
[7286]="Black Whelp Scale|Drops in Redridge Mountains",
[7287]="Red Whelp Scale|Drops in Wetlands",
[7387]="Dusky Belt|",
[7392]="Green Whelp Scale|Drops in Swamp of Sorrows",
[7428]="Shadowcat Hide|Skinned from panthers in Swamp of Sorrows",
[7909]="Aquamarine|From mining Mithril Deposit, Truesilver Deposit, Iron Deposit",
[7910]="Star Ruby|From mining Small Thorium Vein, Mithril Deposit, Truesilver Deposit",
[7911]="Truesilver Ore|",
[7912]="Solid Stone|From mining Mithril Deposit, Ooze Covered Mithril Deposit",
[7966]="Solid Grinding Stone|",
[7971]="Black Pearl|Drops in Azshara (Coralshell Lurker, Young Wavethrasher); Feralas (Hatecrest Sorceress, Coast Crawl Deepseer); Tanaris (Surf Glider, Steeljaw Snapper)",
[7972]="Ichor of Undeath|Drops in Western Plaguelands (Haunting Vision, Searing Ghoul); Eastern Plaguelands (Cannibal Ghoul, Stitched Horror); Winterspring (Anguished Highborne, Suffering Highborne)",
[7974]="Zesty Clam Meat|World drop from enemies of the right level",
[8146]="Wicked Claw|Drops in Winterspring (Hederine Manastalker, Shardtooth Bear); Eastern Plaguelands (Putrid Gargoyle, Noxious Plaguebat); Tanaris (Glasshide Petrifier, Glasshide Gazer)",
[8150]="Deeprock Salt|Drops in Badlands (Rock Elemental, Greater Rock Elemental); Azshara (Cliff Thunderer, Cliff Walker); Burning Steppes (War Reaver, Greater Obsidian Elemental)",
[8151]="Flask of Mojo|Drops in Stranglethorn Vale (Skullsplitter Mystic, Skullsplitter Axe Thrower); The Hinterlands (Vilebranch Scalper, Vilebranch Soothsayer); Tanaris (Sandfury Firecaller, Sandfury Hideskinner)",
[8152]="Flask of Big Mojo|Drops in The Hinterlands (Vilebranch Blood Drinker, Vilebranch Aman'zasi Guard); Swamp of Sorrows (Mummified Atal'ai, Enthralled Atal'ai); Stranglethorn Vale (Zanzil Witch Doctor)",
[8153]="Wildvine|",
[8154]="Scorpid Scale|",
[8165]="Worn Dragonscale|",
[8167]="Turtle Scale|Drops in Tanaris (Steeljaw Snapper, Surf Glider); The Hinterlands (Saltwater Snapjaw); Azshara (Coralshell Lurker, Coralshell Tortoise)",
[8168]="Jet Black Feather|Drops in Blasted Lands (Black Slayer)",
[8169]="Thick Hide|",
[8170]="Rugged Leather|Sold by Lhara, Elwynn Forest (Alliance). Drops from Masterwork Target Dummy",
[8171]="Rugged Hide|",
[8172]="Cured Thick Hide|",
[8173]="Thick Armor Kit|Drops from Olaf",
[8343]="Heavy Silken Thread|Sold by trade supply vendors",
[8365]="Raw Mithril Head Trout|",
[8368]="Thick Wolfhide|Skinned from wolves in Felwood and The Hinterlands",
[8544]="Mageweave Bandage|",
[8766]="Morning Glory Dew|Sold by trade supply vendors",
[8831]="Purple Lotus|",
[8836]="Arthas' Tears|",
[8838]="Sungrass|",
[8839]="Blindweed|",
[8845]="Ghost Mushroom|",
[8846]="Gromsblood|",
[8923]="Essence of Agony|Sold by trade supply vendors",
[8924]="Dust of Deterioration|Sold by trade supply vendors",
[8925]="Crystal Vial|Sold by trade supply vendors",
[8949]="Elixir of Agility|",
[8951]="Elixir of Defense|",
[9060]="Inlaid Mithril Cylinder|Drops in Badlands (7:XT); Searing Gorge (Clunk)",
[9061]="Goblin Rocket Fuel|Drops in Silithus (Tortured Druid); Un'Goro Crater (Tortured Druid)",
[9206]="Elixir of Greater Strength|Drops in Blasted Lands (Scorpok Stinger); Tanaris (Southsea Freebooter); Felwood (Deadwood Gardener)",
[9210]="Ghost Dye|",
[9260]="Volatile Rum|Drops in Stranglethorn Vale (Bloodsail Sea Dog, Bloodsail Elder Magus); Tanaris (Southsea Freebooter, Southsea Pirate)",
[9262]="Black Vitriol|From mining Small Thorium Vein, Mithril Deposit, Ooze Covered Mithril Deposit",
[10026]="Black Mageweave Boots|",
[10284]="Simple Flour|Sold by trade supply vendors",
[10285]="Shadow Silk|Drops in Silithus (Sand Skitterer, Rock Stalker); Dustwallow Marsh (Giant Darkfang Spider, Darkfang Venomspitter); Western Plaguelands (Carrion Lurker, Plague Lurker)",
[10286]="Heart of the Wild|Drops in Un'Goro Crater (Bloodpetal Flayer, Bloodpetal Trapper); Felwood (Warpwood Shredder, Warpwood Moss Flayer); Tanaris (Thistleshrub Rootshaper, Thistleshrub Dew Collector)",
[10290]="Pink Dye|Sold by trade supply vendors",
[10308]="Scroll of Intellect IV|Sold by Professor Thaddeus Paleo, Elwynn Forest (Alliance). Drops in Alterac Valley (Alterac Yeti, Veteran Defender); Eastern Plaguelands (Scarlet Praetorian, Shadowmage); Winterspring (Moontouched Owlbeast, Berserk Owlbeast)",
[10500]="Fire Goggles|",
[10502]="Spellpower Goggles Xtreme|",
[10505]="Solid Blasting Powder|Drops in Tanaris (Steeljaw Snapper)",
[10507]="Solid Dynamite|",
[10518]="Parachute Cloak|",
[10543]="Goblin Construction Helmet|",
[10546]="Deadly Scope|",
[10558]="Gold Power Core|",
[10559]="Mithril Tube|",
[10560]="Unstable Trigger|",
[10561]="Mithril Casing|Drops in Badlands (7:XT); Searing Gorge (Clunk)",
[10576]="Mithril Mechanical Dragonling|",
[10586]="The Big One|",
[10592]="Catseye Draught|Drops in Silithus (Sand Skitterer); Tanaris (Southsea Freebooter); Un'Goro Crater (Sand Skitterer)",
[10620]="Thorium Ore|",
[10647]="Engineer's Ink|Sold by trade supply vendors",
[10648]="Blank Parchment|Sold by trade supply vendors",
[10938]="Lesser Magic Essence|Disenchant magic items, or buy from enchanters",
[10939]="Greater Magic Essence|Disenchant magic items, or buy from enchanters",
[10940]="Strange Dust|Disenchant magic items, or buy from enchanters",
[10978]="Small Glimmering Shard|Disenchant magic items, or buy from enchanters",
[11082]="Greater Astral Essence|Disenchant magic items, or buy from enchanters",
[11083]="Soul Dust|Disenchant magic items, or buy from enchanters",
[11084]="Large Glimmering Shard|Disenchant magic items, or buy from enchanters",
[11128]="Golden Rod|",
[11134]="Lesser Mystic Essence|Disenchant magic items, or buy from enchanters",
[11135]="Greater Mystic Essence|Disenchant magic items, or buy from enchanters",
[11137]="Vision Dust|Disenchant magic items, or buy from enchanters",
[11139]="Large Glowing Shard|Disenchant magic items, or buy from enchanters",
[11144]="Truesilver Rod|",
[11174]="Lesser Nether Essence|Disenchant magic items, or buy from enchanters",
[11175]="Greater Nether Essence|Disenchant magic items, or buy from enchanters",
[11176]="Dream Dust|Disenchant magic items, or buy from enchanters",
[11177]="Small Radiant Shard|Disenchant magic items, or buy from enchanters",
[11178]="Large Radiant Shard|Disenchant magic items, or buy from enchanters",
[11184]="Blue Power Crystal|Drops in Un'Goro Crater (Bloodpetal Flayer, Pterrordax); Silithus (Frenzied Pterrordax); Tanaris (Fledgling Pterrordax)",
[11185]="Green Power Crystal|Drops in Un'Goro Crater (Pterrordax, Bloodpetal Lasher); Silithus (Frenzied Pterrordax); Tanaris (Fledgling Pterrordax)",
[11186]="Red Power Crystal|Drops in Un'Goro Crater (Stegodon, Pterrordax); Silithus (Frenzied Pterrordax); Tanaris (Fledgling Pterrordax)",
[11188]="Yellow Power Crystal|Drops in Un'Goro Crater (Bloodpetal Thresher, Pterrordax); Silithus (Frenzied Pterrordax); Tanaris (Fledgling Pterrordax)",
[11291]="Star Wood|Sold by trade supply vendors",
[11370]="Dark Iron Ore|",
[11371]="Dark Iron Bar|",
[11382]="Blood of the Mountain|From mining Dark Iron Deposit",
[11754]="Black Diamond|From mining Dark Iron Deposit",
[12037]="Mystery Meat|Drops in Tanaris (Scorpid Hunter, Scorpid Dunestalker); Silithus (Stonelash Flayer, Stonelash Pincer); Desolace (Dread Flyer, Scorpashi Lasher)",
[12184]="Raptor Flesh|Drops in Dustwallow Marsh (Bloodfen Scytheclaw, Bloodfen Raptor); Un'Goro Crater (Ravasaur, Venomhide Ravasaur); Arathi Highlands (Highland Thrasher, Highland Strider)",
[12202]="Tiger Meat|Drops in Stranglethorn Vale (Stranglethorn Tigress, Young Stranglethorn Tiger); Winterspring (Frostsaber Stalker, Frostsaber Huntress); Badlands (Ridge Huntress, Ridge Stalker)",
[12203]="Red Wolf Meat|Drops in Tanaris (Starving Blisterpaw, Blisterpaw Hyena); Eastern Plaguelands (Frenzied Plaguehound, Plaguehound Runt); Feralas (Longtooth Runner, Longtooth Howler)",
[12204]="Heavy Kodo Meat|Drops in Desolace (Dying Kodo, Aged Kodo); Stonetalon Mountains (Aged Kodo, Dying Kodo)",
[12205]="White Spider Meat|Drops in Silithus (Sand Skitterer, Rock Stalker); Dustwallow Marsh (Giant Darkfang Spider, Darkfang Creeper); Western Plaguelands (Plague Lurker, Carrion Lurker)",
[12206]="Tender Crab Meat|Drops in Swamp of Sorrows (Monstrous Crawler, Silt Crawler); Stranglethorn Vale (Southern Sand Crawler)",
[12207]="Giant Egg|Drops in Winterspring (Winterspring Owl, Winterspring Screecher); Tanaris (Fire Roc, Searing Roc); The Hinterlands (Primitive Owlbeast, Vicious Owlbeast)",
[12208]="Tender Wolf Meat|Drops in Eastern Plaguelands (Plaguehound Runt, Frenzied Plaguehound); Tanaris (Rabid Blisterpaw, Blisterpaw Hyena); Feralas (Longtooth Howler, Rabid Longtooth)",
[12223]="Meaty Bat Wing|Drops in Tirisfal Glades (Vampiric Duskbat, Greater Duskbat); Western Plaguelands (Vampiric Duskbat)",
[12359]="Thorium Bar|",
[12360]="Arcanite Bar|",
[12361]="Blue Sapphire|From mining Small Thorium Vein, Ooze Covered Thorium Vein, Rich Thorium Vein",
[12363]="Arcane Crystal|",
[12364]="Huge Emerald|From mining Small Thorium Vein, Ooze Covered Thorium Vein, Rich Thorium Vein",
[12365]="Dense Stone|From mining Small Thorium Vein, Ooze Covered Thorium Vein, Rich Thorium Vein",
[12607]="Brilliant Chromatic Scale|Drops from Chromatic Elite Guard, Chromatic Dragonspawn, Chromatic Whelp",
[12644]="Dense Grinding Stone|",
[12655]="Enchanted Thorium Bar|",
[12662]="Demonic Rune|Drops in Blasted Lands (Felguard Elite, Doomguard Commander); Felwood (Jadefire Felsworn, Jadefire Trickster); Azshara (Legashi Hellcaller, Legashi Rogue)",
[12753]="Skin of Shadow|Drops from Lady Illucia Barov, Risen Construct, Risen Bonewarder",
[12799]="Large Opal|From mining Small Thorium Vein, Ooze Covered Thorium Vein, Rich Thorium Vein",
[12800]="Azerothian Diamond|From mining Small Thorium Vein, Ooze Covered Thorium Vein, Rich Thorium Vein",
[12803]="Living Essence|Drops in Un'Goro Crater (Tar Lurker, Tar Lord); Felwood (Warpwood Shredder, Warpwood Moss Flayer); Western Plaguelands (Rotting Behemoth, Decaying Horror)",
[12804]="Powerful Mojo|Drops in Alterac Valley (Winterax Troll, Winterax Mystic); Eastern Plaguelands (Mossflayer Shadowhunter, Mossflayer Scout); Stranglethorn Vale (Gurubashi Warrior, Hakkari Priest)",
[12808]="Essence of Undeath|Drops in Eastern Plaguelands (Scourge Champion, Scourge Warder); Western Plaguelands (Skeletal Warlord, Araj the Summoner)",
[12809]="Guardian Stone|Drops in Un'Goro Crater (Stone Guardian)",
[12810]="Enchanted Leather|Sold by Lhara, Elwynn Forest (Alliance)",
[12811]="Righteous Orb|Drops in Eastern Plaguelands (Crimson Courier)",
[13422]="Stonescale Eel|",
[13423]="Stonescale Oil|",
[13444]="Major Mana Potion|Drops in Alterac Valley (Alterac Yeti, Frostwolf Battleguard); Eastern Plaguelands (Shadowmage, Dark Adept); Winterspring (Berserk Owlbeast, Frostmaul Preserver)",
[13463]="Dreamfoil|",
[13464]="Golden Sansam|",
[13465]="Mountain Silversage|",
[13466]="Plaguebloom|",
[13467]="Icecap|",
[13468]="Black Lotus|",
[13511]="Flask of Distilled Wisdom|",
[13512]="Flask of Supreme Power|",
[13754]="Raw Glossy Mightfish|",
[13755]="Raw Winter Squid|",
[13756]="Raw Summer Bass|",
[13758]="Raw Redgill|",
[13759]="Raw Nightfin Snapper|",
[13760]="Raw Sunscale Salmon|",
[13888]="Darkclaw Lobster|Fishing in Azshara and other high level coasts",
[13889]="Raw Whitescale Salmon|",
[13890]="Raw Plated Armorfish|",
[13893]="Large Raw Mightfish|",
[13926]="Golden Pearl|Drops in Azshara (Great Wavethrasher, Spitelash Battlemaster); Feralas (Coast Crawl Deepseer, Hatecrest Warrior); Dustwallow Marsh (Elder Murk Thresher, Mudrock Borer)",
[14044]="Cindercloth Cloak|",
[14047]="Runecloth|",
[14048]="Bolt of Runecloth|Drops in Feralas (Shore Strider, Hatecrest Warrior); Stranglethorn Vale (Jungle Stalker, Bloodscalp Mystic); Tanaris (Coast Strider, Steeljaw Snapper)",
[14227]="Ironweb Spider Silk|Drops in Silithus (Sand Skitterer, Rock Stalker); Western Plaguelands (Plague Lurker, Carrion Lurker); Searing Gorge (Greater Lava Spider, Searing Lava Spider)",
[14256]="Felcloth|",
[14341]="Rune Thread|Sold by trade supply vendors",
[14342]="Mooncloth|",
[14343]="Small Brilliant Shard|Disenchant magic items, or buy from enchanters",
[14344]="Large Brilliant Shard|Disenchant magic items, or buy from enchanters",
[14530]="Heavy Runecloth Bandage|",
[15407]="Cured Rugged Hide|",
[15408]="Heavy Scorpid Scale|",
[15409]="Refined Deeprock Salt|Made from Deeprock Salt with a Salt Shaker",
[15410]="Scale of Onyxia|Drops in Onyxia's Lair",
[15412]="Green Dragonscale|",
[15414]="Red Dragonscale|Skinned from red dragonkin, as in Wetlands near Grim Batol",
[15415]="Blue Dragonscale|",
[15416]="Black Dragonscale|",
[15417]="Devilsaur Leather|",
[15419]="Warbear Leather|",
[15420]="Ironfeather|Drops in Winterspring (Winterspring Screecher, Winterspring Owl); Azshara (Thunderhead Consort, Thunderhead Skystormer); Felwood (Ironbeak Hunter, Ironbeak Screecher)",
[15422]="Frostsaber Leather|Drops in Winterspring",
[15423]="Chimera Leather|",
[15564]="Rugged Armor Kit|Drops in Tanaris (Rabid Blisterpaw); Un'Goro Crater (Scorching Elemental, Rabid Blisterpaw)",
[15992]="Dense Blasting Powder|",
[15994]="Thorium Widget|Drops from Masterwork Target Dummy, Anvilrage Marshal, Rage Talon Dragonspawn",
[16000]="Thorium Tube|Drops from Masterwork Target Dummy",
[16005]="Dark Iron Bomb|",
[16006]="Delicate Arcanite Converter|",
[16202]="Lesser Eternal Essence|Disenchant magic items, or buy from enchanters",
[16203]="Greater Eternal Essence|Disenchant magic items, or buy from enchanters",
[16204]="Illusion Dust|Disenchant magic items, or buy from enchanters",
[16206]="Arcanite Rod|",
[17034]="Maple Seed|Sold by trade supply vendors",
[17035]="Stranglethorn Seed|Sold by trade supply vendors",
[17056]="Light Feather|Drops in The Barrens (Greater Plainstrider, Fleeting Plainstrider); Darkshore (Foreststrider Fledgling, Foreststrider); Stonetalon Mountains (Bloodfury Ambusher, Bloodfury Harpy)",
[17194]="Holiday Spices|Sold by Penney Copperpinch, Orgrimmar (Horde); Nardstrum Copperpinch, Undercity (Horde)",
[17196]="Holiday Spirits|Sold by Penney Copperpinch, Orgrimmar (Horde); Nardstrum Copperpinch, Undercity (Horde)",
[17202]="Snowball|Sold by Penney Copperpinch, Orgrimmar (Horde); Nardstrum Copperpinch, Undercity (Horde). Drops in Alterac Mountains (Giant Yeti, Mountain Yeti); Hillsbrad Foothills (Giant Yeti, Mountain Yeti)",
[18255]="Runn Tum Tuber|Drops from Pusillin, Warpwood Crusher, Phase Lasher",
[18256]="Imbued Vial|Sold by trade supply vendors",
[18512]="Larval Acid|Drops in Eastern Plaguelands (Carrion Devourer, Carrion Grub); Western Plaguelands (Carrion Grub)",
[18567]="Elemental Flux|Sold by trade supply vendors",
[18631]="Truesilver Transformer|Drops from Anvilrage Marshal, Rage Talon Dragonspawn, Blackhand Iron Guard",
[18984]="Dimensional Ripper - Everlook|",
[18986]="Ultrasafe Transporter: Gadgetzan|",
[19441]="Huge Venom Sac|Drops in Silithus (Stonelash Flayer, Stonelash Pincer); Eastern Plaguelands (Crypt Slayer, Crypt Horror); Western Plaguelands (Plague Lurker, Carrion Lurker)",
[20424]="Sandworm Meat|Drops in Silithus (Dredge Striker, Dredge Crusher); Un'Goro Crater (Dredge Striker)",
[20520]="Dark Rune|Drops from Lady Illucia Barov, Instructor Malicia, The Ravenian",
[20725]="Nexus Crystal|Disenchant magic items, or buy from enchanters",
[21071]="Raw Sagefish|",
[21153]="Raw Greater Sagefish|",
[247786]="Mote of Magic|",
[248819]="Fel Crystal|Sold by Mister Graphed, Riverglades",
[248820]="Torbernite|Sold by Mister Graphed, Riverglades",
[248821]="Demonsage|",
[248822]="Death Lotus|",
[248823]="Marefoil|",
[248824]="Fel Hide|",
[248825]="Fel Leather|",
[249274]="Stranglevine|Sold by Mister Graphed, Riverglades",
[249391]="Pyrite|",
[249399]="Frilled Lichen|Sold by Mister Graphed, Riverglades",
[249409]="Cerulean Dye|",
[249410]="Sulfuric Acid|",
[249424]="Rosecap|Sold by Mister Graphed, Riverglades",
[249425]="Bauxite|",
[249426]="Pitchblende|Sold by Mister Graphed, Riverglades",
[249427]="Pristine Leather|Sold by Mister Graphed, Riverglades",
[249428]="Pristine Hide|Sold by Mister Graphed, Riverglades",
[249429]="Pristine Scale|Sold by Mister Graphed, Riverglades",
[249430]="Magenta Dye|",
[249431]="Viridian Dye|",
[249432]="Sandpaper|",
[249726]="Azerothium Bar|Smelted with Mining (Smelt Azerothium)",
[249796]="Hyjal Berries|Probably Mount Hyjal, not confirmed",
[251290]="Legionite Bar|",
[251291]="Heavy Thorium Bar|Smelted with Mining from Heavy Thorium Ore",
[251524]="Whimsyfin|",
[255007]="Golem Isospring|Drops in Westfall; Drops in Tirisfal Glades",
[255645]="Swollen Venom Sac|World drop from enemies of the right level",
[260784]="SAF-T Tabs|",
[260794]="EZ-Thro Wrap|",
[260796]="No Slip SAF-T Padding|",
[260799]="SAF-T Bell|",
[260801]="EZ-Thro Fireproof Fuse|",
[260804]="SAF-T Casing|",
[260808]="EZ-Thro Tru-Trigger|",
[260813]="SAF-T Tube|",
[260815]="EZ-Thro Shell|",
[260823]="Dimensional Transporter - Mt. Hyjal|",
[272941]="Thick Logs|Sold by trade supply vendors",
[273125]="Lich's Index Finger|Ras Frostwhisper, Scholomance",
[273127]="Golem Heart|Golem Lord Argelmach, Blackrock Depths",
[273128]="Maker's Spark|Nanaya, The Shaper's Terrace",
[273129]="Essence of Anarchy|Fras Siabi / Ezra Grimm, Stratholme",
[273130]="Undeath Engine|Vectus, Scholomance",
[273131]="Bottled Screams|Baroness Anastari, Stratholme",
[273295]="Seasonal Fish Steaks|Source not confirmed yet, but people sell it at the auction house",
[274030]="Malleable Essence of Nature|Mount Hyjal, exact source not confirmed",
[18258]="Gordok Ogre Suit|Made with Tailoring or Leatherworking 285, taught by Knot Thimblejack in Dire Maul",
[22251]="Cenarion Herb Bag|Made with Tailoring, where to learn it isn't confirmed yet",
}

-- Profession trainers: name, faction, ranks taught (1 = up to 75, 2 = 150, 3 = 225, 4 = 300, letters = specialists), zone, map, x, y.
-- From AllTheThings (Forever).
FF.trainers = {
  ["Alchemy"] = {
    {"Tally Berryfizz", "A", "2", "Ironforge", 1455, 66.4, 55.2},
    {"Vosur Brakthel", "A", "1", "Ironforge", 1455, 66.4, 55.2},
    {"Lilyssia Nightbreeze", "A", "2", "Stormwind City", 1453, 55.6, 85.8},
    {"Tel'Athir", "A", "1", "Stormwind City", 1453, 55.6, 85.6},
    {"Doctor Herbert Halsey", "H", "3", "Undercity", 1458, 47.6, 73.0},
    {"Doctor Marsh", "H", "2", "Undercity", 1458, 51.2, 75.0},
    {"Doctor Martin Felben", "H", "1", "Undercity", 1458, 45.8, 73.2},
    {"Linzy Blackbolt", "A", "3", "Alterac Mountains", 1416, 18.4, 62.4},
    {"Patricia Egan", "A", "3", "Alterac Mountains", 1416, 18.4, 62.4},
    {"Alchemist Mallory", "A", "1", "Elwynn Forest", 1429, 39.8, 48.4},
    {"Serge Hinott", "H", "2", "Hillsbrad Foothills", 1424, 61.4, 19.2},
    {"Ghak Healtouch", "A", "1", "Loch Modan", 1432, 37.0, 49.2},
    {"Apothecary Renferrel", "H", "g", "Silverpine Forest", 1421, 42.8, 40.8},
    {"Jaxin Chong", "-", "2", "Stranglethorn Vale", 1434, 28.0, 78.0},
    {"Rogvar", "H", "4", "Swamp of Sorrows", 1435, 49.8, 56.0},
    {"Carolai Anise", "H", "1", "Tirisfal Glades", 1420, 59.4, 52.2},
    {"Odd Child", "-", "g", "Westfall", 1436, 41.2, 79.0},
    {"Ainethil", "A", "3", "Darnassus", 1457, 55.6, 24.6},
    {"Milla Fairancora", "A", "1", "Darnassus", 1457, 55.2, 21.4},
    {"Sylvanna Forestmoon", "A", "2", "Darnassus", 1457, 55.6, 23.4},
    {"Whuut", "H", "1", "Orgrimmar", 1454, 56.0, 33.8},
    {"Yelmak", "H", "2", "Orgrimmar", 1454, 55.6, 46.6},
    {"Bena Winterhoof", "H", "2", "Thunder Bluff", 1456, 46.8, 33.4},
    {"Kray", "H", "1", "Thunder Bluff", 1456, 46.8, 34.2},
    {"Kylanna", "A", "2", "Ashenvale", 1440, 50.8, 67.0},
    {"Miao'zan", "H", "1", "Durotar", 1411, 55.4, 74.0},
    {"Alchemist Narett", "A", "2", "Dustwallow Marsh", 1445, 64.0, 47.6},
    {"Master Mycologist Shurome", "-", "4", "Felwood", 1448, 51.4, 82.0},
    {"Kylanna Windwhisper", "A", "4", "Feralas", 1444, 32.6, 43.8},
    {"Cyndra Kindwhisper", "A", "1", "Teldrassil", 1438, 57.6, 60.6},
    {"Iaadaria Bitterwind", "A", "1", "Zephras Isle", 2665, 66.2, 79.4},
    {"Nyassa Swiftdraught", "-", "1", "Zephras Isle", 2665, 43.6, 43.4},
    {"Valiena Swiftgale", "-", "1", "Zephras Isle", 2665, 59.2, 76.2},
  },
  ["Blacksmithing"] = {
    {"Bengus Deepforge", "A", "3", "Ironforge", 1455, 52.6, 40.8},
    {"Groum Stonebeard", "A", "1", "Ironforge", 1455, 51.2, 42.4},
    {"Grumnus Steelshaper", "A", "a", "Ironforge", 1455, 50.2, 42.6},
    {"Ironus Coldsteel", "A", "b", "Ironforge", 1455, 50.8, 43.0},
    {"Rotgath Stonebeard", "A", "2", "Ironforge", 1455, 51.2, 42.4},
    {"Dane Lindgren", "A", "1", "Stormwind City", 1453, 64.0, 37.2},
    {"Therum Deepforge", "A", "2", "Stormwind City", 1453, 63.8, 37.6},
    {"Basil Frye", "H", "1", "Undercity", 1458, 59.2, 29.4},
    {"James Van Brunt", "H", "2", "Undercity", 1458, 61.2, 29.2},
    {"Alard Schmied", "A", "3", "Alterac Mountains", 1416, 19.4, 63.2},
    {"Tognus Flintfire", "A", "1", "Dun Morogh", 1426, 45.2, 52.0},
    {"Clarise Gnarltree", "A", "2", "Duskwood", 1431, 73.8, 48.6},
    {"Smith Argus", "A", "1", "Elwynn Forest", 1429, 41.6, 65.4},
    {"Alphonse Dumas", "A", "1", "Riverglades", 2548, 64.4, 82.0},
    {"Gur'dok", "H", "1", "Riverglades", 2548, 60.0, 46.2},
    {"Guillaume Sorouy", "H", "1", "Silverpine Forest", 1421, 43.0, 40.4},
    {"Brikk Keencraft", "-", "4", "Stranglethorn Vale", 1434, 29.0, 75.4},
    {"Angus Hammerhand", "H", "2", "Tirisfal Glades", 1420, 21.2, 45.8},
    {"Borgosh Corebender", "H", "b", "Orgrimmar", 1454, 79.6, 23.6},
    {"Okothos Ironrager", "H", "a", "Orgrimmar", 1454, 79.8, 23.8},
    {"Saru Steelfury", "H", "3", "Orgrimmar", 1454, 76.4, 34.4},
    {"Snarl", "H", "2", "Orgrimmar", 1454, 79.8, 23.4},
    {"Ug'thok", "H", "1", "Orgrimmar", 1454, 80.6, 23.6},
    {"Karn Stonehoof", "H", "2", "Thunder Bluff", 1456, 38.8, 54.0},
    {"Thrag Stonehoof", "H", "1", "Thunder Bluff", 1456, 39.0, 57.8},
    {"Delfrum Flintbeard", "A", "1", "Darkshore", 1439, 38.2, 41.0},
    {"Dwukk", "H", "1", "Durotar", 1411, 52.0, 40.6},
    {"Traugh", "H", "2", "The Barrens", 1413, 51.2, 28.8},
    {"Aedi Thriceforged", "-", "1", "Zephras Isle", 2665, 44.8, 44.4},
    {"Daeann Steelwind", "-", "2", "Zephras Isle", 2665, 65.4, 80.2},
  },
  ["Cooking"] = {
    {"Daryl Riknussun", "A", "1234", "Ironforge", 1455, 60.0, 36.8},
    {"Stephen Ryback", "A", "1234", "Stormwind City", 1453, 78.2, 53.0},
    {"Eunice Burch", "H", "1234", "Undercity", 1458, 62.2, 44.4},
    {"Katherine Lee", "A", "1234", "Alterac Mountains", 1416, 12.4, 65.8},
    {"Paige", "A", "1234", "Alterac Mountains", 1416, 20.8, 74.6},
    {"Cook Ghilm", "A", "1234", "Dun Morogh", 1426, 68.4, 54.4},
    {"Gremlock Pilsnor", "A", "1234", "Dun Morogh", 1426, 47.6, 52.4},
    {"Tomas", "A", "1234", "Elwynn Forest", 1429, 44.2, 66.0},
    {"Crystal Boughman", "A", "1234", "Redridge Mountains", 1433, 17.6, 43.4},
    {"Gorg", "H", "1234", "Riverglades", 2548, 58.6, 44.4},
    {"Mudduk", "H", "1234", "Stranglethorn Vale", 1434, 31.4, 28.0},
    {"William Pickman", "H", "1234", "Tirisfal Glades", 1420, 61.8, 51.4},
    {"Alegorn", "A", "1234", "Darnassus", 1457, 48.4, 21.2},
    {"Zamja", "H", "1234", "Orgrimmar", 1454, 57.4, 53.6},
    {"Aska Mistrunner", "H", "1234", "Thunder Bluff", 1456, 50.8, 52.4},
    {"Cook Torka", "H", "1234", "Durotar", 1411, 51.2, 42.4},
    {"Hnaz Blunderflame", "A", "1234", "Mount Hyjal", 2482, 15.4, 50.0},
    {"Ortak Lomgok", "H", "1234", "Mount Hyjal", 2482, 13.0, 52.8},
    {"Pyall Silentstride", "H", "1234", "Mulgore", 1412, 45.0, 61.6},
    {"Zarrin", "A", "1234", "Teldrassil", 1438, 57.0, 61.2},
    {"Duhng", "H", "1234", "The Barrens", 1413, 55.2, 31.8},
    {"Nyalah Brightfire", "-", "1234", "Zephras Isle", 2665, 60.6, 72.6},
    {"Zerril Softbreeze", "-", "1234", "Zephras Isle", 2665, 43.8, 43.8},
  },
  ["Enchanting"] = {
    {"Gimble Thistlefuzz", "A", "2", "Ironforge", 1455, 59.0, 45.2},
    {"Thonys Pillarstone", "A", "1", "Ironforge", 1455, 59.0, 45.2},
    {"Betty Quin", "A", "1", "Stormwind City", 1453, 53.0, 73.8},
    {"Lucan Cordell", "A", "2", "Stormwind City", 1453, 53.0, 74.2},
    {"Lavinia Crowe", "H", "2", "Undercity", 1458, 62.2, 61.6},
    {"Malcomb Wynn", "H", "1", "Undercity", 1458, 62.2, 60.4},
    {"Vanessa Sellers", "A", "3", "Alterac Mountains", 1416, 16.6, 62.6},
    {"Kitta Firewind", "A", "3", "Elwynn Forest", 1429, 64.8, 70.6},
    {"Melanie Sable", "A", "3", "Riverglades", 2548, 66.2, 83.2},
    {"Vance Undergloom", "H", "1", "Tirisfal Glades", 1420, 61.6, 51.4},
    {"Lalina Summermoon", "A", "1", "Darnassus", 1457, 58.4, 13.2},
    {"Taladan", "A", "2", "Darnassus", 1457, 58.4, 13.2},
    {"Godan", "H", "2", "Orgrimmar", 1454, 53.8, 38.6},
    {"Jhag", "H", "1", "Orgrimmar", 1454, 53.6, 38.2},
    {"Mot Dawnstrider", "H", "1", "Thunder Bluff", 1456, 43.8, 37.8},
    {"Teg Dawnstrider", "H", "2", "Thunder Bluff", 1456, 44.8, 37.4},
    {"Pa'zula", "H", "1", "Durotar", 1411, 56.4, 73.6},
    {"Xylinnia Starshine", "A", "2", "Feralas", 1444, 31.4, 44.2},
    {"Hgarth", "H", "3", "Stonetalon Mountains", 1442, 49.2, 57.2},
    {"Alanna Raveneye", "A", "1", "Teldrassil", 1438, 36.8, 34.2},
    {"Eaysaa Brightgust", "-", "1", "Zephras Isle", 2665, 59.2, 76.2},
    {"Nasalanna Windsinger", "-", "1", "Zephras Isle", 2665, 43.2, 43.2},
    {"Annora, inside Uldaman", "-", "4", "Badlands", 1418, 66.0, 43.0},
  },
  ["Engineering"] = {
    {"Jemma Quikswitch", "A", "1", "Ironforge", 1455, 67.8, 43.4},
    {"Springspindle Fizzlegear", "A", "3", "Ironforge", 1455, 68.8, 45.2},
    {"Trixie Quikswitch", "A", "2", "Ironforge", 1455, 67.4, 43.2},
    {"Lilliam Sparkspindle", "A", "2", "Stormwind City", 1453, 62.2, 30.6},
    {"Sprite Jumpsprocket", "A", "1", "Stormwind City", 1453, 62.0, 30.6},
    {"Franklin Lloyd", "H", "2", "Undercity", 1458, 75.4, 73.0},
    {"Graham Van Talen", "H", "1", "Undercity", 1458, 75.2, 72.4},
    {"Bronk Guzzlegear", "A", "1", "Dun Morogh", 1426, 50.2, 50.4},
    {"Finbus Geargrind", "A", "2", "Duskwood", 1431, 77.4, 48.4},
    {"Deek Fizzlebizz", "A", "1", "Loch Modan", 1432, 45.8, 13.4},
    {"Melbin Powderfuse", "-", "f", "Riverglades", 2548, 77.8, 50.8},
    {"Oglethorpe Obnoticus", "-", "h", "Stranglethorn Vale", 1434, 28.2, 76.2},
    {"Nogg", "H", "2", "Orgrimmar", 1454, 75.8, 25.2},
    {"Roxxik", "H", "3", "Orgrimmar", 1454, 76.0, 25.0},
    {"Thund", "H", "1", "Orgrimmar", 1454, 75.8, 24.6},
    {"Jenna Lemkenilli", "A", "1", "Darkshore", 1439, 38.2, 41.0},
    {"Mukdrak", "H", "1", "Durotar", 1411, 52.2, 40.8},
    {"Kaylaena Springwhisper", "-", "4", "Mount Hyjal", 2482, 59.9, 62.7},
    {"Twizwick Sprocketgrind", "-", "1", "Mulgore", 1412, 58.6, 39.4},
    {"Buzzek Bracketswing", "-", "4", "Tanaris", 1446, 52.2, 27.6},
    {"Nixx Sprocketspring", "-", "f", "Tanaris", 1446, 52.4, 27.2},
    {"Tinkerwiz", "H", "1", "The Barrens", 1413, 62.6, 36.2},
    {"Strange Hermit", "-", "1", "Zephras Isle", 2665, 54.0, 39.0},
  },
  ["First Aid"] = {
    {"Nissa Firestone", "A", "123", "Ironforge", 1455, 54.8, 58.4},
    {"Shaina Fuller", "A", "123", "Stormwind City", 1453, 52.8, 44.8},
    {"Mary Edras", "H", "123", "Undercity", 1458, 73.4, 55.4},
    {"Angelique Butler", "A", "123", "Alterac Mountains", 1416, 17.2, 61.0},
    {"Doctor Gregory Victor", "H", "4", "Arathi Highlands", 1417, 73.4, 36.8},
    {"Thamner Pol", "A", "123", "Dun Morogh", 1426, 47.2, 52.4},
    {"Michelle Belle", "A", "123", "Elwynn Forest", 1429, 43.4, 65.6},
    {"Nurse Neela", "H", "123", "Tirisfal Glades", 1420, 61.8, 52.8},
    {"Fremal Doohickey", "A", "123", "Wetlands", 1437, 10.8, 61.2},
    {"Dannelor", "A", "123", "Darnassus", 1457, 51.4, 12.4},
    {"Arnok", "H", "123", "Orgrimmar", 1454, 34.0, 84.4},
    {"Pand Stonebinder", "H", "123", "Thunder Bluff", 1456, 29.4, 21.4},
    {"Rawrk", "H", "123", "Durotar", 1411, 54.0, 42.0},
    {"Doctor Gustaf VanHowzen", "A", "4", "Dustwallow Marsh", 1445, 67.6, 48.8},
    {"Vira Younghoof", "H", "123", "Mulgore", 1412, 46.0, 63.8},
    {"Byancie", "A", "123", "Teldrassil", 1438, 55.2, 56.8},
    {"Melasa Fairmend", "-", "123", "Zephras Isle", 2665, 63.0, 72.4},
    {"Naleeia Tattermend", "-", "123", "Zephras Isle", 2665, 43.0, 46.2},
  },
  ["Leatherworking"] = {
    {"Fimble Finespindle", "A", "2", "Ironforge", 1455, 39.4, 33.4},
    {"Gretta Finespindle", "A", "1", "Ironforge", 1455, 39.0, 32.4},
    {"Randal Worth", "A", "1", "Stormwind City", 1453, 72.4, 62.2},
    {"Simon Tanner", "A", "2", "Stormwind City", 1453, 71.8, 62.8},
    {"Arthur Moore", "H", "2", "Undercity", 1458, 70.4, 57.4},
    {"Dan Golthas", "H", "1", "Undercity", 1458, 70.4, 58.4},
    {"Brumn Winterhoof", "H", "d", "Arathi Highlands", 1417, 28.2, 45.0},
    {"Thorkaf Dragoneye", "H", "e", "Badlands", 1418, 62.6, 57.6},
    {"Adele Fielder", "A", "1", "Elwynn Forest", 1429, 46.4, 62.2},
    {"Sarah Tanner", "A", "d", "Searing Gorge", 1427, 63.6, 75.8},
    {"Brawn", "H", "2", "Stranglethorn Vale", 1434, 31.6, 28.8},
    {"Se'Jib", "H", "i", "Stranglethorn Vale", 1434, 36.6, 34.2},
    {"Drakk Stonehand", "A", "4", "The Hinterlands", 1425, 13.4, 43.4},
    {"Shelene Rhobart", "H", "1", "Tirisfal Glades", 1420, 65.4, 60.0},
    {"Darianna", "A", "1", "Darnassus", 1457, 64.2, 21.6},
    {"Faldron", "A", "2", "Darnassus", 1457, 64.4, 21.4},
    {"Telonis", "A", "3", "Darnassus", 1457, 64.6, 21.6},
    {"Kamari", "H", "1", "Orgrimmar", 1454, 63.2, 44.4},
    {"Karolek", "H", "2", "Orgrimmar", 1454, 62.8, 44.6},
    {"Mak", "H", "1", "Thunder Bluff", 1456, 42.2, 43.2},
    {"Tarn", "H", "2", "Thunder Bluff", 1456, 42.4, 43.0},
    {"Una", "H", "3", "Thunder Bluff", 1456, 41.8, 42.6},
    {"Aayndia Floralwind", "A", "2", "Ashenvale", 1440, 35.8, 52.0},
    {"Peter Galen", "A", "e", "Azshara", 1447, 37.6, 65.4},
    {"Narv Hidecrafter", "H", "2", "Desolace", 1443, 55.2, 56.2},
    {"Caryssia Moonhunter", "A", "i", "Feralas", 1444, 89.4, 46.4},
    {"Hahrana Ironhide", "H", "4", "Feralas", 1444, 74.4, 43.0},
    {"Chaw Stronghide", "H", "1", "Mulgore", 1412, 45.0, 61.4},
    {"Nadyia Maneweaver", "A", "1", "Teldrassil", 1438, 41.8, 49.4},
    {"Krulmoo Fullmoon", "H", "2", "The Barrens", 1413, 44.8, 59.4},
    {"Emerii Tallgust", "-", "2", "Zephras Isle", 2665, 63.8, 80.4},
    {"Indari Sunseam", "-", "1", "Zephras Isle", 2665, 44.6, 44.4},
  },
  ["Mining"] = {
    {"Geofram Bouldertoe", "A", "1234", "Ironforge", 1455, 50.2, 26.0},
    {"Gelman Stonehand", "A", "1234", "Stormwind City", 1453, 59.2, 37.6},
    {"Brom Killian", "H", "1234", "Undercity", 1458, 55.4, 36.2},
    {"Dank Drizzlecut", "A", "1234", "Dun Morogh", 1426, 69.2, 55.4},
    {"Sally Swiftwrench", "A", "1", "Dun Morogh", 1426, 28.8, 67.8},
    {"Yarr Hammerstone", "A", "1234", "Dun Morogh", 1426, 50.0, 50.2},
    {"Matt Johnson", "A", "1234", "Duskwood", 1431, 74.0, 49.4},
    {"Kelsey Fargo", "A", "1", "Elwynn Forest", 1429, 47.2, 32.2},
    {"Brock Stoneseeker", "A", "1234", "Loch Modan", 1432, 37.0, 47.8},
    {"Grungle", "-", "1234", "Riverglades", 2548, 77.6, 51.8},
    {"Johan Focht", "H", "1234", "Silverpine Forest", 1421, 43.4, 40.4},
    {"Walter Mason", "H", "1", "Tirisfal Glades", 1420, 32.2, 65.4},
    {"Makaru", "H", "1234", "Orgrimmar", 1454, 73.0, 27.0},
    {"Brek Stonehoof", "H", "1234", "Thunder Bluff", 1456, 34.4, 57.4},
    {"Kurdram Stonehammer", "A", "1234", "Darkshore", 1439, 38.2, 41.0},
    {"Krunn", "H", "1234", "Durotar", 1411, 51.8, 40.8},
    {"Norzsh", "H", "1", "Durotar", 1411, 40.4, 68.0},
    {"Vartha Rockmane", "H", "1", "Mulgore", 1412, 44.2, 78.2},
    {"Pikkle", "-", "1234", "Tanaris", 1446, 51.0, 28.0},
    {"Fanorran Stilloak", "A", "1", "Teldrassil", 1438, 58.2, 41.4},
    {"Halavuul Cragwind", "-", "1234", "Zephras Isle", 2665, 65.4, 80.4},
    {"Messana Crestwind", "-", "1234", "Zephras Isle", 2665, 44.6, 44.6},
  },
  ["Tailoring"] = {
    {"Jormund Stonebrow", "A", "2", "Ironforge", 1455, 43.2, 28.4},
    {"Uthrar Threx", "A", "1", "Ironforge", 1455, 43.4, 28.2},
    {"Georgio Bolero", "A", "3", "Stormwind City", 1453, 53.2, 81.6},
    {"Jalane Ayrole", "A", "c", "Stormwind City", 1453, 40.6, 83.8},
    {"Lawrence Schneider", "A", "1", "Stormwind City", 1453, 53.6, 81.6},
    {"Sellandus", "A", "2", "Stormwind City", 1453, 52.2, 83.6},
    {"Josef Gregorian", "H", "3", "Undercity", 1458, 70.8, 29.2},
    {"Josephine Lister", "H", "c", "Undercity", 1458, 87.0, 20.8},
    {"Rhiannon Davis", "H", "2", "Undercity", 1458, 70.2, 30.2},
    {"Victor Ward", "H", "1", "Undercity", 1458, 70.2, 29.6},
    {"Charles Worth", "A", "3", "Alterac Mountains", 1416, 17.6, 60.2},
    {"Eldrin", "A", "1", "Elwynn Forest", 1429, 79.2, 69.0},
    {"Daryl Stack", "H", "4", "Hillsbrad Foothills", 1424, 63.6, 20.8},
    {"Grarnik Goodstitch", "-", "2", "Stranglethorn Vale", 1434, 28.6, 76.8},
    {"Bowen Brisboise", "H", "1", "Tirisfal Glades", 1420, 52.4, 55.6},
    {"Me'lynn", "A", "2", "Darnassus", 1457, 62.4, 22.4},
    {"Trianna", "A", "1", "Darnassus", 1457, 63.4, 21.4},
    {"Magar", "H", "2", "Orgrimmar", 1454, 63.6, 50.0},
    {"Snang", "H", "1", "Orgrimmar", 1454, 63.0, 49.6},
    {"Tepa", "H", "2", "Thunder Bluff", 1456, 43.8, 44.4},
    {"Vhan", "H", "1", "Thunder Bluff", 1456, 43.4, 43.6},
    {"Grondal Moonbreeze", "A", "1", "Darkshore", 1439, 38.2, 40.4},
    {"Timothy Worthington", "A", "4", "Dustwallow Marsh", 1445, 66.2, 51.6},
    {"Kil'hala", "H", "1", "The Barrens", 1413, 52.2, 31.6},
    {"Mahani", "H", "2", "The Barrens", 1413, 44.8, 59.4},
    {"Othesia Evengale", "-", "2", "Zephras Isle", 2665, 64.4, 81.0},
    {"Taleen Shimmerthread", "-", "2", "Zephras Isle", 2665, 44.8, 44.2},
  },
  ["Fishing"] = {
    {"Grimnur Stonebrand", "A", "12", "Ironforge", 1455, 48.2, 6.6},
    {"Arnold Leland", "A", "12", "Stormwind City", 1453, 55.0, 69.6},
    {"Armand Cromwell", "H", "12", "Undercity", 1458, 80.4, 31.2},
    {"Paxton Ganter", "A", "12", "Dun Morogh", 1426, 35.4, 40.2},
    {"Lee Brown", "A", "12", "Elwynn Forest", 1429, 47.4, 62.2},
    {"Donald Rabonne", "A", "12", "Hillsbrad Foothills", 1424, 50.4, 61.0},
    {"Hunter Moore", "A", "12", "Hillsbrad Foothills", 1424, 54.0, 80.2},
    {"Warg Deepwater", "A", "12", "Loch Modan", 1432, 40.4, 39.4},
    {"Matthew Hooper", "A", "12", "Redridge Mountains", 1433, 21.2, 50.4},
    {"Krix", "-", "12", "Riverglades", 2548, 79.2, 54.8},
    {"Myizz Luckycatch", "-", "12", "Stranglethorn Vale", 1434, 27.4, 77.0},
    {"Katoom the Angler", "H", "12", "The Hinterlands", 1425, 80.2, 81.4},
    {"Clyde Kellen", "H", "12", "Tirisfal Glades", 1420, 67.2, 51.0},
    {"Harold Riggs", "A", "12", "Wetlands", 1437, 8.0, 58.4},
    {"Astaia", "A", "12", "Darnassus", 1457, 47.4, 56.4},
    {"Lumak", "H", "12", "Orgrimmar", 1454, 66.6, 41.6},
    {"Kah Mistrunner", "H", "12", "Thunder Bluff", 1456, 55.8, 47.6},
    {"Kil'Hiwana", "H", "12", "Ashenvale", 1440, 10.8, 33.4},
    {"Lui'Mala", "H", "12", "Desolace", 1443, 22.6, 72.6},
    {"Lau'Tiki", "H", "12", "Durotar", 1411, 53.2, 81.4},
    {"Brannock", "A", "12", "Feralas", 1444, 32.2, 41.4},
    {"Uthan Stillwater", "H", "12", "Mulgore", 1412, 44.2, 63.8},
    {"Androl Oakhand", "A", "12", "Teldrassil", 1438, 55.8, 93.4},
    {"Baelann Swiftcurrent", "-", "12", "Zephras Isle", 2665, 63.2, 75.4},
    {"Fenn Fairweather", "-", "12", "Zephras Isle", 2665, 45.0, 48.4},
  },
  ["Herbalism"] = {
    {"Reyna Stonebranch", "A", "1234", "Ironforge", 1455, 55.4, 58.4},
    {"Shylamiir", "A", "1234", "Stormwind City", 1453, 31.4, 63.0},
    {"Tannysa", "A", "1234", "Stormwind City", 1453, 44.8, 77.0},
    {"Martha Alliestar", "H", "1234", "Undercity", 1458, 54.2, 49.4},
    {"Edward Egan", "A", "1234", "Alterac Mountains", 1416, 18.4, 63.2},
    {"Emrys Flintbeard", "A", "1", "Dun Morogh", 1426, 28.8, 66.4},
    {"Herbalist Pomeroy", "A", "1234", "Elwynn Forest", 1429, 39.8, 48.4},
    {"Nancy Songflower", "A", "1", "Elwynn Forest", 1429, 52.2, 43.4},
    {"Aranae Venomblood", "H", "1234", "Hillsbrad Foothills", 1424, 61.4, 19.8},
    {"Kali Healtouch", "A", "1234", "Loch Modan", 1432, 36.4, 48.4},
    {"Alma Jainrose", "A", "1234", "Redridge Mountains", 1433, 16.4, 45.6},
    {"Angrun", "H", "1234", "Stranglethorn Vale", 1434, 32.2, 27.4},
    {"Flora Silverwind", "A", "1234", "Stranglethorn Vale", 1434, 27.6, 77.8},
    {"Faruza", "H", "1234", "Tirisfal Glades", 1420, 59.8, 52.0},
    {"Florence Nightshade", "H", "1", "Tirisfal Glades", 1420, 32.4, 65.2},
    {"Telurinon Moonshadow", "A", "1234", "Wetlands", 1437, 8.0, 55.8},
    {"Firodren Mooncaller", "A", "1234", "Darnassus", 1457, 48.0, 68.4},
    {"Jandi", "H", "1234", "Orgrimmar", 1454, 55.6, 39.6},
    {"Komin Winterhoof", "H", "1234", "Thunder Bluff", 1456, 49.4, 39.2},
    {"Cylania Rootstalker", "A", "1234", "Ashenvale", 1440, 50.4, 67.0},
    {"Mishiki", "H", "1234", "Durotar", 1411, 55.4, 75.0},
    {"Zor'la", "H", "1", "Durotar", 1411, 42.6, 67.4},
    {"Brant Jasperbloom", "A", "1234", "Dustwallow Marsh", 1445, 64.0, 47.6},
    {"Ruw", "H", "1234", "Feralas", 1444, 76.0, 43.4},
    {"Malvor", "-", "1234", "Moonglade", 1450, 45.4, 47.0},
    {"Garan Sunstrider", "H", "1", "Mulgore", 1412, 44.2, 77.8},
    {"Eleyna Duskbreeze", "A", "1", "Teldrassil", 1438, 59.8, 41.4},
    {"Malorne Bladeleaf", "A", "1234", "Teldrassil", 1438, 57.4, 60.6},
    {"Halassa Fernbreeze", "-", "1234", "Zephras Isle", 2665, 43.0, 43.4},
    {"Syriel Nightrain", "-", "1234", "Zephras Isle", 2665, 57.8, 75.4},
  },
  ["Skinning"] = {
    {"Balthus Stoneflayer", "A", "1234", "Ironforge", 1455, 39.4, 32.4},
    {"Maris Granger", "A", "1234", "Stormwind City", 1453, 72.6, 62.0},
    {"Killian Hagey", "H", "1234", "Undercity", 1458, 70.4, 58.4},
    {"Brighid Stormflayer", "A", "1", "Dun Morogh", 1426, 29.0, 67.4},
    {"Helene Peltskinner", "A", "1234", "Elwynn Forest", 1429, 46.2, 62.2},
    {"Riley Peltskinner", "A", "1", "Elwynn Forest", 1429, 47.0, 39.8},
    {"Wilma Ranthal", "A", "1234", "Redridge Mountains", 1433, 83.6, 71.0},
    {"Margaret Weaver", "H", "1", "Tirisfal Glades", 1420, 32.4, 65.6},
    {"Rand Rhobart", "H", "1234", "Tirisfal Glades", 1420, 65.4, 60.0},
    {"Eladriel", "A", "1234", "Darnassus", 1457, 64.2, 21.8},
    {"Thuwd", "H", "1234", "Orgrimmar", 1454, 63.2, 45.2},
    {"Mooranta", "H", "1234", "Thunder Bluff", 1456, 44.4, 42.4},
    {"Jayla", "A", "1234", "Ashenvale", 1440, 50.0, 67.2},
    {"Malux", "H", "1234", "Desolace", 1443, 23.2, 69.8},
    {"Kagil", "H", "1", "Durotar", 1411, 40.8, 67.8},
    {"Kulleg Stonehorn", "H", "1234", "Feralas", 1444, 74.4, 43.0},
    {"Nawka Wildsong", "H", "1", "Mulgore", 1412, 44.4, 76.8},
    {"Yonn Deepcut", "H", "1234", "Mulgore", 1412, 45.0, 61.4},
    {"Radnaal Maneweaver", "A", "1234", "Teldrassil", 1438, 42.0, 50.0},
    {"Terunne Bearshaper", "A", "1", "Teldrassil", 1438, 59.4, 38.6},
    {"Dranh", "H", "1234", "The Barrens", 1413, 45.0, 59.0},
    {"Ishlee Breezewhisper", "-", "1234", "Zephras Isle", 2665, 59.4, 76.0},
    {"Mendalass Tattermend", "-", "1234", "Zephras Isle", 2665, 43.2, 43.4},
  },
}
-- Recipes whose rank is not what their skill suggests: rank -> spells
FF.recipeRanks = {
  ["2"]="3326 3292 7817 2664 7818 19666 6499 2541 2544 1244432 3817 2167 3763 2159 3761 9068 2165 20648 2659 3304 2658 2399 3843 6521 3845 3757 2401",
  ["3"]="14379 19667 8768 3501 3502 3506 6500 1249634 7928 7151 9196 3774 7147 3307 8766 3865 8772 8791 8764 3871 8774 3861 8489 8762 8483",
  ["4"]="10001 16639 16641 16640 9968 9959 9961 21175 19047 10558 10548 19058 22331 10552 10556 12073 12072 12074 18401 12088 12092 12079 18402 12077",
  ["a"]="9974 9954",
  ["b"]="10011 10007 10003 10015",
  ["c"]="12082 12071 12052 12055 12076",
  ["d"]="10630 10632",
  ["e"]="24654 10650 10619 24655",
  ["f"]="12755 12718 12908 12717 12715 12758 12760 12754",
  ["g"]="1244646 1244647 1244645 1244648",
  ["h"]="12906 12759 12897 12903 12907 12902 12905 12899 12895",
  ["i"]="10647 10621",
}
-- Recipes only specialists can learn: a Armorsmith, b Weaponsmith, d Elemental, e Dragonscale, i Tribal leatherworker,
-- f Goblin, h Gnomish engineer, j Master axesmith, k Master hammersmith, l Master swordsmith
FF.recipeNeeds = {
  a="9954 9974 15296 16655 16667 16724 16729 16741",
  b="10003 10007 10011 10015 15292 15294 16995",
  d="10630 10632 16661 16746 19059 19061 19067 19076 19078 19079 19090 19095 19101 22928 26279",
  e="10619 10650 19050 19054 19060 19077 19085 19089 19094 19107 22926 24654 24655",
  f="8895 12715 12717 12718 12754 12755 12758 12760 12908 15628 23078 23486",
  h="12759 12895 12897 12899 12902 12903 12905 12906 12907 15633 23096 23129 23489",
  i="10621 10647 16650 16728 19053 19062 19063 19066 19068 19073 19074 19080 19081 19084 19086 19087 19097 19104 22927",
  j="16970 16991 16994",
  k="16973 16983 16988 16993 27830",
  l="16978 16985 16990 16992 27832",
}
-- Recipes only one side can learn, where the sources above do not say so
FF.recipeSide = {[1229504]="H", [1263425]="A"}
-- Waylaid Crates: item:name:Merchant's Favor for a filled one, and who takes them (name, map, x, y)
FF.crates = "248682:Apprentice Herbs:5|248683:Apprentice Ore:5|248684:Apprentice Textiles:5|248685:Apprentice Curiosities:5|248686:Journeyman Herbs:10|248687:Journeyman Ore:10|248688:Journeyman Textiles:10|248689:Journeyman Curiosities:10|248690:Earthly Expert Herbs:15|248691:Flowering Expert Herbs:15|248692:Expert Ore:15|248693:Expert Textiles:15|248694:Expert Curiosities:15|248695:Earthly Artisan Herbs:20|248696:Flowering Artisan Herbs:20|248697:Artisan Ore:20|248698:Artisan Textiles:20|248699:Artisan Curiosities:20|248702:Apprentice Fabrics:10|248703:Apprentice Ingots:10|248704:Apprentice Parts:10|248705:Journeyman Fabrics:20|248706:Journeyman Ingots:20|248707:Journeyman Parts:20|248708:Expert Fabrics:30|248709:Expert Ingots:30|248710:Expert Parts:30|248711:Artisan Fabrics:40|248712:Artisan Ingots:40|248713:Artisan Parts:40"
FF.crateFor = {A={"Marcy Baker",1433,9.75,71.02}, H={"Dokimi",1413,50.15,29.35}}
-- Craftsman's Writs: item:what it asks for:how many:customer:map:x:y
FF.writs = "264011:3391:1:Sos'mol:1416:38.4:61.2|264012:3383:1:Muggol Breezebeard:1417:48.8:55.8|264013:3385:1:Ash'alari:1440:60.2:72.4|264014:6048:1:Kzixx:1431:81.4:19.8|264015:5634:1:Webbed Mudsnout Gnoll:1424:62.2:69.2|264016:3390:1:Ziz Fizziks:1442:59.0:62.4|264017:3388:1:Short John Mithril:1434:29.4:47.4|264018:8951:1:Rizzle Brassbolts:1441:77.2:77.4|264019:5996:1:Kixxle:1437:50.2:37.8|264020:5540:1:Alan Sneeks:1416:30.4:61.2|264021:11128:1:Muggol Breezebeard:1417:48.8:55.8|264022:5541:1:Cowardly Peon:1440:78.4:68.8|264023:15869:1::1431:26.2:36.2|264024:3491:1:Gorgrash:1424:80.0:48.2|264025:2865:1:Ziz Fizziks:1442:59.0:62.4|264026:3485:1:\"Sea Wolf\" MacKinley:1434:27.8:77.0|264027:3848:1:\"Plucky\" Johnson:1441:79.4:75.6|264028:3484:1:Kixxle:1437:50.2:37.8|264029:5507:1:Alan Sneeks:1416:30.4:61.2|264030:4384:1:Alyce:1417:34.0:23.2|264031:4383:1:Grembly:1440:82.2:50.8|264032:4381:1:Kzixx:1431:81.4:19.8|264033:6712:1:Gorgrash:1424:80.0:48.2|264034:4373:1:Ziz Fizziks:1442:59.0:62.4|264035:7506:1:Scooty:1434:27.4:77.4|264036:4380:1:Razzeric:1441:80.2:76.0|264037:8069:200:Kixxle:1437:50.2:37.8|264038:18662:1:Sos'mol:1416:38.4:61.2|264039:5958:1:Alyce:1417:34.0:23.2|264040:7349:1:Murache:1440:64.6:80.0|264041:2317:1:Kzixx:1431:81.4:19.8|264042:7358:1:Kris Legace:1424:80.0:39.0|264043:7371:1:Ziz Fizziks:1442:59.0:62.4|264044:4252:1:Narkk:1434:28.2:74.4|264045:4254:1:Goblin Pit Boss:1441:79.8:76.4|264046:7284:1:Kixxle:1437:50.2:37.8|264047:5766:1:Alan Sneeks:1416:30.4:61.2|264048:6263:1:Alyce:1417:34.0:23.2|264049:7048:1:Cowardly Peon:1440:78.4:68.8|264050:4245:1:Kzixx:1431:81.4:19.8|264051:4317:1:Bath'rah the Windwatcher:1416:80.4:66.8|264052:4313:1:Ziz Fizziks:1442:59.0:62.4|264053:10048:1:Hekshi:1434:50.4:19.2|264054:6264:1:Magus Tirth:1441:78.2:75.8|264055:4321:1:Kixxle:1437:50.2:37.8|264056:6050:1:Lotwil Veriatus:1418:25.8:45.0|264057:3823:1:Centaur Pariah:1443:50.4:86.6|264058:4623:1:Mudcrush Durtfeet:1445:35.0:38.2|264059:6052:1:Greta Mosshoof:1448:51.2:82.2|264060:10592:1:Scout Raroul:1444:72.4:52.4|264061:5633:1:Dendrite Starblaze:1450:56.2:30.4|264062:3827:1:Spek:2548:76.8:54.2|264063:6049:1:Durganon:1427:41.0:58.4|264064:3824:1:Mukomonji:1435:62.2:52.8|264065:9061:1:Alchemist Pestlezugg:1446:50.8:27.0|264066:8949:1:Juo:1425:80.0:55.4|264067:9144:1:Spark Nilminer:1449:43.6:7.4|264068:7922:1:Furious Shadowforge Digger:1418:44.4:11.4|264069:9060:1:Bibbly F'utzbuckle:1443:62.2:38.8|264070:6041:1:Ugbert:1445:40.8:28.0|264071:7928:1:Taronn Redfeather:1448:50.8:81.6|264072:7942:1:Scout Raroul:1444:72.4:52.4|264073:3853:1:Meliri:1450:51.2:42.2|264074:3837:1:Spek:2548:76.8:54.0|264075:7964:1:Master Smith Burninate:1427:38.6:28.4|264076:7943:1:Mukomonji:1435:62.2:52.8|264077:11144:1:Spigot Operator Luglunket:1446:52.4:28.4|264078:9366:1:Gilveradin Sunchaser:1425:26.6:48.4|264079:7941:1:Torwa Pathfinder:1449:71.6:76.0|264080:4396:1:Garyanne Fleezlebop:1418:67.6:51.4|264081:4392:1:Bibbly F'utzbuckle:1443:62.2:38.8|264082:4393:1:The Ravenous:1445:54.0:56.4|264083:4395:1:Jessir Moonbow:1448:51.2:82.0|264084:10501:1:Scout Raroul:1444:72.4:52.4|264085:10560:1:Narianna:1450:53.2:42.6|264086:4852:1:Spek:2548:76.8:54.0|264087:10500:1:Durganon:1427:41.0:58.4|264088:10514:1:Bullets Bigblast:1435:70.0:41.4|264089:10498:1:Jhordy Lapforge:1446:52.2:26.8|264090:11590:1:Rhapsody Shindigger:1425:26.8:48.4|264091:16005:1:Gibbert:1449:44.0:7.2|264092:8174:1:Garek:1418:61.8:54.2|264093:5965:1:Azore Aldamort:1443:38.8:27.2|264094:7378:1:The Ravenous:1445:54.0:56.4|264095:8214:1:Ivy Leafrunner:1448:50.8:81.6|264096:8210:1:Scout Raroul:1444:72.4:52.4|264097:8217:1:Narianna:1450:53.2:42.6|264098:7391:1:Spek:2548:76.8:54.0|264099:8192:1:Evonice Sootsmoker:1427:38.4:27.8|264100:8201:1:Mukomonji:1435:62.2:52.8|264101:8200:1:Yeh'kinya:1446:67.0:22.4|264102:8189:1:Juo:1425:80.0:55.4|264103:8218:1:Nergal:1449:43.2:7.8|264104:10050:1:Rigglefuzz:1418:42.4:52.8|264105:10023:1:Willow:1443:62.2:39.6|264106:7063:1:Tabetha:1445:46.0:57.0|264107:10004:1:Eridan Bluewind:1448:51.2:81.6|264108:22246:1:Impsy:1448:41.4:44.8|264109:4329:1:Mylentha Riverbend:1450:51.8:32.8|264110:9998:1:Spek:2548:76.8:54.0|264111:10009:1:Lookout Captain Lolo Longstriker:1427:37.6:26.6|264112:10052:1:Bullets Bigblast:1435:70.0:41.4|264113:10008:1:Vizzklick:1446:51.0:27.4|264114:10042:1:Atal'ai Exile:1425:33.6:75.2|264115:7061:1:Petra Grossen:1449:43.6:7.2|264116:9224:1:Archmage Xylem:1447:29.2:40.2|264117:12190:1:Kum'isha the Collector:1419:51.8:35.4|264118:13457:1:Gorzeeki Wildeyes:1428:12.4:31.4|264119:9233:1:Hastings:1430:47.2:75.0|264120:9088:1:Adon:1423:50.8:11.6|264121:13513:1::0:0.0:0.0|264122:3387:1:Jarund Stoutstrider:1451:82.0:18.0|264123:18253:1:Kirala Fairgrass:1422:59.4:53.2|264124:246948:1:Bor'dorc:1452:64.8:33.0|264125:12417:1:Rayan Dawnrisen:1447:30.0:40.2|264126:12416:1:Kum'isha the Collector:1419:51.8:35.4|264127:7929:1:Ugkragg:1428:38.2:35.0|264128:7969:1:Calliard:1430:48.0:68.2|264129:12422:1::0:0.0:0.0|264130:20549:1::0:0.0:0.0|264131:12775:1::0:0.0:0.0|264132:15872:1::0:0.0:0.0|264133:7947:1:Xizzer Fizzbolt:1452:60.8:38.6|264134:16023:1:Rayan Dawnrisen:1447:30.0:40.2|264135:10504:1:Kum'isha the Collector:1419:51.8:35.4|264136:15996:1:Ugkragg:1428:38.2:35.0|264137:18645:1:Hastings:1430:47.2:75.0|264138:18587:1:Caretaker Alen:1423:69.8:53.7|264139:18232:1:Kaylaena Springwhisper:2482:59.9:62.7|264140:18631:1:Khur Hornstriker:1451:48.8:37.0|264141:10548:1:Suspicious Adventurer:1422:65.4:76.0|264142:21277:1::0:0.0:0.0|264143:15087:1::0:0.0:0.0|264144:18258:1::0:0.0:0.0|264145:15053:1::0:0.0:0.0|264146:15094:1:Hastings:1430:47.0:75.2|264147:15084:1:Quartermaster Miranda Breechlock:1423:71.6:50.2|264148:15075:1:Earthcaller Franzahl:1452:53.8:90.2|264149:15080:1::0:0.0:0.0|264150:15092:1:Fallen Adventurer:1422:38.0:72.6|264151:15071:1:Blixxrak:1452:61.6:37.8|264152:14130:1:Joy Ar'nareth:1447:30.0:40.2|264153:14046:1:Kum'isha the Collector:1419:51.8:35.4|264154:13864:1:Gorzeeki Wildeyes:1428:12.4:31.4|264155:10036:1:Hastings:1430:47.0:75.2|264156:14108:1:Egan:1423:11.4:26.4|264157:22251:1::0:0.0:0.0|264158:10025:1:Hermit Ortell:1451:67.0:69.6|264159:14141:1::1422:49.8:77.6|264160:21340:1:Zelizax:1452:57.6:88.2"
-- What fits in each Waylaid Crate, any one of these: item x how many
FF.crateFill = {[248682]="2447x20,765x20,2449x10,785x10,2450x10", [248686]="3820x10,2453x10,3355x10,3369x10,3356x10", [248690]="3357x20,3818x10,3821x10,3358x10", [248691]="3819x10,4625x10,8831x20,8836x10", [248695]="13464x10,8838x20,8839x10,8845x10,8846x10", [248696]="13463x20,13465x20,13466x20,13467x20", [248683]="2770x20,2771x20", [248687]="2775x10,2772x20", [248692]="2776x10,3858x20", [248697]="7911x10,10620x20,11370x20", [248684]="2589x40,2318x20", [248688]="2592x20,4306x40,2319x20", [248693]="4338x40,4234x20", [248698]="14047x40,4304x20,8170x20", [248685]="10940x20,10939x4,10978x6,11084x2", [248689]="11083x20,11082x4,11138x6,11139x2", [248694]="11137x20,11135x4,11177x6,11178x2", [248699]="11176x20,11175x4,14343x6,14344x2", [248702]="4231x2,2996x20", [248705]="2997x6,4305x10,4233x2", [248708]="4339x8,4236x2", [248711]="14048x8,8172x2", [248703]="2840x20,3576x20,2841x10", [248706]="2842x10,3575x20", [248709]="3860x20,3859x15,3577x10", [248712]="11371x2,6037x10,12359x20", [248704]="4359x16,4361x16,4363x4", [248707]="4371x8,4375x7,4382x4,10558x45", [248710]="4387x8,10559x5,10560x12,10561x5", [248713]="15994x5,18631x5,16000x2"}
-- Gear you can craft and disenchant: item:quality (2 green, 3 blue, 4 purple):item level, w = weapon
FF.gear = "2300:2:12 2303:2:10 2307:2:18 2308:2:15 2309:2:15 2310:2:13 2311:2:13 2312:2:15 2315:2:20 2316:2:22 2317:2:20 2569:2:13 2572:2:10 2578:2:14 2580:2:12 2582:2:17 2583:2:19 2584:2:16 2585:2:21 2847:2:10w 2848:2:22w 2849:2:23w 2850:2:24w 2851:2:11 2852:2:10 2854:2:19 2857:2:18 2864:2:18 2865:2:21 2866:2:23 2868:2:25 2869:2:26 2870:3:29 3469:2:10 3471:2:10 3472:2:12 3473:2:13 3474:2:15 3480:2:22 3481:2:25 3482:2:26 3483:2:27 3484:2:29 3485:2:30 3487:2:19w 3488:2:13w 3489:2:17w 3490:2:25w 3491:2:25w 3492:2:30w 3719:2:30 3835:2:33 3836:2:34 3837:2:38 3840:2:32 3841:2:35 3842:2:31 3843:2:34 3844:3:36 3845:2:40 3846:2:37 3847:2:40 3848:2:20w 3849:2:32w 3850:2:35w 3851:2:31w 3852:2:34w 3853:2:36w 3854:2:40w 3855:2:37w 3856:2:40w 4237:2:10 4239:2:13 4242:2:15 4243:2:17 4244:2:20 4246:2:16 4247:2:29 4248:2:26 4249:2:25 4250:2:25 4251:2:26 4252:2:28 4253:3:27 4254:2:30 4255:2:31 4256:2:35 4257:2:32 4258:2:34 4259:2:36 4260:2:39 4262:3:37 4264:2:40 4307:2:10 4308:2:12 4309:2:14 4310:2:17 4311:2:21 4312:2:16 4313:2:20 4314:2:22 4315:2:24 4316:2:22 4317:2:25 4318:2:26 4319:2:29 4320:3:25 4321:2:28 4322:2:33 4323:2:34 4324:2:30 4325:2:35 4326:2:37 4327:3:40 4328:2:36 4329:2:40 4331:2:25 4343:2:10 4362:2:10w 4368:2:20 4369:2:21w 4372:2:24w 4373:2:24 4379:2:26w 4381:2:28 4383:2:29w 4385:2:30 4393:2:37 4455:2:33 4456:2:33 5540:2:23w 5541:2:28w 5542:2:19 5739:2:38 5766:2:27 5770:2:30 5780:2:18 5781:2:19 5782:2:34 5783:2:38 5957:2:10 5958:2:21 5961:2:23 5962:2:32 5963:2:34 5964:2:35 5965:2:37 5966:2:38 6040:2:37 6214:2:16w 6238:2:10 6239:2:12 6240:2:12 6241:2:10 6242:2:14 6263:2:20 6264:2:23 6350:2:18 6466:2:18 6467:2:21 6468:3:23 6709:2:18 6731:2:20 6787:2:22 7046:2:28 7047:2:29 7048:2:29 7049:2:30 7050:2:32 7051:2:34 7052:2:35 7053:2:35 7054:3:38 7055:2:35 7056:2:36 7057:2:36 7058:2:37 7059:2:38 7060:2:38 7061:2:39 7062:2:39 7063:2:41 7064:2:42 7065:2:33 7166:2:11w 7189:2:45 7280:2:11 7281:2:14 7282:2:19 7283:2:20 7284:2:24 7285:2:24 7348:2:25 7349:2:27 7352:2:27 7358:2:28 7359:2:29 7373:2:33 7374:2:35 7375:2:35 7377:2:36 7378:2:37 7386:2:38 7387:2:39 7390:2:40 7391:2:40 7506:2:25 7913:2:32 7914:2:32 7915:2:35 7916:2:36 7917:2:37 7918:2:41 7919:2:41 7920:2:42 7921:2:42 7922:2:43 7924:2:43 7926:2:44 7927:2:44 7928:2:45 7929:2:42 7930:2:46 7931:2:46 7932:2:47 7933:2:47 7934:2:47 7935:2:48 7936:2:49 7937:2:49 7938:3:45 7939:3:49 7941:2:42w 7942:2:44w 7943:2:45w 7944:2:48w 7945:2:46w 7946:2:49w 7947:2:51w 7954:3:47w 7955:2:11w 7956:2:25w 7957:2:26w 7958:2:27w 7959:3:50w 7960:3:52w 7961:3:49w 7963:2:40 8174:2:40 8175:2:41 8176:2:41 8185:2:47 8187:2:41 8189:2:42 8191:2:46 8192:2:42 8193:2:46 8195:2:46 8197:2:47 8198:2:42 8200:2:43 8201:2:44 8202:2:47 8203:2:44 8204:2:45 8205:2:44 8206:2:49 8207:2:48 8208:2:50 8209:2:47 8210:2:44 8211:2:45 8212:2:50 8213:2:49 8214:2:45 8215:2:50 8216:2:48 8345:3:45 8346:3:46 8347:3:45 8348:3:50 8349:3:50 8367:3:51 9366:2:41 9998:2:41 9999:2:41 10001:2:42 10002:2:42 10003:2:43 10004:2:43 10007:2:43 10008:2:43 10009:2:43 10010:2:44 10011:2:44 10018:2:45 10019:3:45 10021:3:45 10023:2:45 10024:2:46 10025:2:49 10026:2:46 10027:2:46 10028:2:47 10029:2:47 10030:2:48 10031:2:48 10032:2:48 10033:2:48 10038:2:49 10039:2:50 10041:3:50 10042:2:45 10044:2:49 10047:2:15 10048:2:19 10421:2:10 10423:2:31 10499:2:35 10500:2:41 10501:2:44 10502:2:43 10503:2:46 10504:3:49 10506:2:46 10508:2:41w 10510:2:44w 10518:2:45 10542:2:41 10543:2:41 10545:2:42 10588:2:47 10721:2:43 10724:2:45 10726:2:47 11287:2:15w 11288:2:23w 11289:2:31w 11604:3:59 11605:2:58 11606:2:56 11607:3:57w 11608:3:55w 11811:3:55 12259:2:36w 12260:2:39w 12405:2:50 12406:2:50 12408:2:51 12409:2:56 12410:2:56 12414:2:60 12415:2:54 12416:2:52 12417:2:59 12418:2:57 12419:2:58 12420:2:61 12422:2:60 12424:2:53 12425:2:54 12426:2:59 12427:2:59 12428:2:53 12429:2:61 12610:2:60 12611:2:60 12612:2:61 12613:2:62 12614:2:62 12624:3:54 12625:3:58 12628:3:57 12631:3:58 12632:3:59 12633:3:60 12636:3:61 12639:4:62 12640:4:61 12641:4:63 12773:2:55w 12774:3:55w 12775:2:56w 12776:3:56w 12777:3:56w 12781:3:57w 12782:3:58w 12783:3:63w 12784:3:63w 12790:3:63w 12792:2:58w 12794:3:63w 12796:3:63w 12797:3:63w 12798:3:63w 13856:2:51 13857:2:52 13858:2:52 13860:2:53 13863:2:55 13864:2:56 13865:2:57 13866:2:59 13867:2:61 13868:2:51 13869:2:51 13870:2:53 13871:2:56 14042:2:52 14043:2:54 14044:2:55 14045:2:56 14100:2:54 14101:2:54 14103:2:55 14104:2:58 14106:2:61 14107:2:55 14108:2:57 14111:2:58 14112:2:62 14128:2:60 14130:2:61 14132:2:55 14134:3:55 14136:3:57 14137:3:58 14138:3:60 14139:3:61 14140:3:62 14141:2:55 14142:2:54 14143:2:53 14144:2:58 14146:4:62 14152:4:62 14153:4:62 14154:4:62 15045:3:52 15046:3:54 15047:3:61 15048:3:57 15049:3:59 15050:3:58 15051:3:60 15052:3:62 15053:2:57 15054:2:54 15055:2:61 15056:3:57 15057:3:55 15058:3:59 15059:3:60 15060:3:57 15061:3:54 15062:3:60 15063:3:58 15064:3:55 15065:3:57 15066:3:58 15067:3:54 15068:2:62 15069:2:57 15070:2:59 15071:2:55 15072:2:56 15073:2:55 15074:2:53 15075:2:58 15076:2:53 15077:2:51 15078:2:55 15079:2:57 15080:2:59 15081:2:61 15082:2:56 15083:2:52 15084:2:53 15085:2:61 15086:2:56 15087:2:58 15088:2:60 15090:2:62 15091:2:54 15092:2:55 15093:2:56 15094:2:58 15095:2:60 15096:2:62 15138:3:60 15802:3:56 15995:2:52w 15999:2:54 16004:3:55w 16007:3:61w 16008:2:58 16009:2:58 16022:3:60 17704:2:38w 17721:2:38 18168:4:65 18238:3:40 18405:4:62 18407:3:62 18408:3:62 18409:3:62 18413:3:62 18486:3:61 18504:3:62 18506:3:62 18508:3:62 18509:4:62 18510:4:62 18511:4:62 18634:3:52 18637:2:55 18638:3:58 18639:3:60 18948:3:32 18984:2:55 18986:2:52 19043:3:58 19044:3:58 19047:3:58 19048:3:61 19049:3:61 19050:3:61 19051:3:58 19052:3:58 19056:3:58 19057:3:61 19058:3:61 19059:3:61 20295:3:60 20296:3:56 20537:3:63 20538:3:63 20539:3:63 20549:3:63 20550:3:63 20551:3:63 20575:2:20 21278:3:62 22383:4:64w 22384:4:63w 210781:3:30 215365:2:30 215366:2:30 217287:2:35w 220606:3:60 228175:3:60 228176:3:65 249144:2:42w 249232:2:54w 249234:2:48w 249385:3:60w 249392:3:30w 249393:3:30w 249394:3:30 249395:3:30 249396:3:25 249397:3:25 249398:3:25 249441:3:45 249442:3:45 249443:3:45 249453:3:50w 249454:3:50w 249455:3:50 249456:3:50 249469:3:55 249470:3:55 249473:3:55 250482:3:15 250483:2:25 250484:2:26 250485:2:26 250486:2:27 250487:2:30 250488:3:20 250489:3:20 250490:3:20 250491:3:20 250492:3:20 250493:3:25 250494:3:25 250495:3:25 250496:3:25 250497:3:25 250498:3:30 250499:3:30 250500:3:30 250501:3:30 250502:3:30 250503:3:22 250504:3:22 250505:3:22 250506:3:22 250507:3:22 250508:3:20 250509:3:20 250510:3:20 250511:3:20 250512:3:20 250513:3:17 250514:3:17 250515:3:17 250516:3:17 250517:3:17 250518:3:27 250519:3:27 250520:3:27 250521:3:27 250522:3:27 250523:3:30 250524:3:30 250525:3:30 250526:3:30 250527:3:30 250528:3:25 250529:3:25 250530:3:25 250531:3:25 250532:3:25 250533:2:34 250534:2:35 250535:2:37 250536:2:38 250537:2:40 250538:2:40 250539:2:40 250540:2:45 250541:2:45 250542:2:45 250543:2:48 250544:2:49 250545:2:49 250546:3:45 250547:3:45 250548:3:45 250549:3:45 250550:3:45 250551:3:55 250552:3:55 250553:3:55 250554:3:55 250555:3:55 250561:3:52 250562:3:52 250563:3:52 250564:3:52 250565:3:52 250566:3:40 250567:3:40 250568:3:40 250569:3:40 250570:3:40 250571:3:55 250572:3:55 250573:3:55 250574:3:55 250575:3:55 250576:3:47 250577:3:47 250578:3:47 250579:3:47 250580:3:47 250581:3:50 250582:3:50 250583:3:50 250584:3:50 250585:3:50 250586:2:52 250587:2:52 250588:2:54 250589:2:57 250590:2:57 250591:2:59 250592:2:59 250595:3:62 250596:3:63 250597:3:63 250599:4:61 250600:4:61 250601:4:61 250602:2:21w 250603:2:25w 250604:2:31w 250605:2:37w 250606:2:38w 250607:2:41w 250608:2:43w 250609:2:45w 250610:2:45w 250611:2:47w 250612:2:48w 250613:3:55w 250614:3:55w 250615:3:57w 250616:2:57w 250617:3:63w 250618:3:63w 250619:3:63w 250620:3:15 250621:3:15 252424:3:15 252425:3:15 252426:3:15 252427:3:15 252428:3:17 252429:3:17 252430:3:17 252431:3:17 252432:3:17 252433:3:17 252434:3:20 252435:3:20 252439:3:22 252440:3:22 252441:3:22 252442:3:22 252443:3:22 252444:3:22 252445:3:25 252446:3:25 252447:3:25 252448:3:25 252449:2:27 252450:3:27 252451:3:27 252455:3:30 252456:3:30 252457:3:30 252458:3:30 252459:3:35 252460:3:35 252461:3:35 252465:3:45 252466:3:45 252467:2:52 252468:3:52 252469:3:52 252470:3:52 252471:3:52 252472:3:52 252473:3:55 252474:3:55 252475:3:55 252476:3:55 252477:3:55 252478:2:56 252479:2:57 252480:2:58 252481:2:59 252482:2:61 252483:4:61 252484:4:61 252485:4:61 252486:4:61 252490:3:20 252491:3:20 252492:3:20 252493:3:20 252494:3:20 252495:3:20 252496:3:20 252497:3:20 252498:3:20 252499:3:20 252500:3:25 252501:3:25 252502:3:25 252503:3:25 252504:3:25 252505:3:25 252506:3:25 252507:3:25 252508:3:27 252509:3:27 252510:3:27 252511:3:27 252512:3:30 252513:3:30 252514:3:30 252515:3:30 252516:3:30 252517:3:30 252518:3:30 252519:3:30 252520:3:35 252521:3:35 252522:3:35 252523:3:35 252524:3:40 252525:3:40 252526:3:40 252527:3:40 252528:3:40 252529:3:40 252530:3:40 252531:3:45 252532:3:45 252533:3:45 252534:3:47 252535:3:47 252536:3:47 252537:3:47 252538:3:47 252539:3:50 252540:3:50 252541:3:50 252542:3:50 252543:3:50 252544:2:52 252545:2:53 252546:2:53 252547:3:55 252548:3:55 252549:3:55 252550:3:55 252551:3:55 252552:2:56 252553:2:57 252554:2:57 252555:2:58 252556:2:59 252557:2:59 252558:2:60 252559:2:60 252560:2:61 252561:4:61 252562:3:45 252563:3:45 252564:3:45 252565:3:45 252566:3:47 252567:3:47 252568:3:47 252569:3:47 252570:3:50 252571:3:50 252572:3:50 252573:3:50 252574:2:51 252575:2:51 252576:3:52 252577:3:52 252578:3:52 252579:3:52 252580:2:53 252581:2:53 252582:2:55 252583:2:55 252584:3:55 252585:3:55 252586:3:55 252587:3:55 252588:3:55 252589:3:55 252590:3:55 252591:3:55 252592:2:56 252593:2:56 252594:2:56 252595:2:56 252596:2:56 252597:2:57 252598:2:57 252599:2:59 252600:2:59 252601:2:61 252602:2:61 252603:4:61 252604:4:61 252605:4:61 252606:4:61 253885:3:15 253887:3:15 253889:3:17 253891:3:17 253893:3:17 253895:3:17 253897:3:17 253899:3:17 253901:3:20 253903:3:20 253905:3:20 253907:3:20 253909:3:20 253911:3:20 253913:3:20 253915:3:20 253917:3:20 253919:3:20 253921:3:20 253923:3:20 253925:3:22 253927:3:22 253929:3:22 253931:3:22 253933:3:22 253935:3:22 253937:3:25 253939:3:25 253941:3:25 253943:3:25 253945:3:25 253947:3:25 253949:3:25 253951:3:25 253953:3:25 253955:3:25 253957:3:25 253959:3:25 253961:3:27 253963:3:27 253965:3:27 253967:3:27 253969:3:27 253971:3:27 253975:3:30 253977:3:30 253979:3:30 253981:3:30 253983:3:30 253985:3:30 253987:3:30 253989:3:30 253991:3:30 253993:3:30 253995:3:30 253997:3:30 253999:2:35 254001:3:35 254003:3:35 254005:3:35 254007:3:35 254009:3:35 254011:3:35 254013:2:36 254015:2:37 254017:2:39 254019:2:40 254021:3:40 254023:3:40 254025:3:40 254027:3:40 254029:3:40 254031:3:40 254033:2:41 254037:3:45 254039:3:45 254041:3:45 254043:3:45 254045:3:45 254047:3:45 254049:3:47 254051:3:47 254053:3:47 254055:3:47 254057:3:47 254059:3:47 254061:3:50 254063:3:50 254065:3:50 254067:3:50 254069:3:50 254071:3:50 254073:2:52 254075:2:52 254077:2:52 254081:3:52 254083:3:52 254085:3:52 254087:3:52 254089:3:52 254091:3:52 254093:2:54 254095:3:55 254097:3:55 254099:3:55 254101:3:55 254103:3:55 254105:3:55 254107:3:55 254109:3:55 254111:3:55 254113:3:55 254115:3:55 254117:3:55 254119:2:57 254121:2:59 254123:2:57 254125:2:58 254127:2:59 254129:2:60 254131:2:60 254135:2:61 254137:2:61 260819:2:60 260820:2:60 260821:2:60 260824:3:60 273884:4:60 273885:4:60 273886:4:60 273887:4:60 273888:4:60 273889:4:60 273890:4:60 273891:4:60 273892:4:60 273893:4:60 273894:4:60 273895:4:60 273896:4:60 273897:4:60 273898:4:60 273899:4:60 273900:4:60 273901:4:60 273902:4:60 273903:4:60 273904:4:60 273905:4:60 273906:4:60 273907:4:60 273908:4:60 273909:4:60 273910:4:60 273911:4:60 273912:4:60 273913:4:60 273914:4:60 273915:4:60 273916:4:60 273917:4:60 273918:4:60 273919:4:60 273920:4:60 273921:4:60 273922:4:60 273923:4:60 273924:4:60 273925:4:60 273926:4:60 273927:4:60 273928:4:60 273929:4:60 273930:4:60 273931:4:60 273932:4:60 273933:4:60 273934:4:60 273935:4:60 273936:4:60 273937:4:60 273938:4:60 273939:4:60 273940:4:60 273941:4:60 273942:4:60 273943:4:60 273944:4:60 273945:4:60 273946:4:60 273947:4:60 273948:4:60 273949:4:60 273950:4:60 273951:4:60 274490:2:40 275604:3:58 275605:3:58 275606:3:58 275607:3:58 275608:3:58 275609:3:58 275610:3:58 275611:3:58 275612:3:58 275613:3:58 275614:3:58 275615:3:58 275616:3:58 275617:3:58 275618:3:58 275619:3:58 275620:3:58 275621:3:58 275622:3:58 275623:3:58 275624:3:58 275625:3:58 275626:3:58 275627:3:58 276538:4:60 276539:4:60 276540:4:60 276541:4:60 276992:2:12 276993:2:10 276994:2:11 276995:2:10 276996:2:12 276997:2:11 276998:2:12 276999:2:10 277000:2:11 277001:2:10 277002:2:12 277003:2:11 277004:2:12 277005:2:10 277006:2:11 277007:2:10 277008:2:12 277009:2:11 277010:2:12 277011:2:10 277012:2:11 277013:2:10 277014:2:12 277015:2:11 277016:2:12 277017:2:10 277018:2:11 277019:2:10 277020:2:12 277021:2:11 277022:2:12 277023:2:10 277024:2:11 277025:2:10 277026:2:12 277027:2:11 277028:2:12 277029:2:10 277030:2:11 277031:2:10 277032:2:12 277033:2:11 277034:2:12 277035:2:10 277036:2:11 277037:2:10 277038:2:12 277039:2:11 277040:2:35 277041:2:35 277042:2:35 277043:2:35 277044:2:35 277045:2:35 277046:2:35 277047:2:35 277048:2:35 277049:2:35 277050:2:35 277051:2:35 277052:2:35 277053:2:35 277054:2:35 277055:2:35 277672:2:10 279248:4:65 279268:4:65 280306:2:35 280307:2:35 280308:2:35 280310:2:45 280311:2:45 280312:2:45 280313:2:45 285275:2:18w 285276:2:33w 285277:2:46w 285278:2:57w 285279:2:22w 285280:2:39w 285281:3:54w"
-- Who drops cloth, and what to skin for leather: like matDrops. Chance 0 = not known (skins)
FF.farmDrops = {
[783]="Dreadmaw Crocolisk;9;11;1413;63.2;26.0;0|Thunderhead;20;21;1413;47.1;63.1;0|Moonstalker;14;15;1439;39.4;67.8;0|Moonstalker Runt;10;11;1439;44.8;41.2;0|Mangy Mountain Boar;14;15;1432;60.1;61.8;0|Loch Crocolisk;14;15;1432;56.4;37.8;0|Mottled Worg;11;12;1421;59.2;13.6;0|Giant Grizzled Bear;12;13;1421;41.2;18.2;0|Prairie Wolf Alpha;9;10;1412;61.5;65.9;0|Kodo Matriarch;11;12;1412;46.9;45.9;0|Dreadmaw Crocolisk;9;11;1411;34.1;49.8;0|Venomtail Scorpid;9;10;1411;39.4;22.1;0|Scarred Crag Boar;9;10;1426;79.6;51.9;0|Starving Dire Wolf;19;20;1429;45.4;94.4;0|Coyote;10;11;1429;17.6;78.5;0|Goretusk;14;15;1436;45.6;57.4;0|Young Goretusk;12;13;1436;52.1;41.2;0",
[2318]="Dreadmaw Crocolisk;9;11;1413;63.2;26.0;0|Thunderhead;20;21;1413;47.1;63.1;0|Moonstalker;14;15;1439;39.4;67.8;0|Moonstalker Runt;10;11;1439;44.8;41.2;0|Mangy Mountain Boar;14;15;1432;60.1;61.8;0|Loch Crocolisk;14;15;1432;56.4;37.8;0|Mottled Worg;11;12;1421;59.2;13.6;0|Giant Grizzled Bear;12;13;1421;41.2;18.2;0|Prairie Wolf;5;6;1412;40.4;70.4;0|Prairie Wolf Alpha;9;10;1412;61.5;65.9;0|Dire Mottled Boar;6;7;1411;42.7;46.0;0|Elder Mottled Boar;8;9;1411;44.6;21.2;0|Crag Boar;5;6;1426;44.9;62.1;0|Large Crag Boar;6;7;1426;38.1;51.1;0|Stonetusk Boar;5;6;1429;37.0;88.6;0|Rockhide Boar;7;8;1429;57.2;76.4;0|Goretusk;14;15;1436;45.6;57.4;0|Young Goretusk;12;13;1436;52.1;41.2;0",
[2319]="Gray Bear;21;22;1424;64.4;34.0;0|Vicious Gray Bear;22;23;1424;49.5;43.1;0|Wetlands Crocolisk;23;24;1437;36.2;31.6;0|Young Wetlands Crocolisk;21;22;1437;53.1;37.6;0|Ashenvale Bear;21;22;1440;43.1;62.9;0|Elder Ashenvale Bear;25;26;1440;64.7;59.2;0|Needles Cougar;27;28;1441;59.7;48.5;0|Saltstone Crystalhide;32;33;1441;77.9;90.2;0|Thunderhead;20;21;1413;47.1;63.1;0|Barrens Giraffe;15;16;1413;52.4;42.8;0|Starving Dire Wolf;19;20;1431;31.5;24.4;0|Rabid Dire Wolf;20;21;1431;16.1;29.7;0|Black Dragon Whelp;17;18;1433;61.4;78.6;0|Great Goretusk;16;17;1433;29.0;73.3;0",
[2589]="Grimtotem Mercenary;14;15;1413;32.4;26.4;39|Kolkar Wrangler;12;13;1413;45.7;25.8;39|Riverpaw Herbalist;14;15;1436;30.4;53.7;39|Defias Looter;13;14;1436;43.0;70.8;39|Stonesplinter Seer;13;14;1432;31.3;85.4;39|Stonesplinter Skullthumper;13;14;1432;31.3;85.4;38|Ravenclaw Slave;11;12;1421;53.0;16.2;39|Rot Hide Brute;16;17;1421;66.7;30.3;19|Rotting Dead;5;6;1420;52.9;54.0;31|Ravaged Corpse;6;7;1420;52.9;54.0;30|Venture Co. Supervisor;9;10;1412;58.0;47.9;30|Venture Co. Worker;8;9;1412;58.8;49.2;29|Gnarlpine Shaman;7;8;1438;45.5;59.9;30|Gnarlpine Defender;7;8;1438;45.5;59.9;29|Defias Bandit;8;9;1429;28.6;59.8;30|Kobold Tunneler;5;6;1429;39.3;83.2;29|Dustwind Harpy;7;8;1411;47.7;30.2;30|Dustwind Pillager;7;8;1411;47.7;30.2;30|Rockjaw Skullthumper;8;9;1426;70.8;55.9;30|Leper Gnome;8;10;1426;26.1;40.7;29",
[2592]="Blackrock Outrunner;20;21;1433;74.4;78.8;20|Redridge Basher;19;20;1433;28.8;25.6;19|Syndicate Watchman;20;21;1424;78.7;41.9;24|Syndicate Shadow Mage;21;22;1424;78.7;43.5;25|Mosshide Fenrunner;22;23;1437;43.6;35.3;25|Mosshide Mongrel;21;22;1437;62.9;68.5;24|Bristleback Hunter;17;18;1413;47.4;52.6;19|Witchwing Slayer;16;17;1413;38.0;16.4;19|Foulweald Totemic;23;24;1440;54.0;64.2;25|Foulweald Warrior;23;24;1440;54.0;64.2;25|Windshear Digger;21;22;1442;72.7;63.0;25|Bloodfury Ambusher;23;24;1442;29.7;63.6;25|Riverpaw Taskmaster;17;18;1436;61.8;73.0;20|Riverpaw Bandit;16;17;1436;61.1;71.2;20|Rot Hide Brute;16;17;1421;66.7;30.3;19|Rot Hide Plague Weaver;17;18;1421;66.2;28.0;20|Skeletal Horror;23;24;1431;17.7;47.1;24|Skeletal Fiend;24;25;1431;20.6;46.3;25|Galak Wrangler;25;26;1441;44.4;38.4;10|Galak Mauler;27;28;1441;44.1;35.4;10",
[2934]="Prairie Wolf;5;6;1412;40.4;70.4;0|Prairie Wolf Alpha;9;10;1412;61.5;65.9;0|Mountain Cougar;3;3;1412;47.6;89.5;0|Mottled Boar;1;2;1411;43.9;65.9;0|Dire Mottled Boar;6;7;1411;42.7;46.0;0|Elder Mottled Boar;8;9;1411;44.6;21.2;0|Ragged Young Wolf;1;1;1426;28.4;74.4;0|Small Crag Boar;3;3;1426;22.8;72.5;0|Crag Boar;5;6;1426;44.9;62.1;0|Stonetusk Boar;5;6;1429;37.0;88.6;0|Young Wolf;1;1;1429;46.2;42.4;0|Rockhide Boar;7;8;1429;57.2;76.4;0",
[4232]="Gray Bear;21;22;1424;64.4;34.0;0|Vicious Gray Bear;22;23;1424;49.5;43.1;0|Wetlands Crocolisk;23;24;1437;36.2;31.6;0|Young Wetlands Crocolisk;21;22;1437;53.1;37.6;0|Ashenvale Bear;21;22;1440;43.1;62.9;0|Elder Ashenvale Bear;25;26;1440;64.7;59.2;0|Needles Cougar;27;28;1441;59.7;48.5;0|Saltstone Crystalhide;32;33;1441;77.9;90.2;0|Thunderhead;20;21;1413;47.1;63.1;0|Barrens Giraffe;15;16;1413;52.4;42.8;0|Starving Dire Wolf;19;20;1431;31.5;24.4;0|Rabid Dire Wolf;20;21;1431;16.1;29.7;0|Black Dragon Whelp;17;18;1433;61.4;78.6;0|Great Goretusk;16;17;1433;29.0;73.3;0",
[4234]="Shadowmaw Panther;37;38;1434;38.7;38.6;0|Stranglethorn Tigress;37;38;1434;38.7;38.6;0|Drywallow Crocolisk;35;36;1445;41.4;21.4;0|Drywallow Snapper;37;38;1445;42.3;49.0;0|Scorpashi Snapper;30;31;1443;70.8;28.9;0|Raging Thunder Lizard;33;34;1443;70.3;59.0;0|Elder Crag Coyote;39;40;1418;35.0;64.3;0|Ridge Huntress;38;39;1418;34.8;51.2;0|Highland Thrasher;33;34;1417;41.2;35.3;0|Highland Fleshstalker;36;37;1417;53.2;68.8;0|Swamp Jaguar;36;37;1435;40.1;41.0;0|Sawtooth Snapper;41;42;1435;82.7;30.9;0|Snapjaw;30;31;1416;16.7;50.7;0|Giant Yeti;33;34;1416;40.4;67.0;0",
[4235]="Shadowmaw Panther;37;38;1434;38.7;38.6;0|Stranglethorn Tigress;37;38;1434;38.7;38.6;0|Drywallow Crocolisk;35;36;1445;41.4;21.4;0|Drywallow Snapper;37;38;1445;42.3;49.0;0|Scorpashi Snapper;30;31;1443;70.8;28.9;0|Raging Thunder Lizard;33;34;1443;70.3;59.0;0|Elder Crag Coyote;39;40;1418;35.0;64.3;0|Ridge Huntress;38;39;1418;34.8;51.2;0|Highland Thrasher;33;34;1417;41.2;35.3;0|Highland Fleshstalker;36;37;1417;53.2;68.8;0|Swamp Jaguar;36;37;1435;40.1;41.0;0|Sawtooth Snapper;41;42;1435;82.7;30.9;0|Snapjaw;30;31;1416;16.7;50.7;0|Giant Yeti;33;34;1416;40.4;67.0;0",
[4304]="Ironfur Bear;41;42;1444;83.3;42.5;0|Longtooth Runner;40;41;1444;28.2;48.6;0|Saltwater Snapjaw;49;50;1425;81.5;60.5;0|Silvermane Wolf;43;44;1425;33.7;53.6;0|Glasshide Basilisk;42;43;1446;46.5;35.0;0|Scorpid Tail Lasher;43;44;1446;55.0;45.7;0|Angerclaw Bear;47;48;1448;46.4;77.2;0|Felpaw Wolf;47;48;1448;49.7;82.1;0|Ravasaur;48;49;1449;62.7;76.3;0|Ravasaur Runner;49;50;1449;62.7;76.3;0|Snickerfang Hyena;49;50;1419;59.0;44.1;0|Ashmane Boar;48;49;1419;58.2;30.4;0|Elder Crag Coyote;39;40;1418;35.0;64.3;0|Ridge Huntress;38;39;1418;34.8;51.2;0",
[4306]="Witherbark Headhunter;34;35;1417;67.7;77.1;30|Witherbark Axe Thrower;32;33;1417;64.0;68.2;29|Bloodscalp Scout;34;35;1434;25.5;13.4;30|Bloodscalp Hunter;34;35;1434;25.5;13.4;29|Crushridge Ogre;34;35;1416;51.1;40.3;30|Syndicate Sentry;36;37;1416;55.5;26.4;29|Kolkar Windchaser;31;32;1443;71.5;45.6;30|Hatefury Felsworn;31;32;1443;75.3;19.3;30|Shadowforge Warrior;38;39;1418;43.8;30.9;30|Shadowforge Chanter;38;39;1418;42.1;30.8;30|Mannoroc Lasher;29;30;1440;81.1;79.8;25|Felguard;29;30;1440;81.1;79.8;24|Dragonmaw Raider;26;27;1437;46.2;44.2;24|Cursed Marine;27;28;1437;14.5;29.0;25|Galak Windchaser;24;25;1441;44.4;38.4;25|Galak Stormer;26;27;1441;44.1;35.4;25|Lost One Muckdweller;36;37;1435;61.2;25.3;29|Lost One Hunter;36;37;1435;57.9;26.2;30",
[4338]="Vilebranch Scalper;46;47;1425;70.4;47.3;34|Vilebranch Soothsayer;46;47;1425;49.2;68.3;34|Northspring Roguefeather;48;49;1444;37.4;15.6;35|Northspring Slayer;49;50;1444;37.4;15.6;35|Dunemaul Warlock;47;48;1446;41.1;56.7;35|Dunemaul Ogre;45;46;1446;41.5;70.5;35|Dark Iron Taskmaster;47;48;1427;42.9;36.4;35|Dark Iron Slaver;45;46;1427;42.9;36.4;34|Lost One Muckdweller;36;37;1435;61.2;25.3;5|Lost One Hunter;36;37;1435;57.9;26.2;5|Bloodsail Elder Magus;44;45;1434;30.6;90.4;25|Bloodsail Swashbuckler;42;43;1434;27.2;82.7;24|Jadefire Shadowstalker;51;52;1448;37.0;69.1;75|Jaedenar Warlock;53;54;1448;36.5;51.6;59|Shadowsworn Adept;52;53;1419;66.0;34.5;73|Shadowsworn Thug;52;53;1419;66.0;34.5;64|Timbermaw Shaman;50;51;1447;44.2;23.4;36|Timbermaw Warrior;47;48;1447;34.3;41.2;37",
[5082]="Lost Barrens Kodo;14;15;1413;51.4;42.9;0|Barrens Kodo;19;20;1413;47.2;66.7;0|Kodo Matriarch;11;12;1413;34.9;43.6;0|Kodo Matriarch;11;12;1412;46.9;45.9;0|Kodo Bull;10;11;1412;40.1;68.8;0",
[6470]="Deviate Slayer;16;17+;1413;48.3;34.3;0|Deviate Creeper;15;16+;1413;45.9;35.6;0|Deviate Lurker;16;17+;1413;48.0;33.6;0",
[8154]="Scorpid Hunter;40;41;1446;52.9;30.9;0|Scorpid Tail Lasher;43;44;1446;55.0;45.7;0|Scorpid Dunestalker;46;47;1446;34.7;58.0;0|Scorpid Reaver;31;32;1441;73.9;55.1;0|Scorpid Terror;33;34;1441;70.8;76.8;0|Scorpid Hunter;40;41;1441;78.3;99.7;0",
[8165]="Scalding Whelp;41;43;1418;82.4;34.6;0|Scorched Guardian;43;45+;1418;81.9;51.8;0|Crimson Whelp;25;26;1437;66.0;45.9;0|Lost Whelp;24;25;1437;64.8;48.7;0|Red Whelp;23;24;1437;64.3;52.0;0",
[8167]="Saltwater Snapjaw;49;50;1425;81.5;60.5;0|Steeljaw Snapper;42;43;1446;68.8;39.1;0|Drywallow Snapper;37;38;1445;42.3;49.0;0|Mudrock Tortoise;36;37;1445;63.8;25.4;0|Mudrock Snapjaw;41;42;1445;60.4;57.5;0",
[8169]="Ironfur Bear;41;42;1444;83.3;42.5;0|Longtooth Runner;40;41;1444;28.2;48.6;0|Saltwater Snapjaw;49;50;1425;81.5;60.5;0|Silvermane Wolf;43;44;1425;33.7;53.6;0|Glasshide Basilisk;42;43;1446;46.5;35.0;0|Scorpid Tail Lasher;43;44;1446;55.0;45.7;0|Angerclaw Bear;47;48;1448;46.4;77.2;0|Felpaw Wolf;47;48;1448;49.7;82.1;0|Ravasaur;48;49;1449;62.7;76.3;0|Ravasaur Runner;49;50;1449;62.7;76.3;0|Snickerfang Hyena;49;50;1419;59.0;44.1;0|Ashmane Boar;48;49;1419;58.2;30.4;0|Elder Crag Coyote;39;40;1418;35.0;64.3;0|Ridge Huntress;38;39;1418;34.8;51.2;0",
[8170]="Frostsaber Stalker;59;60;1452;52.7;15.8;0|Shardtooth Mauler;55;56;1452;58.2;43.8;0|Ravasaur;48;49;1449;62.7;76.3;0|Ravasaur Runner;49;50;1449;62.7;76.3;0|Thunderhead Stagwing;48;50;1447;43.1;36.6;0|Thunderhead Skystormer;50;52;1447;57.1;19.3;0|Stonelash Scorpid;54;55;1451;58.5;27.7;0|Stonelash Pincer;56;56;1451;39.4;60.8;0|Plaguehound Runt;53;54;1423;14.7;66.2;0|Frenzied Plaguehound;57;58;1423;42.7;32.0;0|Scalding Broodling;53;54;1428;59.9;63.9;0|Black Broodling;51;52;1428;87.8;33.4;0|Diseased Grizzly;55;56;1422;61.9;51.8;0|Plaguehound Runt;53;54;1422;75.9;52.4;0",
[8171]="Frostsaber Stalker;59;60;1452;52.7;15.8;0|Shardtooth Mauler;55;56;1452;58.2;43.8;0|Ravasaur;48;49;1449;62.7;76.3;0|Ravasaur Runner;49;50;1449;62.7;76.3;0|Thunderhead Stagwing;48;50;1447;43.1;36.6;0|Thunderhead Skystormer;50;52;1447;57.1;19.3;0|Stonelash Scorpid;54;55;1451;58.5;27.7;0|Stonelash Pincer;56;56;1451;39.4;60.8;0|Plaguehound Runt;53;54;1423;14.7;66.2;0|Frenzied Plaguehound;57;58;1423;42.7;32.0;0|Scalding Broodling;53;54;1428;59.9;63.9;0|Black Broodling;51;52;1428;87.8;33.4;0|Diseased Grizzly;55;56;1422;61.9;51.8;0|Plaguehound Runt;53;54;1422;75.9;52.4;0",
[14047]="Stitched Horror;57;58;1423;27.9;21.2;34|Scourge Champion;59;60;1423;28.9;50.2;34|Wailing Death;56;57;1422;62.8;61.2;34|Hungering Wraith;56;58;1422;62.8;61.2;33|Shadowsworn Adept;52;53;1419;66.0;34.5;25|Shadowsworn Cultist;51;52;1419;66.0;34.5;25|Twilight Avenger;58;59;1451;25.2;36.0;34|Twilight Geolord;59;60;1451;25.2;36.0;34|Firegut Ogre Mage;51;52;1428;80.0;44.6;25|Firegut Ogre;50;51;1428;78.3;45.3;24|Anguished Highborne;55;56;1452;51.9;44.9;23|Suffering Highborne;54;55;1452;51.9;44.9;23|Deadwood Avenger;54;55;1448;61.5;11.1;24|Deadwood Shaman;53;54;1448;61.5;11.1;24|Timbermaw Ursa;51;52;1447;44.2;24.4;25|Legashi Rogue;51;53;1447;62.6;23.4;25",
[14256]="Jadefire Felsworn;50;51;1448;37.0;69.1;3|Jadefire Shadowstalker;51;52;1448;37.0;69.1;4|Jadefire Rogue;50;51;1448;37.0;69.1;4|Felguard Elite;61;61+;1419;38.9;59.0;4|Doomguard Commander;61;61+;1419;43.1;77.2;9|Felguard Sentry;54;55;1419;60.2;52.4;5|Legashi Hellcaller;52;53;1447;62.6;23.4;4|Legashi Satyr;51;52;1447;62.6;23.4;4|Legashi Rogue;51;53;1447;62.6;23.4;4|Hederine Slayer;59;60+;1452;60.4;83.2;5|Hederine Initiate;59;60+;1452;55.5;84.2;5",
[15408]="Stonelash Scorpid;54;55;1451;58.5;27.7;0|Stonelash Pincer;56;56;1451;39.4;60.8;0|Stonelash Flayer;57;58;1451;41.4;83.4;0|Deathlash Scorpid;54;55;1428;65.0;60.9;0|Venomtip Scorpid;52;53;1428;90.9;32.9;0|Firetail Scorpid;56;57;1428;27.8;57.8;0",
[15412]="Adolescent Whelp;34;35;1435;16.2;64.5;0|Dreaming Whelp;35;36;1435;12.6;59.3;0|Scalebane Captain;43;44+;1435;75.3;41.1;0",
[15415]="Cobalt Broodling;55;56;1452;58.0;53.9;0|Cobalt Whelp;54;55;1452;54.8;51.3;0|Cobalt Wyrmkin;55;56+;1452;57.4;53.0;0|Draconic Mageweaver;51;52+;1447;40.4;76.7;0|Blue Scalebane;52;53+;1447;43.4;80.9;0|Blue Dragonspawn;50;51+;1447;36.9;78.7;0",
[15416]="Scalding Broodling;53;54;1428;59.9;63.9;0|Black Broodling;51;52;1428;87.8;33.4;0|Flamescale Dragonspawn;56;57+;1428;31.7;66.5;0",
[15417]="Devilsaur;54;55+;1449;57.4;62.0;0|Ironhide Devilsaur;54;56+;1449;57.4;62.0;0|Tyrant Devilsaur;54;55+;1449;57.4;62.0;0",
[15419]="Shardtooth Mauler;55;56;1452;58.2;43.8;0|Elder Shardtooth;57;58;1452;59.8;20.3;0|Shardtooth Bear;53;54;1452;44.6;37.9;0",
[15423]="Chillwind Ravager;57;59;1452;58.2;19.9;0|Chillwind Chimaera;55;57;1452;66.7;49.8;0|Fledgling Chillwind;53;55;1452;48.1;42.7;0",
}
-- For the tooltip of an enemy, by creature number: cloth with its chance (pfQuest, Classic), beasts you can skin, and special skins
FF.clothFrom = {
[2589]=" 3:12 40:29 48:12 60:24 61:27 79:24 94:30 95:38 97:29 98:18 99:27 100:24 116:30 117:45 121:38 122:19 123:38 124:38 125:13 202:12 203:12 215:12 218:13 327:28 334:7 397:9 423:18 424:18 426:18 429:13 430:18 431:12 432:12 433:13 434:12 435:13 436:8 437:12 440:18 445:13 446:18 448:23 449:18 450:14 452:18 453:17 472:27 473:28 474:30 475:29 476:30 478:29 481:39 485:18 486:6 500:38 501:39 502:36 504:38 506:15 518:9 531:12 550:36 568:13 572:18 579:13 580:19 583:28 584:14 589:38 590:39 594:14 596:12 598:19 599:13 615:12 619:14 622:14 623:12 624:13 625:15 626:10 634:14 636:15 639:13 641:14 642:13 643:13 644:13 645:13 646:13 647:13 657:15 703:10 711:11 712:18 824:18 880:29 881:28 889:13 909:13 947:9 948:12 1007:12 1008:13 1009:14 1010:12 1011:12 1012:12 1013:10 1065:45 1115:30 1116:28 1117:29 1118:29 1119:29 1120:30 1121:30 1122:29 1123:29 1124:28 1161:38 1162:38 1163:38 1164:38 1165:18 1166:39 1167:18 1169:19 1172:38 1173:38 1174:38 1175:39 1176:38 1177:38 1178:14 1179:15 1180:15 1181:15 1183:14 1197:38 1202:38 1205:10 1206:18 1207:18 1210:10 1211:29 1222:19 1236:38 1260:23 1393:18 1397:30 1398:12 1399:15 1424:34 1425:42 1426:38 1520:30 1522:28 1523:28 1525:31 1526:30 1527:28 1528:30 1529:29 1530:29 1531:27 1532:30 1533:27 1534:29 1535:30 1536:30 1537:30 1538:29 1539:28 1540:29 1654:27 1655:27 1656:27 1657:29 1658:24 1660:32 1662:27 1664:29 1665:28 1674:30 1675:29 1706:8 1707:8 1708:8 1711:8 1725:14 1726:14 1727:19 1729:14 1731:14 1732:14 1753:28 1763:13 1772:38 1773:39 1865:40 1866:39 1868:37 1869:37 1870:37 1892:37 1893:35 1896:38 1934:29 1935:29 1936:32 1939:19 1940:19 1941:30 1942:19 1943:18 1944:19 1947:8 1948:21 1971:31 1973:20 1974:19 1981:41 1983:33 1993:29 2002:30 2003:31 2004:30 2005:29 2006:31 2007:28 2008:29 2009:30 2010:29 2011:30 2012:30 2013:28 2014:29 2015:28 2017:28 2018:31 2019:29 2020:30 2021:29 2038:22 2039:31 2044:12 2060:42 2061:46 2062:42 2063:45 2064:44 2065:36 2066:34 2067:32 2068:43 2090:4 2102:12 2103:12 2149:38 2152:30 2158:20 2159:20 2160:18 2162:29 2167:39 2168:18 2169:18 2170:20 2171:20 2176:38 2177:39 2178:39 2184:20 2186:10 2189:39 2190:38 2191:34 2192:19 2212:38 2244:13 2260:13 2261:13 2283:25 2324:39 2336:19 2338:19 2339:18 2427:13 2428:12 2949:29 2950:29 2951:30 2962:29 2963:29 2964:29 2965:28 2967:30 2968:32 2975:30 2976:30 2977:29 2978:29 2979:30 3051:25 3111:30 3112:30 3113:30 3114:28 3115:30 3116:30 3117:30 3118:29 3119:29 3120:30 3195:31 3196:32 3197:29 3198:29 3199:29 3203:27 3204:24 3205:25 3206:29 3207:29 3232:30 3258:18 3260:19 3261:18 3263:18 3265:38 3266:38 3267:38 3268:39 3269:39 3270:33 3271:38 3272:39 3273:38 3274:38 3275:38 3276:38 3277:39 3278:18 3279:19 3280:17 3282:38 3283:18 3284:38 3285:38 3286:19 3379:38 3380:38 3381:39 3382:39 3383:39 3384:39 3394:17 3395:18 3396:18 3397:39 3434:12 3435:12 3436:11 3438:33 3445:17 3452:17 3456:19 3457:12 3458:12 3459:12 3467:19 3470:38 3471:18 3529:28 3531:41 3533:41 3586:13 3617:39 3655:9 3662:18 3664:12 3667:20 3669:13 3670:13 3671:13 3672:9 3673:13 3725:13 3727:14 3728:14 3730:14 3743:12 3745:14 3746:14 3748:14 3749:13 3750:13 3758:12 3762:12 3772:13 3840:18 3872:6 3873:9 3875:8 3877:8 3879:14 3887:6 3893:14 3898:10 3899:17 3900:11 3921:13 3922:13 3923:12 3924:13 3925:13 3926:13 3947:14 3987:12 3988:19 3989:19 3991:18 3992:19 3993:12 3998:12 3999:13 4001:19 4002:11 4003:19 4004:13 4022:13 4023:13 4024:13 4025:12 4026:13 4027:13 4064:8 4065:8 4070:18 4073:13 4074:13 4275:6 4278:6 4416:19 4417:14 4418:15 4462:8 4463:13 4464:7 4787:15 4788:8 4789:8 4798:8 4799:9 4809:8 4810:8 4811:8 4812:8 4813:8 4814:8 4832:5 4969:13 5785:36 5786:31 5787:24 5808:34 5822:26 5824:20 5826:27 5830:9 5835:20 5836:16 5837:38 5838:14 5859:7 5863:15 5931:6 5932:5 6093:35 6113:37 6123:31 6124:23 6128:33 6132:8 6133:41 6180:39 6466:39 6494:41 6570:16 6606:19 6846:29 6866:29 6909:43 6911:27 6927:30 7234:27 7235:30 7318:30 8503:28 9336:15 9456:22 9523:37 9524:18 10358:33 10373:21 10639:14 11318:36 11319:35 11322:35 11323:36 11324:36 11517:36 11518:25 11519:37 11520:25 11714:21 11858:13 11910:38 11911:39 11912:39 11913:39 11914:18 11915:19 11917:19 11918:17 12319:44 12320:43 13157:42 14271:15 14281:6 14425:6 14428:30 14429:35 14431:28 14432:34 ",
[2592]=" 3:24 48:25 98:20 122:19 125:21 202:24 203:26 210:10 212:10 215:25 218:24 300:10 314:8 315:7 334:14 397:22 412:8 423:19 424:20 426:19 429:24 430:19 431:24 432:24 433:24 434:23 435:24 436:23 437:24 440:19 445:24 446:19 449:20 450:22 452:20 453:19 485:20 486:15 506:11 511:9 518:20 522:8 531:25 568:23 570:9 572:18 579:23 580:19 584:14 594:18 596:16 598:19 599:16 604:9 615:24 619:20 622:18 623:18 624:18 625:18 626:18 634:19 636:19 639:17 641:18 642:17 643:17 644:17 645:17 646:17 647:17 657:18 702:4 703:19 711:23 712:20 771:7 785:10 787:10 814:4 815:5 824:20 889:25 891:10 892:10 909:24 910:10 921:4 937:4 940:4 947:22 948:24 1007:25 1008:24 1009:25 1010:25 1011:25 1012:25 1013:26 1014:10 1034:10 1035:10 1036:11 1037:8 1038:10 1051:10 1052:10 1053:11 1054:10 1057:9 1110:10 1157:10 1158:10 1159:8 1160:9 1165:19 1167:19 1169:20 1178:19 1179:19 1180:19 1181:18 1183:18 1200:11 1205:27 1206:25 1207:18 1210:14 1222:19 1251:10 1270:10 1364:5 1393:19 1398:23 1399:23 1487:9 1706:24 1707:23 1708:24 1711:24 1715:10 1716:8 1717:10 1720:12 1725:19 1726:18 1727:19 1729:19 1731:17 1732:18 1763:17 1939:19 1940:20 1942:19 1943:19 1944:26 1947:17 1948:9 1973:19 1974:20 2044:26 2090:29 2091:7 2102:24 2103:25 2108:8 2158:22 2159:19 2160:24 2168:19 2169:19 2170:20 2171:18 2184:18 2186:27 2192:16 2240:4 2241:4 2242:4 2244:25 2253:4 2260:24 2261:24 2283:17 2318:5 2336:20 2337:10 2338:19 2339:21 2372:11 2373:9 2412:5 2413:4 2427:20 2428:22 2554:4 2556:4 2566:4 2572:4 2575:6 2587:4 2589:4 2590:4 2600:5 2673:75 3258:19 3260:19 3261:19 3263:19 3278:19 3279:18 3280:19 3283:20 3286:20 3394:19 3395:18 3396:18 3434:23 3435:23 3436:24 3445:19 3452:18 3456:20 3457:25 3458:24 3459:25 3467:19 3471:19 3586:17 3655:13 3660:8 3662:19 3664:18 3667:19 3669:17 3670:17 3671:17 3672:19 3673:17 3696:9 3715:6 3725:24 3727:25 3728:24 3730:24 3743:25 3745:26 3746:23 3748:25 3749:24 3750:25 3752:10 3754:10 3755:10 3757:10 3758:25 3759:10 3762:25 3763:10 3765:10 3767:10 3770:10 3771:10 3772:25 3773:11 3799:10 3801:9 3802:10 3803:10 3840:18 3872:18 3873:23 3875:24 3877:23 3879:24 3887:18 3893:23 3898:14 3899:23 3900:27 3921:24 3922:25 3923:26 3924:25 3925:24 3926:25 3932:10 3940:10 3941:8 3942:8 3947:18 3984:7 3985:8 3987:22 3988:19 3989:20 3991:20 3992:19 3993:25 3998:28 3999:25 4001:22 4002:27 4003:20 4004:24 4022:24 4023:24 4024:24 4025:25 4026:24 4027:25 4064:25 4065:24 4070:21 4073:25 4074:23 4093:10 4094:10 4095:10 4096:9 4097:9 4099:10 4100:10 4101:10 4104:10 4111:10 4112:8 4113:10 4114:9 4116:10 4202:8 4275:18 4278:18 4281:8 4282:4 4283:8 4284:7 4285:8 4286:8 4287:8 4288:8 4291:8 4293:8 4296:8 4297:8 4306:8 4308:4 4416:20 4417:18 4418:18 4420:8 4421:8 4424:8 4427:9 4428:8 4435:9 4436:9 4437:9 4438:7 4440:10 4442:10 4462:24 4463:24 4464:24 4490:9 4515:10 4516:9 4517:8 4518:9 4519:10 4520:10 4522:10 4523:10 4525:9 4530:9 4531:9 4532:10 4540:8 4619:6 4623:10 4636:4 4637:4 4638:4 4640:4 4641:4 4642:4 4643:4 4652:4 4653:5 4663:4 4666:4 4667:4 4670:4 4787:31 4788:23 4789:23 4798:23 4799:23 4809:23 4810:23 4811:23 4812:24 4813:25 4814:23 4832:14 4842:8 4969:26 5600:5 5830:18 5835:22 5836:19 5838:9 5859:24 5863:25 5864:20 5930:10 5931:18 5932:19 6035:10 6115:10 6132:25 6168:10 6206:9 6207:9 6208:9 6209:6 6210:9 6211:9 6212:9 6213:8 6221:10 6222:10 6223:9 6224:9 6225:8 6226:10 6227:9 6228:8 6233:9 6234:10 6235:6 6329:10 6523:9 6570:17 6575:4 6606:21 7053:9 7068:20 7069:19 7070:21 7071:20 7072:21 7073:19 7075:20 7327:8 7332:8 7335:4 7361:6 7404:10 7603:10 7872:7 7873:7 7874:8 9336:20 9456:14 9524:19 10373:20 10617:9 10639:18 10640:9 10647:10 10758:10 10759:10 10760:10 10761:10 10896:8 11697:10 11714:31 11858:25 11914:21 11915:20 11917:20 11918:21 12579:8 12902:10 12918:8 12976:4 14267:27 14271:15 14278:8 14281:17 14425:25 14426:8 14427:9 14682:18 ",
[4306]=" 3:5 48:5 202:5 203:5 210:23 212:24 215:5 218:5 300:22 314:17 315:21 397:5 412:23 429:5 431:5 432:5 433:5 434:5 435:5 437:5 445:5 503:17 511:22 518:4 522:21 531:5 568:5 570:23 579:6 584:5 587:29 588:30 595:29 597:29 604:24 615:5 660:29 667:29 669:9 670:9 671:29 672:10 674:29 675:10 676:10 677:27 678:14 679:15 680:11 694:29 696:29 697:29 699:30 701:28 702:30 709:14 710:15 711:7 723:8 755:31 757:31 759:30 760:29 761:29 762:30 763:32 771:26 780:29 781:10 782:9 783:9 784:10 785:25 787:24 813:19 814:32 815:26 818:10 889:4 891:23 892:24 909:5 910:24 921:30 937:29 938:30 939:29 940:29 941:30 942:28 943:32 947:9 948:4 978:30 979:28 1007:5 1008:5 1009:6 1010:5 1011:4 1012:5 1013:4 1014:28 1034:24 1035:24 1036:23 1037:24 1038:24 1051:23 1052:23 1053:22 1054:26 1057:24 1059:8 1061:10 1062:27 1094:28 1095:27 1096:29 1097:30 1106:26 1110:24 1142:29 1144:29 1157:24 1158:25 1159:21 1160:21 1200:22 1251:24 1270:24 1364:14 1487:26 1488:10 1489:10 1490:9 1492:12 1561:30 1562:29 1563:10 1564:10 1565:10 1653:10 1715:24 1716:20 1717:24 1720:18 2044:5 2091:23 2102:5 2103:5 2108:28 2240:29 2241:30 2242:30 2243:29 2244:5 2245:30 2246:30 2247:29 2252:30 2253:29 2254:29 2255:29 2256:29 2257:23 2260:5 2261:5 2287:29 2306:27 2318:30 2319:30 2320:32 2337:24 2372:25 2373:25 2411:27 2412:27 2413:24 2414:27 2416:28 2417:28 2420:26 2421:27 2422:25 2423:30 2428:5 2431:27 2434:25 2440:26 2453:32 2530:9 2534:10 2535:9 2536:9 2537:8 2545:29 2546:10 2547:10 2548:11 2549:9 2550:8 2552:31 2553:28 2554:29 2555:29 2556:30 2557:30 2558:29 2562:29 2564:30 2566:30 2567:30 2569:29 2570:30 2571:29 2572:30 2573:30 2574:30 2575:27 2577:34 2586:29 2587:29 2588:28 2589:30 2590:27 2591:29 2597:20 2598:33 2599:21 2600:30 2601:26 2602:22 2603:23 2604:26 2605:27 2606:28 2624:25 2636:33 2639:9 2649:10 2650:9 2651:10 2652:9 2653:10 2654:10 2701:30 2715:30 2716:30 2717:10 2718:10 2719:9 2720:10 2739:30 2740:29 2742:30 2743:30 2744:31 2748:7 2764:30 2765:33 2773:24 2783:19 2793:29 2892:29 2893:30 2894:31 2906:31 2907:30 2932:27 2944:8 2945:11 3434:5 3457:5 3458:5 3459:5 3502:67 3660:21 3696:26 3725:5 3727:5 3728:5 3730:5 3743:5 3745:5 3746:5 3748:5 3749:5 3750:5 3752:24 3754:24 3755:24 3757:25 3758:5 3759:24 3762:5 3763:24 3765:24 3767:24 3770:24 3771:25 3772:5 3773:7 3799:23 3801:25 3802:26 3803:26 3879:5 3893:4 3899:5 3900:5 3921:5 3922:5 3923:4 3924:5 3925:5 3926:5 3932:26 3940:28 3941:23 3942:28 3974:21 3975:20 3976:21 3977:21 3983:25 3984:25 3985:31 3987:5 3993:6 3999:5 4002:5 4004:4 4022:5 4023:5 4024:5 4025:5 4026:5 4027:5 4062:29 4063:27 4073:5 4093:25 4094:25 4095:25 4096:25 4097:25 4099:25 4100:24 4101:25 4104:25 4111:24 4112:24 4113:26 4114:24 4116:26 4202:21 4260:30 4280:28 4281:30 4282:29 4283:29 4284:29 4285:29 4286:29 4287:29 4288:28 4289:30 4290:29 4291:29 4292:29 4293:29 4294:29 4295:29 4296:28 4297:29 4298:29 4299:29 4300:30 4301:30 4302:30 4303:29 4306:29 4308:30 4420:18 4421:18 4424:18 4427:26 4428:18 4435:24 4436:23 4437:24 4438:20 4440:24 4442:23 4463:5 4490:17 4505:9 4506:9 4515:24 4516:23 4517:23 4518:24 4519:23 4520:24 4522:22 4523:23 4525:24 4530:23 4531:25 4532:22 4540:29 4542:18 4543:22 4619:24 4623:24 4632:30 4633:30 4634:30 4635:30 4636:29 4637:30 4638:31 4639:30 4640:30 4641:30 4642:30 4643:30 4644:28 4645:29 4646:31 4647:29 4648:30 4649:29 4651:31 4652:28 4653:33 4654:29 4655:31 4656:30 4657:30 4658:29 4659:31 4663:30 4664:30 4665:30 4666:30 4667:30 4668:29 4670:30 4671:30 4672:30 4673:29 4674:29 4675:30 4677:31 4679:30 4680:30 4682:29 4684:29 4686:25 4687:29 4705:29 4723:28 4842:18 4844:27 4845:27 4846:27 4847:28 4848:14 4849:13 4850:29 4851:28 4852:28 4853:15 4854:9 4855:15 4856:29 4969:5 5229:10 5232:10 5234:10 5236:10 5237:9 5238:10 5239:10 5240:10 5249:10 5251:10 5253:10 5254:10 5255:10 5258:10 5402:20 5477:28 5600:26 5601:30 5602:30 5615:10 5616:10 5617:10 5618:10 5622:29 5623:10 5643:28 5645:14 5646:16 5647:15 5648:13 5649:13 5650:13 5760:31 5771:29 5839:10 5843:10 5930:19 5933:32 6035:25 6069:31 6070:32 6072:30 6115:24 6168:23 6206:23 6207:22 6208:22 6209:15 6210:22 6211:23 6212:23 6213:22 6221:23 6222:23 6223:22 6224:24 6225:23 6226:23 6227:24 6228:16 6233:23 6234:23 6235:12 6329:22 6426:28 6427:30 6487:20 6488:25 6489:21 6490:19 6523:23 6575:31 6733:30 6910:18 7011:10 7012:13 7030:28 7053:21 7057:16 7068:51 7069:47 7070:44 7071:49 7072:51 7073:48 7075:52 7076:10 7077:9 7091:13 7175:30 7228:8 7246:13 7247:13 7272:11 7276:13 7286:13 7290:14 7291:9 7309:10 7320:15 7321:15 7327:29 7328:29 7329:30 7332:29 7335:29 7337:29 7340:49 7341:30 7342:29 7344:31 7345:31 7346:31 7347:28 7348:28 7352:28 7353:28 7354:20 7356:16 7357:20 7358:20 7361:18 7396:10 7397:9 7404:26 7603:24 7725:10 7726:9 7727:10 7789:22 7796:12 7805:9 7847:8 7855:10 7856:10 7857:10 7858:10 7872:28 7873:29 7874:29 7883:9 7895:19 7899:11 7901:12 7902:9 8199:12 8200:18 8218:6 8219:9 8337:11 8567:20 8637:10 10080:4 10081:5 10082:9 10617:23 10640:18 10647:27 10758:25 10759:25 10760:25 10761:25 10896:21 11559:30 11561:30 11685:31 11686:31 11687:10 11688:12 11697:25 11790:14 11791:15 11792:15 11793:13 11858:6 12216:9 12217:11 12579:21 12865:18 12902:24 12918:24 12976:31 12977:31 13019:26 13718:12 13740:6 13741:9 13742:6 14221:33 14224:9 14225:30 14226:28 14278:24 14281:6 14425:8 14426:22 14427:21 14488:25 14492:6 14693:25 15685:10 ",
[4338]=" 597:5 660:5 667:5 669:22 670:23 671:5 672:23 674:5 675:23 676:24 677:4 678:18 679:19 680:19 696:5 709:19 710:20 723:17 755:4 757:5 759:5 760:5 761:5 762:4 780:5 781:23 782:23 783:23 784:22 813:4 818:15 939:5 942:5 978:5 979:4 1059:19 1061:22 1062:4 1095:5 1106:5 1142:5 1144:5 1488:24 1489:24 1490:23 1492:13 1493:25 1561:5 1562:5 1563:24 1564:24 1565:24 1653:25 1833:20 1884:47 2243:5 2245:5 2246:5 2247:5 2254:5 2255:5 2256:5 2257:4 2287:5 2416:5 2422:5 2431:5 2434:5 2453:10 2530:22 2534:23 2535:22 2536:22 2537:24 2545:5 2546:25 2547:27 2548:25 2549:22 2550:26 2558:5 2567:5 2569:5 2570:5 2571:5 2573:5 2574:5 2588:5 2591:5 2598:7 2601:10 2602:6 2605:18 2606:5 2624:4 2639:25 2640:34 2641:28 2642:29 2643:29 2644:29 2645:29 2646:28 2647:28 2648:28 2649:25 2650:24 2651:25 2652:24 2653:25 2654:22 2701:4 2715:5 2716:5 2717:25 2718:25 2719:26 2720:24 2739:5 2740:5 2742:5 2743:5 2744:9 2748:8 2765:5 2793:5 2892:5 2893:5 2894:5 2906:5 2907:5 2944:24 2945:24 3094:34 4063:5 4260:5 4289:4 4290:5 4292:5 4294:5 4295:5 4298:5 4300:5 4301:5 4302:5 4303:5 4465:29 4466:34 4467:34 4505:24 4506:24 4654:5 4655:5 4656:5 4657:5 4658:5 4668:5 4677:5 4679:5 4680:4 4682:6 4684:5 4686:7 4705:9 4723:4 4844:4 4845:4 4846:4 4847:5 4848:18 4849:18 4850:5 4851:5 4852:4 4853:19 4854:11 4855:18 4856:5 5229:24 5232:25 5234:24 5236:25 5237:25 5238:24 5239:24 5240:25 5241:35 5243:26 5249:24 5251:25 5253:24 5254:25 5255:24 5256:26 5258:24 5259:26 5261:26 5263:27 5267:26 5269:28 5270:25 5271:27 5273:24 5359:37 5360:27 5361:36 5362:35 5363:35 5364:35 5366:35 5399:18 5400:20 5401:34 5402:6 5466:38 5467:48 5471:35 5472:35 5473:35 5474:35 5475:35 5477:4 5601:4 5615:24 5616:25 5617:24 5618:25 5622:5 5623:24 5645:20 5646:18 5647:19 5648:16 5649:17 5650:16 5710:21 5711:21 5712:21 5713:21 5714:21 5715:21 5716:21 5717:21 5760:4 5771:6 5839:25 5840:35 5843:25 5844:34 5846:35 5860:31 5861:30 5862:32 5974:34 5975:34 5976:35 5977:5 5978:20 5979:34 6005:64 6006:73 6069:6 6116:34 6117:35 6118:34 6125:34 6126:35 6127:36 6184:31 6185:37 6186:33 6187:37 6188:36 6651:27 6733:5 7011:25 7012:18 7034:22 7076:26 7077:25 7091:19 7105:35 7106:34 7107:8 7108:39 7109:35 7110:75 7111:83 7112:61 7113:34 7114:58 7115:61 7118:58 7120:59 7153:35 7154:35 7155:35 7175:5 7228:10 7246:17 7247:16 7267:17 7272:14 7274:27 7275:17 7276:14 7286:16 7290:18 7291:12 7309:26 7320:20 7321:19 7328:5 7329:4 7337:4 7340:9 7341:4 7342:5 7344:5 7345:5 7346:5 7347:4 7348:4 7352:5 7353:5 7357:4 7396:25 7397:24 7669:54 7671:87 7725:24 7726:25 7727:24 7789:32 7795:18 7796:15 7797:24 7805:25 7809:33 7847:23 7855:25 7856:25 7857:24 7858:24 7864:36 7883:20 7895:4 7899:24 7901:20 7902:25 7995:26 7996:19 8075:26 8127:17 8199:16 8200:18 8201:28 8203:32 8216:27 8217:15 8218:20 8219:24 8282:27 8283:30 8296:38 8318:35 8337:24 8391:21 8419:29 8442:36 8447:35 8504:34 8525:65 8531:92 8538:30 8551:56 8566:35 8567:4 8580:21 8636:30 8637:24 8917:34 9862:57 10080:10 10081:7 10082:11 10802:23 10819:100 10982:46 11559:5 11561:5 11685:4 11686:5 11687:26 11688:14 11790:17 11791:17 11792:19 11793:18 11794:29 12046:34 12216:23 12217:25 12225:17 12236:14 12865:6 13601:18 13718:16 13738:13 13739:13 13740:12 13741:8 13742:10 14221:4 14224:18 14226:5 14488:7 14492:19 14523:36 14603:34 14638:34 14639:34 15685:23 15692:32 ",
[14047]=" 603:41 1783:24 1784:24 1785:23 1787:24 1788:30 1789:24 1791:23 1793:24 1794:24 1795:24 1796:23 1800:43 1801:44 1802:33 1804:34 1805:31 1826:25 1827:36 1831:24 1832:34 1833:25 1834:35 1835:25 1836:36 1837:23 1838:27 1839:29 1840:24 1841:28 1842:44 1843:34 1844:32 1845:36 1846:32 1847:17 1848:33 1850:23 1852:29 1883:25 1884:25 1885:43 4472:33 4474:23 4475:23 4493:34 4494:35 4624:42 5977:25 5978:25 5981:25 6004:25 6005:25 6006:25 6007:24 6008:26 6009:26 6011:25 6143:24 6144:23 6189:25 6198:25 6199:25 6200:25 6201:25 6202:24 6647:27 6652:20 7025:25 7026:24 7027:35 7028:36 7029:36 7033:24 7034:25 7035:25 7036:25 7037:25 7038:25 7068:32 7069:34 7070:37 7071:34 7072:33 7075:31 7107:24 7108:25 7110:25 7111:24 7112:24 7114:24 7115:25 7118:25 7120:24 7156:24 7157:24 7158:24 7369:35 7371:35 7372:35 7379:36 7438:34 7439:34 7440:24 7441:24 7442:25 7461:32 7463:31 7523:23 7524:23 7664:18 7665:21 7666:13 7667:21 7668:24 7669:25 7670:24 7671:22 7728:32 7734:38 7735:23 8297:26 8298:18 8304:28 8523:24 8524:24 8525:23 8526:33 8527:34 8528:33 8529:34 8530:24 8531:34 8532:34 8538:23 8539:34 8540:24 8541:24 8542:33 8543:34 8544:35 8545:35 8546:35 8547:26 8548:33 8550:34 8551:23 8553:34 8560:34 8561:33 8562:35 8716:30 8717:32 8889:30 8890:30 8891:30 8892:31 8893:30 8894:30 8895:31 8896:23 8897:22 8898:31 8899:31 8900:22 8902:22 8903:31 8904:23 8912:32 8913:23 8914:30 8915:24 8916:23 8920:22 8924:6 8929:20 8977:23 8978:35 8979:31 8980:55 8983:15 9018:17 9019:17 9024:22 9027:23 9028:14 9029:12 9030:21 9033:15 9041:28 9043:34 9044:33 9045:33 9046:21 9056:16 9097:31 9098:30 9176:21 9196:13 9197:28 9198:30 9199:32 9200:33 9201:29 9216:28 9217:19 9218:19 9219:19 9236:19 9237:16 9239:29 9240:31 9241:30 9257:30 9258:31 9259:28 9260:30 9261:29 9262:27 9263:30 9264:27 9265:30 9266:28 9267:31 9268:28 9269:31 9319:20 9398:20 9437:42 9438:26 9439:21 9441:29 9442:33 9443:29 9445:32 9447:35 9448:34 9449:35 9450:34 9451:35 9452:34 9454:25 9460:40 9462:24 9464:24 9476:23 9499:24 9516:36 9517:28 9518:35 9522:20 9537:15 9541:27 9545:25 9547:23 9554:30 9583:29 9596:17 9602:23 9604:31 9605:42 9692:29 9693:29 9716:29 9717:28 9718:19 9736:17 9817:30 9818:29 9819:30 9860:24 9861:25 9862:24 9877:26 9956:25 10078:21 10199:31 10201:33 10263:13 10316:32 10317:29 10318:28 10319:29 10381:26 10382:26 10384:31 10385:34 10390:30 10391:30 10393:22 10394:29 10398:29 10399:31 10400:30 10405:26 10406:26 10407:25 10411:22 10414:26 10416:26 10417:25 10418:32 10419:32 10420:32 10421:32 10422:33 10423:32 10424:32 10425:32 10426:33 10429:9 10432:18 10433:20 10435:17 10436:18 10438:17 10440:16 10463:28 10464:29 10469:29 10470:32 10471:32 10472:31 10476:30 10477:27 10478:27 10479:35 10480:16 10481:17 10485:30 10486:28 10487:28 10488:24 10489:30 10491:24 10495:27 10497:47 10498:29 10499:31 10500:27 10502:17 10503:12 10504:17 10505:18 10507:16 10508:15 10509:4 10516:24 10558:25 10580:24 10584:9 10605:24 10608:36 10648:23 10680:31 10681:32 10742:29 10762:32 10801:23 10808:17 10811:19 10813:15 10816:23 10821:23 10822:29 10823:27 10826:32 10827:35 10828:28 10899:10 10901:17 10916:33 10946:30 10983:66 10984:61 10986:41 10987:55 10991:61 10996:31 10997:13 11032:33 11043:31 11058:11 11082:39 11120:26 11121:19 11143:20 11190:80 11257:30 11261:14 11284:30 11290:24 11291:34 11338:18 11339:18 11340:19 11346:34 11350:18 11351:16 11352:17 11353:19 11355:33 11356:19 11383:38 11387:24 11388:15 11390:100 11391:22 11440:36 11441:26 11442:35 11443:34 11444:31 11445:26 11448:33 11450:32 11451:32 11452:28 11453:30 11454:30 11455:33 11456:31 11457:34 11467:19 11469:34 11470:32 11471:30 11472:32 11473:31 11475:29 11476:33 11477:32 11486:11 11487:19 11488:16 11490:25 11492:17 11501:13 11516:24 11552:26 11553:25 11582:28 11598:33 11603:55 11611:34 11613:35 11622:16 11657:63 11675:25 11678:39 11679:65 11830:18 11831:18 11837:61 11838:64 11839:61 11840:61 11873:31 11880:34 11881:34 11882:33 11883:34 11887:35 11898:33 12128:36 12156:67 12157:59 12158:59 12159:24 12178:34 12179:25 12199:35 12248:30 12250:29 12261:35 12262:30 12263:43 12337:27 12339:22 12396:40 12426:75 12457:23 12459:25 12739:24 13149:35 13150:72 13151:40 13276:33 13956:76 13957:62 13958:62 13996:28 14321:25 14322:25 14323:25 14324:25 14325:25 14326:25 14327:23 14340:24 14342:25 14349:31 14351:27 14479:32 14506:15 14516:10 14518:22 14519:27 14520:26 14521:27 14564:35 14684:19 14750:18 14825:17 14861:29 14882:20 14883:20 15111:18 15162:35 15201:34 15202:28 15213:35 15541:34 15542:33 15591:34 15980:24 15981:25 16020:22 16022:23 16042:10 16145:28 16154:27 16156:26 16163:32 16193:33 16368:22 16451:32 ",
[14256]=" 6011:5 6200:4 6201:4 6202:4 6652:2 7106:4 7107:3 7108:4 7109:3 7110:4 7111:3 7461:5 7463:5 7664:3 7735:10 8716:5 8717:4 9454:5 9516:10 9518:5 9860:3 9861:4 9862:4 9877:6 10078:2 10201:5 10648:5 11451:7 11452:6 11453:6 11454:7 11455:6 11456:7 11457:6 12396:9 12397:35 13276:4 14340:2 14502:35 15111:5 ",
}
FF.skinnable = " 69 113 157 213 299 441 454 524 525 547 565 681 682 683 684 685 686 688 689 690 704 705 708 736 740 741 767 768 772 822 833 834 855 856 976 977 1015 1016 1017 1018 1019 1020 1021 1022 1023 1042 1043 1044 1069 1082 1084 1085 1087 1108 1125 1126 1127 1128 1131 1133 1138 1140 1150 1151 1152 1186 1188 1189 1190 1191 1192 1196 1224 1258 1400 1417 1508 1509 1550 1551 1557 1558 1689 1693 1713 1765 1766 1778 1797 1815 1816 1817 1922 1923 1984 1985 2031 2032 2033 2034 2042 2043 2069 2070 2071 2089 2098 2163 2164 2165 2185 2187 2188 2237 2248 2249 2250 2251 2351 2354 2356 2384 2385 2406 2407 2408 2476 2505 2521 2560 2561 2635 2680 2681 2725 2727 2728 2729 2730 2731 2732 2734 2924 2958 2960 2961 2966 2972 2973 2974 3035 3098 3099 3100 3110 3121 3122 3123 3130 3225 3227 3231 3234 3235 3236 3237 3239 3242 3248 3254 3255 3256 3426 3461 3463 3466 3809 3810 3811 3817 3818 4031 4032 4042 4044 4117 4118 4119 4124 4127 4139 4140 4142 4143 4144 4147 4150 4151 4154 4248 4249 4324 4341 4343 4344 4351 4352 4355 4356 4357 4388 4389 4390 4396 4400 4688 4696 4700 4701 4702 4726 4727 4728 4729 5268 5272 5274 5286 5288 5292 5296 5307 5308 5419 5423 5424 5426 5831 5985 5990 5992 6167 6369 6501 6502 6503 6504 6505 6506 6508 6514 6581 7047 7048 7049 7055 7430 7431 7432 7433 7434 7443 7444 7445 7446 7447 7448 7449 7458 8760 8956 8957 8959 8960 9162 9163 9164 9690 9691 9695 9697 9698 10641 10659 10660 10685 10990 10992 11735 11736 11737 11785 12418 13959 14123 14357 14864 16117 "
FF.skinExtra = {[8167]=" 2505 4343 4396 4399 4400 14123 ", [15419]=" 7443 7444 7445 7446 8957 ", [15423]=" 7447 7448 7449 ", [15417]=" 6498 6499 6500 ", [8154]=" 4139 4140 5422 5423 5424 ", [15408]=" 9691 9695 9698 11735 11736 11737 ", [6470]=" 3630 3631 3632 3633 3634 3641 ", [5082]=" 2973 2974 3234 3235 3236 3237 ", [8165]=" 1042 1043 1044 1045 1046 1047 1048 1069 2725 2726 ", [15412]=" 740 741 742 743 744 745 ", [15415]=" 193 6129 6130 6131 7435 7436 7437 10659 10660 ", [15416]=" 7040 7041 7042 7043 7044 7047 7048 7049 8964 14388 "}
-- For enchanters: who drops green gear by its lowest item level. Chance of any such piece, from original Classic. gearTip: creature numbers by "green:blue" chance
FF.gearMobs = {
[5]="Southsea Cannoneer;13;14;1413;62.9;49.8;1.3|Defias Looter;13;14;1436;43.0;70.8;0.9|Defias Pillager;14;15;1436;43.0;70.8;0.9|Fleeting Plainstrider;12;13;1413;49.1;32.8;0.9|Foreststrider Fledgling;11;13;1439;42.6;39.7;0.9|Moonstalker Runt;10;11;1439;44.8;41.2;0.9|Murloc Forager;9;10;1429;79.5;50.7;0.9|Prairie Wolf Alpha;9;10;1412;61.5;65.9;0.9",
[16]="Barrens Giraffe;15;16;1413;52.4;42.8;1.5|Bristleback Hunter;17;18;1413;47.4;52.6;1.5|Galak Windchaser;24;25;1441;44.4;38.4;1.5|Ghostpaw Runner;19;20;1440;27.0;52.9;1.5|Giant Foreststrider;17;19;1439;40.6;92.0;1.5|Murloc Hunter;16;17;1436;26.9;54.2;1.5|Murloc Warrior;15;16;1436;28.3;29.4;1.5|Venture Co. Deforester;19;20;1442;66.0;52.1;1.5",
[21]="Ashenvale Bear;21;22;1440;43.1;62.9;1.5|Galak Windchaser;24;25;1441;44.4;38.4;1.5|Ghostpaw Runner;19;20;1440;27.0;52.9;1.5|Venture Co. Deforester;19;20;1442;66.0;52.1;1.5|Young Wetlands Crocolisk;21;22;1437;53.1;37.6;1.5|Black Widow Hatchling;24;25;1431;31.5;49.9;1.5|Syndicate Watchman;20;21;1424;78.7;41.9;1.5|Galak Mauler;27;28;1441;44.1;35.4;1.5",
[26]="Elder Gray Bear;25;26;1424;34.9;54.3;1.9|Elder Shadowhorn Stag;26;27;1440;57.9;38.9;1.9|Galak Wrangler;25;26;1441;44.4;38.4;1.9|Nightbane Dark Runner;28;29;1431;64.1;72.6;1.9|Dragonmaw Raider;26;27;1437;46.2;44.2;1.9|Galak Marauder;26;27;1441;44.1;35.4;1.9|Shadethicket Bark Ripper;26;27;1440;65.2;80.1;1.9|Bluegill Raider;28;29;1437;9.5;67.9;1.9",
[31]="Bloodscalp Mystic;34;35;1434;25.5;13.4;2.2|Bloodscalp Scout;34;35;1434;25.5;13.4;2.2|Dread Swoop;32;33;1443;69.1;58.1;2.2|Gritjaw Basilisk;31;32;1443;71.1;31.4;2.2|Highland Strider;30;31;1417;64.3;40.9;2.2|Highland Thrasher;33;34;1417;41.2;35.3;2.2|Snapjaw;30;31;1416;16.7;50.7;2.2|Crushridge Ogre;34;35;1416;51.1;40.3;2.2",
[36]="Longtooth Runner;40;41;1444;28.2;48.6;2.4|Woodpaw Mongrel;40;41;1444;71.3;55.0;2.4|Skullsplitter Axe Thrower;39;40;1434;46.0;37.9;2.4|Skullsplitter Mystic;39;40;1434;46.0;37.9;2.4|Bloodfen Scytheclaw;37;38;1445;40.2;52.4;2.3|Darkfang Venomspitter;37;38;1445;40.9;51.6;2.3|Elder Crag Coyote;39;40;1418;35.0;64.3;2.4|Scorpid Hunter;40;41;1446;52.9;30.9;2.4",
[41]="Glasshide Basilisk;42;43;1446;46.5;35.0;2.8|Hatecrest Sorceress;43;44;1444;26.3;67.7;2.8|Ironfur Bear;41;42;1444;83.3;42.5;2.8|Scorpid Tail Lasher;43;44;1446;55.0;45.7;2.8|Searing Hatchling;41;42;1445;42.3;75.1;2.8|Slave Worker;45;47;1427;38.3;41.0;2.8|Skullsplitter Axe Thrower;39;40;1434;46.0;37.9;2.8|Skullsplitter Mystic;39;40;1434;46.0;37.9;2.8",
[46]="Bloodpetal Lasher;48;49;1449;67.0;30.1;2.4|Bloodpetal Thresher;49;50;1449;67.0;30.1;2.4|Centipaar Stinger;48;49;1446;33.3;44.4;2.4|Centipaar Swarmer;49;50;1446;33.3;44.4;2.4|Saltwater Snapjaw;49;50;1425;81.5;60.5;2.4|Silvermane Stalker;47;48;1425;69.8;56.4;2.4|Skeletal Flayer;50;51;1422;49.9;80.6;2.4|Spitelash Myrmidon;50;51;1447;45.5;54.0;2.4",
[51]="Bloodpetal Flayer;51;52;1449;50.0;65.1;2.4|Bloodpetal Lasher;48;49;1449;67.0;30.1;2.4|Carrion Grub;54;55;1423;48.1;46.9;2.4|Firegut Ogre Mage;51;52;1428;80.0;44.6;2.4|Mosshoof Courser;52;53;1447;49.6;80.8;2.4|Saltwater Snapjaw;49;50;1425;81.5;60.5;2.4|Shadowsworn Adept;52;53;1419;66.0;34.5;2.4|Shadowsworn Cultist;51;52;1419;66.0;34.5;2.4",
[56]="Berserk Owlbeast;58;59;1452;63.0;21.5;2.2|Death Singer;57;59;1423;72.0;34.0;2.2|Diseased Flayer;58;59;1423;68.1;38.9;2.2|Hive'Zora Wasp;58;59;1451;23.4;61.7;2.2|Rock Stalker;57;58;1451;41.4;83.4;2.2|Chillwind Ravager;57;59;1452;58.2;19.9;2.2|Haunting Vision;57;58;1422;62.8;61.2;1.7|Hungering Wraith;56;58;1422;62.8;61.2;1.7",
[61]="Twilight Overlord;60;61;1451;67.6;16.9;1.7|Berserk Owlbeast;58;59;1452;63.0;21.5;1.2|Death Singer;57;59;1423;72.0;34.0;1.2|Diseased Flayer;58;59;1423;68.1;38.9;1.2|Hive'Zora Wasp;58;59;1451;23.4;61.7;1.2|Frostsaber Stalker;59;60;1452;52.7;15.8;1.2|Unliving Resident;59;60;1430;45.2;78.0;1.2|Wailing Spectre;58;60;1430;54.5;79.6;1.2",
}
FF.gearTip = "0:10=9736 |0:2=16095 |0:3=10901 11261 |0:3.5=10505 10507 |0:5=10504 |12:0=9236 |17:0=3927 |1:0=36 46 61 79 95 100 117 118 126 199 448 454 471 472 473 474 478 480 481 500 504 515 603 732 756 833 834 1065 1116 1117 1118 1119 1122 1124 1130 1161 1162 1172 1173 1174 1175 1176 1186 1190 1193 1195 1202 1211 1236 1271 1388 1529 1530 1532 1534 1538 1539 1540 1545 1549 1555 1654 1655 1656 1658 1664 1665 1689 1753 1765 1766 1767 1769 1770 1772 1773 1778 1779 1780 1797 1840 1865 1866 1911 1961 1971 1981 1993 2001 2012 2013 2014 2020 2021 2029 2030 2034 2039 2060 2061 2062 2063 2064 2065 2066 2067 2070 2149 2163 2167 2175 2176 2177 2178 2189 2190 2201 2202 2212 2231 2234 2321 2676 2960 2964 2965 2968 2971 2973 2974 2979 3051 3056 3058 3110 3114 3117 3118 3123 3127 3130 3131 3196 3197 3198 3199 3203 3205 3225 3226 3227 3228 3231 3232 3243 3244 3246 3254 3265 3266 3267 3268 3269 3272 3379 3380 3381 3415 3535 3670 4278 4316 4424 4428 5434 5435 5467 5709 5785 5787 5822 5823 5824 5865 6093 6113 6123 6124 6133 6466 6494 6789 6846 6866 6909 7057 7318 7319 8503 8877 9499 9605 10158 10159 10357 10358 10359 10439 10503 11714 11804 11876 12123 12138 12319 12320 12321 12431 13157 15114 15203 15204 15215 15252 15305 15311 15541 15811 16029 16072 16383 |1:0.1=462 9522 10363 11361 |1:0.2=11447 11497 11498 |1:0.3=6109 |1:0.4=10184 11583 15757 15818 |1:2=15388 |1:3.3=15391 |1:3.4=15386 |1:3.7=15389 |1:4=15390 |20:0=14682 |2:0=98 114 115 121 122 123 124 125 127 154 157 171 422 423 424 426 428 442 449 450 453 456 458 501 502 506 513 517 519 520 534 539 547 548 550 572 573 584 589 590 594 596 598 599 616 619 622 623 624 625 641 712 815 824 830 831 832 846 947 1083 1109 1163 1165 1166 1167 1169 1177 1178 1179 1181 1184 1185 1188 1189 1191 1192 1194 1205 1206 1207 1216 1222 1224 1398 1399 1424 1425 1426 1693 1725 1726 1727 1729 1731 1768 1781 1782 1837 1839 1841 1842 1843 1844 1851 1868 1869 1870 1892 1893 1896 1909 1923 1924 1939 1940 1942 1943 1953 1954 1955 1956 1957 1958 1972 1983 2068 2069 2106 2156 2158 2159 2164 2165 2168 2169 2170 2173 2174 2179 2181 2184 2185 2186 2187 2188 2191 2192 2203 2204 2205 2206 2207 2232 2235 2237 2322 2323 2324 2336 2338 2339 2476 3204 3234 3240 3241 3242 3245 3248 3253 3255 3257 3258 3260 3261 3270 3271 3273 3274 3276 3277 3278 3279 3280 3282 3283 3284 3285 3286 3295 3382 3383 3384 3394 3396 3397 3398 3416 3425 3426 3438 3445 3461 3463 3467 3470 3471 3475 3503 3529 3531 3533 3630 3631 3632 3633 3634 3636 3637 3638 3640 3641 3652 3654 3655 3662 3667 3672 3713 3717 3722 3725 3728 3773 3816 3851 3861 3862 3868 3900 3943 3989 4001 4005 4007 4008 4009 4127 4129 4263 4346 4348 4364 4366 4371 4374 4418 4660 4822 5048 5053 5055 5185 5312 5314 5319 5320 5718 5827 5828 5829 5830 5832 5835 5836 5837 5838 5841 5842 5859 5863 6033 6180 6215 6225 6570 6583 6584 6606 6788 7015 7016 7017 7667 7734 7735 7800 8197 8236 8304 8716 8718 8886 8976 8980 9336 9437 9516 9523 9524 9621 10119 10120 10157 10160 10198 10201 10202 10323 10373 10640 10641 10642 10821 10822 10823 10826 10946 10984 11318 11319 11320 11321 11322 11323 11324 11383 11484 11517 11519 11659 11661 11662 11664 11679 11858 11910 11911 11912 11913 11914 11915 11917 11918 11921 12100 12119 12124 12125 12156 12159 12248 12258 12263 12337 12432 12433 12457 12463 12467 12474 12475 12476 12477 12479 12496 12497 12498 12802 12803 12899 12900 13959 14267 14268 14269 14270 14271 14272 14273 14276 14279 14281 14399 14400 14426 14427 14429 14433 14454 14464 14471 14472 14473 14474 14475 14477 14479 14518 14519 14520 15205 15206 15240 15277 15319 15336 15355 15752 15976 15978 15981 16017 16020 16021 16022 16025 16067 16156 16163 16164 16167 16168 16184 16193 16243 16244 16368 16448 16449 16451 16452 16453 |2:0.1=391 521 1013 1014 1041 1049 1140 1944 1948 2090 2108 2171 2172 2283 3452 3474 3664 3893 3898 3899 3931 3998 4250 4264 4347 4969 5317 5831 5928 5930 6209 7404 7434 7664 8978 8979 9456 9517 10199 10639 10643 10663 10664 10737 10741 10762 10807 10828 11032 11340 11350 11351 11360 11365 11368 11372 11657 11658 11663 11673 11831 11873 11883 11896 11897 11898 12157 12199 12339 12379 12464 12579 12918 14278 14424 14425 14461 14478 14521 14523 14532 14882 14883 15162 15207 15208 15209 15211 15212 15220 15236 15307 15312 15318 15462 15749 15753 15817 |2:0.2=335 711 1112 1160 1225 1353 1845 1908 2233 3236 3237 3435 3696 3711 3721 3727 3739 3740 3742 3745 3781 3811 3865 3879 4002 4004 4015 4030 4070 4074 4112 4116 4548 4824 5602 5931 6071 6115 6167 7428 7429 7432 7446 7461 10316 10617 10814 10916 10983 11476 11697 11732 11733 12128 12378 12380 12940 13285 14564 15808 |2:0.3=345 437 485 486 544 565 579 626 1007 1024 1030 1039 1947 1973 2102 2260 2261 2350 2427 2428 3239 3250 3251 3424 3436 3456 3466 3472 3473 3476 3757 3772 3802 3819 3854 3926 3944 3987 3992 3993 4003 4064 4280 4499 4788 4802 5762 5763 10896 10992 14357 15744 15813 15814 |2:0.4=1015 1032 1042 1159 1400 2370 2384 3249 3434 3743 3750 3752 3824 3921 3922 3923 3924 3925 4022 4025 4028 4036 4044 4067 4073 6073 6132 6222 14887 14888 14889 14890 15743 15758 15806 |2:1.2=4416 |2:1.9=10426 |2:13=15385 |2:2.3=10472 |2:3.5=634 4417 |2:30=14457 |2:4.6=15392 |2:5.7=15807 |2:60=10819 |33:0=3886 |3:0=430 441 452 507 574 723 763 814 1037 1045 1164 1197 1838 1846 1847 1848 1850 1885 2180 2453 2541 2548 2550 2551 2600 2601 2602 2603 2604 2606 2636 2707 2751 2752 2753 2779 2937 3256 3275 3866 4132 4339 4368 4370 4382 4399 4400 4405 4414 4427 4460 4512 4518 4619 4813 4814 4819 4820 4825 4827 4978 5343 5345 5346 5347 5349 5350 5352 5356 5361 5399 5400 5401 5470 5834 5932 5933 5935 5937 6020 6072 6118 6140 6168 6187 6212 6230 6232 6372 6581 6647 6648 6651 6652 7023 7076 7077 7091 7309 7340 7361 7665 7895 8200 8201 8202 8203 8205 8207 8210 8212 8215 8216 8217 8218 8277 8278 8280 8281 8282 8283 8296 8297 8300 8302 8303 8409 8660 8717 8895 8914 8981 9026 9046 9397 9441 9442 9443 9541 9916 10078 10080 10081 10196 10200 10371 10479 10559 10825 10827 11120 11370 11387 11391 11441 11444 11445 11450 11469 11470 11471 11472 11475 11480 11483 12037 12158 12201 12460 12461 12478 12876 12902 13738 13741 13956 13957 14221 14222 14223 14224 14225 14227 14228 14229 14231 14232 14235 14266 14339 14342 14343 14344 14345 14351 14445 14446 14447 14448 14476 14488 14490 14491 14492 14640 14750 14880 15202 15235 15247 15542 15591 15756 15974 15975 15980 16018 16145 16154 16165 16446 16447 |3:0.1=397 503 675 731 761 771 976 1047 1050 1059 1200 1393 1493 1552 1559 1813 1852 2160 2258 2413 2423 2452 2530 2534 2535 2537 2547 2575 2577 2759 3235 3619 3792 3873 3940 3985 4019 4035 4110 4202 4376 4377 4386 4387 4390 4438 4440 4490 4723 4799 4809 4812 5299 5328 5354 5450 5451 5452 5477 5622 5833 5864 5934 6070 6185 6427 6560 6649 7104 7137 7370 7431 7666 7805 7848 7977 8136 8196 8204 8219 8279 8299 8391 8447 8522 8547 8560 8578 8636 8760 8763 8924 8956 9376 9518 9622 9683 9684 9697 9877 10041 10177 10197 10497 10644 10662 10806 10996 11339 11353 11356 11357 11359 11371 11453 11461 11473 11613 11665 11667 11727 11747 11838 11839 11840 12076 12101 12129 12262 12387 12396 12465 12468 12800 12801 12865 13019 13301 13739 13896 13958 13996 14230 14303 14398 14604 14638 14661 14825 15043 15111 15201 15213 15229 15230 15233 15246 15249 15250 15262 15264 15320 15323 15324 15325 15327 15335 15338 15343 15461 15692 15754 15816 |3:0.2=314 334 670 703 762 855 943 977 1060 1081 1095 1180 1183 1788 1802 1805 1826 1974 2071 2103 2157 2182 2208 2412 2414 2434 2440 2447 2521 2529 2763 2850 2919 2932 2945 3247 3737 3812 3814 3857 3859 3864 3919 4006 4011 4016 4063 4284 4351 4355 4413 4457 4472 4493 4662 5454 5460 5643 5985 6136 6143 6147 6347 6503 6507 7029 7046 7053 7371 7372 7433 7437 7438 7439 7445 7452 7453 7454 7456 7459 7460 7462 7463 7668 7669 7846 7995 8208 8408 8521 8526 8527 8529 8531 8535 8539 8543 8545 8550 8557 8598 8602 8605 8977 9162 9197 9216 9377 9398 9448 9454 9462 9696 9698 9860 10040 10385 10391 10399 10442 10447 10470 10471 10476 10485 10647 10681 10738 10742 11451 11452 11457 11465 11598 11611 11725 11728 11730 11734 11736 11737 11739 11741 11745 11746 11881 11882 12179 12347 13160 13197 13276 13696 14277 14280 14455 14458 15747 |3:0.3=48 213 217 412 434 440 445 446 505 511 518 522 545 569 578 580 628 636 657 669 676 688 709 747 757 784 871 877 879 891 910 978 1008 1009 1010 1016 1025 1036 1040 1044 1057 1111 1210 1259 1364 1417 1732 1808 1815 1817 2183 2236 2244 2351 2374 2422 2552 2557 2611 2944 3252 3263 3459 3712 3715 3730 3774 3783 3789 3791 3809 3815 3821 3823 3853 3855 3863 3875 3928 3947 3988 3991 4012 4013 4017 4021 4034 4040 4065 4104 4113 4114 4282 4283 4285 4293 4341 4360 4435 4461 4474 4511 4517 4541 4627 4632 4633 4652 4653 4667 4673 4674 4675 4677 4689 4701 4729 4789 4803 4821 5056 5288 5332 5427 5441 5455 5459 5462 5474 5475 5481 5755 5756 5761 5977 6008 6135 6170 6193 6231 6352 6575 7032 7036 7048 7093 7101 7111 7118 7120 7135 7430 7449 8211 8523 8555 8596 8762 8959 9043 9044 9176 9694 9879 11290 11458 11459 11516 11553 11578 11675 11837 11880 12759 13036 |3:0.4=3 202 203 206 210 212 215 218 432 433 436 531 615 681 682 683 736 741 742 782 787 819 889 898 920 923 930 937 940 1011 1012 1017 1018 1019 1020 1021 1023 1026 1027 1028 1031 1033 1034 1035 1043 1053 1084 1087 1108 1150 1151 1152 1258 1270 1550 1706 2240 2248 2250 2348 2349 2354 2372 2373 2376 2406 2554 2559 2562 2563 2586 2587 2590 2650 2727 2739 2923 3238 3457 3458 3746 3748 3749 3759 3763 3765 3771 3780 3782 3784 3801 3803 3817 3818 3820 3834 3917 3932 4018 4020 4026 4037 4038 4062 4094 4097 4099 4101 4111 4118 4120 4128 4130 4133 4142 4144 4147 4248 4281 4358 4458 4462 4463 4464 4636 4637 4644 4645 4648 4663 4664 4696 4715 4719 4798 4805 4807 4815 4818 4846 5237 5251 5253 5268 5335 5402 5425 5618 6210 6218 6221 6224 7175 7335 7349 7726 10759 11576 11687 11778 11786 11788 13718 |3:0.5=435 568 4032 |3:1.7=10405 10407 10478 |3:1.9=10424 |3:2=10418 |3:2.2=9241 9261 10420 |3:2.3=3840 |3:3=9266 9717 |3:3.2=10414 10419 10425 |3:3.5=9262 9692 |3:3.7=9818 10680 |3:3.9=9263 10416 |3:4.1=10423 |3:4.2=9268 |3:4.5=10408 |3:4.6=9260 |3:4.7=9264 |3:5.9=12976 |4:0=813 950 2347 2545 2598 2605 2624 2744 2745 2749 4288 4289 4297 4304 4385 4389 4393 4403 4515 4522 4525 4538 4623 4690 4705 4810 4823 4841 4845 4848 4849 4850 4856 4861 4872 5256 5267 5271 5273 5277 5280 5360 5708 6234 6369 6504 6582 6646 6650 7012 7320 7321 7351 8199 8213 8301 8400 8438 8442 8903 8906 8907 8908 8911 9602 9604 9956 10077 11688 12977 13676 14226 14234 14340 |4:0.1=315 729 1048 1061 1106 2320 2431 2549 2654 2754 2755 2931 3094 3984 4334 4391 4394 4398 4415 4459 4519 4531 4532 4643 4682 4686 4811 4851 5297 5357 5430 5453 5457 5466 5469 5600 5771 5881 6035 6186 6226 6349 6426 6501 6517 6585 7097 7276 7347 7671 7728 8075 8298 8544 8553 8561 8562 9861 10082 10258 10317 10802 10816 11338 11346 11352 11552 11666 11668 11726 12377 12459 13740 14233 14603 14639 14821 15751 |4:0.2=672 680 745 746 752 854 856 873 875 905 921 1487 1491 1804 1809 1822 1832 2091 2416 2420 2536 2579 2580 2639 2644 2645 2653 2686 2730 2757 2764 2765 2928 3660 3941 3942 4286 4290 4291 4308 4329 4342 4343 4344 4361 4363 4379 4402 4411 4412 4678 4687 4702 5236 5238 5244 5258 5276 5287 5327 5363 5421 5456 5458 5461 5490 5992 6146 6188 6239 6377 6379 6552 7027 7049 7069 7086 7099 7113 7125 7149 7268 7397 7436 7448 7584 7670 7797 7883 7996 8198 8528 8532 8546 8548 8556 8558 8926 8928 8932 8933 9165 9464 9477 9583 9819 10374 10381 10394 10480 10481 10491 10498 10580 10683 10981 10990 11477 11551 11582 11721 11722 11724 11729 11731 12046 13021 14460 15333 15685 15748 |4:0.3=193 595 691 699 728 743 744 750 755 759 760 764 781 858 922 979 1029 1038 1054 1082 1094 1097 1251 1551 1558 1563 1564 1713 1717 1784 1785 1794 1795 1796 1800 1801 1806 1812 1816 1821 1824 1827 1833 1835 1883 1884 2243 2245 2246 2319 2368 2411 2417 2553 2589 2635 2651 2652 2681 2701 2723 2740 2743 2761 2773 2791 2793 2906 2925 2927 3755 3799 3877 3999 4027 4029 4031 4131 4249 4260 4287 4296 4352 4359 4362 4378 4396 4397 4442 4465 4475 4504 4523 4638 4639 4646 4647 4651 4656 4668 4670 4672 4676 4680 4681 4693 4695 4699 4711 4712 4716 4718 4727 5232 5239 5245 5246 5254 5255 5260 5272 5295 5304 5307 5308 5331 5333 5337 5419 5420 5426 5601 5617 5645 5844 5978 5988 6004 6005 6007 6009 6010 6011 6129 6130 6137 6138 6144 6148 6220 6223 6233 6348 6350 6370 6378 6380 6498 6499 6500 6502 6508 6510 6514 6519 6559 7011 7037 7038 7041 7044 7098 7106 7109 7132 7136 7138 7157 7158 7333 7337 7369 7376 7379 7396 7405 7435 7440 7441 7442 7443 7444 7447 7450 7451 7455 7458 7523 7524 7725 7727 7872 7885 7886 8138 8384 8519 8520 8524 8530 8534 8538 8540 8542 8551 8597 8601 8606 8607 8675 8764 8766 8889 8890 8891 8900 8902 8904 8913 8915 8920 8925 8927 9045 9164 9198 9199 9200 9449 9450 9451 9695 9862 9878 10375 10384 10390 10411 10489 10605 10648 10659 10660 10661 10678 10717 10756 10761 10801 10986 10987 10991 11291 11355 11442 11454 11455 11462 11603 11678 11698 11723 11735 11738 11740 11782 11784 11792 11887 11937 12178 12216 12219 13022 13136 13142 13196 13279 13742 14123 |4:0.4=205 429 431 533 570 587 588 604 660 671 684 685 686 689 694 697 701 702 740 766 767 772 785 892 938 939 941 942 949 1051 1052 1085 1110 1114 1142 1144 1157 1418 1707 1716 2241 2249 2251 2252 2253 2318 2337 2371 2377 2385 2407 2408 2555 2558 2560 2561 2564 2565 2567 2570 2572 2574 2578 2588 2592 2725 2728 2731 2732 2734 2735 2742 2760 2762 2829 2830 2894 2907 3754 3758 3762 3767 3770 3810 3825 4014 4024 4041 4042 4093 4100 4107 4109 4117 4119 4124 4126 4139 4140 4143 4150 4154 4158 4306 4323 4436 4437 4514 4516 4530 4634 4635 4640 4641 4642 4649 4655 4657 4665 4666 4671 4679 4692 4697 4700 4713 4714 4726 4728 4844 6211 6213 6219 6523 7025 7026 7039 7045 7327 7329 7332 7334 7344 7346 7457 7603 7873 7874 8600 9396 9452 10757 10758 11577 12217 |4:0.5=909 948 1069 1096 1158 1708 1711 1715 2089 2242 2356 2375 2566 4023 4520 6206 6207 6208 6329 7078 10760 12397 |4:1.4=10412 |4:1.6=11284 |4:1.7=10463 10499 |4:1.9=10406 10421 10464 |4:2.2=10083 10486 11257 |4:2.3=9098 9257 9267 |4:2.4=9097 9693 10372 |4:2.5=9716 |4:2.8=9239 |4:3.1=10318 |4:3.2=10398 10487 11043 |4:3.7=9817 10469 10477 |4:4.2=9096 10422 |4:4.3=9258 |4:4.5=9265 |5:0=2546 4294 4300 4301 4303 4380 4539 4847 4852 4853 4855 4857 4860 4863 5228 5270 5283 5291 7022 7030 7070 7073 7290 7341 7342 7345 7348 7352 7353 7803 7901 8336 8497 8893 8898 8899 11448 14236 14237 |5:0.1=300 1046 2257 2597 2642 4295 4298 4357 4468 5306 5359 5362 5760 5852 5975 6509 7795 7796 7808 7809 7847 8837 9554 12224 13599 15750 |5:0.2=678 710 730 751 783 818 1062 1492 1653 1836 2505 2522 2596 2646 2647 2715 2783 4292 4328 4345 4356 4392 4469 4494 4658 4659 5225 5243 5261 5262 5263 5269 5296 5358 5364 5366 5465 5473 5485 5861 5976 6069 6125 6127 6184 6194 6505 6506 6511 6556 7028 7042 7043 7055 7068 7072 7105 7153 7154 7155 7272 7864 8120 8319 8541 8921 8958 8960 10982 11456 11783 11794 12206 |5:0.3=677 679 1088 1488 1489 1490 1565 1783 1787 1789 1791 1793 1831 1834 1907 2247 2256 2595 2599 2641 2643 2648 2655 2656 2719 2720 2736 2892 2926 2929 4324 4466 4467 4505 4506 4540 4694 5224 5234 5235 5240 5241 5247 5292 5293 5300 5305 5334 5336 5423 5424 5471 5472 5615 5623 5646 5647 5648 5649 5650 5839 5840 5850 5855 5857 5860 5974 5979 5981 5982 5983 5984 5990 5991 5993 6006 6116 6117 6126 6131 6189 6190 6196 6198 6199 6200 6202 6371 6375 6512 6513 6516 6518 6520 6521 6527 6551 6554 6555 6557 6733 7031 7033 7034 7035 7040 7071 7092 7100 7107 7108 7110 7112 7114 7115 7126 7139 7247 7269 7286 7855 7857 8311 8318 8337 8525 8566 8603 8667 8759 8761 8892 8912 8916 8917 8922 8957 8961 9163 9166 9167 9201 9416 9447 9545 9547 9690 9691 10608 11464 11559 11744 11789 11790 11791 11793 12207 12218 12220 12221 12222 12223 12250 13141 13323 14462 |5:0.4=597 674 687 765 768 769 1557 1561 1562 2254 2369 2544 2556 2569 2573 2591 2649 2716 2717 2726 4095 4151 4331 4654 4685 5229 5249 5286 5422 5429 5616 5856 6201 6553 7328 7789 8897 11561 11685 11686 11777 11781 11785 11787 |5:0.5=92 667 690 780 1022 2255 2287 2571 2729 2831 2893 4096 4684 |5:1.1=10366 |5:1.7=10413 10488 10495 10500 |5:2.3=9240 |5:2.5=9259 |5:3.1=10319 |5:3.9=10417 |6:0=5226 6227 7902 8894 9438 9439 9568 |6:0.1=4401 7899 |6:0.2=4299 5274 5862 7274 11830 |6:0.3=2306 2640 2680 2718 2924 5428 5853 6195 6351 7047 7156 7246 7856 7858 8095 8637 8909 10221 10382 11440 12418 |6:0.4=5843 5858 11562 11563 |6:0.5=696 |6:3.1=10400 |6:4.4=10409 |7:0=5259 8910 |7:0.1=4302 4388 4404 7075 8504 |7:0.2=8419 9445 |7:0.3=5846 8896 |7:0.4=5854 9318 11443 |7:0.5=8905 |7:4.8=9476 |8:0=14487 |8:0.2=2421 |8:0.3=5432 15812 |8:3.2=9269 |9:0.2=5431 |9:9.7=15810 "

-- Enemies that drop a material: name;level;level (+ = elite);map;x;y;chance in percent (pfQuest, Classic)
FF.matDrops = {
[118]="Bloodfeather Fury;9;10;1438;32.8;30.5;3|Bloodfeather Wind Witch;9;10;1438;32.8;30.5;3|Vile Fin Puddlejumper;7;8;1420;34.9;44.7;2|Makrura Clacker;6;7;1411;64.0;55.4;2|Voodoo Troll;8;9;1411;67.1;87.8;2|Windfury Sorceress;9;10;1412;31.8;33.8;2|Windfury Matriarch;10;11;1412;32.4;33.8;2|Defias Rogue Wizard;9;10;1429;74.1;51.8;2|Rockjaw Bonesnapper;9;10;1426;74.7;55.9;2|Wendigo;6;7;1426;41.4;51.1;2",
[159]="Wretched Zombie;1;2;1420;33.8;65.9;7|Grellkin;3;4;1438;56.2;38.5;7|Frostmane Troll Whelp;3;4;1426;25.8;78.3;7|Rockjaw Trogg;1;2;1426;26.1;74.4;7|Dalaran Brewmaster;15;16;1421;62.6;65.1;100|Vile Familiar;3;4;1411;45.2;57.5;7|Kobold Vermin;1;2;1429;50.5;37.6;7|Kobold Worker;3;3;1429;47.3;36.8;7|Bristleback Quilboar;3;4;1412;58.4;80.9;6|Mindless Zombie;1;1;1420;33.9;65.2;7",
[723]="Great Goretusk;16;17;1433;29.0;73.3;37|Goretusk;14;15;1436;45.6;57.4;33|Young Goretusk;12;13;1436;52.1;41.2;32",
[729]="Fleshripper;13;14;1436;39.0;62.3;35|Young Fleshripper;10;11;1436;54.2;39.8;31|Salt Flats Vulture;32;34;1441;83.2;73.3;51|Salt Flats Scavenger;30;32;1441;88.2;66.0;49",
[730]="Bluegill Raider;28;29;1437;9.5;67.9;47|Vile Fin Lakestalker;18;19;1421;70.6;19.4;40|Greymist Oracle;18;19;1439;31.5;87.9;39|Murloc Tidehunter;18;19;1436;27.8;74.5;38|Vile Fin Tidecaller;17;18;1421;78.4;32.6;37|Murloc Oracle;17;18;1436;27.8;74.5;36|Bluegill Murloc;20;21;1437;15.8;40.8;39|Greymist Tidehunter;19;20;1439;31.5;87.9;35|Murloc Flesheater;18;19;1433;42.5;50.5;36|Murloc Scout;19;20;1433;40.1;48.2;38",
[731]="Goretusk;14;15;1436;45.6;57.4;39|Young Goretusk;12;13;1436;52.1;41.2;37",
[769]="Dire Mottled Boar;6;7;1411;42.7;46.0;98|Elder Mottled Boar;8;9;1411;44.6;21.2;82|Mangy Mountain Boar;14;15;1432;60.1;61.8;82|Rockhide Boar;7;8;1429;57.2;76.4;78|Great Goretusk;16;17;1433;29.0;73.3;77|Goretusk;14;15;1436;45.6;57.4;76|Young Goretusk;12;13;1436;52.1;41.2;76|Stonetusk Boar;5;6;1429;37.0;88.6;76|Mountain Boar;10;11;1432;34.7;36.1;81|Large Crag Boar;6;7;1426;38.1;51.1;45",
[774]="Torn Fin Oracle;30;31;1424;40.7;69.2;45|Bael'dun Appraiser;8;9;1412;33.2;54.8;7|Kobold Geomancer;7;8;1429;64.5;56.7;4|Encrusted Surf Crawler;9;10;1411;58.3;13.8;2",
[814]="Harvest Watcher;14;15;1436;38.1;53.6;35|Harvest Golem;11;12;1436;57.1;36.1;35|Venture Co. Overseer;17;18;1413;61.2;5.5;25|Black Ooze;23;24;1437;43.3;27.8;25|Black Slime;20;21;1437;59.1;70.8;25|Venture Co. Engineer;20;21;1442;62.9;40.8;26|Venture Co. Machine Smith;21;22;1442;62.8;40.3;22|Boss Copperplug;19;19;1413;60.0;4.1;23",
[818]="Razormane Geomancer;12;13;1413;57.5;25.6;3|Tunnel Rat Geomancer;12;13;1432;36.4;26.1;3|Bael'dun Appraiser;8;9;1412;33.2;54.8;3|Pyrewood Sentry;14;15+;1421;45.5;75.3;3|Savannah Highmane;12;13;1413;51.7;26.2;3|Pyrewood Watcher;13;14+;1421;46.0;75.1;2|Hogger;11;11+;1429;25.8;89.8;3",
[929]="Venture Co. Drone;22;22;1436;70.7;73.0;25|Cursed Paladin;30;31;1424;19.0;80.6;3|Writhing Mage;31;32;1424;16.3;82.2;3|Defias Tower Sentry;24;24;1436;71.1;74.7;5|Bluegill Oracle;25;26;1437;16.5;30.7;2",
[1015]="Ghostpaw Runner;19;20;1440;27.0;52.9;61|Ghostpaw Howler;23;24;1440;57.7;73.5;59|Young Black Ravager;23;24;1431;51.2;64.1;58|Rabid Dire Wolf;20;21;1431;16.1;29.7;55",
[1080]="Dire Condor;18;19;1433;59.8;76.1;35",
[1081]="Venom Mist Lurker;50;51;1422;35.8;62.3;76|Giant Plains Creeper;35;36;1417;56.9;67.5;54|Plains Creeper;32;33;1417;69.0;50.6;51|Elder Moss Creeper;26;27;1424;65.8;70.9;47|Giant Moss Creeper;24;25;1424;31.0;61.3;45|Black Widow Hatchling;24;25;1431;31.5;49.9;42|Deepmoss Webspinner;19;20;1442;75.7;47.7;42|Deepmoss Venomspitter;17;18;1442;60.5;63.0;40|Wildthorn Lurker;28;29;1440;88.9;47.2;46|Wildthorn Venomspitter;24;25;1440;55.8;73.7;42",
[1179]="Galak Windchaser;24;25;1441;44.4;38.4;11|Wrathtail Sea Witch;19;20;1440;12.1;30.0;11|Venture Co. Drone;22;22;1436;70.7;73.0;34|Riverpaw Mystic;18;19;1436;61.8;77.8;3|Blackrock Outrunner;20;21;1433;74.4;78.8;3|Vile Fin Tidehunter;13;14;1421;61.7;14.2;3|Stonesplinter Bonesnapper;15;16;1432;54.0;27.2;3|Greymist Seer;13;14;1439;39.8;27.5;3|Redridge Mystic;18;19;1433;28.5;27.9;3|Greymist Coastrunner;12;13;1439;39.8;27.5;3",
[1205]="Dalaran Brewmaster;15;16;1421;62.6;65.1;100|Bluegill Raider;28;29;1437;9.5;67.9;3|Torn Fin Coastrunner;29;30;1424;29.8;72.8;3|Bloodfury Windcaller;24;25;1442;29.7;63.6;3|Bloodfury Storm Witch;26;27;1442;30.8;68.9;3|Grimtotem Stomper;26;27;1441;33.1;35.4;3|Nightbane Dark Runner;28;29;1431;64.1;72.6;3|Hillsbrad Miner;26;27;1424;29.7;56.5;3|Foulweald Totemic;23;24;1440;54.0;64.2;3|Galak Stormer;26;27;1413;49.3;97.9;2",
[1206]="Venture Co. Drone;22;22;1436;70.7;73.0;4",
[1210]="Emogg the Crusher;19;19+;1432;65.0;21.0;4|Trigore the Lasher;19;19+;1413;52.0;54.0;3|Boahn;20;20+;1413;49.1;33.9;2|Pyrewood Leatherworker;14;15+;1421;44.0;73.9;5|Haren Swifthoof;19;21+;1432;55.5;67.1;2|Moonrage Leatherworker;14;15+;1421;43.9;74.0;4",
[1288]="Scorpid Reaver;31;32;1441;73.9;55.1;15|Scorpashi Snapper;30;31;1443;70.8;28.9;14|Elder Moss Creeper;26;27;1424;65.8;70.9;9|Wildthorn Lurker;28;29;1440;88.9;47.2;10|Giant Moss Creeper;24;25;1424;31.0;61.3;8|Scorpid Terror;33;34;1441;70.8;76.8;14|Black Widow Hatchling;24;25;1431;31.5;49.9;7|Wildthorn Venomspitter;24;25;1440;55.8;73.7;8|Leech Stalker;21;22;1437;52.7;63.0;5|Green Recluse;21;22;1431;59.9;21.9;5",
[1468]="Murloc Minor Oracle;13;14;1436;38.3;15.3;77|Murloc Warrior;15;16;1436;28.3;29.4;55|Bluegill Raider;28;29;1437;9.5;67.9;42|Bluegill Murloc;20;21;1437;15.8;40.8;34|Murloc Flesheater;18;19;1433;42.5;50.5;31|Murloc Scout;19;20;1433;40.1;48.2;32|Saltspittle Warrior;19;20;1440;20.0;45.1;33|Saltspittle Puddlejumper;19;20;1440;20.0;45.1;33",
[1475]="Deepmoss Webspinner;19;20;1442;75.7;47.7;11|Deepmoss Venomspitter;17;18;1442;60.5;63.0;10|Pygmy Venom Web Spider;18;19;1431;10.6;55.5;10|Venom Web Spider;19;20;1431;70.8;21.6;10|Tarantula;15;16;1433;10.7;80.6;9|Forest Lurker;10;11;1432;29.8;47.0;6|Vicious Night Web Spider;9;10;1420;85.7;52.5;6|Greater Tarantula;19;20;1433;52.5;42.0;11|Mist Creeper;13;14;1421;35.5;11.6;6|Moss Stalker;12;13;1421;34.2;17.3;6",
[1529]="Torn Fin Coastrunner;29;30;1424;29.8;72.8;20",
[1645]="Dalaran Brewmaster;15;16;1421;62.6;65.1;100|Spitelash Screamer;47;48;1447;31.0;55.1;5|Jaedenar Warlock;53;54;1448;36.5;51.6;4|Jaedenar Cultist;51;52;1448;39.0;62.2;4|Timbermaw Pathfinder;46;47;1447;34.3;42.1;4|Hatecrest Myrmidon;43;44;1444;24.7;67.0;5|Bloodsail Elder Magus;44;45;1434;30.6;90.4;3|Dunemaul Warlock;47;48;1446;41.1;56.7;3|Gordunni Ogre Mage;41;42;1444;76.2;29.9;3|Bloodsail Sea Dog;44;45;1434;30.6;90.3;3",
[1705]="Diathorus the Seeker;34;34;1413;54.0;2.9;3",
[1708]="Galak Mauler;27;28;1413;49.3;97.9;24|Murloc Flesheater;18;19;1433;42.5;50.5;15|Galak Windchaser;24;25;1441;44.4;38.4;10|Dalaran Brewmaster;15;16;1421;62.6;65.1;100|Wrathtail Sea Witch;19;20;1440;12.1;30.0;10|Theramore Deserter;37;37;1445;36.1;54.6;3|Mirefin Warrior;37;38;1445;64.4;29.1;3|Daggerspine Raider;38;39;1417;22.6;87.1;3|Syndicate Spy;35;36;1416;61.4;45.5;3|Magram Windchaser;33;34;1443;70.0;76.8;3",
[2251]="Giant Plains Creeper;35;36;1417;56.9;67.5;48|Plains Creeper;32;33;1417;69.0;50.6;45|Elder Moss Creeper;26;27;1424;65.8;70.9;42|Giant Moss Creeper;24;25;1424;31.0;61.3;39|Black Widow Hatchling;24;25;1431;31.5;49.9;36|Wildthorn Stalker;20;21;1440;26.0;51.6;34|Wildthorn Lurker;28;29;1440;88.9;47.2;39|Leech Stalker;21;22;1437;52.7;63.0;32|Venom Web Spider;19;20;1431;70.8;21.6;32|Cave Stalker;21;22;1437;46.7;63.8;34",
[2289]="Highland Thrasher;33;34;1417;41.2;35.3;3",
[2455]="Galak Windchaser;24;25;1441;44.4;38.4;17|Wrathtail Sea Witch;19;20;1440;12.1;30.0;17",
[2594]="Malgin Barleybrew;25;25;1413;49.4;84.4;100",
[2596]="Malgin Barleybrew;25;25;1413;49.4;84.4;100",
[2672]="Ravenous Darkhound;9;10;1420;87.0;45.3;88|Worg;10;11;1421;66.1;8.8;87|Prowler;9;10;1429;80.1;81.8;86|Prairie Wolf Alpha;9;10;1412;61.5;65.9;82|Prairie Stalker;7;8;1412;50.8;50.7;77|Decrepit Darkhound;5;6;1420;40.8;45.0;72|Mangy Wolf;5;6;1429;31.1;71.3;33|Mottled Worg;11;12;1421;59.2;13.6;33|Winter Wolf;7;8;1426;49.0;44.6;33|Snow Tracker Wolf;6;7;1426;45.7;46.7;33",
[2673]="Coyote;10;11;1436;39.9;29.3;54|Coyote Packleader;11;12;1436;35.0;39.1;51",
[2674]="Spined Crawler;20;21;1440;9.9;16.3;42|Clattering Crawler;19;20;1440;12.9;30.7;40|Raging Reef Crawler;20;21;1439;55.3;17.1;39|Pygmy Tide Crawler;9;10;1439;36.2;44.5;33|Shore Crawler;17;18;1436;30.6;83.0;39|Sand Crawler;13;14;1436;46.4;10.2;43|Enraged Reef Crawler;30;32;1443;33.2;30.4;30",
[2675]="Spined Crawler;20;21;1440;9.9;16.3;43|Raging Reef Crawler;20;21;1439;55.3;17.1;43|Clattering Crawler;19;20;1440;12.9;30.7;40|Pygmy Tide Crawler;9;10;1439;36.2;44.5;35|Shore Crawler;17;18;1436;30.6;83.0;40|Sand Crawler;13;14;1436;46.4;10.2;44|Enraged Reef Crawler;30;32;1443;33.2;30.4;34",
[2677]="Great Goretusk;16;17;1433;29.0;73.3;32|Mangy Mountain Boar;14;15;1432;60.1;61.8;31|Goretusk;14;15;1436;45.6;57.4;29|Young Goretusk;12;13;1436;52.1;41.2;27|Mountain Boar;10;11;1432;34.7;36.1;25",
[2723]="Malgin Barleybrew;25;25;1413;49.4;84.4;100",
[2835]="Venture Co. Worker;8;9;1413;37.0;51.4;5|Kobold Tunneler;5;6;1429;39.3;83.2;5|Bael'dun Digger;7;8;1412;33.6;55.3;5|Galak Mauler;27;28;1413;49.3;97.9;3|Venture Co. Laborer;6;7;1412;51.8;54.0;5|Wrathtail Sea Witch;19;20;1440;12.1;30.0;2|Mountaineer Haggis;30;30;1437;67.3;91.9;12|Kobold Digger;12;13;1436;44.8;23.2;3|Fen Lord;25;26;1437;32.2;26.7;4",
[2836]="Sickly Refugee;19;20;1421;46.4;86.5;45|Cracked Golem;18;19;1439;36.2;86.3;22|Stone Behemoth;19;20;1439;36.2;86.3;25|Defias Digger;15;16;1436;43.7;78.0;5|Defias Worker;16;17;1436;43.2;80.5;5|Enraged Stone Spirit;24;25;1442;30.4;66.0;42|Gravelsnout Digger;28;29;1444;91.9;49.0;3|Gravelsnout Surveyor;29;30;1444;91.9;49.0;3",
[2838]="Elemental Slave;33;34;1416;22.4;58.6;32|Searing Infernal;29;30;1440;81.1;79.8;29|Thundering Boulderkin;28;29;1444;91.5;48.7;27|Defias Digger;15;16;1436;43.7;78.0;3|Defias Worker;16;17;1436;43.2;80.5;3|Gravelsnout Digger;28;29;1444;91.9;49.0;3",
[2880]="Dalaran Miner;15;16;1421;62.5;62.7;100",
[2886]="Large Crag Boar;6;7;1426;38.1;51.1;53|Crag Boar;5;6;1426;44.9;62.1;52",
[2924]="Wetlands Crocolisk;23;24;1437;36.2;31.6;50|Dreadmaw Crocolisk;9;11;1413;63.2;26.0;41|Loch Crocolisk;14;15;1432;56.4;37.8;44|Saltwater Crocolisk;35;36;1434;26.1;19.0;47|Giant Wetlands Crocolisk;25;26;1437;19.0;24.8;7|Elder Saltwater Crocolisk;38;38+;1434;29.3;22.3;61",
[2928]="Marshal Bluewall;60;60;1451;33.3;51.1;23",
[2996]="Galak Windchaser;24;25;1441;44.4;38.4;3|Wrathtail Sea Witch;19;20;1440;12.1;30.0;3",
[2997]="Wrathtail Sea Witch;19;20;1440;12.1;30.0;3",
[3013]="Fedfennel;12;12;1429;68.0;40.6;4|Snagglespear;9;9;1412;47.7;72.9;2|Narg the Taskmaster;10;10;1429;41.2;78.8;2|Makasgar;12;12;1411;61.5;66.3;2",
[3172]="Mangy Mountain Boar;14;15;1432;60.1;61.8;37|Great Goretusk;16;17;1433;29.0;73.3;37|Goretusk;14;15;1436;45.6;57.4;35|Young Goretusk;12;13;1436;52.1;41.2;33|Mountain Boar;10;11;1432;34.7;36.1;32",
[3173]="Elder Ashenvale Bear;25;26;1440;64.7;59.2;56|Thistle Bear;11;12;1439;43.7;29.4;47|Rabid Thistle Bear;13;14;1439;49.3;29.2;45|Ferocious Grizzled Bear;11;12;1421;47.6;19.6;42|Elder Black Bear;11;12;1432;32.5;29.8;42|Giant Grizzled Bear;12;13;1421;41.2;18.2;29|Grizzled Black Bear;13;14;1432;64.4;73.5;29|Vicious Gray Bear;22;23;1424;49.5;43.1;18|Giant Ashenvale Bear;29;30;1440;82.9;48.4;29",
[3174]="Black Widow Hatchling;24;25;1431;31.5;49.9;47|Deepmoss Webspinner;19;20;1442;75.7;47.7;47|Deepmoss Venomspitter;17;18;1442;60.5;63.0;45|Wildthorn Stalker;20;21;1440;26.0;51.6;45|Leech Stalker;21;22;1437;52.7;63.0;45|Wildthorn Lurker;28;29;1440;88.9;47.2;51|Venom Web Spider;19;20;1431;70.8;21.6;43|Tarantula;15;16;1433;10.7;80.6;43|Forest Lurker;10;11;1432;29.8;47.0;36|Cave Stalker;21;22;1437;46.7;63.8;45",
[3182]="Plains Creeper;32;33;1417;69.0;50.6;19|Elder Moss Creeper;26;27;1424;65.8;70.9;15|Giant Moss Creeper;24;25;1424;31.0;61.3;13|Wildthorn Lurker;28;29;1440;88.9;47.2;14|Black Widow Hatchling;24;25;1431;31.5;49.9;12|Wildthorn Venomspitter;24;25;1440;55.8;73.7;12|Leech Stalker;21;22;1437;52.7;63.0;10|Giant Plains Creeper;35;36;1417;56.9;67.5;10|Deepmoss Webspinner;19;20;1442;75.7;47.7;9|Deepmoss Venomspitter;17;18;1442;60.5;63.0;9",
[3385]="Zalas Witherbark;40;40;1417;69.2;79.6;7|Jimmy the Bleeder;23;23;1416;48.6;82.8;6|Lo'Grosh;39;39;1416;48.0;34.2;5|Hagg Taurenbane;26;26+;1413;41.6;78.8;2|Foulbelly;42;42+;1417;19.4;64.0;6|Captain Gerogg Hammertoe;27;27+;1413;49.6;83.8;2|Nefaru;34;34;1431;63.6;82.4;2|Mugglefin;23;23;1440;21.6;41.8;3|Sludginn;30;30;1437;14.8;67.2;3|Sentinel Amarassan;27;27+;1442;30.2;14.8;3",
[3404]="Fire Roc;43;45;1446;48.2;41.3;43|Dread Flyer;36;37;1443;58.5;50.9;40|Dread Swoop;32;33;1443;69.1;58.1;34|Searing Roc;47;49;1446;39.6;64.6;44|Black Slayer;46;48;1419;53.6;39.1;39|Giant Buzzard;39;41;1418;15.0;61.8;35|Young Mesa Buzzard;31;32;1417;68.8;49.6;31|Sky Shadow;55;56;1430;40.9;41.3;42|Mesa Buzzard;34;35;1417;36.5;66.3;33|Buzzard;37;39;1418;50.3;60.0;34",
[3466]="Dalaran Miner;15;16;1421;62.5;62.7;100",
[3667]="Drywallow Vicejaw;36;37;1445;39.2;41.4;67|Drywallow Snapper;37;38;1445;42.3;49.0;65|Wetlands Crocolisk;23;24;1437;36.2;31.6;59|Sawtooth Snapper;41;42;1435;82.7;30.9;58|Young Wetlands Crocolisk;21;22;1437;53.1;37.6;51|Snapjaw Crocolisk;35;36;1434;40.1;22.9;52|Sawtooth Crocolisk;38;39;1435;56.5;52.3;50|Saltwater Crocolisk;35;36;1434;26.1;19.0;56",
[3685]="Highland Razormaw;27;28;1437;68.4;33.1;72|Mottled Raptor;22;23;1437;24.2;48.3;64|Highland Thrasher;33;34;1417;41.2;35.3;52|Lashtail Raptor;35;36;1434;35.6;26.3;52|Highland Strider;30;31;1417;64.3;40.9;51|Stranglethorn Raptor;33;34;1434;27.5;17.7;52",
[3712]="Saltwater Snapjaw;49;50;1425;81.5;60.5;41|Mudrock Tortoise;36;37;1445;63.8;25.4;41|Steeljaw Snapper;42;43;1446;68.8;39.1;40|Surf Glider;48;50;1446;67.5;59.6;39|Coralshell Lurker;53;54;1447;88.8;31.6;39|Sparkleshell Snapper;34;35;1441;83.7;58.6;37|Mudrock Spikeshell;37;38;1445;63.1;25.9;36|Sparkleshell Tortoise;30;31;1441;77.6;54.0;36|Snapjaw;30;31;1421;75.3;39.1;30|Coralshell Tortoise;50;52;1447;85.4;13.5;47",
[3730]="Elder Ashenvale Bear;25;26;1440;64.7;59.2;44|Elder Gray Bear;25;26;1424;34.9;54.3;42|Ashenvale Bear;21;22;1440;43.1;62.9;42|Vicious Gray Bear;22;23;1424;49.5;43.1;41",
[3731]="Mountain Lion;32;33;1424;40.2;22.6;67|Hulking Mountain Lion;33;34;1424;41.1;24.2;66",
[3827]="Galak Mauler;27;28;1413;49.3;97.9;9|Galak Windchaser;24;25;1441;44.4;38.4;3|Wrathtail Sea Witch;19;20;1440;12.1;30.0;3",
[3857]="Scorching Elemental;53;54;1449;50.4;48.1;21|Living Blaze;54;55;1449;50.4;48.1;21|Magma Elemental;46;48;1427;52.2;50.4;25|Entropic Beast;51;52;1448;41.6;41.4;23|Burning Exile;38;39;1417;24.5;32.7;18|Blazing Elemental;45;47;1427;57.6;46.7;28|Dalaran Miner;15;16;1421;62.5;62.7;100|Bloodfury Storm Witch;26;27;1442;30.8;68.9;5|Entropic Horror;53;54;1448;40.3;41.2;21|Bloodfury Slayer;25;26;1442;30.8;68.9;5",
[3864]="Zalas Witherbark;40;40;1417;69.2;79.6;7|Wandering Protector;35;35+;1440;46.4;64.9;3",
[4096]="Elder Mistvale Gorilla;40;41;1434;33.5;63.7;52|Jungle Thunderer;37;38;1434;44.1;32.3;45|Groddoc Ape;42;43;1444;57.8;60.3;42|Groddoc Thunderer;49;50;1444;41.8;21.6;21|Un'Goro Gorilla;50;51;1449;66.2;17.3;19",
[4337]="Plague Lurker;54;55;1422;58.8;50.5;26|Crypt Slayer;58;59;1423;33.7;42.6;25|Carrion Lurker;52;53;1422;46.5;42.5;24|Sand Skitterer;55;56;1451;58.5;27.7;24|Rock Stalker;57;58;1451;41.4;83.4;23|Deathstrike Tarantula;40;41;1435;59.6;65.9;20|Searing Lava Spider;45;47;1427;53.4;70.4;23|Greater Lava Spider;47;49;1427;24.9;76.7;23|Timberweb Recluse;47;48;1447;30.7;49.2;23|Crypt Horror;57;58;1423;8.9;28.0;27",
[4359]="Harvest Watcher;14;15;1436;38.1;53.6;4|Harvest Reaper;17;18;1436;65.5;62.0;3|Venture Co. Engineer;20;21;1442;62.9;40.8;3|Venture Co. Builder;20;21;1442;62.9;40.8;3",
[4361]="Harvest Watcher;14;15;1436;38.1;53.6;4|Harvest Reaper;17;18;1436;65.5;62.0;4",
[4363]="Harvest Watcher;14;15;1436;38.1;53.6;2|Warsong Shredder;27;28;1440;84.6;61.3;3|Venture Co. Builder;20;21;1442;62.9;40.8;2",
[4364]="Venture Co. Builder;20;21;1442;62.9;40.8;5|Venture Co. Engineer;20;21;1442;62.9;40.8;5|Warsong Shredder;27;28;1440;84.6;61.3;4",
[4377]="Venture Co. Tinkerer;40;41;1434;42.1;46.2;6|Venture Co. Mechanic;34;35;1434;43.0;19.3;6|Warsong Shredder;27;28;1440;84.6;61.3;5|Venture Co. Machine Smith;21;22;1442;62.8;40.3;4",
[4387]="Venture Co. Tinkerer;40;41;1434;42.1;46.2;3|Venture Co. Mechanic;34;35;1434;43.0;19.3;2",
[4402]="Searing Hatchling;41;42;1445;42.3;75.1;13|Scalding Whelp;41;43;1418;82.4;34.6;13|Sprite Darter;43;45;1444;68.9;49.1;12|Searing Whelp;42;43+;1445;42.3;75.1;13|Crimson Whelp;25;26;1437;66.0;45.9;5|Dreaming Whelp;35;36;1435;12.6;59.3;10|Captured Sprite Darter;42;43;1444;66.6;47.0;12|Adolescent Whelp;34;35;1435;16.2;64.5;9|Lost Whelp;24;25;1437;64.8;48.7;3|Scorched Guardian;43;45+;1418;81.9;51.8;14",
[4461]="Bloodfen Raptor;35;36;1445;47.5;17.6;53|Bloodfen Razormaw;39;40;1445;34.2;68.6;52|Bloodfen Lashtail;40;41;1413;54.4;88.2;51|Jungle Stalker;40;41;1434;28.0;47.2;49|Lashtail Raptor;35;36;1434;35.6;26.3;42|Highland Thrasher;33;34;1417;41.2;35.3;39|Highland Strider;30;31;1417;64.3;40.9;38",
[4536]="Kobold Vermin;1;2;1429;50.5;37.6;13|Bristleback Quilboar;3;4;1412;58.4;80.9;13|Kobold Worker;3;3;1429;47.3;36.8;13|Tirisfal Farmer;6;7;1420;38.0;51.9;31|Gnarlpine Defender;7;8;1438;45.5;59.9;8|Bristleback Interloper;9;10;1413;36.8;39.5;8|Gnarlpine Shaman;7;8;1438;45.5;59.9;8|Razormane Battleguard;9;10;1411;42.9;41.6;8|Bristleback Shaman;3;4;1412;61.0;78.2;13|Razormane Scout;7;8;1411;44.5;50.6;8",
[4589]="Thunderhead Hippogryph;46;48;1447;16.4;56.2;36|Frayfeather Hippogryph;43;44;1444;55.3;64.8;28|Trained Razorbeak;40;42;1425;17.9;53.2;40|Witherbark Hideskinner;42;43;1425;29.8;61.3;9|Wild Gryphon;40;40;1417;23.9;14.8;43",
[4605]="Galak Windchaser;24;25;1441;44.4;38.4;5|Rot Hide Brute;16;17;1421;66.7;30.3;4|Ravenclaw Slave;11;12;1421;53.0;16.2;4|Writhing Highborne;11;12;1439;42.8;63.4;4|Wailing Highborne;12;13;1439;44.0;62.1;5|Wrathtail Sea Witch;19;20;1440;12.1;30.0;5|Ghoul;14;15;1436;40.5;68.0;7|Undead Excavator;17;18+;1436;42.1;83.0;5",
[5116]="Giant Buzzard;39;41;1418;15.0;61.8;27|Carrion Horror;35;37;1443;51.7;60.5;28|Mesa Buzzard;34;35;1417;36.5;66.3;28|Dread Swoop;32;33;1443;69.1;58.1;12|Bloodfury Slayer;25;26;1442;30.8;68.9;12|Bloodfury Harpy;23;24;1442;29.7;63.6;12|Young Mesa Buzzard;31;32;1417;68.8;49.6;19|Salt Flats Vulture;32;34;1441;83.2;73.3;26|Buzzard;37;39;1418;50.3;60.0;27|Salt Flats Scavenger;30;32;1441;88.2;66.0;25",
[5465]="Webwood Venomfang;7;8;1438;48.5;75.1;64|Forest Lurker;10;11;1432;29.8;47.0;58|Webwood Lurker;5;6;1438;64.1;61.8;55|Mist Creeper;13;14;1421;35.5;11.6;71|Vicious Night Web Spider;9;10;1420;85.7;52.5;38|Cliff Lurker;13;14;1432;67.5;52.4;69|Moss Stalker;12;13;1421;34.2;17.3;69|Forest Spider;5;6;1429;38.8;73.3;54|Mine Spider;8;9;1429;60.0;48.7;65",
[5466]="Clattering Scorpid;5;6;1411;52.6;72.5;72|Armored Scorpid;7;8;1411;40.1;45.3;68",
[5467]="Lost Barrens Kodo;14;15;1413;51.4;42.9;40|Kodo Calf;7;8;1413;34.8;43.8;48|Kodo Matriarch;11;12;1412;46.9;45.9;42|Kodo Bull;10;11;1412;40.1;68.8;49",
[5468]="Lake Frenzy;15;16;1421;71.1;14.4;52|Coastal Frenzy;14;16;1439;33.5;69.3;44|Reef Frenzy;14;15;1421;35.1;50.6;46|Muck Frenzy;14;15;1413;68.4;48.7;49",
[5469]="Foreststrider;14;16;1439;50.5;31.9;45|Foreststrider Fledgling;11;13;1439;42.6;39.7;43|Greater Plainstrider;11;12;1413;52.7;27.1;41|Fleeting Plainstrider;12;13;1413;49.1;32.8;40",
[5470]="Thunderhead;20;21;1413;47.1;63.1;59|Raging Cliff Stormer;18;19;1442;49.1;36.9;60|Cliff Stormer;15;17;1413;30.9;26.8;63",
[5471]="Elder Shadowhorn Stag;26;27;1440;57.9;38.9;53|Wild Buck;18;19;1440;20.5;33.0;51|Mosshoof Runner;45;47;1447;20.5;56.5;48|Mosshoof Courser;52;53;1447;49.6;80.8;46|Antlered Courser;22;23;1442;44.4;25.4;35|Great Courser;24;25;1442;40.0;12.2;36",
[5498]="Theramore Marine;15;16;1413;62.7;56.9;2|Southsea Cutthroat;14;15;1413;61.3;49.3;2|Cannoneer Smythe;19;19;1445;53.4;5.2;2",
[5500]="Cranky Benj;32;32;1416;14.2;54.2;2",
[5503]="Clattering Crawler;19;20;1440;12.9;30.7;4|Spined Crawler;20;21;1440;9.9;16.3;4|Raging Reef Crawler;20;21;1439;55.3;17.1;4|Tide Crawler;12;14;1439;41.6;25.3;3|Vile Fin Shredder;12;13;1421;62.3;13.9;2|Shore Crawler;17;18;1436;30.6;83.0;3|Murloc Netter;14;15;1436;34.7;18.4;2|Murloc Tidecaller;19;20;1433;54.4;55.7;3|Murloc Shorestriker;16;17;1433;48.8;70.1;2",
[5504]="Snapjaw;30;31;1421;75.3;39.1;2|Bluegill Warrior;24;25;1437;14.0;32.8;3|Bluegill Muckdweller;23;24;1437;20.1;36.3;2|Daggerspine Shorestalker;28;29;1424;64.0;82.1;2|Deep Sea Threshadon;23;25;1439;59.1;4.4;4|Daggerspine Screamer;29;30;1424;66.7;80.4;2|Lake Thresher;25;25+;1433;42.4;64.4;2",
[5635]="Legion Hound;29;30;1440;78.9;84.7;13|Pesterhide Snarler;28;29;1441;64.8;52.8;12|Pesterhide Hyena;26;27;1441;34.9;51.7;10|Highland Razormaw;27;28;1437;68.4;33.1;9|Felslayer;22;23;1440;25.2;61.0;9|Crag Stalker;25;26;1413;44.5;97.4;8|Hecklefang Stalker;22;23;1413;45.1;77.4;8|Young Black Ravager;23;24;1431;51.2;64.1;8|Elder Razormaw;29;29;1437;69.3;32.9;9|Starving Dire Wolf;19;20;1431;31.5;24.4;6",
[5637]="Swamp Jaguar;36;37;1435;40.1;41.0;13|Shadowmaw Panther;37;38;1434;38.7;38.6;8|Ridge Huntress;38;39;1418;34.8;51.2;8|Darkfang Creeper;38;39;1445;40.5;53.4;7|Stranglethorn Tigress;37;38;1434;38.7;38.6;7|Hulking Gritjaw Basilisk;35;36;1443;57.3;48.9;6|Deathstrike Tarantula;40;41;1435;59.6;65.9;6|Young Murk Thresher;39;41;1445;51.3;39.1;6|Groddoc Ape;42;43;1444;57.8;60.3;7|Bloodfen Lashtail;40;41;1413;54.4;88.2;6",
[5784]="Greymist Tidehunter;19;20;1439;31.5;87.9;19|Murloc Tidehunter;18;19;1436;27.8;74.5;19|Bluegill Murloc;20;21;1437;15.8;40.8;20|Vile Fin Lakestalker;18;19;1421;70.6;19.4;18|Bluegill Muckdweller;23;24;1437;20.1;36.3;23|Murloc Hunter;16;17;1436;26.9;54.2;17|Greymist Oracle;18;19;1439;31.5;87.9;16|Vile Fin Tidecaller;17;18;1421;78.4;32.6;16|Murloc Flesheater;18;19;1433;42.5;50.5;17|Murloc Scout;19;20;1433;40.1;48.2;19",
[5785]="Mirefin Warrior;37;38;1445;64.4;29.1;12|Mirefin Oracle;37;38;1445;59.9;10.0;12|Murkgill Hunter;35;36;1434;35.6;24.2;10|Murkgill Warrior;35;36;1434;34.3;24.2;10|Torn Fin Tidehunter;31;32;1424;41.1;67.9;6|Torn Fin Coastrunner;29;30;1424;29.8;72.8;4",
[6471]="Deviate Creeper;15;16+;1413;45.9;35.6;2|Deviate Coiler;15;16+;1413;46.1;35.3;2",
[6530]="Diseased Flayer;58;59;1423;68.1;38.9;39|Slavering Ghoul;50;52;1422;49.9;80.6;39|Cannibal Ghoul;54;55;1423;31.0;26.6;38|Zanzil Zombie;43;44;1434;38.7;56.7;39|Freezing Ghoul;55;56;1422;53.3;68.0;39|Brain Eater;28;29;1431;24.6;30.6;35|Zanzil Hunter;43;44;1434;38.7;56.7;20|Fetid Corpse;29;30;1431;78.7;36.1;36|Ravenclaw Drudger;19;20;1421;60.3;74.0;18",
[6889]="Fleshripper;13;14;1436;39.0;62.3;63|Strigid Screecher;7;8;1438;39.7;53.7;59|Mountain Buzzard;15;16;1432;75.9;72.3;71|Strigid Owl;5;6;1438;54.3;60.3;58|Young Fleshripper;10;11;1436;54.2;39.8;56|Swoop;7;9;1412;50.3;46.8;55|Moonkin;12;13;1439;43.0;49.3;56|Dire Condor;18;19;1433;59.8;76.1;67|Taloned Swoop;8;10;1412;52.0;35.3;60|Raging Moonkin;12;14;1439;45.2;49.3;56",
[7067]="Rock Elemental;39;40;1418;40.4;78.2;11|Elemental Slave;33;34;1416;22.4;58.6;8|Lesser Rock Elemental;37;39;1418;18.9;45.8;10|Rumbling Exile;38;39;1417;36.6;60.8;11|Desert Rumbler;56;58;1451;22.7;14.5;5|Thundering Boulderkin;28;29;1444;91.5;48.7;6|Greater Obsidian Elemental;55;57;1428;44.1;43.6;5|Obsidian Elemental;51;53;1428;76.6;38.3;4|Land Rager;45;47;1446;50.6;51.7;5|Ground Pounder;41;43;1446;51.0;32.3;6",
[7068]="Scorching Elemental;53;54;1449;50.4;48.1;7|Living Blaze;54;55;1449;50.4;48.1;7|Magma Elemental;46;48;1427;52.2;50.4;8|Burning Exile;38;39;1417;24.5;32.7;12|Entropic Beast;51;52;1448;41.6;41.4;7|Flamekin Rager;54;56;1428;36.0;63.2;2|Blazing Elemental;45;47;1427;57.6;46.7;9|Entropic Horror;53;54;1448;40.3;41.2;8|Burning Destroyer;26;27;1442;33.2;74.9;6|Rogue Flame Spirit;23;24;1442;35.1;53.1;3",
[7069]="Whirlwind Stormwalker;35;37;1443;41.1;51.0;84|Whirlwind Ripper;32;34;1443;47.8;34.5;79|Swirling Vortex;33;34;1441;71.6;90.5;80|Dust Stormer;55;57;1451;19.7;27.0;11|Thundering Exile;38;39;1417;50.5;53.4;14|Gusting Vortex;43;45;1446;43.0;46.6;16|Dust Devil;18;19;1436;38.2;62.3;4|Cyclone Warrior;57;59;1451;45.0;62.2;10|Living Storm;47;49;1446;30.4;77.6;22",
[7070]="Lesser Water Elemental;36;37;1434;21.5;24.6;14|Sea Elemental;48;49;1444;39.7;36.9;10|Sea Spray;47;48;1444;46.4;55.8;8|Cresting Exile;38;39;1417;65.3;31.3;13|Boiling Elemental;27;28;1441;36.0;35.8;10|Scalding Elemental;28;29;1441;37.5;37.7;11|Plague Ravager;55;56;1423;54.0;70.1;10|Muck Splash;47;49;1427;17.2;38.4;11|Befouled Water Elemental;23;25;1440;48.3;72.8;3|Toxic Horror;53;54;1448;49.7;27.4;6",
[7072]="Daggerspine Raider;38;39;1417;22.6;87.1;89|Slitherblade Myrmidon;34;35;1443;31.4;17.7;8|Slitherblade Sea Witch;35;36;1443;30.7;11.0;9|Daggerspine Siren;31;32;1424;57.2;68.3;7|Daggerspine Shorestalker;28;29;1424;64.0;82.1;6|Daggerspine Sorceress;39;40;1417;21.9;89.9;9",
[7075]="Desert Rumbler;56;58;1451;22.7;14.5;5|Greater Obsidian Elemental;55;57;1428;44.1;43.6;5|Obsidian Elemental;51;53;1428;76.6;38.3;5|Land Rager;45;47;1446;50.6;51.7;3|Thundering Invader;55;57;1447;82.0;22.4;5|Desert Rager;58;59;1451;24.2;90.0;4|Ground Pounder;41;43;1446;51.0;32.3;3|Infernal Sentry;52;53+;1448;44.5;41.3;5",
[7076]="Desert Rumbler;56;58;1451;22.7;14.5;2|Greater Obsidian Elemental;55;57;1428;44.1;43.6;4|Obsidian Elemental;51;53;1428;76.6;38.3;2|Stone Guardian;60;61+;1449;52.9;37.5;5|Desert Rager;58;59;1451;24.2;90.0;3|Thundering Invader;55;57;1447;82.0;22.4;2|Infernal Sentry;52;53+;1448;44.5;41.3;2",
[7077]="Scorching Elemental;53;54;1449;50.4;48.1;7|Living Blaze;54;55;1449;50.4;48.1;7|Entropic Beast;51;52;1448;41.6;41.4;8|Magma Elemental;46;48;1427;52.2;50.4;5|Inferno Elemental;47;49;1427;39.8;58.3;7|Entropic Horror;53;54;1448;40.3;41.2;7",
[7078]="Scorching Elemental;53;54;1449;50.4;48.1;3|Living Blaze;54;55;1449;50.4;48.1;3|Entropic Beast;51;52;1448;41.6;41.4;2|Entropic Horror;53;54;1448;40.3;41.2;3",
[7079]="Sea Spray;47;48;1444;46.4;55.8;8|Sea Elemental;48;49;1444;39.7;36.9;8|Muck Splash;47;49;1427;17.2;38.4;16|Toxic Horror;53;54;1448;49.7;27.4;10|Plague Ravager;55;56;1423;54.0;70.1;8|Blighted Surge;54;55;1423;53.1;71.3;8|Watery Invader;56;58;1452;52.3;42.8;9",
[7080]="Toxic Horror;53;54;1448;49.7;27.4;7|Plague Ravager;55;56;1423;54.0;70.1;3|Blighted Horror;56;57;1423;43.3;42.1;6|Watery Invader;56;58;1452;52.3;42.8;5",
[7081]="Gusting Vortex;43;45;1446;43.0;46.6;84|Dust Stormer;55;57;1451;19.7;27.0;11|Living Storm;47;49;1446;30.4;77.6;67|Cyclone Warrior;57;59;1451;45.0;62.2;11",
[7082]="Dust Stormer;55;57;1451;19.7;27.0;7|Cyclone Warrior;57;59;1451;45.0;62.2;11",
[7191]="7:XT;41;41;1418;24.0;52.6;18|Venture Co. Shredder;37;37;1434;44.0;22.8;6",
[7909]="Torn Fin Oracle;30;31;1424;40.7;69.2;45|Torn Fin Tidehunter;31;32;1424;41.1;67.9;35|Shadowhide Darkweaver;25;26;1433;80.0;49.8;2|Doomguard Commander;61;61+;1419;43.1;77.2;7|Jademir Tree Warder;60;60+;1444;51.8;12.0;3|Dreadlord;62;62+;1419;39.2;73.7;5|Summoned Guardian;38;38+;1417;18.2;68.5;3",
[7910]="Doomguard Commander;61;61+;1419;43.1;77.2;7|Manahound;60;60+;1419;39.7;71.5;5|Living Storm;47;49;1446;30.4;77.6;6",
[7912]="Magram Mauler;35;36;1443;69.7;78.4;97|Desert Rumbler;56;58;1451;22.7;14.5;32|Greater Rock Elemental;42;44;1418;5.6;80.1;30|Rock Elemental;39;40;1418;40.4;78.2;27|Heavy War Golem;47;49;1427;37.2;45.2;30|War Reaver;53;55;1428;58.3;38.3;29|Lesser Infernal;36;37;1443;51.4;75.6;27|Rumbling Exile;38;39;1417;36.6;60.8;27|Cliff Thunderer;53;54+;1447;57.7;85.5;29|Cliff Walker;52;53+;1447;51.5;79.6;31",
[7972]="Cannibal Ghoul;54;55;1423;31.0;26.6;6|Stitched Horror;57;58;1423;27.9;21.2;6|Haunting Vision;57;58;1422;62.8;61.2;6|Anguished Highborne;55;56;1452;51.9;44.9;6|Searing Ghoul;55;56;1422;44.6;68.7;6|Suffering Highborne;54;55;1452;51.9;44.9;5|Unseen;49;51;1431;18.1;57.9;5|Highborne Lichling;46;47;1447;16.6;71.7;4|Highborne Apparition;45;46;1447;16.6;71.7;3|Zanzil Hunter;43;44;1434;38.7;56.7;3",
[8146]="Putrid Gargoyle;54;56;1423;50.2;51.3;10|Noxious Plaguebat;54;56;1423;42.0;53.9;9|Shardtooth Bear;53;54;1452;44.6;37.9;8|Thunderhead Stagwing;48;50;1447;43.1;36.6;7|Frenzied Pterrordax;52;54;1449;23.7;59.9;7|Shardtooth Mauler;55;56;1452;58.2;43.8;7|Glasshide Petrifier;48;49;1446;33.8;70.5;7|Angerclaw Grizzly;51;52;1448;53.9;15.4;7|Diseased Grizzly;55;56;1422;61.9;51.8;7|Ravasaur Runner;49;50;1449;62.7;76.3;7",
[8150]="Elemental Slave;33;34;1416;22.4;58.6;22|Rock Elemental;39;40;1418;40.4;78.2;22|Greater Rock Elemental;42;44;1418;5.6;80.1;21|Desert Rumbler;56;58;1451;22.7;14.5;21|Heavy War Golem;47;49;1427;37.2;45.2;20|War Reaver;53;55;1428;58.3;38.3;20|Rumbling Exile;38;39;1417;36.6;60.8;23|Cliff Thunderer;53;54+;1447;57.7;85.5;21|Greater Obsidian Elemental;55;57;1428;44.1;43.6;23|Cliff Walker;52;53+;1447;51.5;79.6;18",
[8151]="Skullsplitter Mystic;39;40;1434;46.0;37.9;10|Skullsplitter Axe Thrower;39;40;1434;46.0;37.9;10|Vilebranch Scalper;46;47;1425;70.4;47.3;10|Vilebranch Soothsayer;46;47;1425;49.2;68.3;10|Sandfury Firecaller;43;44+;1446;37.7;25.5;11|Sandfury Hideskinner;42;43+;1446;37.7;25.5;10|Witherbark Berserker;36;37+;1417;24.3;66.2;11",
[8152]="Zanzil Witch Doctor;44;44;1434;38.7;56.7;10|Vilebranch Aman'zasi Guard;50;51+;1417;81.3;20.5;9|Vilebranch Blood Drinker;49;50+;1425;62.9;78.2;9|Vilebranch Shadow Hunter;48;49+;1425;63.7;73.7;10|Mummified Atal'ai;46;47+;1435;78.6;41.7;9|Enthralled Atal'ai;45;46+;1435;76.9;49.1;9|Vile Priestess Hexx;51;51+;1417;83.3;17.0;9",
[8167]="Steeljaw Snapper;42;43;1446;68.8;39.1;21|Saltwater Snapjaw;49;50;1425;81.5;60.5;17|Surf Glider;48;50;1446;67.5;59.6;15|Coralshell Lurker;53;54;1447;88.8;31.6;11|Coralshell Tortoise;50;52;1447;85.4;13.5;12",
[8168]="Black Slayer;46;48;1419;53.6;39.1;81|Spiteflayer;52;52;1419;60.8;35.2;79",
[8766]="Dalaran Brewmaster;15;16;1421;62.6;65.1;100|Wailing Spectre;58;60;1430;54.5;79.6;4|Makrinni Razorclaw;54;55;1447;64.6;71.9;4|Flamekin Torcher;54;56;1428;36.0;63.2;3|Shatterspear Troll;52;58;1439;68.1;23.6;3|Frostwolf Battleguard;61;61+;1416;65.5;54.8;8|Verdantine Boughguard;62;62+;1425;66.4;28.2;8|Dark Adept;58;59;1423;33.7;42.6;3|Ragged Owlbeast;53;55;1452;44.8;38.3;3|Blood Elf Surveyor;51;52;1447;58.3;31.0;3",
[9060]="7:XT;41;41;1418;24.0;52.6;3",
[9061]="7:XT;41;41;1418;24.0;52.6;2",
[9260]="Southsea Freebooter;44;45;1446;71.5;48.1;7|Southsea Pirate;44;45;1446;71.5;48.1;7|Bloodsail Sea Dog;44;45;1434;30.6;90.3;7|Bloodsail Elder Magus;44;45;1434;30.6;90.4;7",
[10285]="Carrion Lurker;52;53;1422;46.5;42.5;19|Plague Lurker;54;55;1422;58.8;50.5;18|Crypt Slayer;58;59;1423;33.7;42.6;18|Sand Skitterer;55;56;1451;58.5;27.7;17|Rock Stalker;57;58;1451;41.4;83.4;17|Crypt Horror;57;58;1423;8.9;28.0;18|Searing Lava Spider;45;47;1427;53.4;70.4;13|Deathstrike Tarantula;40;41;1435;59.6;65.9;10|Giant Darkfang Spider;40;41;1445;52.6;62.0;10|Witherbark Broodguard;44;45;1425;33.3;69.3;12",
[10286]="Bloodpetal Flayer;51;52;1449;50.0;65.1;13|Bloodpetal Trapper;52;53;1449;35.5;38.3;13|Warpwood Shredder;53;54;1448;57.2;21.0;10|Warpwood Moss Flayer;52;53;1448;57.2;21.0;10|Rotting Behemoth;55;56;1422;62.5;37.5;11|Tangled Horror;40;41;1435;11.4;34.7;5|Thistleshrub Rootshaper;49;50;1446;29.5;67.6;9|Thistleshrub Dew Collector;47;48;1446;28.4;68.7;8|Swampwalker;38;39;1435;16.9;38.8;3|Wandering Forest Walker;44;46;1444;57.4;73.3;6",
[10308]="Strashaz Serpent Guard;59;61+;1445;76.3;19.5;5",
[10505]="7:XT;41;41;1418;24.0;52.6;9|Clunk;48;48+;1427;34.7;51.9;6",
[10561]="7:XT;41;41;1418;24.0;52.6;12|Clunk;48;48+;1427;34.7;51.9;4",
[11754]="Anvilrage Overseer;48;49+;1427;29.8;89.8;3|Anvilrage Warden;49;50+;1427;27.1;84.7;3",
[12037]="Scorpid Hunter;40;41;1446;52.9;30.9;49|Stonelash Flayer;57;58;1451;41.4;83.4;49|Scorpid Dunestalker;46;47;1446;34.7;58.0;49|Stonelash Pincer;56;56;1451;39.4;60.8;49|Scorpok Stinger;50;51;1419;46.7;20.9;48|Scorpid Reaver;31;32;1441;73.9;55.1;46|Dread Flyer;36;37;1443;58.5;50.9;44|Drywallow Crocolisk;35;36;1445;41.4;21.4;43|Starving Snickerfang;45;46;1419;46.7;20.9;43|Scorpashi Lasher;34;35;1443;68.8;59.1;49",
[12184]="Bloodfen Scytheclaw;37;38;1445;40.2;52.4;53|Bloodfen Raptor;35;36;1445;47.5;17.6;51|Bloodfen Lashtail;40;41;1413;54.4;88.2;50|Ravasaur;48;49;1449;62.7;76.3;49|Jungle Stalker;40;41;1434;28.0;47.2;48|Venomhide Ravasaur;50;51;1449;67.5;50.5;48|Lashtail Raptor;35;36;1434;35.6;26.3;40|Highland Thrasher;33;34;1417;41.2;35.3;38|Highland Strider;30;31;1417;64.3;40.9;37",
[12202]="Stranglethorn Tigress;37;38;1434;38.7;38.6;60|Ridge Huntress;38;39;1418;34.8;51.2;59|Ridge Stalker;36;37;1418;36.1;43.3;63|Young Stranglethorn Tiger;30;31;1434;35.6;12.3;59|Frostsaber Stalker;59;60;1452;52.7;15.8;46|Frostsaber Huntress;58;59;1452;49.3;12.3;46",
[12203]="Longtooth Runner;40;41;1444;28.2;48.6;54|Feral Crag Coyote;37;38;1418;57.9;59.9;54|Silvermane Wolf;43;44;1425;33.7;53.6;52|Crag Coyote;35;36;1418;48.9;42.4;55|Frenzied Plaguehound;57;58;1423;42.7;32.0;51|Diseased Wolf;53;54;1422;47.4;43.7;51|Longtooth Howler;43;44;1444;55.4;49.1;51|Plaguehound Runt;53;54;1423;14.7;66.2;50|Silvermane Stalker;47;48;1425;69.8;56.4;50|Felpaw Scavenger;49;50;1448;49.6;33.6;48",
[12204]="Dying Kodo;35;36;1443;51.4;59.0;55|Aged Kodo;34;35;1443;50.8;61.2;40",
[12205]="Plague Lurker;54;55;1422;58.8;50.5;50|Carrion Lurker;52;53;1422;46.5;42.5;49|Deathstrike Tarantula;40;41;1435;59.6;65.9;47|Sand Skitterer;55;56;1451;58.5;27.7;46|Greater Lava Spider;47;49;1427;24.9;76.7;53|Searing Lava Spider;45;47;1427;53.4;70.4;53|Timberweb Recluse;47;48;1447;30.7;49.2;57|Rock Stalker;57;58;1451;41.4;83.4;45|Giant Darkfang Spider;40;41;1445;52.6;62.0;48|Darkfang Creeper;38;39;1445;40.5;53.4;42",
[12206]="Southern Sand Crawler;40;41;1434;29.9;87.3;36|Monstrous Crawler;43;44;1435;93.4;35.7;38|Silt Crawler;40;41;1435;81.8;9.6;33",
[12207]="Winterspring Owl;54;56;1452;62.6;33.0;45|Winterspring Screecher;57;59;1452;60.3;58.8;43|Fire Roc;43;45;1446;48.2;41.3;36|Primitive Owlbeast;44;45;1425;41.6;56.8;32|Ironbeak Hunter;50;51;1448;38.5;55.1;47|Vicious Owlbeast;42;43;1425;26.2;63.9;30|Searing Roc;47;49;1446;39.6;64.6;41|Ironbeak Owl;48;49;1448;49.0;81.5;45|Black Slayer;46;48;1419;53.6;39.1;35|Sky Shadow;55;56;1430;40.9;41.3;39",
[12208]="Diseased Wolf;53;54;1422;47.4;43.7;51|Plaguehound Runt;53;54;1423;14.7;66.2;50|Frenzied Plaguehound;57;58;1423;42.7;32.0;50|Silvermane Stalker;47;48;1425;69.8;56.4;47|Felpaw Scavenger;49;50;1448;49.6;33.6;45|Felpaw Wolf;47;48;1448;49.7;82.1;44|Longtooth Howler;43;44;1444;55.4;49.1;44|Rabid Longtooth;47;48;1444;41.7;20.4;48|Silvermane Wolf;43;44;1425;33.7;53.6;42|Rabid Blisterpaw;47;48;1446;34.7;64.6;40",
[12223]="Vampiric Duskbat;8;9;1420;44.9;63.2;40|Greater Duskbat;6;7;1420;45.8;54.4;39",
[12662]="Felguard Elite;61;61+;1419;38.9;59.0;17|Legashi Hellcaller;52;53;1447;62.6;23.4;6|Jadefire Betrayer;52;53;1448;42.2;18.7;5|Jadefire Trickster;52;53;1448;42.2;18.7;5|Legashi Rogue;51;53;1447;62.6;23.4;4|Hederine Initiate;59;60+;1452;55.5;84.2;14|Hederine Slayer;59;60+;1452;60.4;83.2;13|Doomguard Commander;61;61+;1419;43.1;77.2;7|Xavathras;54;54;1439;48.1;86.4;7|Xavaric;55;55;1439;54.1;47.0;6",
[12803]="Warpwood Shredder;53;54;1448;57.2;21.0;2|Tar Lurker;52;54;1449;47.3;20.9;2|Rotting Behemoth;55;56;1422;62.5;37.5;2",
[12804]="Mossflayer Shadowhunter;58;59;1423;62.7;11.5;5|Mossflayer Scout;57;58;1423;60.0;14.3;5|Gurubashi Warrior;54;55+;1434;51.7;18.6;4|Hakkari Priest;54;55+;1434;51.6;18.4;4",
[12808]="Scourge Champion;59;60;1423;28.9;50.2;2|Scourge Warder;55;56;1423;53.3;61.9;2|Skeletal Warlord;56;57+;1422;45.5;69.5;2|Araj the Summoner;61;61+;1422;45.6;69.3;3",
[12809]="Stone Guardian;60;61+;1449;52.9;37.5;19",
[13444]="Emeraldon Oracle;61;61+;1440;95.0;39.8;4|Frostwolf Battleguard;61;61+;1416;65.5;54.8;2|Doomguard Commander;61;61+;1419;43.1;77.2;3|Quel'Lithien Protector;60;60;1423;45.3;12.8;2|Slaughterhouse Protector;58;58+;1423;27.4;23.7;2",
[14227]="Plague Lurker;54;55;1422;58.8;50.5;14|Sand Skitterer;55;56;1451;58.5;27.7;13|Rock Stalker;57;58;1451;41.4;83.4;13|Carrion Lurker;52;53;1422;46.5;42.5;12|Greater Lava Spider;47;49;1427;24.9;76.7;9|Searing Lava Spider;45;47;1427;53.4;70.4;7|Timberweb Recluse;47;48;1447;30.7;49.2;7",
[15420]="Winterspring Screecher;57;59;1452;60.3;58.8;63|Thunderhead Consort;52;54;1447;73.1;28.8;57|Winterspring Owl;54;56;1452;62.6;33.0;57|Thunderhead Skystormer;50;52;1447;57.1;19.3;50|Ironbeak Hunter;50;51;1448;38.5;55.1;44|Ironbeak Screecher;52;53;1448;53.8;16.2;50|Sky Shadow;55;56;1430;40.9;41.3;50|Carrion Vulture;50;52;1422;32.3;62.4;38",
[15564]="Larion;51;51;1449;45.5;8.7;10",
[17056]="Foreststrider Fledgling;11;13;1439;42.6;39.7;42|Greater Plainstrider;11;12;1413;52.7;27.1;41|Fleeting Plainstrider;12;13;1413;49.1;32.8;40|Elder Cloud Serpent;27;29;1441;54.6;48.7;52|Foreststrider;14;16;1439;50.5;31.9;34|Fleshripper;13;14;1436;39.0;62.3;31|Young Fleshripper;10;11;1436;54.2;39.8;30|Windfury Matriarch;10;11;1412;32.4;33.8;30|Bloodfury Ambusher;23;24;1442;29.7;63.6;29|Bloodfury Harpy;23;24;1442;29.7;63.6;29",
[18512]="Carrion Devourer;56;57;1423;55.9;25.6;8|Carrion Grub;54;55;1423;48.1;46.9;5",
[19441]="Stonelash Flayer;57;58;1451;41.4;83.4;4|Stonelash Pincer;56;56;1451;39.4;60.8;4|Crypt Slayer;58;59;1423;33.7;42.6;3|Crypt Horror;57;58;1423;8.9;28.0;3|Firetail Scorpid;56;57;1428;27.8;57.8;4|Deathlash Scorpid;54;55;1428;65.0;60.9;2",
[20424]="Dredge Striker;55;56;1451;55.9;17.7;39|Dredge Crusher;57;58;1451;32.8;41.1;39",
}
-- Vendors that sell it: name;side;map;x;y
FF.matVendors = {
[159]="Brog Hamfist;A;1429;43.8;66.0|Mabel Solaj;A;1431;73.8;45.6|Quartermaster Lewis;A;1436;56.8;47.2|Corporal Bluth;A;1434;38.0;3.0|Lindsay Ashlock;A;1433;23.4;47.4|Adlin Pridedrift;A;1426;30.0;71.4|Thultash;H;1435;46.5;54.3|Uthok;H;1434;31.6;28.0|Thurman Mullby;A;1453;64.4;72.0|Neal Allen;A;1437;10.8;56.8|Yanni Stoutheart;A;1432;34.8;48.4|Natheril Raincaller;A;1452;51.4;30.8|Joshua Kien;H;1420;32.2;65.4|Edwin Harly;H;1421;44.1;39.7|Innkeeper Anderson;A;1424;51.2;58.9|Innkeeper Shay;H;1424;62.6;19.0|Kelsey Yance;-;1434;28.2;74.4|Malygen;A;1448;62.2;25.6|Bale;H;1448;34.8;53.2|Vikki Lonsav;A;1417;46.4;47.4|Graud;H;1417;74.0;32.4|Grawl;H;1418;3.0;46.0|Naal Mistrunner;H;1456;51.0;52.5|Kawnie Softbreeze;H;1412;44.8;77.0",
[929]="Charys Yserian;A;1453;44.8;86.2|Dewin Shimmerdawn;A;1437;8.0;56.3|Bliztik;-;1431;18.0;54.4|Deneb Walker;A;1417;27.0;58.8|Wallace the Blind;-;1421;46.4;86.4|Harklan Moongrove;A;1440;50.8;67.0|Jeeda;H;1442;47.6;61.6|Montarr;H;1441;45.2;50.6|Kixxle;-;1437;50.2;37.7|Balai Lok'Wein;H;1445;36.4;30.4",
[1179]="Mabel Solaj;A;1431;73.8;45.6|Joshua Maclure;A;1429;42.4;89.4|Quartermaster Lewis;A;1436;56.8;47.2|Corporal Bluth;A;1434;38.0;3.0|Lindsay Ashlock;A;1433;23.4;47.4|Thultash;H;1435;46.5;54.3|Kazan Mogosh;A;1426;68.6;54.6|Thurman Mullby;A;1453;64.4;72.0|Neal Allen;A;1437;10.8;56.8|Yanni Stoutheart;A;1432;34.8;48.4|Edwin Harly;H;1421;44.1;39.7|Lyranne Feathersong;A;1452;52.0;29.2|Innkeeper Anderson;A;1424;51.2;58.9|Innkeeper Shay;H;1424;62.6;19.0|Malygen;A;1448;62.2;25.6|Bale;H;1448;34.8;53.2|Nixxrax Fillamug;-;1434;40.8;73.6|Gabrielle Chase;A;1428;84.2;67.8|Trak'gen;H;1454;48.0;80.2|Denni'ka;H;1442;73.6;95.4|Barg;H;1413;51.6;30.0|Jazzik;-;1413;61.8;38.8|Bernie Heisten;A;1419;63.5;17.0|Kurll;H;1447;21.8;52.1",
[1205]="Mabel Solaj;A;1431;73.8;45.6|Joshua Maclure;A;1429;42.4;89.4|Corporal Bluth;A;1434;38.0;3.0|Lindsay Ashlock;A;1433;23.4;47.4|Thultash;H;1435;46.5;54.3|Uthok;H;1434;31.6;28.0|Kazan Mogosh;A;1426;68.6;54.6|Thurman Mullby;A;1453;64.4;72.0|Neal Allen;A;1437;10.8;56.8|Natheril Raincaller;A;1452;51.4;30.8|Innkeeper Anderson;A;1424;51.2;58.9|Innkeeper Shay;H;1424;62.6;19.0|Malygen;A;1448;62.2;25.6|Bale;H;1448;34.8;53.2|Vikki Lonsav;A;1417;46.4;47.4|Graud;H;1417;74.0;32.4|Nixxrax Fillamug;-;1434;40.8;73.6|Grawl;H;1418;3.0;46.0|Gabrielle Chase;A;1428;84.2;67.8|Trak'gen;H;1454;48.0;80.2|Denni'ka;H;1442;73.6;95.4|Jazzik;-;1413;61.8;38.8|Bernie Heisten;A;1419;63.5;17.0|Kurll;H;1447;21.8;52.1",
[1645]="Joshua Maclure;A;1429;42.4;89.4|Barkeep Hann;A;1431;73.8;44.2|Corporal Bluth;A;1434;38.0;3.0|Thultash;H;1435;46.5;54.3|Uthok;H;1434;31.6;28.0|Kazan Mogosh;A;1426;68.6;54.6|Thurman Mullby;A;1453;64.4;72.0|Innkeeper Helbrek;A;1437;10.7;61.0|Natheril Raincaller;A;1452;51.4;30.8|Innkeeper Anderson;A;1424;51.2;58.9|Innkeeper Shay;H;1424;62.6;19.0|Malygen;A;1448;62.2;25.6|Bale;H;1448;34.8;53.2|Vikki Lonsav;A;1417;46.4;47.4|Graud;H;1417;74.0;32.4|Nixxrax Fillamug;-;1434;40.8;73.6|Grawl;H;1418;3.0;46.0|Gretchen Vogel;A;1433;22.8;44.3|Gabrielle Chase;A;1428;84.2;67.8|Trak'gen;H;1454;48.0;80.2|Denni'ka;H;1442;73.6;95.4|Bernie Heisten;A;1419;63.5;17.0|Kurll;H;1447;21.8;52.1|Laer Stepperunner;H;1441;21.1;31.9",
[1708]="Joshua Maclure;A;1429;42.4;89.4|Barkeep Hann;A;1431;73.8;44.2|Corporal Bluth;A;1434;38.0;3.0|Thultash;H;1435;46.5;54.3|Uthok;H;1434;31.6;28.0|Kazan Mogosh;A;1426;68.6;54.6|Thurman Mullby;A;1453;64.4;72.0|Innkeeper Helbrek;A;1437;10.7;61.0|Natheril Raincaller;A;1452;51.4;30.8|Innkeeper Anderson;A;1424;51.2;58.9|Innkeeper Shay;H;1424;62.6;19.0|Malygen;A;1448;62.2;25.6|Bale;H;1448;34.8;53.2|Vikki Lonsav;A;1417;46.4;47.4|Graud;H;1417;74.0;32.4|Nixxrax Fillamug;-;1434;40.8;73.6|Grawl;H;1418;3.0;46.0|Gretchen Vogel;A;1433;22.8;44.3|Gabrielle Chase;A;1428;84.2;67.8|Trak'gen;H;1454;48.0;80.2|Denni'ka;H;1442;73.6;95.4|Bernie Heisten;A;1419;63.5;17.0|Kurll;H;1447;21.8;52.1|Laer Stepperunner;H;1441;21.1;31.9",
[2289]="Super-Seller 680;-;1443;40.6;79.2|Professor Thaddeus Paleo;-;1429;41.3;70.1",
[2319]="Lhara;-;1429;41.2;69.9",
[2320]="Tharynn Bouden;A;1429;41.8;67.0|Amy Davenport;A;1433;24.0;47.3|Gina MacGregor;A;1436;57.6;53.8|Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Jennabink Powerseam;A;1437;8.1;55.8|Drac Roughcut;A;1432;35.6;49.1|Golorn Frostbeard;A;1426;46.8;53.7|Abigail Shiel;H;1420;61.0;52.4|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Xizk Goodstitch;-;1434;28.7;76.9|Hammon Karwn;A;1417;46.5;47.4|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Wunna Darkmane;H;1412;46.2;58.2|Captured Servant of Azora;-;1433;69.4;79.5|Flakk;H;1411;53.0;42.0|Borya;H;1454;63.0;51.2|Tari'qa;H;1413;51.6;30.0|Ranik;-;1413;61.9;38.7|Andrew Hilbert;H;1421;43.2;40.6",
[2321]="Amy Davenport;A;1433;24.0;47.3|Gina MacGregor;A;1436;57.6;53.8|Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Jennabink Powerseam;A;1437;8.1;55.8|Drac Roughcut;A;1432;35.6;49.1|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Xizk Goodstitch;-;1434;28.7;76.9|Hammon Karwn;A;1417;46.5;47.4|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Captured Servant of Azora;-;1433;69.4;79.5|Borya;H;1454;63.0;51.2|Tari'qa;H;1413;51.6;30.0|Ranik;-;1413;61.9;38.7|Andrew Hilbert;H;1421;43.2;40.6|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6|Daniel Bartlett;H;1458;64.0;37.4",
[2324]="Tharynn Bouden;A;1429;41.8;67.0|Amy Davenport;A;1433;24.0;47.3|Gina MacGregor;A;1436;57.6;53.8|Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Edna Mullby;A;1453;58.2;60.5|Jennabink Powerseam;A;1437;8.1;55.8|Drac Roughcut;A;1432;35.6;49.1|Golorn Frostbeard;A;1426;46.8;53.7|Abigail Shiel;H;1420;61.0;52.4|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Xizk Goodstitch;-;1434;28.7;76.9|Mahu;H;1456;43.8;45.1|Wunna Darkmane;H;1412;46.2;58.2|Captured Servant of Azora;-;1433;69.4;79.5|Flakk;H;1411;53.0;42.0|Borya;H;1454;63.0;51.2|Tari'qa;H;1413;51.6;30.0|Ranik;-;1413;61.9;38.7|Andrew Hilbert;H;1421;43.2;40.6|Narret Shadowgrove;A;1438;55.3;57.2|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6",
[2325]="Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Jennabink Powerseam;A;1437;8.1;55.8|Rann Flamespinner;A;1432;36.0;46.0|Lohgan Eva;A;1431;75.7;44.7|Mallen Swain;H;1424;62.0;21.0|Xizk Goodstitch;-;1434;28.7;76.9|Clyde Ranthal;A;1433;83.9;70.9|Hammon Karwn;A;1417;46.5;47.4|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Captured Servant of Azora;-;1433;69.4;79.5|Borya;H;1454;63.0;51.2|Wrahk;H;1413;52.2;31.6|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6|Daniel Bartlett;H;1458;64.0;37.4|Helenia Olden;A;1445;66.4;51.4|Bombus Finespindle;A;1455;40.2;33.4|Kalldan Felmoon;-;1413;45.9;35.7|Ghok'kah;H;1445;35.2;30.8",
[2455]="Dawn Brightstar;A;1429;64.9;69.2|Lizzarik;-;1413;52.4;30.6",
[2594]="Joshua Maclure;A;1429;42.4;89.4|Roberto Pupellyverbos;A;1453;59.4;77.2|Innkeeper Helbrek;A;1437;10.7;61.0|Keeg Gibn;A;1426;30.5;46.0|Nixxrax Fillamug;-;1434;40.8;73.6|Innkeeper Firebrew;A;1455;18.2;51.4|Barkeep Morag;H;1454;54.0;67.0|Malgin Barleybrew;A;1413;49.4;84.4",
[2596]="Joshua Maclure;A;1429;42.4;89.4|Roberto Pupellyverbos;A;1453;59.4;77.2|Keeg Gibn;A;1426;30.5;46.0|Nixxrax Fillamug;-;1434;40.8;73.6|Innkeeper Firebrew;A;1455;18.2;51.4|Barkeep Morag;H;1454;54.0;67.0|Malgin Barleybrew;A;1413;49.4;84.4",
[2604]="Tharynn Bouden;A;1429;41.8;67.0|Gina MacGregor;A;1436;57.6;53.8|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Jennabink Powerseam;A;1437;8.1;55.8|Drac Roughcut;A;1432;35.6;49.1|Lohgan Eva;A;1431;75.7;44.7|Golorn Frostbeard;A;1426;46.8;53.7|Abigail Shiel;H;1420;61.0;52.4|Mallen Swain;H;1424;62.0;21.0|Xizk Goodstitch;-;1434;28.7;76.9|Clyde Ranthal;A;1433;83.9;70.9|Hammon Karwn;A;1417;46.5;47.4|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Wunna Darkmane;H;1412;46.2;58.2|Captured Servant of Azora;-;1433;69.4;79.5|Flakk;H;1411;53.0;42.0|Borya;H;1454;63.0;51.2|Tari'qa;H;1413;51.6;30.0|Narret Shadowgrove;A;1438;55.3;57.2|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1",
[2605]="Gina MacGregor;A;1436;57.6;53.8|Edna Mullby;A;1453;58.2;60.5|Jennabink Powerseam;A;1437;8.1;55.8|Drac Roughcut;A;1432;35.6;49.1|Lohgan Eva;A;1431;75.7;44.7|Mallen Swain;H;1424;62.0;21.0|Xizk Goodstitch;-;1434;28.7;76.9|Clyde Ranthal;A;1433;83.9;70.9|Androd Fadran;A;1417;45.1;46.8|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Captured Servant of Azora;-;1433;69.4;79.5|Borya;H;1454;63.0;51.2|Tari'qa;H;1413;51.6;30.0|Lardan;A;1440;34.8;49.8|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6|Daniel Bartlett;H;1458;64.0;37.4|Bombus Finespindle;A;1455;40.2;33.4|Kalldan Felmoon;-;1413;45.9;35.7|Ghok'kah;H;1445;35.2;30.8|Vizzklick;-;1446;51.0;27.3|Brienna Starglow;A;1444;89.0;45.8|Jangdor Swiftstrider;H;1444;74.4;42.8",
[2678]="Tharynn Bouden;A;1429;41.8;67.0|Amy Davenport;A;1433;24.0;47.3|Gina MacGregor;A;1436;57.6;53.8|Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Kersok Prond;A;1437;10.4;60.6|Drac Roughcut;A;1432;35.6;49.1|Golorn Frostbeard;A;1426;46.8;53.7|Abigail Shiel;H;1420;61.0;52.4|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Kelsey Yance;-;1434;28.2;74.4|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Naal Mistrunner;H;1456;51.0;52.5|Wunna Darkmane;H;1412;46.2;58.2|Flakk;H;1411;53.0;42.0|Felika;H;1454;46.5;36.6|Tari'qa;H;1413;51.6;30.0|Ranik;-;1413;61.9;38.7|Andrew Hilbert;H;1421;43.2;40.6|Narret Shadowgrove;A;1438;55.3;57.2",
[2686]="Innkeeper Belm;A;1426;47.4;52.6|Yanni Stoutheart;A;1432;34.8;48.4|Innkeeper Thulfram;A;1425;13.6;41.8",
[2692]="Amy Davenport;A;1433;24.0;47.3|Gina MacGregor;A;1436;57.6;53.8|Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Kersok Prond;A;1437;10.4;60.6|Drac Roughcut;A;1432;35.6;49.1|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Kelsey Yance;-;1434;28.2;74.4|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Naal Mistrunner;H;1456;51.0;52.5|Felika;H;1454;46.5;36.6|Tari'qa;H;1413;51.6;30.0|Ranik;-;1413;61.9;38.7|Andrew Hilbert;H;1421;43.2;40.6|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Ullanna;A;1439;43.8;76.4|Fyldan;A;1457;48.5;21.6|Nyoma;A;1438;57.2;61.2|Ronald Burch;H;1458;62.3;43.1",
[2723]="Joshua Maclure;A;1429;42.4;89.4|Roberto Pupellyverbos;A;1453;59.4;77.2|Keeg Gibn;A;1426;30.5;46.0|Nixxrax Fillamug;-;1434;40.8;73.6|Innkeeper Firebrew;A;1455;18.2;51.4|Barkeep Morag;H;1454;54.0;67.0|Malgin Barleybrew;A;1413;49.4;84.4",
[2880]="Tharynn Bouden;A;1429;41.8;67.0|Karm Ironquill;A;1432;37.1;47.2|Amy Davenport;A;1433;24.0;47.3|Gina MacGregor;A;1436;57.6;53.8|Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Neal Allen;A;1437;10.8;56.8|Thrawn Boltar;A;1426;45.3;51.5|Abigail Shiel;H;1420;61.0;52.4|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Taur Stonehoof;H;1456;39.8;55.6|Wunna Darkmane;H;1412;46.2;58.2|Wuark;H;1411;52.0;41.2|Sumi;H;1454;82.4;23.8|Hraq;H;1413;51.1;29.0|Gagsprocket;-;1413;62.7;36.3",
[2894]="Innkeeper Belm;A;1426;47.4;52.6|Yanni Stoutheart;A;1432;34.8;48.4|Innkeeper Thulfram;A;1425;13.6;41.8",
[2928]="Amy Davenport;A;1433;24.0;47.3|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Samor Festivus;A;1437;10.5;60.2|Sly Garrett;-;1434;28.4;76.8|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Malissa;A;1431;79.4;44.3|Rekkul;H;1454;44.0;58.4|Hula'mahi;H;1413;51.4;30.2|Ranik;-;1413;61.9;38.7|Jaysin Lanyda;A;1424;50.8;59.0|Patrice Dwyer;H;1421;42.9;41.8|Kyrai;A;1457;38.8;35.4|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Daniel Bartlett;H;1458;64.0;37.4|Helenia Olden;A;1445;66.4;51.4|Tynnus Venomsprout;A;1455;53.0;13.7|Gorbold Steelhand;A;1439;38.1;41.2|Smudge Thunderwood;-;1416;86.0;79.6|Vivianna;A;1444;31.2;43.4|Sheendra Tallgrass;H;1444;74.6;42.8",
[2930]="Jasper Fel;A;1453;78.3;59.0|Samor Festivus;A;1437;10.5;60.2|Sly Garrett;-;1434;28.4;76.8|Gerald Crawley;A;1433;25.1;41.1|Malissa;A;1431;79.4;44.3|Rekkul;H;1454;44.0;58.4|Hula'mahi;H;1413;51.4;30.2|Jaysin Lanyda;A;1424;50.8;59.0|Patrice Dwyer;H;1421;42.9;41.8|Kyrai;A;1457;38.8;35.4|Fahran Silentblade;A;1440;36.5;49.5|Ezekiel Graves;H;1458;75.6;51.6|Tynnus Venomsprout;A;1455;53.0;13.7|Smudge Thunderwood;-;1416;86.0;79.6|Khur Hornstriker;-;1451;48.8;37.0",
[3013]="Dawn Brightstar;A;1429;64.9;69.2|Adair Gilroy;A;1453;41.6;65.5|Salazar Bloch;H;1458;77.4;39.3|Professor Thaddeus Paleo;-;1429;41.3;70.1",
[3371]="Tharynn Bouden;A;1429;41.8;67.0|Amy Davenport;A;1433;24.0;47.3|Gina MacGregor;A;1436;57.6;53.8|Gunder Thornbush;A;1431;73.8;45.1|Thultazor;H;1435;45.8;52.8|Nerrist;H;1434;32.6;29.2|Keldric Boucher;A;1453;55.7;65.4|Dewin Shimmerdawn;A;1437;8.0;56.3|Drac Roughcut;A;1432;35.6;49.1|Golorn Frostbeard;A;1426;46.8;53.7|Abigail Shiel;H;1420;61.0;52.4|Nandar Branson;A;1424;50.9;57.1|Christoph Jeffcoat;H;1424;62.2;19.0|Bro'kin;-;1416;38.0;38.0|Bliztik;-;1431;18.0;54.4|Sly Garrett;-;1434;28.4;76.8|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Mani Winterhoof;H;1412;39.9;32.9|Nida Winterhoof;H;1456;49.2;39.6|Flakk;H;1411;53.0;42.0|Rekkul;H;1454;44.0;58.4|Tari'qa;H;1413;51.6;30.0|Ranik;-;1413;61.9;38.7",
[3372]="Amy Davenport;A;1433;24.0;47.3|Antonio Perelli;A;1429;78.1;73.0|Gunder Thornbush;A;1431;73.8;45.1|Thultazor;H;1435;45.8;52.8|Nerrist;H;1434;32.6;29.2|Keldric Boucher;A;1453;55.7;65.4|Dewin Shimmerdawn;A;1437;8.0;56.3|Nandar Branson;A;1424;50.9;57.1|Christoph Jeffcoat;H;1424;62.2;19.0|Bro'kin;-;1416;38.0;38.0|Bliztik;-;1431;18.0;54.4|Sly Garrett;-;1434;28.4;76.8|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Mani Winterhoof;H;1412;39.9;32.9|Nida Winterhoof;H;1456;49.2;39.6|Rekkul;H;1454;44.0;58.4|Hula'mahi;H;1413;51.4;30.2|Ranik;-;1413;61.9;38.7|Selina Weston;H;1420;61.8;50.0|Patrice Dwyer;H;1421;42.9;41.8|Kyrai;A;1457;38.8;35.4|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1",
[3385]="Charys Yserian;A;1453;44.8;86.2|Bliztik;-;1431;18.0;54.4|Deneb Walker;A;1417;27.0;58.8|Harklan Moongrove;A;1440;50.8;67.0|Jeeda;H;1442;47.6;61.6|Balai Lok'Wein;H;1445;36.4;30.4|Professor Thaddeus Paleo;-;1429;41.3;70.1",
[3466]="Karm Ironquill;A;1432;37.1;47.2|Karen Taylor;A;1433;29.9;47.4|Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Neal Allen;A;1437;10.8;56.8|Thrawn Boltar;A;1426;45.3;51.5|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Taur Stonehoof;H;1456;39.8;55.6|Wuark;H;1411;52.0;41.2|Sumi;H;1454;82.4;23.8|Hraq;H;1413;51.1;29.0|Gagsprocket;-;1413;62.7;36.3|Dalaran Miner;A;1421;62.5;62.7|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Mythrin'dir;A;1457;61.0;17.7",
[3713]="Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Kersok Prond;A;1437;10.4;60.6|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Kelsey Yance;-;1434;28.2;74.4|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Naal Mistrunner;H;1456;51.0;52.5|Gloria Femmel;A;1433;21.5;43.4|Felika;H;1454;46.5;36.6|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Fyldan;A;1457;48.5;21.6|Nyoma;A;1438;57.2;61.2|Ronald Burch;H;1458;62.3;43.1|Jandia;H;1441;46.0;51.6|Helenia Olden;A;1445;66.4;51.4|Fillius Fizzlespinner;A;1455;38.1;73.7|Gorbold Steelhand;A;1439;38.1;41.2|Vivianna;A;1444;31.2;43.4|Sheendra Tallgrass;H;1444;74.6;42.8",
[3827]="Nandar Branson;A;1424;50.9;57.1|Bro'kin;-;1416;38.0;38.0|Drovnar Strongbrew;A;1417;46.4;47.0|Glyx Brewright;-;1434;28.0;78.0|Uma Bartulm;A;1445;64.0;47.6|Vendor-Tron 1000;-;1443;60.2;38.0",
[3857]="Karm Ironquill;A;1432;37.1;47.2|Karen Taylor;A;1433;29.9;47.4|Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Kersok Prond;A;1437;10.4;60.6|Thrawn Boltar;A;1426;45.3;51.5|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Hurklor;-;1434;29.0;75.1|Taur Stonehoof;H;1456;39.8;55.6|Wuark;H;1411;52.0;41.2|Sumi;H;1454;82.4;23.8|Hraq;H;1413;51.1;29.0|Dalaran Miner;A;1421;62.5;62.7|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Mythrin'dir;A;1457;61.0;17.7|Golnir Bouldertoe;A;1455;51.5;26.3|Daniel Bartlett;H;1458;64.0;37.4|Jandia;H;1441;46.0;51.6",
[4234]="Lhara;-;1429;41.2;69.9",
[4289]="Tharynn Bouden;A;1429;41.8;67.0|Amy Davenport;A;1433;24.0;47.3|Gina MacGregor;A;1436;57.6;53.8|Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Kersok Prond;A;1437;10.4;60.6|Drac Roughcut;A;1432;35.6;49.1|Golorn Frostbeard;A;1426;46.8;53.7|Abigail Shiel;H;1420;61.0;52.4|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Rikqiz;-;1434;28.4;76.0|Hammon Karwn;A;1417;46.5;47.4|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Wunna Darkmane;H;1412;46.2;58.2|Flakk;H;1411;53.0;42.0|Tamar;H;1454;63.0;45.2|Tari'qa;H;1413;51.6;30.0|Ranik;-;1413;61.9;38.7|Andrew Hilbert;H;1421;43.2;40.6|Narret Shadowgrove;A;1438;55.3;57.2",
[4291]="Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Jennabink Powerseam;A;1437;8.1;55.8|Rann Flamespinner;A;1432;36.0;46.0|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Xizk Goodstitch;-;1434;28.7;76.9|Clyde Ranthal;A;1433;83.9;70.9|Hammon Karwn;A;1417;46.5;47.4|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Captured Servant of Azora;-;1433;69.4;79.5|Borya;H;1454;63.0;51.2|Wrahk;H;1413;52.2;31.6|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6|Daniel Bartlett;H;1458;64.0;37.4|Jandia;H;1441;46.0;51.6|Helenia Olden;A;1445;66.4;51.4|Fillius Fizzlespinner;A;1455;38.1;73.7",
[4304]="Lhara;-;1429;41.2;69.9",
[4340]="Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Jennabink Powerseam;A;1437;8.1;55.8|Rann Flamespinner;A;1432;36.0;46.0|Lohgan Eva;A;1431;75.7;44.7|Mallen Swain;H;1424;62.0;21.0|Xizk Goodstitch;-;1434;28.7;76.9|Clyde Ranthal;A;1433;83.9;70.9|Hammon Karwn;A;1417;46.5;47.4|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Captured Servant of Azora;-;1433;69.4;79.5|Borya;H;1454;63.0;51.2|Wrahk;H;1413;52.2;31.6|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6|Daniel Bartlett;H;1458;64.0;37.4|Helenia Olden;A;1445;66.4;51.4|Bombus Finespindle;A;1455;40.2;33.4|Kalldan Felmoon;-;1413;45.9;35.7|Ghok'kah;H;1445;35.2;30.8",
[4341]="Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Jennabink Powerseam;A;1437;8.1;55.8|Rann Flamespinner;A;1432;36.0;46.0|Lohgan Eva;A;1431;75.7;44.7|Mallen Swain;H;1424;62.0;21.0|Xizk Goodstitch;-;1434;28.7;76.9|Clyde Ranthal;A;1433;83.9;70.9|Hammon Karwn;A;1417;46.5;47.4|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Captured Servant of Azora;-;1433;69.4;79.5|Borya;H;1454;63.0;51.2|Wrahk;H;1413;52.2;31.6|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6|Daniel Bartlett;H;1458;64.0;37.4|Helenia Olden;A;1445;66.4;51.4|Bombus Finespindle;A;1455;40.2;33.4|Kalldan Felmoon;-;1413;45.9;35.7|Ghok'kah;H;1445;35.2;30.8",
[4342]="Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Jennabink Powerseam;A;1437;8.1;55.8|Rann Flamespinner;A;1432;36.0;46.0|Lohgan Eva;A;1431;75.7;44.7|Mallen Swain;H;1424;62.0;21.0|Xizk Goodstitch;-;1434;28.7;76.9|Clyde Ranthal;A;1433;83.9;70.9|Hammon Karwn;A;1417;46.5;47.4|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Captured Servant of Azora;-;1433;69.4;79.5|Borya;H;1454;63.0;51.2|Wrahk;H;1413;52.2;31.6|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6|Daniel Bartlett;H;1458;64.0;37.4|Helenia Olden;A;1445;66.4;51.4|Bombus Finespindle;A;1455;40.2;33.4|Kalldan Felmoon;-;1413;45.9;35.7|Ghok'kah;H;1445;35.2;30.8",
[4357]="Neal Allen;A;1437;10.8;56.8|Loslor Rudge;A;1426;50.1;49.4|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Herble Baubbletump;A;1431;78.0;48.3|Sovik;H;1454;75.6;25.2|Gagsprocket;-;1413;62.7;36.3|Elizabeth Van Talen;H;1458;75.5;74.3|Gearcutter Cogspinner;A;1455;67.8;43.0|Billibub Cogspinner;A;1453;55.2;7.1|Jinky Twizzlefixxit;-;1441;77.7;77.8|Jubie Gadgetspring;-;1447;45.2;90.8|Yuka Screwspigot;-;1428;66.0;22.0|Xizzer Fizzbolt;-;1452;60.8;38.6|Zorbin Fandazzle;-;1444;44.8;43.4",
[4361]="Neal Allen;A;1437;10.8;56.8|Loslor Rudge;A;1426;50.1;49.4|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Herble Baubbletump;A;1431;78.0;48.3|Sovik;H;1454;75.6;25.2|Gagsprocket;-;1413;62.7;36.3|Elizabeth Van Talen;H;1458;75.5;74.3|Gearcutter Cogspinner;A;1455;67.8;43.0|Billibub Cogspinner;A;1453;55.2;7.1|Jinky Twizzlefixxit;-;1441;77.7;77.8|Jubie Gadgetspring;-;1447;45.2;90.8|Yuka Screwspigot;-;1428;66.0;22.0|Xizzer Fizzbolt;-;1452;60.8;38.6|Zorbin Fandazzle;-;1444;44.8;43.4",
[4363]="Neal Allen;A;1437;10.8;56.8|Loslor Rudge;A;1426;50.1;49.4|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Herble Baubbletump;A;1431;78.0;48.3|Sovik;H;1454;75.6;25.2|Gagsprocket;-;1413;62.7;36.3|Elizabeth Van Talen;H;1458;75.5;74.3|Gearcutter Cogspinner;A;1455;67.8;43.0|Billibub Cogspinner;A;1453;55.2;7.1|Jinky Twizzlefixxit;-;1441;77.7;77.8|Jubie Gadgetspring;-;1447;45.2;90.8|Yuka Screwspigot;-;1428;66.0;22.0|Xizzer Fizzbolt;-;1452;60.8;38.6|Zorbin Fandazzle;-;1444;44.8;43.4",
[4364]="Neal Allen;A;1437;10.8;56.8|Loslor Rudge;A;1426;50.1;49.4|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Herble Baubbletump;A;1431;78.0;48.3|Sovik;H;1454;75.6;25.2|Gagsprocket;-;1413;62.7;36.3|Elizabeth Van Talen;H;1458;75.5;74.3|Gearcutter Cogspinner;A;1455;67.8;43.0|Billibub Cogspinner;A;1453;55.2;7.1|Jinky Twizzlefixxit;-;1441;77.7;77.8|Jubie Gadgetspring;-;1447;45.2;90.8|Yuka Screwspigot;-;1428;66.0;22.0|Xizzer Fizzbolt;-;1452;60.8;38.6|Zorbin Fandazzle;-;1444;44.8;43.4",
[4371]="Neal Allen;A;1437;10.8;56.8|Loslor Rudge;A;1426;50.1;49.4|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Herble Baubbletump;A;1431;78.0;48.3|Sovik;H;1454;75.6;25.2|Gagsprocket;-;1413;62.7;36.3|Elizabeth Van Talen;H;1458;75.5;74.3|Gearcutter Cogspinner;A;1455;67.8;43.0|Billibub Cogspinner;A;1453;55.2;7.1|Jinky Twizzlefixxit;-;1441;77.7;77.8|Jubie Gadgetspring;-;1447;45.2;90.8|Yuka Screwspigot;-;1428;66.0;22.0|Xizzer Fizzbolt;-;1452;60.8;38.6|Zorbin Fandazzle;-;1444;44.8;43.4",
[4382]="Neal Allen;A;1437;10.8;56.8|Loslor Rudge;A;1426;50.1;49.4|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Herble Baubbletump;A;1431;78.0;48.3|Sovik;H;1454;75.6;25.2|Gagsprocket;-;1413;62.7;36.3|Elizabeth Van Talen;H;1458;75.5;74.3|Gearcutter Cogspinner;A;1455;67.8;43.0|Billibub Cogspinner;A;1453;55.2;7.1|Jinky Twizzlefixxit;-;1441;77.7;77.8|Jubie Gadgetspring;-;1447;45.2;90.8|Yuka Screwspigot;-;1428;66.0;22.0|Xizzer Fizzbolt;-;1452;60.8;38.6|Zorbin Fandazzle;-;1444;44.8;43.4",
[4389]="Neal Allen;A;1437;10.8;56.8|Loslor Rudge;A;1426;50.1;49.4|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Herble Baubbletump;A;1431;78.0;48.3|Sovik;H;1454;75.6;25.2|Gagsprocket;-;1413;62.7;36.3|Elizabeth Van Talen;H;1458;75.5;74.3|Gearcutter Cogspinner;A;1455;67.8;43.0|Billibub Cogspinner;A;1453;55.2;7.1|Jinky Twizzlefixxit;-;1441;77.7;77.8|Jubie Gadgetspring;-;1447;45.2;90.8|Yuka Screwspigot;-;1428;66.0;22.0|Xizzer Fizzbolt;-;1452;60.8;38.6|Zorbin Fandazzle;-;1444;44.8;43.4",
[4399]="Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Neal Allen;A;1437;10.8;56.8|Loslor Rudge;A;1426;50.1;49.4|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Felika;H;1454;46.5;36.6|Gagsprocket;-;1413;62.7;36.3|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Mythrin'dir;A;1457;61.0;17.7|Daniel Bartlett;H;1458;64.0;37.4|Jandia;H;1441;46.0;51.6|Helenia Olden;A;1445;66.4;51.4|Fillius Fizzlespinner;A;1455;38.1;73.7|Gorbold Steelhand;A;1439;38.1;41.2|Jinky Twizzlefixxit;-;1441;77.7;77.8",
[4400]="Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Neal Allen;A;1437;10.8;56.8|Loslor Rudge;A;1426;50.1;49.4|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Felika;H;1454;46.5;36.6|Gagsprocket;-;1413;62.7;36.3|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Mythrin'dir;A;1457;61.0;17.7|Daniel Bartlett;H;1458;64.0;37.4|Jandia;H;1441;46.0;51.6|Helenia Olden;A;1445;66.4;51.4|Fillius Fizzlespinner;A;1455;38.1;73.7|Gorbold Steelhand;A;1439;38.1;41.2|Jinky Twizzlefixxit;-;1441;77.7;77.8",
[4404]="Neal Allen;A;1437;10.8;56.8|Loslor Rudge;A;1426;50.1;49.4|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Herble Baubbletump;A;1431;78.0;48.3|Sovik;H;1454;75.6;25.2|Gagsprocket;-;1413;62.7;36.3|Elizabeth Van Talen;H;1458;75.5;74.3|Gearcutter Cogspinner;A;1455;67.8;43.0|Billibub Cogspinner;A;1453;55.2;7.1|Jinky Twizzlefixxit;-;1441;77.7;77.8|Jubie Gadgetspring;-;1447;45.2;90.8|Yuka Screwspigot;-;1428;66.0;22.0|Xizzer Fizzbolt;-;1452;60.8;38.6|Zorbin Fandazzle;-;1444;44.8;43.4",
[4470]="Brog Hamfist;A;1429;43.8;66.0|Mabel Solaj;A;1431;73.8;45.6|Quartermaster Lewis;A;1436;56.8;47.2|Corporal Bluth;A;1434;38.0;3.0|Lindsay Ashlock;A;1433;23.4;47.4|Uthok;H;1434;31.6;28.0|Thurman Mullby;A;1453;64.4;72.0|Neal Allen;A;1437;10.8;56.8|Yanni Stoutheart;A;1432;34.8;48.4|Kreg Bilmn;A;1426;47.2;52.4|Natheril Raincaller;A;1452;51.4;30.8|Mrs. Winters;H;1420;61.0;52.4|Edwin Harly;H;1421;44.1;39.7|Kayren Soothallow;H;1424;62.4;19.8|Malygen;A;1448;62.2;25.6|Bale;H;1448;34.8;53.2|Vikki Lonsav;A;1417;46.4;47.4|Graud;H;1417;74.0;32.4|Grawl;H;1418;3.0;46.0|Nata Dawnstrider;H;1456;44.9;37.7|Moorat Longstride;H;1412;45.2;61.4|Jark;H;1411;54.2;42.2|Trak'gen;H;1454;48.0;80.2|Barg;H;1413;51.6;30.0",
[4536]="Corporal Bluth;A;1434;38.0;3.0|Homer Stonefield;A;1429;33.7;82.9|Lamar Veisilli;A;1433;21.1;46.2|Nan Mistrunner;H;1456;47.3;42.4|Shan'ti;H;1454;37.6;52.4|Innkeeper Boorand Plainswind;H;1413;52.0;29.9|Maliynn;A;1440;36.6;50.0|Allyndia;A;1439;37.1;43.6|Dwane Wertle;A;1445;68.2;47.3|Innkeeper Thulbek;H;1434;31.5;29.8|Innkeeper Saelienne;A;1457;67.2;15.8|Innkeeper Shyria;A;1444;31.0;43.5|Bimble Longberry;A;1455;32.4;21.2",
[4605]="Scott Carevin;A;1431;75.7;47.5|Kor'jus;H;1454;49.0;54.2|Jason Lemieux;H;1416;59.0;81.3|Hamlin Atkins;H;1420;59.5;51.6|Tawny Grisette;H;1458;69.7;44.8|Gwyn Farrow;H;1421;44.0;39.8|Janet Hommers;A;1443;66.2;6.6|Harnor;H;1443;51.2;53.3|Caretaker Alen;-;1423;69.8;53.6",
[5173]="Jasper Fel;A;1453;78.3;59.0|Samor Festivus;A;1437;10.5;60.2|Sly Garrett;-;1434;28.4;76.8|Gerald Crawley;A;1433;25.1;41.1|Malissa;A;1431;79.4;44.3|Rekkul;H;1454;44.0;58.4|Hula'mahi;H;1413;51.4;30.2|Jaysin Lanyda;A;1424;50.8;59.0|Patrice Dwyer;H;1421;42.9;41.8|Kyrai;A;1457;38.8;35.4|Fahran Silentblade;A;1440;36.5;49.5|Ezekiel Graves;H;1458;75.6;51.6|Tynnus Venomsprout;A;1455;53.0;13.7|Smudge Thunderwood;-;1416;86.0;79.6|Khur Hornstriker;-;1451;48.8;37.0",
[6217]="Tharynn Bouden;A;1429;41.8;67.0|Amy Davenport;A;1433;24.0;47.3|Gina MacGregor;A;1436;57.6;53.8|Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Kersok Prond;A;1437;10.4;60.6|Drac Roughcut;A;1432;35.6;49.1|Golorn Frostbeard;A;1426;46.8;53.7|Abigail Shiel;H;1420;61.0;52.4|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Nata Dawnstrider;H;1456;44.9;37.7|Wunna Darkmane;H;1412;46.2;58.2|Flakk;H;1411;53.0;42.0|Kithas;H;1454;53.6;38.0|Tari'qa;H;1413;51.6;30.0|Ranik;-;1413;61.9;38.7|Andrew Hilbert;H;1421;43.2;40.6|Narret Shadowgrove;A;1438;55.3;57.2|Syurana;A;1452;51.6;29.8",
[6260]="Tharynn Bouden;A;1429;41.8;67.0|Gina MacGregor;A;1436;57.6;53.8|Edna Mullby;A;1453;58.2;60.5|Jennabink Powerseam;A;1437;8.1;55.8|Drac Roughcut;A;1432;35.6;49.1|Lohgan Eva;A;1431;75.7;44.7|Golorn Frostbeard;A;1426;46.8;53.7|Abigail Shiel;H;1420;61.0;52.4|Mallen Swain;H;1424;62.0;21.0|Xizk Goodstitch;-;1434;28.7;76.9|Clyde Ranthal;A;1433;83.9;70.9|Androd Fadran;A;1417;45.1;46.8|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Wunna Darkmane;H;1412;46.2;58.2|Captured Servant of Azora;-;1433;69.4;79.5|Flakk;H;1411;53.0;42.0|Borya;H;1454;63.0;51.2|Tari'qa;H;1413;51.6;30.0|Narret Shadowgrove;A;1438;55.3;57.2|Lardan;A;1440;34.8;49.8|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6|Daniel Bartlett;H;1458;64.0;37.4",
[6261]="Alexandra Bolero;A;1453;53.2;81.6|Jennabink Powerseam;A;1437;8.1;55.8|Rann Flamespinner;A;1432;36.0;46.0|Lohgan Eva;A;1431;75.7;44.7|Mallen Swain;H;1424;62.0;21.0|Xizk Goodstitch;-;1434;28.7;76.9|Clyde Ranthal;A;1433;83.9;70.9|Androd Fadran;A;1417;45.1;46.8|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Captured Servant of Azora;-;1433;69.4;79.5|Borya;H;1454;63.0;51.2|Wrahk;H;1413;52.2;31.6|Lardan;A;1440;34.8;49.8|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6|Millie Gregorian;H;1458;70.6;30.1|Bombus Finespindle;A;1455;40.2;33.4|Kalldan Felmoon;-;1413;45.9;35.7|Ghok'kah;H;1445;35.2;30.8|Vizzklick;-;1446;51.0;27.3|Brienna Starglow;A;1444;89.0;45.8|Jangdor Swiftstrider;H;1444;74.4;42.8|Darnall;-;1450;51.6;33.2",
[6530]="Amy Davenport;A;1433;24.0;47.3|Gina MacGregor;A;1436;57.6;53.8|Gunder Thornbush;A;1431;73.8;45.1|Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Kersok Prond;A;1437;10.4;60.6|Drac Roughcut;A;1432;35.6;49.1|Micha Yance;A;1424;49.0;55.2|Christoph Jeffcoat;H;1424;62.2;19.0|Old Man Heming;-;1434;27.4;77.1|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Sewa Mistrunner;H;1456;55.8;47.0|Shankys;H;1454;66.6;41.6|Tari'qa;H;1413;51.6;30.0|Kilxx;-;1413;62.8;38.2|Martine Tramblay;H;1420;65.8;59.6|Andrew Hilbert;H;1421;43.2;40.6|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Ullanna;A;1439;43.8;76.4|Voloren;A;1438;27.0;58.8|Mythrin'dir;A;1457;61.0;17.7",
[8170]="Lhara;-;1429;41.2;69.9",
[8343]="Banalash;H;1435;44.6;56.8|Nerrist;H;1434;32.6;29.2|Edna Mullby;A;1453;58.2;60.5|Jennabink Powerseam;A;1437;8.1;55.8|Rann Flamespinner;A;1432;36.0;46.0|Lohgan Eva;A;1431;75.7;44.7|Mallen Swain;H;1424;62.0;21.0|Xizk Goodstitch;-;1434;28.7;76.9|Clyde Ranthal;A;1433;83.9;70.9|Hammon Karwn;A;1417;46.5;47.4|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Captured Servant of Azora;-;1433;69.4;79.5|Borya;H;1454;63.0;51.2|Wrahk;H;1413;52.2;31.6|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6|Daniel Bartlett;H;1458;64.0;37.4|Helenia Olden;A;1445;66.4;51.4|Bombus Finespindle;A;1455;40.2;33.4|Kalldan Felmoon;-;1413;45.9;35.7|Ghok'kah;H;1445;35.2;30.8",
[8766]="Joshua Maclure;A;1429;42.4;89.4|Barkeep Hann;A;1431;73.8;44.2|Corporal Bluth;A;1434;38.0;3.0|Thultash;H;1435;46.5;54.3|Kazan Mogosh;A;1426;68.6;54.6|Elly Langston;A;1453;73.4;38.6|Innkeeper Helbrek;A;1437;10.7;61.0|Lyranne Feathersong;A;1452;52.0;29.2|Innkeeper Anderson;A;1424;51.2;58.9|Innkeeper Shay;H;1424;62.6;19.0|Nixxrax Fillamug;-;1434;40.8;73.6|Gretchen Vogel;A;1433;22.8;44.3|Gabrielle Chase;A;1428;84.2;67.8|Denni'ka;H;1442;73.6;95.4|Bernie Heisten;A;1419;63.5;17.0|Kurll;H;1447;21.8;52.1|Laer Stepperunner;H;1441;21.1;31.9|Gruna;H;1428;65.7;23.9|Grimtak;H;1411;51.2;42.6|Moodan Sungrain;H;1412;44.2;78.2|Innkeeper Boorand Plainswind;H;1413;52.0;29.9|Nantar;A;1440;37.1;49.9|Dendrythis;A;1438;24.2;50.2|Kyndri;A;1439;36.9;44.6",
[8923]="Jasper Fel;A;1453;78.3;59.0|Samor Festivus;A;1437;10.5;60.2|Sly Garrett;-;1434;28.4;76.8|Gerald Crawley;A;1433;25.1;41.1|Malissa;A;1431;79.4;44.3|Rekkul;H;1454;44.0;58.4|Hula'mahi;H;1413;51.4;30.2|Jaysin Lanyda;A;1424;50.8;59.0|Patrice Dwyer;H;1421;42.9;41.8|Kyrai;A;1457;38.8;35.4|Fahran Silentblade;A;1440;36.5;49.5|Ezekiel Graves;H;1458;75.6;51.6|Tynnus Venomsprout;A;1455;53.0;13.7|Smudge Thunderwood;-;1416;86.0;79.6|Khur Hornstriker;-;1451;48.8;37.0",
[8924]="Jasper Fel;A;1453;78.3;59.0|Samor Festivus;A;1437;10.5;60.2|Sly Garrett;-;1434;28.4;76.8|Gerald Crawley;A;1433;25.1;41.1|Malissa;A;1431;79.4;44.3|Rekkul;H;1454;44.0;58.4|Hula'mahi;H;1413;51.4;30.2|Jaysin Lanyda;A;1424;50.8;59.0|Patrice Dwyer;H;1421;42.9;41.8|Kyrai;A;1457;38.8;35.4|Fahran Silentblade;A;1440;36.5;49.5|Ezekiel Graves;H;1458;75.6;51.6|Tynnus Venomsprout;A;1455;53.0;13.7|Smudge Thunderwood;-;1416;86.0;79.6|Khur Hornstriker;-;1451;48.8;37.0",
[8925]="Antonio Perelli;A;1429;78.1;73.0|Thultazor;H;1435;45.8;52.8|Nerrist;H;1434;32.6;29.2|Keldric Boucher;A;1453;55.7;65.4|Dewin Shimmerdawn;A;1437;8.0;56.3|Nandar Branson;A;1424;50.9;57.1|Bro'kin;-;1416;38.0;38.0|Bliztik;-;1431;18.0;54.4|Sly Garrett;-;1434;28.4;76.8|Hammon Karwn;A;1417;46.5;47.4|Keena;H;1417;74.0;32.6|Mani Winterhoof;H;1412;39.9;32.9|Nida Winterhoof;H;1456;49.2;39.6|Gerald Crawley;A;1433;25.1;41.1|Malissa;A;1431;79.4;44.3|Rekkul;H;1454;44.0;58.4|Hula'mahi;H;1413;51.4;30.2|Selina Weston;H;1420;61.8;50.0|Patrice Dwyer;H;1421;42.9;41.8|Kyrai;A;1457;38.8;35.4|Syurana;A;1452;51.6;29.8|Dalria;A;1440;35.1;52.1|Daniel Bartlett;H;1458;64.0;37.4|Helenia Olden;A;1445;66.4;51.4",
[10290]="Alexandra Bolero;A;1453;53.2;81.6|Jennabink Powerseam;A;1437;8.1;55.8|Rann Flamespinner;A;1432;36.0;46.0|Lohgan Eva;A;1431;75.7;44.7|Mallen Swain;H;1424;62.0;21.0|Xizk Goodstitch;-;1434;28.7;76.9|Clyde Ranthal;A;1433;83.9;70.9|Androd Fadran;A;1417;45.1;46.8|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Captured Servant of Azora;-;1433;69.4;79.5|Borya;H;1454;63.0;51.2|Wrahk;H;1413;52.2;31.6|Lardan;A;1440;34.8;49.8|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6|Millie Gregorian;H;1458;70.6;30.1|Bombus Finespindle;A;1455;40.2;33.4|Kalldan Felmoon;-;1413;45.9;35.7|Ghok'kah;H;1445;35.2;30.8|Vizzklick;-;1446;51.0;27.3|Brienna Starglow;A;1444;89.0;45.8|Jangdor Swiftstrider;H;1444;74.4;42.8|Darnall;-;1450;51.6;33.2",
[10308]="Professor Thaddeus Paleo;-;1429;41.3;70.1",
[10647]="Adair Gilroy;A;1453;41.6;65.5|Neal Allen;A;1437;10.8;56.8|Loslor Rudge;A;1426;50.1;49.4|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Herble Baubbletump;A;1431;78.0;48.3|Sovik;H;1454;75.6;25.2|Gagsprocket;-;1413;62.7;36.3|Salazar Bloch;H;1458;77.4;39.3|Gearcutter Cogspinner;A;1455;67.8;43.0|Jinky Twizzlefixxit;-;1441;77.7;77.8|Jubie Gadgetspring;-;1447;45.2;90.8|Yuka Screwspigot;-;1428;66.0;22.0|Xizzer Fizzbolt;-;1452;60.8;38.6|Zorbin Fandazzle;-;1444;44.8;43.4",
[10648]="Adair Gilroy;A;1453;41.6;65.5|Neal Allen;A;1437;10.8;56.8|Loslor Rudge;A;1426;50.1;49.4|Rizz Loosebolt;-;1416;47.3;35.2|Mazk Snipeshot;-;1434;28.5;75.1|Ruppo Zipcoil;-;1425;34.2;37.8|Herble Baubbletump;A;1431;78.0;48.3|Sovik;H;1454;75.6;25.2|Gagsprocket;-;1413;62.7;36.3|Salazar Bloch;H;1458;77.4;39.3|Gearcutter Cogspinner;A;1455;67.8;43.0|Jinky Twizzlefixxit;-;1441;77.7;77.8|Jubie Gadgetspring;-;1447;45.2;90.8|Yuka Screwspigot;-;1428;66.0;22.0|Xizzer Fizzbolt;-;1452;60.8;38.6|Zorbin Fandazzle;-;1444;44.8;43.4",
[10938]="Jessara Cordell;A;1453;53.0;74.2|Nata Dawnstrider;H;1456;44.9;37.7|Kithas;H;1454;53.6;38.0|Vaean;A;1457;58.6;14.7|Thaddeus Webb;H;1458;62.0;60.8|Tilli Thistlefuzz;A;1455;60.8;44.2|Lilly;H;1421;43.0;50.8|Kania;-;1451;52.0;39.7",
[10940]="Jessara Cordell;A;1453;53.0;74.2|Nata Dawnstrider;H;1456;44.9;37.7|Kithas;H;1454;53.6;38.0|Vaean;A;1457;58.6;14.7|Thaddeus Webb;H;1458;62.0;60.8|Tilli Thistlefuzz;A;1455;60.8;44.2|Lilly;H;1421;43.0;50.8|Kania;-;1451;52.0;39.7",
[11291]="Jessara Cordell;A;1453;53.0;74.2|Nata Dawnstrider;H;1456;44.9;37.7|Kithas;H;1454;53.6;38.0|Vaean;A;1457;58.6;14.7|Thaddeus Webb;H;1458;62.0;60.8|Tilli Thistlefuzz;A;1455;60.8;44.2|Lilly;H;1421;43.0;50.8|Kania;-;1451;52.0;39.7",
[12810]="Lhara;-;1429;41.2;69.9",
[14341]="Alexandra Bolero;A;1453;53.2;81.6|Jennabink Powerseam;A;1437;8.1;55.8|Rann Flamespinner;A;1432;36.0;46.0|Lohgan Eva;A;1431;75.7;44.7|Mallen Swain;H;1424;62.0;21.0|Xizk Goodstitch;-;1434;28.7;76.9|Clyde Ranthal;A;1433;83.9;70.9|Androd Fadran;A;1417;45.1;46.8|Tunkk;H;1417;74.8;34.6|Mahu;H;1456;43.8;45.1|Captured Servant of Azora;-;1433;69.4;79.5|Borya;H;1454;63.0;51.2|Wrahk;H;1413;52.2;31.6|Lardan;A;1440;34.8;49.8|Elynna;A;1457;64.6;21.6|Valdaron;A;1439;38.1;40.6|Millie Gregorian;H;1458;70.6;30.1|Bombus Finespindle;A;1455;40.2;33.4|Kalldan Felmoon;-;1413;45.9;35.7|Ghok'kah;H;1445;35.2;30.8|Vizzklick;-;1446;51.0;27.3|Brienna Starglow;A;1444;89.0;45.8|Jangdor Swiftstrider;H;1444;74.4;42.8|Darnall;-;1450;51.6;33.2",
[17034]="Dawn Brightstar;A;1429;64.9;69.2|Thultazor;H;1435;45.8;52.8|Keldric Boucher;A;1453;55.7;65.4|Falkan Armonis;A;1437;8.3;56.5|Alyssa Eva;A;1431;76.3;45.3|Deneb Walker;A;1417;27.0;58.8|Horthus;H;1454;45.4;56.5|Hula'mahi;H;1413;51.4;30.2|Tarhus;H;1444;74.6;44.9|Jaysin Lanyda;A;1424;50.8;59.0|Alaindia;A;1438;24.4;62.9|Jadenvis Seawatcher;A;1444;30.9;42.1|Llana;A;1440;35.0;48.5|Jeeda;H;1442;47.6;61.6|Thomas Mordan;H;1458;69.7;39.1|Hannah Akeley;H;1420;65.4;68.4|Montarr;H;1441;45.2;50.6|Barim Jurgenstaad;A;1455;19.2;56.1|Chepi;H;1412;38.1;36.5|Balai Lok'Wein;H;1445;36.4;30.4|Mystic Yayo'jin;H;1425;78.8;78.2|Khur Hornstriker;-;1451;48.8;37.0|Vi'el;-;1452;58.9;78.4",
[17035]="Dawn Brightstar;A;1429;64.9;69.2|Thultazor;H;1435;45.8;52.8|Keldric Boucher;A;1453;55.7;65.4|Falkan Armonis;A;1437;8.3;56.5|Alyssa Eva;A;1431;76.3;45.3|Deneb Walker;A;1417;27.0;58.8|Horthus;H;1454;45.4;56.5|Hula'mahi;H;1413;51.4;30.2|Tarhus;H;1444;74.6;44.9|Jaysin Lanyda;A;1424;50.8;59.0|Alaindia;A;1438;24.4;62.9|Jadenvis Seawatcher;A;1444;30.9;42.1|Llana;A;1440;35.0;48.5|Jeeda;H;1442;47.6;61.6|Thomas Mordan;H;1458;69.7;39.1|Hannah Akeley;H;1420;65.4;68.4|Montarr;H;1441;45.2;50.6|Barim Jurgenstaad;A;1455;19.2;56.1|Chepi;H;1412;38.1;36.5|Balai Lok'Wein;H;1445;36.4;30.4|Mystic Yayo'jin;H;1425;78.8;78.2|Khur Hornstriker;-;1451;48.8;37.0|Vi'el;-;1452;58.9;78.4",
[17194]="Penney Copperpinch;-;1454;53.2;65.9|Nardstrum Copperpinch;-;1458;68.2;38.9|Seersa Copperpinch;-;1412;39.3;37.3|Wulmort Jinglepocket;-;1455;33.7;67.2|Khole Jinglepocket;-;1453;55.0;59.0",
[17196]="Penney Copperpinch;-;1454;53.2;65.9|Nardstrum Copperpinch;-;1458;68.2;38.9|Seersa Copperpinch;-;1412;39.3;37.3|Wulmort Jinglepocket;-;1455;33.7;67.2|Khole Jinglepocket;-;1453;55.0;59.0",
[17202]="Penney Copperpinch;-;1454;53.2;65.9|Nardstrum Copperpinch;-;1458;68.2;38.9|Seersa Copperpinch;-;1412;39.3;37.3|Wulmort Jinglepocket;-;1455;33.7;67.2|Khole Jinglepocket;-;1453;55.0;59.0",
[18256]="Antonio Perelli;A;1429;78.1;73.0|Thultazor;H;1435;45.8;52.8|Keldric Boucher;A;1453;55.7;65.4|Dewin Shimmerdawn;A;1437;8.0;56.3|Nandar Branson;A;1424;50.9;57.1|Bro'kin;-;1416;38.0;38.0|Bliztik;-;1431;18.0;54.4|Drovnar Strongbrew;A;1417;46.4;47.0|Glyx Brewright;-;1434;28.0;78.0|Mani Winterhoof;H;1412;39.9;32.9|Nida Winterhoof;H;1456;49.2;39.6|Kor'geld;H;1454;56.2;34.2|Selina Weston;H;1420;61.8;50.0|Harklan Moongrove;A;1440;50.8;67.0|Ulthir;A;1457;55.8;24.5|Algernon;H;1458;51.8;74.6|Uma Bartulm;A;1445;64.0;47.6|Soolie Berryfizz;A;1455;66.6;54.6|Alchemist Pestlezugg;-;1446;50.8;27.0|Logannas;A;1444;32.6;44.0|Bronk;H;1444;76.0;43.4|Nina Lightbrew;A;1419;66.8;18.6|Kixxle;-;1437;50.2;37.7|Evie Whirlbrew;-;1452;60.8;37.8",
[18567]="Karen Taylor;A;1433;29.9;47.4|Thrawn Boltar;A;1426;45.3;51.5|Hurklor;-;1434;29.0;75.1|Taur Stonehoof;H;1456;39.8;55.6|Sumi;H;1454;82.4;23.8|Hraq;H;1413;51.1;29.0|Thurgrum Deepforge;A;1455;51.7;42.8|Samuel Van Brunt;H;1458;61.4;30.1|Krinkle Goodsteel;-;1446;51.5;28.8|Kaita Deepforge;A;1453;63.2;37.6|Elisa Steelhand;A;1439;38.1;41.1|Harggan;A;1425;13.4;44.1|Gharash;H;1435;45.6;51.6|Jazzrik;-;1418;42.4;52.5|Master Smith Burninate;-;1427;38.8;28.5|Smith Slagtree;H;1425;77.5;80.4|Vargus;-;1451;51.2;38.8|Craftsman Wilhelm;-;1423;71.2;49.9",
}
-- Creature numbers for the portraits: name=number|
FF.creatures = {
"\"Plucky\" Johnson=6626|\"Sea Wolf\" MacKinley=2501|7:XT=14224|Aayndia Floralwind=3967|Abigail Shiel=2118|Abomination=8545|Acidic Swamp Ooze=4393|Adair Gilroy=1316|Adele Fielder=1632|Adlin Pridedrift=829|Adolescent Whelp=740|Adon=11706|Aedi Thriceforged=251913|Aendel Windspear=15293|Aged Kodo=4700|Agent Kearnen=7024|Ainethil=4160|Aisarra Nightmeadow=264797|Alaindia=3562|Alan Sneeks=257282|Alanna Raveneye=3606|Alanndarian Nightsong=3702|Alard Schmied=28694|Alchemist Mallory=1215|Alchemist Narett=4900|Alchemist Pestlezugg=5594|Alegorn=4210|Alexandra Bolero=1347|Algernon=4610|Allyndia=4191|Alphonse Dumas=259250|Alyce=257304|Alynsia=256732|Alyssa Eva=1673|Ambassador Flamelash=9156|Ambereye Reaver=11786|Amy Davenport=777|Andre Firebeard=7883|Andrew Hilbert=3556|Androd Fadran=2816|Angelique Butler=251977|Angerclaw Bear=8956|Angerclaw Grizzly=8957|Angerclaw Mauler=8958|Anguished Highborne=7524|Angus Hammerhand=276067|",
"Antlered Courser=4018|Antonio Perelli=844|Anvilrage Captain=8903|Anvilrage Marshal=8898|Anvilrage Overseer=8889|Anvilrage Soldier=8893|Anvilrage Warden=8890|Apothecary Durelle=248196|Apothecary Lydon=2216|Apothecary Renferrel=1937|Araj the Summoner=1852|Archmage Alvareaux=32287|Archmage Xylem=8379|Arkkoran Clacker=6135|Arkkoran Oracle=6138|Armored Scorpid=3126|Arnok=3373|Arthur Moore=4588|Ash'alari=257315|Ashenvale Bear=3809|Aska Mistrunner=3026|Atal'ai Exile=5598|Atal'ai Witch Doctor=5259|Aturk the Anvil=7792|Aza'bek=248198|Azore Aldamort=11863|Azurepetal Flayer=261774|Azurepetal Trapper=261770|Bael'dun Appraiser=2990|Bael'dun Digger=2989|Balai Lok'Wein=13476|Bale=2806|Balnazzar=10813|Banalash=989|Bannok Grimaxe=9596|Barg=3481|Barim Jurgenstaad=5110|Barkeep Hann=274|Barkeep Morag=5611|Baroness Anastari=10436|Barrens Giraffe=3248|Basil Frye=4605|Bath'rah the Windwatcher=6176|Befouled Water Elemental=3917|",
"Bena Winterhoof=3009|Beneris=248199|Bengus Deepforge=4258|Berdun Cliffbrew=240482|Bernie Heisten=3546|Berserk Owlbeast=7454|Betty Quin=11068|Bibbly F'utzbuckle=11438|Billibub Cogspinner=5519|Bimble Longberry=7978|Black Dragon Whelp=441|Black Guard Swordsmith=11121|Black Ooze=1032|Black Slayer=5982|Black Slime=1030|Black Widow Hatchling=930|Blackened Ancient=4029|Blackhand Assassin=10318|Blackhand Elite=10317|Blackmaw Druid=258516|Blackmaw Headhunter=250027|Blackrock Battlemaster=7029|Blackrock Grunt=440|Blackrock Outrunner=485|Blackrock Slayer=7027|Blackrock Soldier=7025|Blackwood Totemic=2169|Blazing Elemental=5850|Bleakheart Hellcaller=3771|Blighted Horror=8521|Blighted Surge=8519|Blimo Gadgetspring=12957|Blixxrak=11183|Blizrik Buckshot=8131|Bliztik=2481|Blood Elf Defender=8581|Blood Elf Reclaimer=6199|Blood Elf Surveyor=6198|Bloodaxe Veteran=9583|Bloodfeather Fury=2019|Bloodfeather Harpy=2015|",
"Bloodfeather Matriarch=2021|Bloodfeather Wind Witch=2020|Bloodfen Lashtail=4357|Bloodfen Raptor=4351|Bloodfen Razormaw=4356|Bloodfen Scytheclaw=4355|Bloodfury Ambusher=4025|Bloodfury Harpy=4022|Bloodfury Slayer=4024|Bloodfury Storm Witch=4027|Bloodfury Windcaller=4026|Bloodpetal Flayer=6510|Bloodpetal Lasher=6509|Bloodpetal Trapper=6512|Bloodsail Elder Magus=1653|Bloodsail Raider=1561|Bloodsail Sea Dog=1565|Bloodscalp Berserker=597|Bloodscalp Mystic=701|Bloodtalon Scythemaw=3123|Bluegill Muckdweller=1028|Bluegill Murloc=1024|Bluegill Oracle=1029|Bluegill Raider=1418|Bluegill Warrior=1027|Boahn=3672|Boiling Elemental=10757|Bombus Finespindle=5128|Bor'dorc=262041|Borgosh Corebender=11178|Borstan=3368|Borya=3364|Boss Copperplug=9336|Boulderfist Brute=2566|Boulderfist Magus=2567|Boulderfist Shaman=2570|Bowen Brisboise=3523|Brain Eater=570|Brakk=265809|Brawn=1385|Brek Stonehoof=3001|Brienna Starglow=6576|",
"Brikk Keencraft=2836|Bristleback Interloper=3232|Bristleback Nomad=253524|Bristleback Quilboar=2952|Bristleback Shaman=2953|Bristleback Skullcrusher=253526|Bristleback Thornweaver=253525|Bro'kin=2480|Brock Stoneseeker=1681|Brog Hamfist=151|Brom Killian=4598|Bronk=8158|Bronk Guzzlegear=1702|Brumn Winterhoof=7869|Bullets Bigblast=262379|Burning Blade Augur=4663|Burning Destroyer=4038|Burning Exile=2760|Buzzard=2830|Buzzek Bracketswing=8736|Byancie=6094|Calliard=257750|Cannibal Ghoul=8530|Cannon Master Willey=10997|Cannoneer Smythe=3454|Captain Gerogg Hammertoe=5851|Captain Halyndor=1160|Captured Servant of Azora=3096|Captured Sprite Darter=7997|Caretaker Alen=11038|Carolai Anise=2132|Carrion Devourer=8605|Carrion Grub=8603|Carrion Horror=4695|Carrion Lurker=1821|Carrion Vulture=1809|Caryssia Moonhunter=7870|Catherine Leland=5494|Cave Stalker=4040|Caverndeep Pillager=6210|Cenarion Druid=4052|",
"Centaur Pariah=13717|Centipaar Sandreaver=5460|Centipaar Swarmer=5457|Centipaar Wasp=5455|Centipaar Worker=5458|Charles Worth=251972|Charred Ancient=4028|Charys Yserian=1307|Chaw Stronghide=3069|Chef Breanna=343|Chef Grual=272|Chepi=8361|Child of Tortolla=249224|Christoph Jeffcoat=2393|Clarise Gnarltree=3136|Clattering Crawler=3812|Clattering Scorpid=3125|Cliff Breaker=6146|Cliff Lurker=1184|Cliff Stormer=4008|Cliff Thunderer=6147|Cliff Walker=6148|Clunk=8447|Clyde Ranthal=2697|Coast Crawl Deepseer=5328|Coast Crawl Snapclaw=5327|Coastal Frenzy=2174|Cobalt Mageweaver=7437|Cobalt Scalebane=7436|Commander Springvale=4278|Constance Brisboise=3522|Cook Ghilm=1355|Cook Torka=3191|Cookie=645|Coralshell Lurker=6352|Coralshell Tortoise=6369|Corporal Bluth=734|Cowardly Crosby=2672|Cowardly Peon=257316|Coyote=834|Coyote Packleader=833|Cracked Golem=2156|Craftsman Wilhelm=16376|Crag Boar=1125|Crag Coyote=2727|",
"Crag Stalker=4126|Cranky Benj=14223|Crazed Ancient=3834|Crazk Sparks=2838|Cresting Exile=2761|Crimson Battle Mage=10425|Crimson Hammersmith=11120|Crimson Inquisitor=10426|Crimson Ooze=1031|Crimson Sorcerer=10422|Crimson Whelp=1069|Crowd Pummeler 9-60=6229|Crushridge Brute=2253|Crushridge Enforcer=2256|Crushridge Ogre=2252|Crushridge Warmonger=2287|Crypt Fiend=8555|Crypt Horror=8557|Crypt Slayer=8558|Crypt Walker=8556|Crystal Boughman=3087|Cursed Paladin=7071|Cyclone Warrior=11745|Cyndra Kindwhisper=3603|Dadanga=9274|Daeann Steelwind=252479|Daggerspine Raider=2595|Daggerspine Screamer=2370|Daggerspine Shorestalker=2368|Daggerspine Siren=2371|Daggerspine Sorceress=2596|Dala Fairmaw=256629|Dalaran Brewmaster=3577|Dalaran Miner=3578|Dalaran Warder=1913|Dalria=3954|Dan Golthas=223|Dane Lindgren=957|Daniel Bartlett=4561|Daniel Stitchsong=256734|Danielle Zipstitch=2668|Dank Drizzlecut=1701|Dannelor=4211|",
"Darian Singh=1304|Darianna=11083|Dark Adept=8546|Dark Caster=8526|Dark Iron Demolitionist=1054|Dark Iron Dwarf=1051|Dark Iron Geologist=5839|Dark Iron Lookout=8566|Dark Iron Saboteur=1052|Dark Iron Slaver=5844|Dark Iron Taskmaster=5846|Dark Iron Tunneler=1053|Dark Iron Watchman=8637|Dark Strand Cultist=3725|Dark Strand Enforcer=3727|Dark Strand Voidcaller=2337|Dark Summoner=8551|Darkfang Creeper=4412|Darkfang Lurker=4411|Darkfang Spider=4413|Darkfang Venomspitter=4414|Darkmaster Gandling=1853|Darkmist Recluse=4378|Darkmist Silkspinner=4379|Darnall=7940|Darren Malvew=2382|Daryl Riknussun=5159|Daryl Stack=2399|Dawn Brightstar=958|Deadwind Ogre Mage=7379|Deadwind Warlock=7372|Deadwood Avenger=7157|Deadwood Gardener=7154|Deadwood Pathfinder=7155|Deadwood Shaman=7158|Deadwood Warrior=7153|Death Singer=8542|Deathlash Scorpid=9695|Deathstrike Tarantula=769|Deathvenom Spider=260575|Decaying Horror=1813|",
"Decrepit Darkhound=1547|Decrepit Harvester=276061|Deek Fizzlebizz=3290|Deep Sea Threshadon=2188|Deepmoss Venomspitter=4007|Deepmoss Webspinner=4006|Deepscar Wendigo=266592|Defias Digger=824|Defias Enchanter=910|Defias Looter=590|Defias Pirate=657|Defias Profiteer=1669|Defias Renegade Mage=450|Defias Rogue Wizard=474|Defias Tower Sentry=7056|Defias Worker=1727|Delfrum Flintbeard=6299|Dendrite Starblaze=11802|Dendrythis=4167|Deneb Walker=2805|Denni'ka=3411|Derotain Mudsipper=14567|Desert Rager=11747|Desert Rumbler=11746|Deviate Coiler=3630|Deviate Creeper=3632|Devilsaur=6498|Dewin Shimmerdawn=1453|Diathorus the Seeker=6072|Diemetradon=9163|Dire Condor=428|Dire Mottled Boar=3099|Dirge Quikcleave=8125|Diseased Flayer=8532|Diseased Grizzly=1816|Diseased Wolf=1817|Dockmaster Baren=381|Doctor Gregory Victor=12920|Doctor Gustaf VanHowzen=12939|Doctor Herbert Halsey=4611|Doctor Marsh=4609|Doctor Martin Felben=11044|",
"Doctor Theolen Krastinov=11261|Dokimi=256386|Doomforge Arcanasmith=8900|Doomforge Craftsman=8897|Doomguard Commander=12396|Drac Roughcut=1465|Dragonmaw Bonewarder=1057|Drake Lindgren=1250|Drakk Stonehand=11097|Dread Flyer=4693|Dread Swoop=4692|Dreadlord=8716|Dreadmaul Ogre Mage=5975|Dreadmaul Warlock=5978|Dreadmaw Crocolisk=3110|Dreaming Whelp=741|Dredge Crusher=11741|Dredge Striker=11740|Drovnar Strongbrew=2812|Drywallow Crocolisk=4341|Drywallow Snapper=4343|Drywallow Vicejaw=4342|Duhng=8306|Dun Garok Mountaineer=2344|Dun Garok Rifleman=2345|Dunemaul Brute=5474|Dunemaul Ogre=5471|Dunemaul Warlock=5475|Durganon=262294|Dust Devil=832|Dust Stormer=11744|Dustbelcher Mauler=2717|Dustbelcher Mystic=2907|Dustbelcher Ogre Mage=2720|Dustbelcher Warrior=2906|Dustwind Harpy=3115|Dwane Wertle=4891|Dwukk=3174|Dying Kodo=4701|Earthcaller Franzahl=14348|Eaysaa Brightgust=257004|Ebru=5768|Edna Mullby=1286|",
"Edwin Harly=2140|Egan=11140|Elder Ashenvale Bear=3810|Elder Black Bear=1186|Elder Bramblesnap=235906|Elder Cloud Serpent=4119|Elder Crag Coyote=2729|Elder Diemetradon=9164|Elder Gray Bear=2356|Elder Mistvale Gorilla=1557|Elder Moss Creeper=2348|Elder Mottled Boar=3100|Elder Murk Thresher=4390|Elder Rage Scar=5297|Elder Razormaw=1019|Elder Saltwater Crocolisk=2635|Elder Shadowhorn Stag=3818|Elder Thunder Lizard=4727|Eldreth Seether=11469|Eldrin=1103|Eleanor Shackleton=265812|Elemental Slave=2359|Elisa Steelhand=6300|Elizabeth Van Talen=4587|Elly Langston=1328|Elynna=4168|Emeraldon Boughguard=12474|Emeraldon Oracle=12476|Emeraldon Tree Warder=12475|Emerii Tallgust=252376|Emogg the Crusher=14267|Encrusted Surf Crawler=3108|Enraged Reef Crawler=12347|Enraged Stone Spirit=4034|Enthralled Atal'ai=5261|Entropic Beast=9878|Entropic Horror=9879|Eric Brighthammer=265813|Eric \"The Swift\"=6907|Eridan Bluewind=9116|",
"Eunice Burch=4552|Evie Whirlbrew=11188|Evonice Sootsmoker=14628|Ezekiel Graves=4585|Fahran Silentblade=3969|Faldron=11081|Falkan Armonis=1463|Fallen Adventurer=262016|Fanorran Stilloak=267334|Fariel Starsong=15909|Fedfennel=472|Felguard=6115|Felguard Elite=8717|Felguard Sentinel=249229|Felika=3367|Felpaw Scavenger=8960|Felpaw Wolf=8959|Felslayer=3774|Fen Lord=1041|Feral Crag Coyote=2728|Ferocious Grizzled Bear=1778|Fetid Corpse=1270|Fillius Fizzlespinner=5100|Fimble Finespindle=5127|Fimbo Greasemitz=259962|Finbus Geargrind=1676|Fire Roc=5429|Firebrand Grunt=9259|Firebrand Invoker=9262|Firebrand Legionnaire=9260|Firebrand Pyromancer=9264|Firegut Brute=7035|Firegut Ogre=7033|Firemane Flamecaller=4334|Firemane Scout=4329|Firetail Scorpid=9698|Fizzix Boomshot=260566|Fizzlefuse=248200|Flakk=3168|Flamekin Rager=9779|Flamekin Sprite=9777|Flamekin Torcher=9778|Flamescale Dragonspawn=7042|Fleeting Plainstrider=3246|",
"Fleshripper=1109|Foreman Marcrid=1844|Forest Lurker=1195|Forest Spider=30|Foreststrider=2322|Foreststrider Fledgling=2321|Forlorn Sentinel=260451|Foulbelly=2601|Foulweald Totemic=3750|Fradd Swiftgear=2682|Franklin Lloyd=11031|Fras Siabi=11058|Frast Dokner=1698|Frayfeather Hippogryph=5300|Freezing Ghoul=1796|Fremal Doohickey=3181|Frenzied Plaguehound=8598|Frenzied Pterrordax=9167|Fritz Fizzle=256733|Frost Elemental=260152|Frostmane Seer=1397|Frostmane Troll Whelp=706|Frostmaul Giant=7428|Frostsaber=7431|Frostsaber Huntress=7433|Frostsaber Pride Watcher=7434|Frostsaber Stalker=7432|Frostwolf Battleguard=14285|Furious Shadowforge Digger=257429|Fyldan=4223|Gabrielle Chase=3298|Gagsprocket=3495|Galak Marauder=4099|Galak Mauler=4095|Galak Stormer=4097|Galak Windchaser=4096|Galvan the Ancient=7802|Garek=2888|Garyanne Fleezlebop=257437|Gearcutter Cogspinner=5175|Gelihast=6243|Gelkis Marauder=4653|",
"Gelman Stonehand=5513|Gelvas Grimegate=14828|General Drakkisath=10363|Geofram Bouldertoe=4254|George Candarte=2698|Georgio Bolero=1346|Gerald Crawley=3090|Ghak Healtouch=1470|Gharash=8176|Ghok'kah=6567|Ghostfang Alpha=249225|Ghostpaw Howler=3824|Ghostpaw Runner=3823|Ghoul=846|Ghoul Ravener=10406|Giant Ashenvale Bear=3811|Giant Buzzard=2831|Giant Darkfang Spider=4415|Giant Grizzled Bear=1797|Giant Moss Creeper=2349|Giant Plains Creeper=2565|Giant Wetlands Crocolisk=2089|Giant Yeti=2251|Gibbert=3000|Gigget Zipcoil=12958|Gikkix=8137|Gilveradin Sunchaser=7801|Gimble Thistlefuzz=5157|Gina MacGregor=843|Glasshide Basilisk=5419|Glasshide Petrifier=5421|Glassweb Spider=5856|Gloria Femmel=3085|Glutinous Ooze=6559|Glyx Brewright=2848|Gnarlpine Defender=2010|Gnarlpine Gardener=2007|Gnarlpine Mystic=7235|Gnarlpine Shaman=2009|Gnaz Blunderflame=2687|Gnomeregan Evacuee=7843|Goblin Pit Boss=4496|Godan=3345|",
"Gogger Geomancer=11917|Golem Lord Argelmach=8983|Golnir Bouldertoe=4256|Golorn Frostbeard=1692|Gor'mak=248197|Goraluk Anvilcrack=10899|Gorbold Steelhand=6301|Gordok Brute=11441|Gordok Mauler=11442|Gordok Ogre-Mage=11443|Gordunni Battlemaster=5238|Gordunni Brute=5232|Gordunni Ogre Mage=5237|Gordunni Shaman=5236|Goretusk=157|Gorg=256655|Gorgrash=261932|Gorhak=253139|Gorishi Tunneler=6555|Gorishi Wasp=6551|Gorzeeki Wildeyes=14437|Graham Van Talen=4586|Granny Finespindle=258306|Grarnik Goodstitch=2627|Graud=2820|Gravelsnout Digger=4113|Gravelsnout Surveyor=4116|Gravelsnout Vermin=4112|Grawl=2908|Great Courser=4019|Great Goretusk=547|Great Wavethrasher=6349|Greater Duskbat=1553|Greater Lava Spider=5858|Greater Obsidian Elemental=7032|Greater Plainstrider=3244|Greater Rock Elemental=2736|Greater Tarantula=505|Green Recluse=569|Grellkin=1989|Grembly=257317|Gremlock Pilsnor=1699|Greta Mosshoof=10922|",
"Gretchen Vogel=3086|Gretta Finespindle=1466|Gretta Ganter=8508|Greymist Coastrunner=2202|Greymist Oracle=2207|Greymist Seer=2203|Greymist Tidehunter=2208|Grimtak=3881|Grimtotem Bandit=10758|Grimtotem Geomancer=10760|Grimtotem Naturalist=7726|Grimtotem Raider=7725|Grimtotem Shaman=7727|Grimtotem Sorcerer=11913|Grimtotem Stomper=10759|Gritjaw Basilisk=4728|Grizzek=255895|Grizzle=9028|Grizzled Black Bear=1188|Groddoc Ape=5260|Groddoc Thunderer=5262|Grolkar=253163|Grondal Moonbreeze=4193|Groum Stonebeard=10277|Ground Pounder=9396|Grub=3443|Grumnus Steelshaper=5164|Gruna=3708|Grungle=255891|Guillaume Sorouy=3557|Gunder Thornbush=960|Gur'dok=256658|Gurubashi Warrior=11355|Gusting Vortex=8667|Gwyn Farrow=5886|Gyth=10339|Hagg Taurenbane=5859|Hagrus=3335|Hahrana Ironhide=11098|Hakkari Priest=11830|Halavuul Cragwind=252388|Haldarr Trickster=6126|Halea=253096|Hamlin Atkins=3547|Hammered Patron=9554|",
"Hammon Karwn=2810|Hamur=263440|Hank the Hammer=7798|Hannah Akeley=4575|Haren Swifthoof=2478|Harggan=8161|Harklan Moongrove=3956|Harn Longcast=5940|Harnor=8152|Harvest Golem=36|Harvest Reaper=115|Harvest Watcher=114|Hastings=257743|Hatecrest Myrmidon=5334|Hatecrest Serpent Guard=5333|Hatecrest Siren=5337|Hatecrest Sorceress=5336|Hatecrest Warrior=5331|Haunting Vision=4472|Hazzali Sandreaver=5454|Hazzali Stinger=5450|Hazzali Swarmer=5451|Hazzali Wasp=5441|Hazzali Worker=5452|Heavy War Golem=5854|Hecklefang Stalker=4128|Hederine Initiate=7461|Hederine Manastalker=7462|Hederine Slayer=7463|Hekshi=261961|Heldan Galesong=4307|Helenia Olden=4897|Henry Stern=8696|Herble Baubbletump=3133|Hermit Ortell=15194|Hgarth=11074|Highborne Apparition=6116|Highborne Lichling=6117|Highland Lashtail=1016|Highland Razormaw=1018|Highland Strider=2559|Highland Thrasher=2560|Hillsbrad Miner=2269|Hillsbrad Tailor=2264|",
"Himmik=11187|Hive'Regal Spitfire=11732|Hive'Zora Tunneler=11726|Hive'Zora Wasp=11727|Hnaz Blunderflame=249968|Hogger=448|Homer Stonefield=894|Horde Deforester=11681|Horde Grunt=11682|Horde Peon=11656|Horde Scout=11680|Horde Shaman=11683|Horthus=3323|Houndmaster Loksey=3974|Hraq=3477|Hula'mahi=3490|Hulking Gritjaw Basilisk=4729|Hulking Mountain Lion=2407|Hurklor=2844|Iaadaria Bitterwind=253004|Ice Elemental=266749|Ice Thistle Yeti=7458|Impsy=14470|Incendosaur=9318|Indari Sunseam=251993|Infernal Sentry=7136|Inferno Elemental=5852|Innkeeper Anderson=2352|Innkeeper Belm=1247|Innkeeper Boorand Plainswind=3934|Innkeeper Firebrew=5111|Innkeeper Fizzgrimble=7733|Innkeeper Helbrek=1464|Innkeeper Saelienne=6735|Innkeeper Shay=2388|Innkeeper Shyria=7736|Innkeeper Thulbek=5814|Innkeeper Thulfram=7744|Innkeeper Zizplink=255894|Ironbeak Hunter=7099|Ironbeak Owl=7097|Ironbeak Screecher=7098|Irontree Stomper=7139|",
"Ironus Coldsteel=11146|Ivy Leafrunner=10924|Jabbey=8139|Jade Ooze=2656|Jadefire Betrayer=7108|Jadefire Rogue=7106|Jadefire Trickster=7107|Jademir Boughguard=5320|Jademir Oracle=5317|Jademir Tree Warder=5319|Jadenvis Seawatcher=3700|Jaedenar Adept=7115|Jaedenar Cultist=7112|Jaedenar Legionnaire=9862|Jaedenar Warlock=7120|Jalane Ayrole=9584|James Halloran=2094|James Van Brunt=4596|Jammal'an the Prophet=5710|Jandia=4877|Janet Hommers=8150|Jangdor Swiftstrider=7854|Jannos Ironwill=1471|Jaquilina Dramet=2483|Jark=3164|Jarkal Mossmeld=6868|Jarund Stoutstrider=11805|Jase Farlane=12941|Jason Lemieux=3544|Jasper Fel=1325|Jaxin Chong=2837|Jaysin Lanyda=3542|Jazzik=3498|Jazzrik=9179|Jeeda=4083|Jemma Quikswitch=11028|Jenna Lemkenilli=11037|Jennabink Powerseam=1454|Jessara Cordell=1318|Jessir Moonbow=11019|Jhag=11066|Jhordy Lapforge=14743|Jillian Tanner=5565|Jim'bek=248202|Jimmy the Bleeder=14281|Jinky Twizzlefixxit=6730|",
"Johan Focht=3555|Jormund Stonebrow=5153|Josef Gregorian=4576|Joseph Moore=4589|Josephine Lister=4578|Joshua Kien=2115|Joshua Maclure=258|Joy Ar'nareth=11707|Jubie Gadgetspring=8678|Jun'ha=6574|Jungle Stalker=687|Jungle Thunderer=1114|Juo=262388|Jutak=2843|Kaga Wildhoof=265810|Kaita Deepforge=5512|Kal'tinzan=265788|Kalldan Felmoon=5783|Kalsey Sanden=256731|Kamari=5811|Kania=15419|Karen Taylor=790|Karm Ironquill=372|Karn Stonehoof=2998|Karolek=3365|Katherine Lee=252084|Kawnie Softbreeze=3072|Kaylaena Springwhisper=249235|Kayren Soothallow=2401|Kazan Mogosh=1237|Keeg Gibn=1697|Keena=2821|Keldric Boucher=1257|Kelsey Fargo=247226|Kelsey Yance=2664|Kendor Kabonka=340|Kersok Prond=1456|Khara Deepwater=1684|Khole Jinglepocket=13435|Khur Hornstriker=15175|Kil'hala=3484|Killian Sanatha=5748|Kilram=11192|Kilxx=3497|Kirala Fairgrass=262024|Kireena=9636|Kithas=3346|Kitta Firewind=11072|Kixxle=8305|Knaz Blunderflame=8679|",
"Kobold Digger=1236|Kobold Geomancer=476|Kobold Tunneler=475|Kobold Vermin=6|Kobold Worker=257|Kodo Bull=2973|Kodo Calf=2972|Kodo Matriarch=2974|Kolkar Battle Lord=4636|Kolkar Centaur=4632|Kor'gar=260565|Kor'geld=3348|Kor'jus=3329|Kray=11047|Kreg Bilmn=1691|Kriggon Talsone=4305|Krinkle Goodsteel=5411|Kris Legace=3536|Krulmoo Fullmoon=3703|Krunn=3175|Krusk=2229|Kul Tiras Sailor=3128|Kulwia=12043|Kum'isha the Collector=7363|Kurdram Stonehammer=6297|Kurll=3621|Kurzen Commando=938|Kurzen Jungle Fighter=937|Kylanna=3964|Kylanna Windwhisper=7948|Kyndri=4190|Kyrai=3561|Kzixx=3134|Lady Anacondra=3671|Laer Stepperunner=3689|Laird=4200|Lake Frenzy=6033|Lake Thresher=14357|Lalina Summermoon=11070|Lamar Veisilli=1671|Land Rager=5465|Lardan=3958|Large Crag Boar=1126|Larion=9118|Lashtail Raptor=686|Lavinia Crowe=4616|Lawrence Schneider=1300|Leech Stalker=1111|Legashi Hellcaller=6202|Legashi Rogue=6201|Legashi Summoner=247248|",
"Legion Hound=6071|Leo Sarn=5758|Leonard Porter=12942|Lesser Felguard=3772|Lesser Infernal=4676|Lesser Rock Elemental=2735|Lesser Water Elemental=691|Lhara=14846|Lilith the Lithe=11191|Lilliam Sparkspindle=5518|Lilly=5757|Lilyssia Nightbreeze=5499|Lindea Rabonne=2383|Lindsay Ashlock=791|Lingering Highborne=7864|Linzy Blackbolt=246795|Living Blaze=6521|Living Decay=8606|Living Storm=9397|Lizbeth Cromwell=4574|Lizzarik=3658|Llana=3970|Lo'Grosh=2453|Loch Crocolisk=1693|Loch Frenzy=1193|Logannas=8157|Lohgan Eva=1672|Longtooth Howler=5287|Longtooth Runner=5286|Lookout Captain Lolo Longstriker=14634|Lorax=10918|Lord Roccor=9025|Lord Serpentis=3673|Lorelae Wintersong=12022|Loslor Rudge=1694|Lost Barrens Kodo=3234|Lost One Cook=1106|Lost One Hunter=759|Lost One Muckdweller=760|Lost Whelp=1043|Lotherias=6034|Lotwil Veriatus=2921|Lucan Cordell=1317|Lucien Tosselwrench=2920|Lyranne Feathersong=2303|Lyreena Duskblade=265811|",
"Mabel Solaj=227|Magar=3363|Mage Hunter=4681|Magister Kalendris=11487|Magma Elemental=5855|Magnus Frostwake=11278|Magram Mauler=4645|Magram Necromancer=253272|Magram Windchaser=4641|Magram Wrangler=4640|Magus Tirth=6548|Mahani=3704|Mahu=3005|Major Mattingly=14394|Mak=3008|Makaru=3357|Makasgar=13157|Makrinni Razorclaw=6350|Makrura Clacker=3103|Malcomb Wynn=11067|Maleki the Pallid=10438|Malgin Barleybrew=5848|Malissa=3135|Maliynn=3961|Mallen Swain=2394|Malyfous Darkhammer=10637|Malygen=2803|Manahound=8718|Mangy Mountain Boar=1191|Mangy Wolf=525|Mani Winterhoof=3010|Mannoroc Lasher=11697|Maraudine Stormer=4658|Marcy Baker=256390|Marek Ironheart=1154|Maria Lumere=1313|Marsh Oracle=752|Marshal Bluewall=17080|Martha Wellsworth=259860|Martine Tramblay=3550|Mary Edras=4591|Masat T'andr=11874|Master Mycologist Shurome=259585|Master Smith Burninate=14624|Matt Johnson=3137|Mavralyn=4186|Mazk Snipeshot=2685|",
"Mazzogore=252457|Me'lynn=4159|Meilosh=11557|Mekgineer Thermaplugg=7800|Melanie Sable=259287|Melasa Fairmend=257007|Melbin Powderfuse=260562|Meliri=12024|Mesa Buzzard=2579|Messana Crestwind=257022|Miao'zan=3184|Micha Yance=2381|Michelle Belle=2329|Milla Fairancora=11041|Millie Gregorian=4577|Mindless Zombie=1501|Mine Spider=43|Mirda=253097|Mirefin Coastrunner=4362|Mirefin Murloc=4359|Mirefin Oracle=4363|Mirefin Warrior=4360|Mishta=15179|Mist Creeper=1781|Mivin Shadowweave=256735|Molkar=253140|Monstrous Crawler=1088|Monstrous Plaguebat=8602|Montarr=4878|Moodan Sungrain=3883|Moonkin=10158|Moonrage Leatherworker=3533|Moonrage Tailor=3531|Moorat Longstride=3076|Mor Grayhoof=16080|Mordresh Fire Eye=7357|Mosh'Ogg Warmonger=709|Moss Stalker=1780|Mossflayer Scout=8560|Mossflayer Shadowhunter=8561|Mosshide Brute=1012|Mosshoof Courser=8761|Mosshoof Runner=8759|Mot Dawnstrider=11071|Mother Smolderweb=10596|",
"Mottled Raptor=1020|Mottled Worg=1766|Mountain Boar=1190|Mountain Buzzard=1194|Mountain Lion=2406|Mountaineer Haggis=2524|Mrs. Winters=2134|Muck Frenzy=8236|Muck Splash=8837|Muckshell Clacker=4401|Muckshell Scrabbler=4404|Muculent Ooze=6556|Mudcrush Durtfeet=4503|Mudduk=1382|Mudrock Borer=4399|Mudrock Burrower=4398|Mudrock Snapjaw=4400|Mudrock Spikeshell=4397|Mudrock Tortoise=4396|Mudsnout Shaman=2373|Mugglefin=10643|Muggol Breezebeard=257296|Mukdrak=11025|Mukomonji=262306|Mummified Atal'ai=5263|Murache=257322|Murk Spitter=5225|Murkgill Hunter=4458|Murkgill Warrior=4461|Murloc Coastrunner=126|Murloc Flesheater=422|Murloc Forager=46|Murloc Hunter=458|Murloc Minor Oracle=456|Murloc Netter=513|Murloc Oracle=517|Murloc Scout=578|Murloc Shorestriker=1083|Murloc Tidecaller=545|Murloc Tidehunter=127|Murloc Warrior=171|Muuran=8878|Mylentha Riverbend=11795|Mystic Yayo'jin=14739|Mystlash Flayer=3722|",
"Mythrin'dir=4229|Na'zok=256728|Naal Mistrunner=3027|Nadyia Maneweaver=3605|Naga Explorer=1907|Naleeia Tattermend=257018|Nan Mistrunner=3017|Nanaya=261809|Nandar Branson=2380|Nantar=3959|Nardstrum Copperpinch=13429|Narg the Taskmaster=79|Narianna=12029|Narillasanz=2447|Narj Deepslice=2814|Narkk=2663|Narret Shadowgrove=3614|Narv Hidecrafter=8153|Nasalanna Windsinger=257020|Nata Dawnstrider=3012|Nathanos Blightcaller=11878|Natheril Raincaller=2084|Neal Allen=1448|Nefaru=534|Nergal=12959|Nerrist=1148|Nessa Shadowsong=10118|Nether Sorceress=4684|Nethergarde Elite=7851|Nethergarde Engineer=5997|Nethergarde Foreman=5998|Nethergarde Soldier=5999|Nida Winterhoof=3014|Nightbane Dark Runner=205|Nilith Lokrav=8439|Nimar the Slayer=2606|Nina Lightbrew=8178|Nina Surefire=256729|Nioma=8160|Nissa Firestone=5150|Nixx Sprocketspring=8126|Nixxrax Fillamug=2832|Nogg=3412|Northspring Harpy=5362|Northspring Roguefeather=5363|",
"Norzsh=267328|Noxious Flayer=4346|Noxious Plaguebat=8601|Nurse Neela=5759|Nyalah Brightfire=257006|Nyassa Swiftdraught=257019|Nyoma=4265|Obsidian Elemental=7031|Odd Child=249713|Ogg'marr=4879|Oglethorpe Obnoticus=7406|Okothos Ironrager=11177|Old Man Heming=2626|Ormer Ironbraid=1078|Orokk Omosh=7790|Ortak Lomgok=244512|Othesia Evengale=252380|Outcast Necromancer=11559|Outfitter Eric=8681|Overlord Runthak=14392|Overmaster Pyron=9026|Ozwin Ironsprocket=253395|Pa'zula=266881|Paige=267000|Pand Stonebinder=2798|Patrice Dwyer=3551|Patricia Egan=275322|Pawani=248201|Penney Copperpinch=13420|Pesterhide Hyena=4248|Pesterhide Snarler=4249|Peter Galen=7866|Petra Grossen=9273|Pexmit=266901|Pikkle=8128|Plague Lurker=1824|Plague Ravager=8520|Plaguebat=8600|Plaguehound=8597|Plaguehound Runt=8596|Plains Creeper=2563|Plugger Spazzring=9499|Portal Seeker=5981|Prairie Stalker=2959|Prairie Wolf Alpha=2960|Pratt McGrubben=7852|",
"Primal Ooze=6557|Primitive Owlbeast=2928|Prince Nazjak=2779|Professor Thaddeus Paleo=14847|Prowler=118|Pusillin=14354|Putrid Gargoyle=8534|Pyall Silentstride=3067|Pygmy Tide Crawler=2231|Pygmy Venom Web Spider=539|Pyrewood Leatherworker=3532|Pyrewood Sentry=1894|Pyrewood Tailor=3530|Pyrewood Watcher=1891|Pyroguard Emberseer=9816|Pyromancer Loregrain=9024|Qia=11189|Quartermaster Lewis=491|Quartermaster Miranda Breechlock=11536|Quartermaster Zigris=9736|Quel'Lithien Protector=12322|Quickpetal Lasher=261780|Quinn Yorick=1951|Raan Wildwind=263664|Rabid Blisterpaw=5427|Rabid Dire Wolf=565|Rabid Longtooth=5288|Rabid Shardtooth=7446|Rabid Thistle Bear=2164|Rage Scar Yeti=5296|Ragged Owlbeast=7450|Raging Cliff Stormer=4009|Raging Moonkin=10160|Raging Owlbeast=7451|Raging Reef Crawler=2236|Raging Rot Hide=1943|Raging Thunder Lizard=4726|Ragnar Thunderbrew=1267|Randal Worth=11096|Ranik=3499|Rann Flamespinner=1474|",
"Rartar=8177|Ras Frostwhisper=10508|Ravasaur=6505|Ravasaur Hunter=253214|Ravasaur Juvenile=261898|Ravasaur Matriarch=253215|Ravasaur Runner=6506|Ravenclaw Drudger=1974|Ravenclaw Slave=1866|Ravenous Darkhound=1549|Rawrk=5943|Rayan Dawnrisen=11705|Razorclaw the Butcher=3886|Razorfen Battleguard=7873|Razorfen Thornweaver=7874|Razormane Battleguard=3114|Razormane Geomancer=3269|Razormane Scout=3112|Razzeric=4706|Redridge Basher=446|Redridge Mystic=430|Reef Frenzy=2173|Rekkul=3334|Relic Guardian=260326|Rhapsody Shindigger=5634|Rhiannon Davis=11049|Ribbly Screwspigot=9543|Ribbly's Crony=10043|Ridge Huntress=2732|Ridge Stalker=2731|Rigglefuzz=2817|Rikqiz=2699|Riverpaw Mystic=453|Riverpaw Taskmaster=98|Rizz Loosebolt=2684|Rizzle Brassbolts=4720|Roberto Pupellyverbos=277|Rock Elemental=92|Rock Stalker=11739|Rock Worm=11788|Rockhide Boar=524|Rockjaw Bonesnapper=1117|Rockjaw Trogg=707|Rogue Flame Spirit=4036|",
"Rogvar=1386|Ronald Burch=4553|Rot Hide Brute=1939|Rotgath Stonebeard=10276|Rotting Behemoth=1812|Roxxik=11017|Rumbling Exile=2592|Ruppo Zipcoil=2688|Saenorion=4225|Salazar Bloch=4581|Sally Swiftwrench=267337|Salma Saldean=235|Salt Flats Scavenger=4154|Salt Flats Vulture=4158|Saltscale Oracle=873|Saltspittle Puddlejumper=3737|Saltspittle Warrior=3739|Saltstone Crystalhide=4151|Saltwater Crocolisk=1151|Saltwater Snapjaw=2505|Sam Sarsaparilla=263399|Samor Festivus=1457|Samuel Van Brunt=4597|Sand Crawler=830|Sand Skitterer=11738|Sandfury Firecaller=5647|Sandfury Hideskinner=5645|Sarah Tanner=7868|Saru Steelfury=3355|Savannah Highmane=3243|Savannah Huntress=3415|Sawtooth Crocolisk=1082|Sawtooth Snapper=1087|Scalding Elemental=10756|Scalding Whelp=2725|Scalebane Royal Guard=1050|Scarlet Cavalier=1836|Scarlet Cleric=9449|Scarlet Curate=9450|Scarlet Enchanter=9452|Scarlet Hunter=1831|Scarlet Medic=10605|",
"Scarlet Praetorian=9448|Scarlet Preserver=4280|Scarlet Scout=4281|Scarlet Smith=1885|Scarlet Spellbinder=4494|Scarlet Trainee=6575|Scarlet Warder=9447|Scarshield Sentry=9044|Scholomance Adept=10469|Scholomance Dark Summoner=11582|Scooty=7853|Scorched Guardian=2726|Scorching Elemental=272319|Scorpashi Lasher=4697|Scorpashi Snapper=4696|Scorpid Dunestalker=5424|Scorpid Hunter=5422|Scorpid Reaver=4140|Scorpid Terror=4139|Scorpok Stinger=5988|Scott Carevin=3138|Scourge Champion=8529|Scourge Guard=8527|Scourge Soldier=8523|Scourge Warder=8525|Scout Raroul=262143|Screeching Roguefeather=4101|Se'Jib=7871|Sea Elemental=5461|Sea Spray=5462|Searing Ghoul=1795|Searing Hatchling=4323|Searing Infernal=6073|Searing Lava Spider=5857|Searing Roc=5430|Searing Whelp=4324|Seeker Aqualon=14269|Seersa Copperpinch=13432|Selina Weston=3548|Sellandus=5567|Sentinel Amarassan=5916|Serge Hinott=2391|Seril Scourgebane=11193|",
"Servant of Azora=1949|Servant of Ilgalar=819|Sewa Mistrunner=3029|Sewer Beast=3581|Shade of Ambermoon=12199|Shade of the Archmage=246020|Shadethicket Bark Ripper=3784|Shadethicket Oracle=3931|Shadethicket Raincaller=3783|Shadethicket Wood Shaper=3781|Shadetooth=260325|Shadowforge Geologist=7030|Shadowforge Ruffian=4845|Shadowforge Tunneler=2739|Shadowhide Darkweaver=429|Shadowmage=8550|Shadowmaw Panther=684|Shadowsworn Adept=6006|Shadowsworn Cultist=6004|Shadowy Assassin=2434|Shaina Fuller=2327|Shan'ti=3342|Shankys=3333|Shardtooth Bear=7444|Shardtooth Mauler=7443|Shatterspear Troll=10919|Sheendra Tallgrass=8145|Shelene Rhobart=3549|Shen'dralar Provisioner=14371|Sheri Zipstitch=2669|Shore Crawler=1216|Shore Strider=5359|Short John Mithril=14508|Sickly Refugee=2054|Silithid Creeper=3250|Silithid Hive Drone=4133|Silt Crawler=922|Silvermane Stalker=2926|Silvermane Wolf=2924|Simon Tanner=5564|",
"Singed Basilisk=4042|Skeletal Fiend=531|Skeletal Flayer=1783|Skeletal Sorcerer=1784|Skeletal Terror=1785|Skeletal Warlord=1788|Skullsplitter Axe Thrower=696|Skullsplitter Beastmaster=784|Skullsplitter Hunter=669|Skullsplitter Mystic=780|Skullsplitter Warrior=667|Skullsplitter Witch Doctor=670|Sky Shadow=7376|Slaughterhouse Protector=12263|Slavecrusher Grox=258966|Slavering Ghoul=1791|Slitherblade Myrmidon=4714|Slitherblade Naga=4711|Slitherblade Sea Witch=4719|Sludginn=14433|Sly Garrett=2622|Smith Argus=514|Smith Slagtree=14737|Smudge Thunderwood=6779|Snagglespear=5786|Snang=2855|Snapjaw=2408|Snapjaw Crocolisk=1152|Snarl=1383|Sneed=643|Snow Tracker Wolf=1138|Solakar Flamewreath=10264|Son of Arkkoroc=6144|Soolie Berryfizz=5178|Sos'mol=257281|Southern Sand Crawler=2544|Southsea Cutthroat=3383|Southsea Freebooter=7856|Southsea Pirate=7855|Sovik=3413|Spark Nilminer=9272|Sparkleshell Snapper=4143|",
"Sparkleshell Tortoise=4142|Spectral Citizen=10384|Spectral Researcher=10499|Spectral Tutor=10498|Spek=262284|Spigot Operator Luglunket=7408|Spined Crawler=3814|Spirestone Mystic=9198|Spirestone Warlord=9216|Spiteflayer=8299|Spitelash Battlemaster=7885|Spitelash Enchantress=7886|Spitelash Myrmidon=6196|Spitelash Screamer=6193|Spitelash Siren=6195|Spitelash Warrior=6190|Splinter Fist Fire Weaver=891|Splinter Fist Firemonger=1251|Springspindle Fizzlegear=5174|Sprite Darter=5278|Sprite Jumpsprocket=11026|Starving Dire Wolf=213|Starving Snickerfang=5984|Steeljaw Snapper=14123|Stegodon=6501|Stephen Ryback=5482|Stitched Horror=8543|Stondry Darkhammer=256730|Stone Behemoth=2157|Stone Guardian=6560|Stonelash Flayer=11737|Stonelash Pincer=11736|Stonelash Scorpid=11735|Stonesplinter Bonesnapper=1164|Stonetusk Boar=113|Stonevault Bonesnapper=2893|Stonevault Shaman=2894|Storm Bay Oracle=6351|Storm Bay Warrior=6371|",
"Stormscale Siren=2180|Strange Hermit=251684|Stranglethorn Raptor=685|Stranglethorn Tigress=772|Strashaz Myrmidon=4368|Strashaz Serpent Guard=4366|Strashaz Warrior=4364|Strigid Owl=1995|Strigid Screecher=1996|Stuart Fleming=3178|Suffering Highborne=7523|Suffering Victim=6547|Sumi=3356|Summoned Guardian=2794|Sunscale Screecher=3255|Super-Seller 680=12246|Surf Crawler=3107|Surf Glider=5431|Suspicious Adventurer=262033|Sutara Plainstalker=264078|Swamp Jaguar=767|Swamp Ooze=4391|Swamp Talker=950|Swampwalker=764|Swampwalker Elder=765|Swirling Vortex=9377|Swoop=2970|Sylvanna Forestmoon=11042|Syndicate Assassin=2246|Syndicate Highwayman=2586|Syndicate Mercenary=2589|Syndicate Sentry=2243|Syndicate Spy=2242|Syurana=3779|Tabetha=6546|Taladan=4213|Taleen Shimmerthread=251991|Tally Berryfizz=5177|Taloned Swoop=2971|Talra=253166|Tamar=3366|Tangled Horror=766|Tansy Puddlefizz=5162|Tar Creeper=6527|Tar Lurker=6518|",
"Tarantula=442|Tarhus=3500|Tari'qa=3482|Tarn=11084|Taronn Redfeather=10921|Taskmaster Fizzule=7233|Taur Stonehoof=2999|Tawny Grisette=4554|Teg Dawnstrider=3011|Tel'Athir=5500|Telonis=4212|Tendris Warpwood=11489|Tepa=3004|Thaddeus Webb=4617|Thamner Pol=2326|Tharynn Bouden=66|Thaurissan Firewalker=7037|The Beast=10430|The Ravenous=262072|Theramore Deserter=5057|Theramore Infiltrator=4834|Theramore Marine=3385|Theramore Preserver=3386|Therum Deepforge=5511|Thistle Bear=2163|Thistlefur Totemic=3922|Thistleshrub Dew Collector=5481|Thistleshrub Rootshaper=5485|Thomas Mordan=4562|Thonys Pillarstone=11065|Thorkaf Dragoneye=7867|Thrag Stonehoof=10278|Thrawn Boltar=1690|Thultash=982|Thultazor=983|Thund=2857|Thunderhead=3239|Thunderhead Consort=6380|Thunderhead Hippogryph=6375|Thunderhead Patriarch=6379|Thunderhead Skystormer=6378|Thunderhead Stagwing=6377|Thundering Boulderkin=4120|Thundering Exile=2762|",
"Thundering Invader=14462|Thurgrum Deepforge=4259|Thurman Mullby=1285|Thuzadin Acolyte=10399|Thuzadin Shadowcaster=10398|Tide Crawler=2232|Tidelord Rrurgaz=16072|Tilli Thistlefuzz=5158|Timbermaw Pathfinder=6184|Timbermaw Ursa=6189|Timbermaw Warrior=6185|Timberweb Recluse=8762|Timothy Worthington=11052|Tinkerwiz=3494|Tirisfal Farmer=1934|Tognus Flintfire=1241|Tomas=1430|Tormus Deepforge=6031|Torn Fin Coastrunner=2375|Torn Fin Muckdweller=2374|Torn Fin Oracle=2376|Torn Fin Tidehunter=2377|Tortured Druid=12178|Torwa Pathfinder=9619|Toxic Horror=7132|Trained Razorbeak=2657|Trak'gen=3313|Traugh=3478|Trenton Lighthammer=7804|Trianna=11050|Trigg Ironhand=265866|Trigore the Lasher=3652|Trixie Quikswitch=11029|Truk Wildbeard=4782|Tunkk=2819|Tunnel Rat Geomancer=1174|Twilight Avenger=11880|Twilight Fire Guard=5861|Twilight Geolord=11881|Twilight Overlord=15213|Twizwick Sprocketgrind=10993|Tynnus Venomsprout=5169|",
"Ug'thok=10266|Ugbert=270919|Ugkragg=257673|Ullanna=4194|Ulthaan=3960|Ulthir=4226|Uma Bartulm=4899|Umi Rumplesnicker=10305|Un'Goro Gorilla=6514|Una=3007|Undead Excavator=624|Unliving Mossflayer=11291|Unseen=3094|Unseen Servant=8538|Unstable Sentinel=246017|Uthok=1149|Uthrar Threx=1703|Vaean=4228|Valdaron=4189|Valiena Swiftgale=257005|Vampiric Duskbat=1554|Vance Undergloom=5695|Vanessa Sellers=251978|Vargus=15176|Vartha Rockmane=267331|Vayn Moongaze=254151|Vectus=10432|Veenix=4086|Vendor-Tron 1000=12245|Vengeful Ancient=4030|Venom Belcher=10417|Venom Mist Lurker=1822|Venom Web Spider=217|Venomhide Ravasaur=6508|Venture Co. Builder=4070|Venture Co. Drone=7067|Venture Co. Engineer=3992|Venture Co. Foreman=675|Venture Co. Hireling=2975|Venture Co. Laborer=2976|Venture Co. Logger=3989|Venture Co. Machine Smith=3993|Venture Co. Mechanic=1097|Venture Co. Miner=1094|Venture Co. Overseer=3286|Venture Co. Shredder=4260|",
"Venture Co. Strip Miner=674|Venture Co. Supervisor=2979|Venture Co. Tinkerer=677|Venture Co. Worker=2978|Verdantine Boughguard=12477|Verdantine Oracle=12478|Verdantine Tree Warder=12479|Veren Tallstrider=3050|Vhan=11051|Vharr=1146|Vi'el=16015|Vicious Gray Bear=2354|Vicious Night Web Spider=1555|Vicious Owlbeast=2927|Victor Ward=11048|Vidra Hearthstove=1963|Vikki Lonsav=2808|Vile Familiar=3101|Vile Fin Lakestalker=1909|Vile Fin Muckdweller=1545|Vile Fin Oracle=1908|Vile Fin Puddlejumper=1543|Vile Fin Shredder=1767|Vile Fin Tidecaller=1958|Vile Fin Tidehunter=1768|Vile Priestess Hexx=7995|Vilebranch Aman'zasi Guard=2648|Vilebranch Blood Drinker=2646|Vilebranch Hideskinner=2644|Vilebranch Scalper=4466|Vilebranch Shadow Hunter=2645|Vilebranch Shadowcaster=2642|Vilebranch Soothsayer=4467|Vilebranch Witch Doctor=2640|Vira Younghoof=5939|Vivianna=7947|Vizzklick=6568|Volchan=10119|Voloren=4222|Voodoo Troll=3206|",
"Vosur Brakthel=1246|Wailing Highborne=2178|Wailing Spectre=12377|Wallace the Blind=3534|Walter Mason=267325|Wandering Forest Walker=7584|Wandering Protector=12836|War Reaver=7039|Warpwood Moss Flayer=7100|Warpwood Shredder=7101|Warpwood Treant=11462|Warsong Shredder=11684|Warug=5398|Wastewander Assassin=5623|Wastewander Bandit=5618|Wastewander Rogue=5615|Wastewander Scofflaw=7805|Wastewander Shadow Mage=5617|Wastewander Thief=5616|Watery Invader=14458|Wave Strider=5361|Weapon Technician=8920|Webbed Mudsnout Gnoll=261928|Webwood Lurker=1998|Webwood Venomfang=1999|Wendigo=1135|Wenna Silkbeard=2679|Werg Thickblade=12943|Wetlands Crocolisk=1400|Whirlwind Ripper=11576|Whirlwind Shredder=11578|Whirlwind Stormwalker=11577|Whuut=11046|Wik'Tar=12962|Wild Buck=3816|Wild Gryphon=2347|Wildspawn Hellcaller=11457|Wildthorn Lurker=3821|Wildthorn Stalker=3819|Wildthorn Venomspitter=3820|William Pickman=265944|",
"Willow=13656|Windfury Matriarch=2965|Windfury Sorceress=2964|Windfury Wind Witch=2963|Windshear Geomancer=4003|Winter Wolf=1131|Winterfall Den Watcher=7440|Winterfall Totemic=7441|Winterfall Ursa=7438|Winterspring Owl=7455|Winterspring Screecher=7456|Witchwing Windcaller=3280|Witherbark Berserker=2558|Witherbark Broodguard=2686|Witherbark Headhunter=2556|Witherbark Hideskinner=2651|Witherbark Sadist=2653|Witherbark Shadow Hunter=2557|Witherbark Troll=2552|Withered Ancient=3919|Withered Protector=7149|Withered Warrior=7327|Woodpaw Mongrel=5249|Woodpaw Mystic=5254|Woodpaw Reaver=5255|Woodpaw Trapper=5251|Worg=1765|Wrahk=3485|Wrathtail Priestess=3944|Wrathtail Sea Witch=3715|Wretched Zombie=1502|Writhing Highborne=2177|Writhing Mage=7075|Wuark=3167|Wulmort Jinglepocket=13433|Wunna Darkmane=3081|Xandar Goodbeard=1685|Xavaric=10648|Xavathras=9454|Xavian Hellcaller=3757|Xizk Goodstitch=2670|Xizzer Fizzbolt=11185|",
"Xylinnia Starshine=7949|Yanni Stoutheart=1682|Yarr Hammerstone=5392|Yeh'kinya=8579|Yelmak=3347|Yonada=5944|Young Black Ravager=923|Young Fleshripper=199|Young Goretusk=454|Young Mesa Buzzard=2578|Young Murk Thresher=4388|Young Panther=683|Young Stranglethorn Tiger=681|Young Wendigo=1134|Young Wetlands Crocolisk=1417|Yuka Screwspigot=9544|Zalas Witherbark=2605|Zamja=3399|Zan Shivsproket=6777|Zannok Hidepiercer=12956|Zansoa=5942|Zanzil Hunter=1489|Zanzil Naga=1491|Zanzil Witch Doctor=1490|Zanzil Zombie=1488|Zap Farflinger=14742|Zarena Cromwind=2482|Zargh=3489|Zarrin=6286|Zelizax=262044|Zerril Softbreeze=251905|Zet'gan=244511|Zhevra Charger=3426|Zixil=3537|Ziz Fizziks=4201|Zorbin Fandazzle=14637|Zukk'ash Tunneler=5247|",
}
-- When a recipe turns yellow and grey: spell:yellow:grey (from the game client)
FF.skillUps = [[
2149:40:70 2152:30:60 2153:45:75 2158:95:125 2159:70:100 2160:65:95 2161:80:110 2162:70:100 2163:70:100 2164:80:110 2165:90:105 2166:120:145 2167:100:125 2168:110:135 2169:100:125 2329:55:95 2331:65:105 2332:70:110 2333:165:205 2334:80:120 2335:90:130 2385:45:70 2386:65:100 2387:35:60 2389:50:85 2392:50:85 2393:35:60 2394:50:85 2395:65:100 2396:65:100 2397:60:95 2399:85:120 2401:95:130 2402:80:115 2403:105:140 2406:90:110 2538:45:85 2539:50:90 2540:45:85 2541:90:130
2542:90:130 2543:115:155 2544:115:155 2545:125:165 2546:120:160 2547:135:175 2548:130:170 2549:140:180 2657:25:70 2658:100:125 2659:65:115 2660:15:55 2661:70:110 2662:50:90 2663:20:60 2664:90:115 2665:40:55 2666:85:125 2667:95:135 2668:120:150 2670:120:150 2672:125:155 2673:135:165 2674:100:115 2675:150:180 2737:55:95 2738:60:100 2739:65:105 2740:115:145 2741:120:150 2742:125:155 2795:60:100 2835:175:225 2837:215:265 2881:20:40 2963:25:50 2964:70:85 3115:15:55 3116:40:55 3117:100:115
3170:60:100 3171:120:160 3172:135:175 3173:145:185 3174:145:185 3175:275:315 3176:150:190 3177:155:195 3188:175:215 3230:80:120 3275:30:60 3276:50:100 3277:80:150 3278:115:185 3292:110:150 3293:70:110 3294:85:125 3295:130:160 3296:135:165 3297:150:180 3304:50:75 3307:130:140 3308:170:185 3319:60:100 3320:45:85 3321:70:110 3323:75:115 3324:75:115 3325:75:115 3326:50:90 3328:115:145 3330:130:160 3331:135:165 3333:140:170 3334:150:180 3336:155:185 3337:100:125 3370:120:160 3371:100:140 3372:130:170
3373:160:200 3376:170:210 3377:150:190 3397:150:190 3398:175:215 3399:190:230 3400:215:255 3420:125:175 3421:275:325 3448:185:225 3449:190:230 3450:195:235 3451:200:240 3452:180:220 3453:215:255 3454:220:260 3491:110:140 3492:160:185 3493:175:200 3494:155:180 3495:170:195 3496:180:205 3497:200:225 3498:185:210 3500:200:225 3501:165:190 3502:170:195 3503:190:215 3504:160:185 3505:175:200 3506:155:180 3507:170:195 3508:180:205 3511:195:220 3513:185:210 3515:200:225 3569:165:165 3753:55:85 3755:30:65 3756:70:100
3757:75:110 3758:100:135 3759:80:110 3760:145:165 3761:90:120 3762:100:125 3763:85:115 3764:145:170 3765:140:165 3766:125:150 3767:125:150 3768:130:155 3769:140:165 3770:135:160 3771:150:170 3772:150:170 3773:170:190 3774:155:175 3775:165:185 3776:175:195 3777:190:210 3778:180:200 3779:195:215 3780:145:165 3813:145:175 3816:50:70 3817:90:105 3818:135:145 3839:110:120 3840:50:85 3841:60:95 3842:70:105 3843:85:120 3844:105:140 3845:80:115 3847:80:115 3848:110:145 3849:120:155 3850:110:145 3851:125:160
3852:125:155 3854:140:170 3855:125:160 3856:135:160 3857:150:180 3858:155:185 3859:145:175 3860:160:190 3861:170:200 3862:185:215 3863:165:195 3864:185:215 3865:145:150 3866:110:145 3868:125:160 3869:120:130 3870:130:140 3871:145:155 3872:160:170 3873:175:185 3914:50:85 3915:35:60 3918:20:40 3919:30:60 3920:30:60 3922:45:60 3923:60:90 3924:80:110 3925:80:110 3926:95:125 3928:105:135 3929:85:95 3930:85:95 3931:90:105 3932:115:145 3933:130:160 3934:130:160 3936:130:155 3937:105:155 3938:105:155
3939:145:170 3940:145:170 3941:120:170 3942:125:175 3944:125:175 3945:125:145 3946:125:145 3947:125:145 3949:155:180 3950:140:190 3952:165:190 3953:145:195 3954:170:195 3955:175:200 3956:175:200 3957:175:195 3958:160:180 3959:180:200 3960:185:205 3961:170:210 3962:175:215 3963:175:215 3965:185:225 3966:205:225 3967:190:230 3968:215:235 3969:220:240 3971:220:240 3972:200:240 3973:110:140 3977:90:120 3978:135:160 3979:200:220 4094:215:255 4096:160:180 4097:160:180 4508:55:95 4942:230:270 5244:65:95 5763:150:200
6412:50:90 6413:60:100 6414:75:115 6415:90:130 6416:90:130 6417:130:170 6418:140:180 6419:150:190 6458:160:185 6499:90:130 6500:165:205 6501:130:170 6510:170:220 6517:115:145 6518:145:175 6521:95:130 6617:90:130 6618:195:235 6624:175:215 6661:185:205 6686:75:110 6688:115:150 6690:130:160 6692:145:175 6693:160:190 6695:170:200 6702:95:125 6703:100:130 6704:165:185 6705:185:205 7126:40:70 7133:105:130 7135:115:140 7147:155:175 7149:165:185 7151:170:190 7153:180:200 7156:185:205 7179:120:160 7183:55:95
7213:215:255 7221:155:185 7222:165:190 7223:185:210 7224:190:215 7255:130:170 7256:160:200 7257:210:250 7258:205:245 7259:210:250 7408:80:120 7418:20:25 7420:70:110 7421:5:10 7426:90:130 7428:80:120 7430:70:90 7443:80:120 7454:95:135 7457:100:140 7623:50:85 7624:50:85 7629:60:95 7630:60:95 7633:70:105 7639:100:135 7643:115:150 7745:130:170 7748:105:145 7751:45:85 7752:45:85 7753:90:130 7754:90:130 7755:140:180 7766:105:145 7771:110:150 7776:115:155 7779:115:155 7782:115:155 7786:120:160
7788:120:160 7793:130:170 7795:130:170 7817:100:130 7818:80:85 7827:90:130 7828:190:230 7836:80:100 7837:150:170 7841:130:170 7845:165:205 7857:145:185 7859:145:185 7861:150:190 7863:150:190 7867:150:190 7892:120:155 7893:120:155 7928:150:210 7929:180:240 7934:80:150 7935:130:200 7953:95:125 7954:105:130 7955:115:140 8238:125:165 8240:120:160 8243:185:225 8322:90:120 8334:115:130 8339:115:130 8367:115:155 8465:50:85 8467:110:145 8483:135:145 8489:150:160 8604:45:85 8607:80:120 8681:125:175 8687:165:215
8691:205:255 8694:215:265 8758:135:165 8760:130:140 8762:135:145 8764:155:185 8766:160:190 8768:125:130 8770:175:205 8772:160:190 8774:165:195 8776:50:85 8780:140:170 8782:145:175 8784:150:180 8786:160:190 8789:165:195 8791:170:190 8793:175:205 8795:175:205 8797:180:210 8799:180:200 8802:185:215 8804:190:220 8880:65:105 8895:245:265 9058:40:70 9059:40:70 9060:55:85 9062:55:85 9064:60:90 9065:75:105 9068:100:130 9070:100:125 9072:120:145 9074:120:145 9145:125:150 9146:135:160 9147:135:160 9148:140:165
9149:145:170 9193:145:165 9194:145:165 9195:160:180 9196:170:190 9197:170:190 9198:175:195 9201:180:200 9202:185:205 9206:190:210 9207:195:215 9208:195:215 9269:150:175 9271:150:170 9273:160:200 9513:100:140 9811:160:185 9813:160:185 9814:175:200 9818:180:205 9820:185:210 9916:200:225 9918:175:185 9920:175:185 9921:175:185 9926:200:220 9928:200:220 9931:205:225 9933:205:225 9935:210:230 9937:210:230 9939:210:230 9945:215:235 9950:215:235 9952:220:240 9954:220:240 9957:225:245 9959:225:245 9961:225:245 9964:230:250
9966:230:250 9968:230:250 9970:230:250 9972:235:255 9974:240:260 9979:240:260 9980:240:260 9983:65:105 9985:155:185 9986:135:165 9987:140:170 9993:210:235 9995:220:245 9997:225:250 10001:230:255 10003:235:260 10005:240:265 10007:245:270 10009:245:270 10011:250:275 10013:255:280 10015:260:285 10097:175:175 10098:230:230 10482:175:175 10487:195:215 10490:195:215 10499:200:220 10507:200:220 10509:200:220 10511:205:225 10516:205:225 10518:205:225 10520:210:230 10525:215:235 10529:215:235 10531:215:235 10533:215:235 10542:220:240 10544:220:240
10546:220:240 10548:225:245 10550:225:245 10552:225:245 10554:230:250 10556:230:250 10558:230:250 10560:230:250 10562:235:255 10564:235:255 10566:240:260 10568:240:260 10570:245:265 10572:245:265 10574:245:265 10619:220:240 10621:220:240 10630:225:245 10632:245:265 10647:245:265 10650:250:270 10840:210:270 10841:240:300 11341:245:295 11342:285:335 11343:325:375 11357:255:305 11358:295:345 11400:285:335 11447:190:230 11448:220:260 11449:205:245 11450:215:255 11451:220:260 11453:225:265 11454:200:225 11456:225:265 11458:225:250 11459:240:280 11460:245:285
11461:250:290 11464:250:290 11465:250:290 11466:255:295 11467:255:295 11468:255:295 11472:260:300 11473:260:300 11476:265:305 11477:265:305 11478:265:305 11479:240:280 11480:240:280 11643:200:220 12044:40:60 12045:50:85 12046:75:110 12047:95:130 12048:185:215 12049:185:215 12050:190:220 12052:190:220 12053:195:225 12055:195:225 12056:195:225 12059:185:195 12060:195:225 12061:185:195 12062:200:230 12063:200:230 12064:190:200 12065:205:235 12066:205:235 12067:205:235 12069:205:235 12070:205:235 12071:205:235 12072:205:235 12073:205:235 12074:205:235
12075:195:205 12076:210:240 12077:200:210 12078:210:240 12079:210:240 12080:200:210 12081:215:245 12082:215:245 12083:215:245 12084:215:245 12085:205:215 12086:215:245 12087:215:245 12088:215:245 12089:205:215 12090:220:250 12091:145:155 12092:220:250 12093:155:185 12259:155:180 12260:15:55 12584:150:190 12585:175:195 12586:175:195 12587:195:215 12589:195:235 12590:175:215 12591:200:240 12594:225:245 12595:225:245 12596:210:250 12597:230:250 12599:215:255 12603:215:255 12607:240:260 12609:220:260 12614:240:260 12615:245:265 12616:245:265 12617:250:270
12618:250:270 12619:235:275 12620:260:280 12621:245:285 12622:265:285 12624:270:290 12715:205:205 12717:225:245 12718:225:245 12754:235:275 12755:230:270 12758:265:285 12759:260:280 12760:205:245 12895:205:205 12897:230:250 12899:225:245 12902:230:250 12903:235:255 12905:245:265 12906:250:270 12907:255:275 12908:260:280 13028:215:255 13220:185:235 13228:225:275 13229:265:315 13230:305:355 13378:130:170 13380:135:175 13419:135:175 13421:140:180 13464:140:180 13485:155:195 13501:155:195 13503:165:205 13522:160:200 13529:170:210 13536:165:205 13538:165:205
13607:170:210 13612:170:210 13617:170:210 13620:170:210 13622:175:215 13626:175:215 13628:175:215 13631:175:215 13635:175:215 13637:180:220 13640:180:220 13642:185:225 13644:190:230 13646:190:230 13648:190:230 13653:195:235 13655:195:235 13657:195:235 13659:200:240 13661:200:240 13663:205:245 13687:210:250 13689:215:255 13693:215:255 13695:220:260 13698:220:260 13700:220:260 13702:220:260 13746:225:265 13794:225:265 13815:230:270 13817:230:270 13822:230:270 13836:235:275 13841:235:275 13846:240:280 13858:240:280 13868:245:285 13882:245:285 13887:245:285
13890:245:285 13898:285:325 13905:250:290 13915:250:290 13917:250:290 13931:255:295 13933:255:295 13935:255:295 13937:260:300 13939:260:300 13941:265:305 13943:265:305 13945:265:305 13947:270:310 13948:270:310 14293:75:115 14379:130:135 14380:180:185 14807:110:150 14809:175:215 14810:195:235 14891:230:230 14930:220:240 14932:220:240 15255:200:240 15292:260:280 15293:265:285 15294:270:290 15295:275:295 15296:280:300 15596:285:325 15628:205:210 15633:205:205 15833:245:285 15853:165:205 15855:215:255 15856:215:255 15861:215:255 15863:215:255 15865:215:255
15906:240:280 15910:240:280 15915:265:305 15933:265:305 15935:45:85 15972:180:205 15973:190:215 16153:250:250 16639:230:235 16640:230:235 16641:230:235 16642:245:265 16643:245:265 16644:250:270 16645:255:275 16646:260:280 16647:260:280 16648:265:285 16649:265:285 16650:265:285 16651:270:290 16652:275:295 16653:275:295 16654:280:300 16655:285:305 16656:285:305 16657:290:310 16658:290:310 16659:290:310 16660:285:305 16661:290:310 16662:295:315 16663:295:315 16664:295:315 16665:295:315 16667:280:300 16724:310:330 16725:300:320 16726:300:320 16728:290:310
16729:320:340 16730:300:320 16731:305:325 16732:305:325 16741:320:340 16746:295:310 16969:275:300 16970:275:300 16971:280:305 16973:280:305 16978:280:305 16983:285:310 16984:290:315 16985:290:315 16988:320:340 16990:320:340 16991:295:315 16992:320:340 16993:320:340 16994:320:340 16995:320:340 17180:250:260 17181:250:260 17187:275:290 17551:250:260 17552:270:310 17553:275:315 17554:280:320 17555:285:325 17557:290:330 17559:275:290 17561:275:290 17562:275:290 17563:275:290 17564:275:290 17565:275:290 17566:275:290 17570:295:335 17571:295:335 17572:300:340
17573:300:340 17574:305:345 17575:305:345 17576:305:345 17577:305:345 17578:305:345 17580:310:350 17634:315:330 17635:315:330 17636:315:330 17637:315:330 17638:315:330 18238:265:305 18239:265:305 18240:280:320 18241:265:305 18242:280:320 18243:290:330 18244:290:330 18245:315:355 18246:315:355 18247:315:355 18401:210:215 18402:225:255 18403:225:255 18404:225:255 18405:230:260 18406:230:260 18407:230:260 18408:230:260 18409:240:270 18410:235:265 18411:230:260 18412:240:270 18413:240:270 18414:240:270 18415:240:270 18416:240:270 18417:245:275 18418:245:275
18419:245:275 18420:245:275 18421:245:275 18422:250:280 18423:250:280 18424:250:280 18434:250:280 18436:260:290 18437:255:285 18438:255:285 18439:260:290 18440:270:300 18441:260:290 18442:260:290 18444:265:295 18445:270:300 18446:270:300 18447:285:315 18448:290:320 18449:275:305 18450:275:305 18451:275:305 18452:295:325 18453:280:310 18454:310:340 18455:315:345 18456:310:340 18457:310:340 18458:310:340 18560:270:300 18629:260:320 18630:290:350 19047:225:235 19048:250:270 19049:255:275 19050:255:275 19051:260:280 19052:260:280 19053:260:280 19054:310:330
19055:265:285 19058:225:245 19059:265:285 19060:265:285 19061:265:285 19062:265:285 19063:270:290 19064:270:290 19065:270:290 19066:270:290 19067:270:290 19068:270:290 19070:275:295 19071:275:295 19072:275:295 19073:275:295 19074:280:300 19075:280:300 19076:280:300 19077:280:300 19078:280:300 19079:280:300 19080:280:300 19081:285:305 19082:285:305 19083:285:305 19084:285:305 19085:285:305 19086:285:305 19087:290:310 19088:290:310 19089:290:310 19090:290:310 19091:295:315 19092:295:315 19093:320:340 19094:310:330 19095:310:330 19097:310:330 19098:300:320
19100:300:320 19101:300:320 19102:305:325 19103:305:325 19104:310:330 19107:310:330 19435:285:315 19567:270:290 19666:75:95 19667:125:145 19668:175:195 19669:250:260 19788:250:260 19790:280:300 19791:280:300 19792:280:300 19793:285:305 19794:290:310 19795:295:315 19796:295:315 19799:305:325 19800:305:325 19814:295:315 19815:305:325 19819:310:330 19825:310:330 19830:320:340 19831:320:340 19833:320:340 20008:275:315 20009:290:330 20010:315:355 20011:320:360 20012:290:330 20013:315:355 20014:285:325 20015:305:345 20016:300:340 20017:285:325 20020:280:320
20023:315:355 20024:295:335 20025:320:360 20026:295:335 20028:310:350 20029:305:345 20030:315:355 20031:320:360 20032:320:360 20033:315:355 20034:320:360 20035:320:360 20036:320:360 20051:310:350 20201:250:260 20626:265:305 20648:75:85 20649:125:135 20650:175:180 20916:215:255 21143:45:85 21144:75:115 21175:240:280 21913:190:215 21923:210:250 21931:210:250 21940:190:230 21943:185:205 21945:165:175 22331:225:225 22480:265:305 22704:320:340 22711:185:205 22732:310:330 22761:315:355 22797:320:340 22808:230:270 22866:310:340 22867:295:325 22868:295:325
22869:295:325 22870:295:325 22902:290:320 22921:310:330 22922:310:330 22923:310:330 22926:320:340 22927:320:340 22928:320:340 23066:150:175 23067:150:175 23068:150:175 23069:200:220 23070:250:270 23071:270:280 23077:280:300 23078:285:305 23079:285:295 23080:275:295 23081:310:330 23082:320:340 23096:275:285 23129:260:270 23190:125:135 23399:155:175 23486:285:305 23489:285:305 23507:250:270 23628:285:305 23629:300:320 23632:285:305 23633:320:340 23662:270:300 23663:305:334 23664:270:300 23665:305:335 23703:285:305 23704:315:335 23705:285:305 23706:315:335
23787:300:360 23800:310:350 23801:310:350 23802:320:360 24418:160:200 24654:310:330 24655:275:295 24801:325:365 24901:300:330 24902:300:330 24903:300:330 24912:320:340 24913:320:340 24914:320:340 24940:100:125 25081:320:360 25082:320:360 25124:30:65 25125:160:180 25126:210:230 25127:260:280 25128:285:305 25704:120:160 25954:215:255 26011:320:340 26085:230:260 26086:260:290 26277:265:305 26279:310:330 26403:220:250 26407:220:250 26416:125:150 26417:125:150 26418:125:150 26420:175:200 26421:175:200 26422:175:200 26423:225:250 26424:225:250 26425:225:250
26426:275:285 26427:275:285 26428:275:285 26442:245:265 26443:295:315 27658:205:235 27659:245:275 27660:270:300 27830:320:340 27832:320:340 27837:310:350 28327:295:315 44950:250:255 44953:0:0 44958:250:255 428424:125:150 435841:170:200 435848:170:200 1213622:320:360 1213626:320:360 1219577:320:360 1219578:320:360 1219579:320:360 1219580:320:360 1219581:320:360 1219587:320:360 1220623:320:360 1220624:320:360 1229432:20:20 1229504:20:20 1229517:20:20 1229705:20:20 1229737:1:5 1229745:20:20 1230117:20:20 1230161:20:20 1230171:20:20 1230564:20:20 1230643:20:20 1230656:20:20
1231583:290:330 1244421:260:270 1244431:55:95 1244432:85:125 1244433:135:175 1244434:175:215 1244435:230:270 1244436:290:330 1244645:85:125 1244646:135:175 1244647:175:215 1244648:230:270 1245246:10:15 1245250:10:15 1245287:10:15 1245320:10:15 1245321:10:15 1248458:110:150 1248459:120:160 1248460:165:205 1248461:205:245 1248497:225:265 1248498:225:265 1248500:260:300 1248505:265:305 1248509:235:275 1248510:230:270 1248511:240:280 1248528:270:310 1248599:315:355 1248607:320:360 1248636:320:360 1248640:320:360 1248645:320:360 1248650:320:360 1248661:320:360 1248665:320:360 1248668:295:300 1248703:140:180 1248739:140:180
1248745:140:180 1248748:140:180 1248752:140:180 1248754:140:180 1248755:140:180 1248757:140:180 1248760:140:180 1248805:140:180 1248974:225:265 1249006:225:265 1249015:225:265 1249019:225:265 1249057:225:265 1249058:225:265 1249059:225:265 1249060:225:265 1249061:225:265 1249064:225:265 1249069:225:265 1249070:225:265 1249071:225:265 1249107:285:325 1249112:285:325 1249114:285:325 1249128:320:360 1249152:320:360 1249154:320:360 1249630:50:90 1249631:130:155 1249632:230:270 1249633:50:90 1249634:130:155 1249957:30:45 1249958:105:125 1249959:155:185 1249960:195:235 1249961:220:250 1249962:260:290 1249963:30:45 1249964:105:120
1249965:135:145 1249966:185:195 1249967:215:225 1249968:255:270 1250142:230:245 1250144:280:310 1250145:280:310 1250146:285:315 1250147:280:310 1250148:280:310 1250149:280:310 1250150:280:310 1250151:200:220 1250152:280:310 1250153:230:245 1250154:115:150 1250155:195:220 1250156:35:75 1250157:80:95 1250158:280:310 1250776:200:205 1250777:280:285 1250778:255:260 1250779:50:55 1250780:100:105 1250781:150:155 1250782:200:205 1250783:155:160 1250784:205:210 1250785:290:295 1250786:285:290 1250787:280:285 1250788:30:35 1250789:80:85 1250790:180:185 1250791:125:130 1250792:290:295 1250793:20:25 1250794:70:75 1250795:120:125
1250796:170:175 1250797:280:285 1250798:155:160 1250799:280:285 1250800:305:310 1250801:100:105 1250802:140:145 1251729:40:45 1251730:90:95 1251731:140:145 1251732:190:195 1251733:240:245 1251734:290:295 1251735:45:50 1251736:95:100 1251737:145:150 1251738:195:200 1251739:245:250 1251740:295:300 1251741:35:40 1251742:85:90 1251743:135:140 1251744:185:190 1251745:235:240 1251747:285:290 1251748:280:285 1251749:270:275 1251751:250:255 1251752:285:290 1251753:285:290 1252229:40:40 1252230:40:40 1252231:40:40 1252232:130:160 1252233:135:165 1252234:135:165 1252235:140:170 1252236:155:185 1252237:85:85 1252238:85:85
1252239:85:85 1252240:85:85 1252241:85:85 1252242:100:100 1252243:100:100 1252244:100:100 1252245:100:100 1252246:100:100 1252247:130:130 1252248:130:130 1252249:130:130 1252250:130:130 1252251:130:130 1252252:115:145 1252253:115:145 1252254:115:145 1252255:115:145 1252256:115:145 1252257:110:140 1252258:110:140 1252259:110:140 1252260:110:140 1252261:110:140 1252262:85:125 1252263:85:125 1252264:85:125 1252265:85:125 1252266:85:125 1252267:140:170 1252268:140:170 1252269:140:170 1252270:140:170 1252271:140:170 1252272:155:185 1252273:155:185 1252274:155:185 1252275:155:185 1252276:155:185 1252277:125:155 1252278:125:155
1252279:125:155 1252280:125:155 1252281:125:155 1252282:170:195 1252283:175:200 1252284:185:210 1252285:190:215 1252286:195:220 1252287:200:225 1252288:200:225 1252289:215:235 1252290:215:235 1252291:220:240 1252292:235:255 1252293:240:260 1252294:240:260 1252295:205:205 1252296:205:205 1252297:205:205 1252298:205:205 1252299:205:205 1252300:255:255 1252301:255:255 1252302:255:255 1252303:255:255 1252304:255:255 1252310:260:280 1252311:260:280 1252312:260:280 1252313:260:280 1252314:260:280 1252315:200:225 1252316:200:225 1252317:200:225 1252318:200:225 1252319:200:225 1252320:270:290 1252321:270:290 1252322:270:290 1252323:270:290
1252324:270:290 1252325:230:250 1252326:230:250 1252327:230:250 1252328:230:250 1252329:230:250 1252330:250:275 1252331:250:275 1252332:250:275 1252333:250:275 1252334:250:275 1252335:260:280 1252336:260:280 1252337:265:285 1252338:275:295 1252339:275:295 1252340:290:310 1252341:290:310 1252344:320:340 1252345:320:340 1252346:320:340 1252348:320:340 1252349:320:340 1252350:320:340 1252351:110:140 1252352:125:155 1252353:155:180 1252354:185:210 1252355:190:215 1252356:200:220 1252357:210:230 1252358:215:235 1252359:215:235 1252360:230:250 1252361:235:255 1252362:270:290 1252363:270:290 1252364:280:305 1252365:290:310 1252366:320:340
1252367:320:340 1252368:320:340 1252566:125:165 1254965:235:255 1254966:235:255 1254967:320:340 1254968:320:340 1254969:320:340 1254970:320:340 1254971:300:320 1254972:300:320 1254973:290:310 1254974:290:310 1254975:280:300 1254976:280:300 1254977:275:295 1254978:275:295 1254979:275:295 1254980:275:295 1254981:275:295 1254982:270:290 1254983:270:290 1254984:270:290 1254985:270:290 1254986:255:255 1254987:255:255 1254988:255:255 1254989:255:255 1254990:270:290 1254991:270:290 1254992:260:280 1254993:260:280 1254994:255:275 1254995:255:275 1254996:255:275 1254997:255:275 1254998:250:270 1254999:250:270 1255000:220:240 1255001:220:240
1255002:220:240 1255003:220:240 1255004:220:240 1255005:220:240 1255006:220:240 1255007:220:240 1255008:205:205 1255009:205:205 1255010:205:205 1255011:205:205 1255012:320:340 1255013:320:340 1255014:320:340 1255015:320:340 1255016:320:340 1255017:300:320 1255018:300:320 1255019:295:315 1255020:295:315 1255021:290:310 1255022:290:310 1255023:290:310 1255024:285:305 1255025:285:305 1255026:280:300 1255027:280:300 1255028:280:300 1255029:275:295 1255030:275:295 1255031:270:290 1255032:270:290 1255033:270:290 1255034:270:290 1255035:270:290 1255036:255:255 1255037:255:255 1255038:255:255 1255039:255:255 1255040:255:255 1255041:260:280
1255042:260:280 1255043:255:275 1255044:255:275 1255045:255:275 1255046:255:275 1255047:255:275 1255048:255:275 1255049:255:275 1255050:245:265 1255051:245:265 1255052:245:265 1255053:245:265 1255054:245:265 1255055:230:250 1255056:230:250 1255057:230:250 1255058:230:250 1255059:230:250 1255060:205:205 1255061:205:205 1255062:205:205 1255063:205:205 1255064:205:205 1255065:195:215 1255066:195:215 1255067:195:215 1255068:195:215 1255069:195:215 1255070:195:215 1255071:195:215 1255073:205:225 1255074:205:225 1255075:155:155 1255076:155:155 1255077:155:155 1255078:155:155 1255079:155:155 1255080:155:155 1255081:155:155 1255082:150:170
1255083:150:170 1255084:150:170 1255085:150:170 1255086:150:170 1255087:150:170 1255088:130:130 1255089:130:130 1255090:130:130 1255091:130:130 1255092:130:130 1255093:130:130 1255095:155:175 1255096:155:175 1255097:135:160 1255098:135:160 1255099:135:160 1255100:135:160 1255101:135:160 1255102:135:160 1255103:135:160 1255104:125:150 1255105:125:150 1255106:125:150 1255107:125:150 1255108:125:150 1255109:125:150 1255110:105:105 1255111:105:105 1255112:105:105 1255113:105:105 1255114:105:105 1255115:105:105 1255116:110:135 1255117:110:135 1255118:110:135 1255119:110:135 1255120:110:135 1255121:110:135 1255123:95:110 1255124:95:110
1255125:100:125 1255126:100:125 1255127:100:125 1255128:100:125 1255129:100:125 1255130:100:125 1255131:80:80 1255132:80:80 1255133:80:80 1255134:80:80 1255135:80:80 1255136:80:80 1255137:90:120 1255138:90:120 1255139:90:120 1255140:90:120 1255141:90:120 1255142:90:120 1255143:40:40 1255144:40:40 1255145:40:40 1255146:40:40 1257013:30:65 1257017:75:110 1257368:55:55 1257369:55:55 1257370:85:120 1257371:85:120 1257372:85:120 1257373:85:120 1257374:85:120 1257375:85:120 1257376:80:80 1257377:80:80 1257378:80:80 1257379:80:80 1257380:80:80 1257381:80:80 1257382:100:135 1257383:100:135
1257384:100:135 1257385:100:135 1257386:100:135 1257387:100:135 1257388:110:145 1257389:110:145 1257390:110:145 1257391:110:145 1257392:110:145 1257393:110:145 1257394:105:105 1257395:105:105 1257396:105:105 1257397:105:105 1257398:105:105 1257399:105:105 1257400:125:160 1257401:125:160 1257402:125:160 1257403:125:160 1257404:125:160 1257405:125:160 1257406:130:160 1257407:130:160 1257408:130:160 1257409:130:160 1257410:130:160 1257411:130:160 1257412:135:140 1257413:130:130 1257414:130:130 1257415:130:130 1257416:130:130 1257417:130:130 1257418:130:130 1257419:145:175 1257420:145:175 1257421:145:175 1257422:145:175 1257423:145:175
1257424:145:175 1257425:160:190 1257426:145:145 1257427:145:145 1257428:145:145 1257429:145:145 1257430:145:145 1257431:145:145 1257432:165:195 1257433:170:200 1257434:180:210 1257435:185:215 1257436:185:215 1257437:185:215 1257438:185:215 1257439:185:215 1257440:185:215 1257441:185:215 1257442:185:215 1257443:205:215 1257444:195:195 1257445:195:195 1257446:195:195 1257447:195:195 1257448:195:195 1257449:195:195 1257450:210:240 1257451:210:240 1257452:210:240 1257453:210:240 1257454:210:240 1257455:210:240 1257456:220:250 1257457:220:250 1257458:220:250 1257459:220:250 1257460:220:250 1257461:220:250 1257462:230:260 1257463:230:260
1257464:230:260 1257465:230:260 1257466:230:260 1257467:230:260 1257468:230:260 1257469:230:260 1257470:230:260 1257471:230:260 1257472:240:270 1257473:240:240 1257474:240:240 1257475:240:240 1257476:240:240 1257477:240:240 1257478:240:240 1257479:250:280 1257480:250:280 1257481:250:280 1257482:250:280 1257483:250:280 1257484:250:280 1257485:255:285 1257486:265:295 1257487:265:295 1257488:260:290 1257489:265:295 1257490:265:295 1257491:270:300 1257492:270:300 1257493:275:305 1257494:275:305 1257495:315:345 1259341:230:290 1259342:90:160 1259343:160:220 1259344:225:285 1259345:295:355 1259347:120:190 1259348:220:280 1259349:280:340
1262975:140:140 1262978:145:145 1262980:140:140 1262982:300:300 1262985:140:140 1262990:140:140 1262996:140:140 1262998:300:300 1263001:300:300 1263005:140:140 1263031:125:125 1263032:140:140 1263034:140:140 1263041:140:140 1263056:140:140 1263067:300:300 1263070:300:300 1263071:300:300 1263073:300:300 1263078:300:300 1263079:300:300 1263080:300:300 1263082:300:300 1263083:300:300 1263425:20:20 1266893:25:30 1266905:25:35 1266906:55:65 1266907:100:105 1266908:130:180 1266909:145:150 1266910:145:195 1266911:150:170 1266912:175:180 1266913:200:225 1266914:190:195 1266915:210:230 1266916:200:240 1266917:215:220 1266918:215:245
1266919:245:265 1266920:230:235 1266921:240:245 1266922:240:280 1266923:270:290 1266924:250:255 1266925:275:280 1266926:275:280 1266927:275:295 1266928:285:290 1266929:285:305 1266930:320:340 1266931:320:340 1266932:320:340 1266933:320:340 1266934:320:340 1266935:320:340 1266936:320:340 1266937:320:340 1266938:320:340 1266940:320:340 1270633:30:45 1270635:40:55 1283400:95:95 1286792:190:205 1286796:150:160 1291341:205:205 1292920:320:330 1292921:320:330 1292923:320:330 1292924:320:330 1292925:320:330 1292926:320:330 1292927:320:330 1292928:320:330 1292929:320:330 1292930:320:330 1292931:320:330 1292932:320:330 1292933:320:330
1292934:320:330 1292935:320:330 1292936:320:330 1292937:320:330 1292938:320:330 1292939:320:330 1292940:320:330 1292941:320:330 1292942:320:330 1292943:320:330 1292944:320:330 1292945:320:330 1292946:320:330 1292947:320:330 1292948:320:330 1292949:320:330 1292950:320:330 1292951:320:330 1292952:320:330 1292953:320:330 1292954:320:330 1292955:320:330 1292956:320:330 1292957:320:330 1292958:320:330 1292959:320:330 1292960:320:330 1292961:320:330 1292962:320:330 1292963:320:330 1292964:320:330 1292965:320:330 1292966:320:330 1292967:320:330 1292968:320:330 1292969:320:330 1292970:320:330 1292971:320:330 1292972:320:330 1292973:320:330
1292974:320:330 1292975:320:330 1292976:320:330 1292977:320:330 1292978:320:330 1292979:320:330 1292980:320:330 1292981:320:330 1292982:320:330 1292983:320:330 1292984:320:330 1292985:320:330 1292986:320:330 1292987:320:330 1292988:320:330 1293088:125:145 1293559:320:330 1293560:320:330 1293561:320:330 1293562:320:330 1293849:310:320 1293850:310:320 1294014:280:285 1294054:295:300 1294289:170:180 1295805:220:240 1295834:200:230 1297120:290:295 1297121:295:300 1297122:295:300 1297123:290:295 1297124:295:300 1297125:295:300 1297126:290:295 1297127:295:300 1297128:295:300 1297129:290:295 1297130:295:300 1297131:295:300 1297132:290:295
1297133:295:300 1297134:295:300 1297135:290:295 1297136:295:300 1297137:295:300 1297138:290:295 1297139:295:300 1297140:295:300 1297141:290:295 1297142:295:300 1297143:295:300 1299914:320:330 1299915:320:330 1299916:320:330 1299917:320:330 1301421:65:70 1301422:55:60 1301423:60:65 1301424:55:60 1301425:65:70 1301426:60:65 1301427:65:70 1301428:55:60 1301429:60:65 1301430:55:60 1301431:65:70 1301432:60:65 1301433:65:70 1301434:55:60 1301435:60:65 1301436:55:60 1301437:65:70 1301438:60:65 1301439:65:70 1301440:55:60 1301441:60:65 1301442:55:60 1301443:65:70 1301444:60:65 1301445:65:70
1301446:55:60 1301447:60:65 1301448:55:60 1301449:65:70 1301450:60:65 1301451:65:70 1301452:55:60 1301453:60:65 1301454:55:60 1301455:65:70 1301456:60:65 1301457:65:70 1301458:55:60 1301459:60:65 1301460:55:60 1301461:65:70 1301462:60:65 1301463:65:70 1301464:55:60 1301465:60:65 1301466:55:60 1301468:65:70 1301469:60:65 1301526:185:190 1301527:185:190 1301528:185:190 1301529:185:190 1301530:185:190 1301531:185:190 1301532:185:190 1301533:185:190 1301534:185:190 1301535:185:190 1301536:185:190 1301537:185:190 1301538:185:190 1301539:185:190 1301540:185:190 1301541:185:190 1302161:65:80
1302598:60:70 1302604:40:50 1306522:310:325 1306542:310:325 1308178:180:185 1308179:180:185 1308180:180:185 1308183:205:210 1308184:205:210 1308185:205:210 1308186:205:210 1317270:280:300 1317279:275:290 1317958:90:95 1317959:170:175 1317960:235:240 1317961:290:295 1317962:115:120 1317963:200:205 1317964:275:280 1319313:245:255 1328948:280:300
]]
FF.quests = { -- quests that come before one that gives a recipe: level, side, place, who gives it, name
  [5]="17;A;1431:18.2:56.3;Jitters;Jitters' Growling Gut",
  [7]="0;A;1429:48.9:41.6;Marshal McBride;Kobold Camp Cleanup",
  [15]="0;A;1429:48.9:41.6;Marshal McBride;Investigate Echo Ridge",
  [17]="38;A;1432:37.1:49.4;Ghak Healtouch;Uldaman Reagent Run",
  [21]="0;A;1429:48.9:41.6;Marshal McBride;Skirmish at Echo Ridge",
  [36]="9;A;1436:60.0:19.4;Verna Furlbrow;Westfall Stew",
  [38]="9;A;1436:56.4:30.6;Salma Saldean;Westfall Stew",
  [93]="17;A;1431:73.8:43.5;Chef Grual;Dusky Crab Cakes",
  [163]="17;A;1431:75.3:48.7;Elaine Carevin;Raven Hill",
  [182]="0;A;1426:25.0:75.8;Grelin Whitebeard;The Troll Cave",
  [218]="0;A;1426:25.0:75.8;Grelin Whitebeard;The Stolen Journal",
  [428]="10;H;1421:43.4:40.8;High Executor Hadrec;Lost Deathstalkers",
  [429]="10;H;1421:53.4:13.4;Rane Yorick;Wild Hearts",
  [430]="10;H;1421:43.4:40.8;Apothecary Renferrel;Return to Quinn",
  [469]="18;A;1437:49.8:39.4;Einar Stonegrip;Daily Delivery",
  [471]="18;A;1437:8.5:55.7;James Halloran;Apprentice's Duties",
  [484]="18;A;1437:8.5:55.7;James Halloran;Young Crocolisk Skins",
  [496]="19;H;1424:61.5:19.1;Apothecary Lydon;Elixir of Suffering",
  [499]="19;H;1424:61.5:19.1;Apothecary Lydon;Elixir of Suffering",
  [501]="21;H;1424:61.5:19.1;Apothecary Lydon;Elixir of Pain",
  [705]="30;-;1418:42.4:52.9;Rigglefuzz;Pearl Diving",
  [710]="35;-;1418:25.8:45.0;Lotwil Veriatus;Study of the Elements: Rock",
  [711]="35;-;1418:25.8:45.0;Lotwil Veriatus;Study of the Elements: Rock",
  [712]="35;-;1418:25.8:45.0;Lotwil Veriatus;Study of the Elements: Rock",
  [713]="35;-;1418:26.0:44.9;Lotwil Veriatus;Coolant Heads Prevail",
  [714]="35;-;1418:26.0:44.9;Lotwil Veriatus;Gyro... What?",
  [715]="35;-;1418:25.8:44.2;Lucien Tosselwrench;Liquid Stone",
  [794]="0;H;1411:42.8:69.0;Zureetha Fargaze;Burning Blade Medallion",
  [916]="3;A;1438:57.8:41.6;Gilshalan Windwalker;Webwood Venom",
  [917]="0;A;1438:57.8:41.6;Gilshalan Windwalker;Webwood Egg",
  [920]="0;A;1438:57.8:41.6;Gilshalan Windwalker;Tenaron's Summons",
  [921]="0;A;1438:59.0:39.4;Tenaron Stormgrip;Crown of the Earth",
  [977]="52;-;1452:60.8:37.6;Umi Rumplesnicker;Are We There Yeti?",
  [1367]="30;H;1443:56.2:59.6;Gurda Wildmane;Magram Alliance",
  [1369]="30;-;1443:74.8:68.0;Warug;Broken Tears",
  [1371]="30;-;1443:74.8:68.0;Warug;Gizmo for Warug",
  [1385]="30;A;1443:66.7:11.0;Captain Pentigast;Brutal Politics",
  [1386]="30;A;1443:74.8:68.0;Warug;Assault on the Kolkar",
  [1559]="30;-;1418:42.4:52.9;Rigglefuzz;Flash Bomb Recipe",
  [2202]="40;H;1418:2.6:46.0;Jarkal Mossmeld;Uldaman Reagent Run",
  [2203]="40;H;1418:2.6:46.0;Jarkal Mossmeld;Badlands Reagent Run II",
  [2258]="36;H;1418:2.6:46.0;Jarkal Mossmeld;Badlands Reagent Run",
  [2500]="36;A;1432:37.1:49.4;Ghak Healtouch;Badlands Reagent Run",
  [2501]="40;A;1432:37.1:49.4;Ghak Healtouch;Badlands Reagent Run II",
  [2751]="32;H;1454:79.4:22.4;Orokk Omosh;Barbaric Battlements",
  [2752]="32;H;1454:79.4:22.4;Orokk Omosh;On Iron Pauldrons",
  [2753]="32;H;1454:79.4:22.4;Orokk Omosh;Trampled Under Foot",
  [2754]="32;H;1454:79.4:22.4;Orokk Omosh;Horns of Frenzy",
  [2755]="32;H;1454:79.4:22.4;Orokk Omosh;Joys of Omosh",
  [2756]="40;H;1454:80.6:23.2;Aturk the Anvil;The Old Ways",
  [2757]="40;H;1454:80.4:23.2;Ox;Booty Bay or Bust!",
  [2758]="40;A;1453:63.0:36.4;Hank the Hammer;The Origins of Smithing",
  [2759]="40;A;1453:63.0:36.4;Hank the Hammer;In Search of Galvan",
  [2760]="40;-;1434:28.8:75.4;McGavan;The Mithril Order",
  [2761]="40;-;1434:50.6:20.4;Galvan the Ancient;Smelt On Smelt Off",
  [2762]="40;-;1434:50.6:20.4;Galvan the Ancient;The Great Silver Deceiver",
  [2763]="40;-;1434:50.6:20.4;Galvan the Ancient;The Art of the Imbue",
  [2764]="40;-;1434:50.6:20.4;Galvan the Ancient;Galvan's Finest Pupil",
  [2771]="40;-;1446:51.4:28.7;Trenton Lighthammer;A Good Head On Your Shoulders",
  [2772]="40;-;1446:51.4:28.7;Trenton Lighthammer;The World At Your Feet",
  [2773]="40;-;1446:51.4:28.7;Trenton Lighthammer;The Mithril Kid",
  [3379]="40;-;1427:41.0:75.0;Nilith Lokrav;Shadoweaver",
  [3385]="40;-;1427:41.0:75.0;Nilith Lokrav;The Undermarket",
  [3783]="52;-;1452:60.8:37.6;Umi Rumplesnicker;Are We There Yeti?",
  [5103]="55;-;;Human Remains;Hot Fiery Death",
  [5124]="55;-;1452:61.0:38.8;Malyfous Darkhammer;Fiery Plate Gauntlets",
  [5126]="55;-;1452:63.8:73.8;Lorax;Lorax's Tale",
  [5127]="55;-;1452:63.8:73.8;Lorax;The Demon Forge",
  [5163]="52;-;1452:60.8:37.6;Umi Rumplesnicker;Are We There Yeti?",
  [7490]="60;H;;;Victory for the Horde",
  [7491]="60;H;1454:32.0:37.8;Thrall;For All To See",
  [7493]="60;H;1454:52.2:75.8;Overlord Runthak;The Journey Has Just Begun",
  [7495]="60;A;;;Victory for the Alliance",
  [7496]="60;A;1453:67.2:85.1;Highlord Bolvar Fordragon;Celebrating Good Times",
  [7497]="60;A;1453:67.0:85.0;Major Mattingly;The Journey Has Just Begun",
  [7652]="50;-;1446:51.4:28.7;Derotain Mudsipper;A Blue Light Bargain",
  [7653]="50;-;1446:51.4:28.7;Derotain Mudsipper;Imperial Plate Belt",
  [7654]="50;-;1446:51.4:28.7;Derotain Mudsipper;Imperial Plate Boots",
  [7655]="50;-;1446:51.4:28.7;Derotain Mudsipper;Imperial Plate Bracer",
  [7656]="50;-;1446:51.4:28.7;Derotain Mudsipper;Imperial Plate Chest",
  [7657]="50;-;1446:51.4:28.7;Derotain Mudsipper;Imperial Plate Helm",
  [7658]="50;-;1446:51.4:28.7;Derotain Mudsipper;Imperial Plate Leggings",
  [7659]="50;-;1446:51.4:28.7;Derotain Mudsipper;Imperial Plate Shoulders",
  [8307]="54;-;1451:51.8:39.0;Calandrath;Desert Recipe",
  [8313]="54;-;1451:37.9:45.3;Sandy Cookbook;Sharing the Knowledge",
  [8798]="55;-;1452:60.8:37.6;Umi Rumplesnicker;A Yeti of Your Own",
  [86799]="47;-;1447:45.2:22.2;Furze;Encroaching Corruption",
  [86804]="47;-;1447:41.6:19.6;Elder Bramblesnap;An Unlikely Source",
  [86812]="47;-;1447:41.6:19.6;Elder Bramblesnap;Transmuted Tincture",
  [86925]="47;-;1447:57.7:21.0;Legashi Cauldron;Toil and Trouble",
  [86926]="47;-;1447:57.7:21.0;Legashi Cauldron;Felfire Burn Cauldron Bubble",
  [86927]="47;-;1447:57.7:21.0;Legashi Cauldron;Running Firewater",
  [89001]="45;A;1447:12.6:77.2;Berdun Cliffbrew;Home on the Range",
  [89013]="45;A;1447:12.4:77.2;Berdun Cliffbrew;Gettin' Buzzed",
  [91488]="45;H;1447:21.8:52.0;Kurll;Home on the Range",
  [91608]="45;H;1447:21.8:52.0;Kurll;Gettin' Buzzed",
  [91920]="10;H;1421:53.4:12.6;Quinn Yorick;Wild Eyes",
  [92470]="2;-;2521:42.8:23.7;Aetheen of the Gales;Foul Matriarch",
  [92471]="4;-;2521:42.1:23.5;Rorian the Dayseeker;Aetheen of the Gales",
  [92514]="4;H;2521:45.6:45.4;Constable Aonda;Welcome to Shen'dar Village",
  [92553]="4;-;2521:43.8:43.8;Zerril Softbreeze;Restocking the Larders",
  [94680]="36;H;2548:59.4:44.0;Tran'gul;Twilight Missives",
  [94727]="36;H;2548:59.4:44.0;Tran'gul;Digging for Answers",
  [95183]="38;H;2548:67.2:21.6;Hamur;Step One: Rock",
  [95417]="36;H;2548:49.8:47.0;Clubtoe;The Purple Ones",
  [95418]="36;H;2548:49.8:47.0;Clubtoe;Spread the Word",
  [95420]="36;H;2548:59.4:44.0;Tran'gul;Land of Giants",
  [95424]="36;H;2548:64.5:14.8;Clugfist;Might Makes Right",
  [95425]="36;H;2548:64.5:14.8;Clugfist;Unworthy Champion",
  [95427]="36;H;2548:49.8:47.0;Clubtoe;Twilight No More!",
  [95601]="36;H;2548:49.2:46.8;Twilight Brute;The Purple Ones",
  [95998]="4;A;1429:44.9:63.3;Sam Sarsaparilla;The Great Outdoors",
  [96026]="38;H;2548:67.2:21.6;Hamur;Step Two: More Rock",
  [96031]="4;A;1426:46.7:53.9;Eric Brighthammer;Camping 101: Leatherworking",
  [96044]="4;A;1426:46.7:53.9;Eric Brighthammer;Camping 101: Blacksmithing",
  [96045]="4;A;1426:46.7:53.9;Eric Brighthammer;Camping 101: Alchemy",
  [96046]="4;A;1426:46.7:53.9;Eric Brighthammer;Camping 101: Mining",
  [96047]="4;A;1426:46.7:53.9;Eric Brighthammer;Camping 101: First Aid",
  [96050]="4;A;1426:46.7:53.9;Eric Brighthammer;Camping 101: Fishing",
  [96055]="4;A;1426:46.7:53.9;Eric Brighthammer;Camping 101: Herbalism",
  [96056]="4;A;1426:46.7:53.9;Eric Brighthammer;Camping 101: Skinning",
  [96057]="4;A;1426:46.7:53.9;Eric Brighthammer;Camping 101: Tailoring",
  [96058]="4;A;1426:46.7:53.9;Eric Brighthammer;Camping 101: Engineering",
  [96059]="4;A;1426:46.7:53.9;Eric Brighthammer;Camping 101: Enchanting",
  [96101]="4;-;2521:41.6:44.8;Raan Wildwind;The Great Outdoors",
  [96102]="4;H;1411:52.0:47.4;Brakk;Camping 101: Tailoring",
  [96604]="4;H;1411:52.0:47.4;Brakk;The Great Outdoors",
  [96605]="4;H;1412:46.2:67.2;Kaga Wildhoof;The Great Outdoors",
  [96606]="4;A;1438:57.6:56.6;Lyreena Duskblade;The Great Outdoors",
  [96607]="4;H;1420:57.3:55.5;Eleanor Shackleton;The Great Outdoors",
  [96608]="4;A;1426:46.7:53.9;Eric Brighthammer;The Great Outdoors",
  [96616]="54;H;2482:13.0:52.8;Ortak Lomgok;Herbs for the Bruised and Weary",
  [96622]="54;H;2482:13.0:52.8;Ortak Lomgok;A Rest Without Pain",
  [96627]="4;A;1429:48.9:41.6;Marshal McBride;The Adventurer",
  [96628]="4;A;1426:33.4:71.8;Mountaineer Thalos;The Adventurer",
  [96630]="4;A;1438:59.1:39.5;Lost Journal;The Adventurer",
  [96638]="4;-;2521:42.6:23.6;Aetheen of the Gales;The Adventurer",
  [96652]="4;H;1411:42.8:69.1;Lost Journal;The Adventurer",
  [96656]="4;H;1420:32.0:66.0;Executor Arren;The Adventurer",
  [96659]="4;H;1412:44.2:76.0;Chief Hawkwind;The Adventurer",
  [97899]="4;H;1411:52.0:47.4;Brakk;Camping 101: Alchemy",
  [97900]="4;H;1411:52.0:47.4;Brakk;Camping 101: Blacksmithing",
  [97901]="4;H;1411:52.0:47.4;Brakk;Camping 101: Enchanting",
  [97902]="4;H;1411:52.0:47.4;Brakk;Camping 101: Engineering",
  [97903]="4;H;1411:52.0:47.4;Brakk;Camping 101: First Aid",
  [97904]="4;H;1411:52.0:47.4;Brakk;Camping 101: Fishing",
  [97905]="4;H;1411:52.0:47.4;Brakk;Camping 101: Herbalism",
  [97906]="4;H;1411:52.0:47.4;Brakk;Camping 101: Leatherworking",
  [97907]="4;H;1411:52.0:47.4;Brakk;Camping 101: Mining",
  [97908]="4;H;1411:52.0:47.4;Brakk;Camping 101: Skinning",
  [97915]="4;A;1429:44.9:63.3;Sam Sarsaparilla;Camping 101: Alchemy",
  [97916]="4;A;1429:44.9:63.3;Sam Sarsaparilla;Camping 101: Blacksmithing",
  [97917]="4;A;1429:44.9:63.3;Sam Sarsaparilla;Camping 101: Enchanting",
  [97918]="4;A;1429:44.9:63.3;Sam Sarsaparilla;Camping 101: Engineering",
  [97919]="4;A;1429:44.9:63.3;Sam Sarsaparilla;Camping 101: First Aid",
  [97920]="4;A;1429:44.9:63.3;Sam Sarsaparilla;Camping 101: Fishing",
  [97921]="4;A;1429:44.9:63.3;Sam Sarsaparilla;Camping 101: Herbalism",
  [97922]="4;A;1429:44.9:63.3;Sam Sarsaparilla;Camping 101: Leatherworking",
  [97923]="4;A;1429:44.9:63.3;Sam Sarsaparilla;Camping 101: Mining",
  [97924]="4;A;1429:44.9:63.3;Sam Sarsaparilla;Camping 101: Skinning",
  [97925]="4;A;1429:44.9:63.3;Sam Sarsaparilla;Camping 101: Tailoring",
  [97927]="4;H;1412:46.2:67.2;Kaga Wildhoof;Camping 101: Alchemy",
  [97928]="4;H;1412:46.2:67.2;Kaga Wildhoof;Camping 101: Blacksmithing",
  [97929]="4;H;1412:46.2:67.2;Kaga Wildhoof;Camping 101: Enchanting",
  [97930]="4;H;1412:46.2:67.2;Kaga Wildhoof;Camping 101: Engineering",
  [97931]="4;H;1412:46.2:67.2;Kaga Wildhoof;Camping 101: First Aid",
  [97932]="4;H;1412:46.2:67.2;Kaga Wildhoof;Camping 101: Fishing",
  [97933]="4;H;1412:46.2:67.2;Kaga Wildhoof;Camping 101: Herbalism",
  [97934]="4;H;1412:46.2:67.2;Kaga Wildhoof;Camping 101: Leatherworking",
  [97935]="4;H;1412:46.2:67.2;Kaga Wildhoof;Camping 101: Mining",
  [97936]="4;H;1412:46.2:67.2;Kaga Wildhoof;Camping 101: Skinning",
  [97937]="4;H;1412:46.2:67.2;Kaga Wildhoof;Camping 101: Tailoring",
  [97938]="4;A;1438:57.6:56.6;Lyreena Duskblade;Camping 101: Alchemy",
  [97939]="4;A;1438:57.6:56.6;Lyreena Duskblade;Camping 101: Blacksmithing",
  [97940]="4;A;1438:57.6:56.6;Lyreena Duskblade;Camping 101: Enchanting",
  [97941]="4;A;1438:57.6:56.6;Lyreena Duskblade;Camping 101: Engineering",
  [97942]="4;A;1438:57.6:56.6;Lyreena Duskblade;Camping 101: First Aid",
  [97943]="4;A;1438:57.6:56.6;Lyreena Duskblade;Camping 101: Fishing",
  [97944]="4;A;1438:57.6:56.6;Lyreena Duskblade;Camping 101: Herbalism",
  [97946]="4;A;1438:57.6:56.6;Lyreena Duskblade;Camping 101: Leatherworking",
  [97948]="4;A;1438:57.6:56.6;Lyreena Duskblade;Camping 101: Mining",
  [97949]="4;A;1438:57.6:56.6;Lyreena Duskblade;Camping 101: Skinning",
  [97950]="4;A;1438:57.6:56.6;Lyreena Duskblade;Camping 101: Tailoring",
  [97951]="4;H;1420:57.2:55.6;Eleanor Shackleton;Camping 101: Alchemy",
  [97952]="4;H;1420:57.2:55.6;Eleanor Shackleton;Camping 101: Blacksmithing",
  [97953]="4;H;1420:57.2:55.6;Eleanor Shackleton;Camping 101: Enchanting",
  [97954]="4;H;1420:57.2:55.6;Eleanor Shackleton;Camping 101: Engineering",
  [97955]="4;H;1420:57.2:55.6;Eleanor Shackleton;Camping 101: First Aid",
  [97956]="4;H;1420:57.2:55.6;Eleanor Shackleton;Camping 101: Fishing",
  [97957]="4;H;1420:57.2:55.6;Eleanor Shackleton;Camping 101: Herbalism",
  [97958]="4;H;1420:57.2:55.6;Eleanor Shackleton;Camping 101: Leatherworking",
  [97959]="4;H;1420:57.2:55.6;Eleanor Shackleton;Camping 101: Mining",
  [97960]="4;H;1420:57.2:55.6;Eleanor Shackleton;Camping 101: Skinning",
  [97961]="4;H;1420:57.2:55.6;Eleanor Shackleton;Camping 101: Tailoring",
  [97963]="4;-;2521:41.6:44.8;Raan Wildwind;Camping 101: Alchemy",
  [97964]="4;-;2521:41.6:44.8;Raan Wildwind;Camping 101: Blacksmithing",
  [97965]="4;-;2521:41.6:44.8;Raan Wildwind;Camping 101: First Aid",
  [97967]="4;-;2521:41.6:44.8;Raan Wildwind;Camping 101: Fishing",
  [97968]="4;-;2521:41.6:44.8;Raan Wildwind;Camping 101: Herbalism",
  [97969]="4;-;2521:41.6:44.8;Raan Wildwind;Camping 101: Leatherworking",
  [97970]="4;-;2521:41.6:44.8;Raan Wildwind;Camping 101: Mining",
  [97971]="4;-;2521:41.6:44.8;Raan Wildwind;Camping 101: Skinning",
  [97972]="4;H;2521:41.6:44.8;Raan Wildwind;Camping 101: Tailoring",
  [97973]="4;A;2521:41.6:44.8;Raan Wildwind;Camping 101: Tailoring",
  [98284]="4;H;2521:41.6:44.8;Raan Wildwind;Camping 101: Enchanting",
  [98285]="4;-;2521:41.6:44.8;Raan Wildwind;Camping 101: Engineering",
}
FF.questLines = { -- number of the source: every quest in order, the one with the recipe last
  [4]="182 218 96628 96608 96045",
  [5]="7 15 21 96627 95998 97915",
  [6]="96656 96607 97951",
  [7]="794 96652 96604 97899",
  [8]="96659 96605 97927",
  [9]="916 917 920 921 96630 96606 97938",
  [10]="92471 92470 96638 96101 97963",
  [25]="428 429 430 91920",
  [84]="2258 2202 2203",
  [85]="2500 17 2501",
  [110]="713 714 710 711 712 715",
  [130]="86799 86804 86925 86926 86927",
  [172]="89001 89013",
  [173]="91488 91608",
  [198]="182 218 96628 96608 96044",
  [199]="7 15 21 96627 95998 97916",
  [200]="96656 96607 97952",
  [201]="794 96652 96604 97900",
  [202]="96659 96605 97928",
  [203]="916 917 920 921 96630 96606 97939",
  [204]="92471 92470 96638 96101 97964",
  [248]="2751 2752",
  [262]="2751 2752 2753 2754",
  [268]="2751 2752 2753",
  [270]="2751 2752 2753 2754 2755",
  [307]="94680 94727 95417 95601 95427 95418 95420 95424 95425 95183 96026",
  [314]="2756 2757 2758 2759 2760 2762",
  [315]="2756 2757 2758 2759 2760 2761",
  [321]="2756 2757 2758 2759 2760 2763",
  [356]="7652 7653",
  [357]="7652 7659",
  [358]="2756 2757 2758 2759 2760 2761 2762 2763 2764 2773",
  [361]="7652 7655",
  [362]="2756 2757 2758 2759 2760 2761 2762 2763 2764 2772",
  [363]="2756 2757 2758 2759 2760 2761 2762 2763 2764 2771",
  [375]="5126 5127",
  [380]="5103 5124",
  [388]="7652 7654",
  [389]="7652 7657",
  [392]="7652 7656",
  [395]="7652 7658",
  [446]="92514 92553",
  [469]="36 38",
  [485]="163 5 93",
  [487]="469 484 471",
  [489]="496 499 501",
  [555]="8307 8313",
  [562]="182 218 96628 96608 96059",
  [563]="7 15 21 96627 95998 97917",
  [564]="96656 96607 97953",
  [565]="794 96652 96604 97901",
  [566]="96659 96605 97929",
  [567]="916 917 920 921 96630 96606 97940",
  [568]="92471 92470 96638 96101 98284",
  [693]="182 218 96628 96608 96058",
  [694]="7 15 21 96627 95998 97918",
  [695]="96656 96607 97954",
  [696]="794 96652 96604 97902",
  [697]="96659 96605 97930",
  [698]="916 917 920 921 96630 96606 97941",
  [699]="92471 92470 96638 96101 98285",
  [716]="1385 1386 1367 1369 1371",
  [738]="705 1559",
  [800]="3783 977 5163 8798",
  [802]="182 218 96628 96608 96047",
  [803]="7 15 21 96627 95998 97919",
  [804]="96656 96607 97955",
  [805]="794 96652 96604 97903",
  [806]="96659 96605 97931",
  [807]="916 917 920 921 96630 96606 97942",
  [808]="92471 92470 96638 96101 97965",
  [820]="96616 96622",
  [821]="86799 86804 86925 86926 86927 86812",
  [823]="182 218 96628 96608 96050",
  [824]="7 15 21 96627 95998 97920",
  [825]="96656 96607 97956",
  [826]="794 96652 96604 97904",
  [827]="96659 96605 97932",
  [828]="916 917 920 921 96630 96606 97943",
  [829]="92471 92470 96638 96101 97967",
  [832]="182 218 96628 96608 96055",
  [833]="7 15 21 96627 95998 97921",
  [834]="96656 96607 97957",
  [835]="794 96652 96604 97905",
  [836]="96659 96605 97933",
  [837]="916 917 920 921 96630 96606 97944",
  [838]="92471 92470 96638 96101 97968",
  [842]="182 218 96628 96608 96031",
  [843]="7 15 21 96627 95998 97922",
  [844]="96656 96607 97958",
  [845]="794 96652 96604 97906",
  [846]="96659 96605 97934",
  [847]="916 917 920 921 96630 96606 97946",
  [848]="92471 92470 96638 96101 97969",
  [1023]="7495 7496 7497",
  [1024]="7490 7491 7493",
  [1026]="182 218 96628 96608 96046",
  [1027]="7 15 21 96627 95998 97923",
  [1028]="96656 96607 97959",
  [1029]="794 96652 96604 97907",
  [1030]="96659 96605 97935",
  [1031]="916 917 920 921 96630 96606 97948",
  [1032]="92471 92470 96638 96101 97970",
  [1038]="182 218 96628 96608 96056",
  [1039]="7 15 21 96627 95998 97924",
  [1040]="96656 96607 97960",
  [1041]="794 96652 96604 97908",
  [1042]="96659 96605 97936",
  [1043]="916 917 920 921 96630 96606 97949",
  [1044]="92471 92470 96638 96101 97971",
  [1050]="96656 96607 97961",
  [1051]="794 96652 96604 96102",
  [1052]="96659 96605 97937",
  [1053]="92471 92470 96638 96101 97972",
  [1054]="182 218 96628 96608 96057",
  [1055]="7 15 21 96627 95998 97925",
  [1056]="916 917 920 921 96630 96606 97950",
  [1057]="92471 92470 96638 96101 97973",
  [1139]="3379 3385",
}
-- Where enemies stand (pfQuest, Classic): name, then six digits for each place
FF.mobSpots = {
[1411]="Armored Scorpid:357369363412371344379465383408390357396478401453402394411517414414419288425344425486426459434324446445452263455314456467468355483386486306493366505195506216510377528194544338548366549231557317565214565290572246576309|Bloodtalon Scythemaw:359489360318360370361532363277366391367343368254369297370464372549375324375361379400384489385374392173392191404161421213429185518145521106530124532160539135540117544180549193552131558120559159569150|Clattering Scorpid:495747496729509706510542519735521628529606531518532670533744533764534535539490540552541641541690545567545611546593548803552454555680556701559475560491565433569453572708577468578415578495582720585446596459597420597480|Dire Mottled Boar:381359386450400474404328407407407508411368421443428477438340446371450435454486471462472383477434495348505718507559510518514376515621516654517460517590518781531313533488535350535681539562541708542531544380554328554440556587562413579468|Dreadmaw Crocolisk:335509336452338525339472341498342349344257344323344371344442344555345538346272346290351392352246352301353562355215356573357234357591364612365222368172369622371158374661376681378698385715|Dustwind Harpy:450290450328452310458339459301471301477311477331482320483206489196492222500275500325502251514273|Dustwind Pillager:450290450328452310458339459301471301477311477331482320483206489196492222500275500325502251514273|Elder Mottled Boar:350433350465351493354557356394357310359349360260371524372190376452380485383289383421386337387212401171421228424185428283438155446212446252463179477129480206483158516132516167539093540189546158546288556129560217569246570178584273|Encrusted Surf Crawler:563111565091569102572123578114579152583138591166|Kul Tiras Sailor:557575559518559537559591565565567528567549571517574582577537578527579572588602590528590556595589610587|Makrura Clacker:515848527849573800590820591876591915597724597867609773609963610727615432616509618804621405621689622670622925627470628430628450628611630564634585635508635601640554646772647488652498652515655540673772687772698773699887703859705823708752717726|Mottled Boar:413651414716420612420642420726421631427601427716432632433650433725434621435611439641439659439716445604445621445631445650445706446593451641451659452670452697457650458612458622464659464688465641465669471651|Razormane Battleguard:382540387552391530417382419403422372426389429416433404436381439414442392446373|Razormane Scout:433508441496445506464490470480474493492491496478501498|Surf Crawler:583835588283589862596813598236599272600253603923609177610867614821619949621766621793621905628813631740632932633980636770639890641722641789646942646965655746659915661700661794663729670764679687680786690763695875697788705690705759710739711715|Venomtail Scorpid:350508353536355331357470358498359566362284363526365302366251367505368270368538368557370489371310379499381202388177388226398184410169414201420170422189426211436182439170449205497175533119535157544118557148558121560183569146|Vile Familiar:426546428523430536434556439543439585442570444527447537450582451550454563458574470573|Voodoo Troll:659829659840660868671868671878673849674826681835684824",
[1412]="Bael'dun Appraiser:331535332548344535|Bael'dun Digger:328536328548337526338546351532352547|Bristleback Quilboar:553814558785558798564839568774568792568817573807574835577756579816583775584786587830589817591796595777604785604797614783|Bristleback Shaman:566783567761584767599823602768602809603798610782620775|Kodo Bull:401688432580468441|Kodo Matriarch:399685431581466440469459551390580711|Mountain Cougar:405827411817411874417835417861417889422873424849427830431894432870432882439921444869444896444906452880461901465881475881475901482892486864492881497893503882504903513894514904515881526896528876530887536898536916551889552915553902|Prairie Stalker:351371360430362491363342366549367403390466405547412484416448422516427574438475446541447428460508466404471459482434482525487492500456517507522476525443531551536615542727546653547503553701561567573627573594575660578687596576|Prairie Wolf:351769355794356745361571362703367627368678369599375729378759381653388567389597390680396548396736398703402663404622410686411564417638417719420747422591444693451719467678473714492703493671516703520613529681533719536655|Prairie Wolf Alpha:340299373263395280405215428254432207433338438384448279450359471369477329481196481234482263492296492400506325507259515377522415526311538393540337544369579364583698584613584646606630606678618610628663628687629636|Swoop:361489364545372506384476417537422495427509427464427565432542443423455547461422466436476500479532481452484471486502502422503468505442505500519471519507528444532485543516549537552703557566562670569630573590|Taloned Swoop:384276422215459243460216478208494373502299503268506385509247514329515289519399520353533402553319554372612629628613|Venture Co. Hireling:514685523691523681|Venture Co. Laborer:438512514540516527520688524538|Venture Co. Supervisor:404262426250562424563437573417573535574437575485577450580475583528586516589453589483593471597461598506608458608491609503618465|Venture Co. Worker:400256406264424250568532571490573435574541579445579471579526581427584488587519588439588538590472590500591455596484597511599466606485607456612504614446614465614494616476621458|Windfury Matriarch:312313318295318346319320320305323362324338330322330353335368336313336337346337364238373223377209386190394177398191405199406183492175504182529208530224535234536264|Windfury Sorceress:307309314322314346318312318361324322324346325304330295330369334322336305341337362246369231373214378223386199389181394207400182400198497192503177516182524221525231529266541257542247|Windfury Wind Witch:336476336491346484351468356491585736601727615708617720629713634728639712",
[1413]="Barrens Giraffe:395314406253418218421305422364429201432417433339435389441178447407468427487404494427514426515133519447540108541416550087550444553471554136557405559379564162570423579182582341590307593359600274603418604158615081628286629261632066|Bloodfen Lashtail:517882519872527880529901530913537884542902549892552904|Bristleback Hunter:406454414444415464428516429484429549432473435526441517449537451547454512466539474526507552511542513575521539|Bristleback Interloper:362381365393372383|Cliff Stormer:305260306209310229310269325216335249|Crag Stalker:445961445974447934452948459965|Deviate Coiler:459335461346|Deviate Creeper:458341459330459356466348|Deviate Lurker:467324479334|Deviate Slayer:474328475341484323490340|Dreadmaw Crocolisk:627155627237628207629217632105632139632165632260633122636176638083638270639093643290644061648316649326653344|Fleeting Plainstrider:426251426299432330446351448251449318462194462273462301467244467334470217470377480312484173484201492389494359501218503132519148520355527211530188533374542348557296558227560319568345569267571208576286580310592207602230635311636286639359|Galak Marauder:376908385919400931482966487978492968|Galak Mauler:376908385919400931482966487978492968|Galak Stormer:376908385919400931482966487978492968|Gravelsnout Vermin:447965451941|Greater Plainstrider:473141478256478276481152485235486137486265486291487247491306498138503306504334507153507278509195510318511177513230516216520271521203527256528217528282529336530237530315536295540231540280546321554243|Grimtotem Mercenary:306244322234324264329242331222336231341217|Hagg Taurenbane:416788419815432832443829|Hecklefang Stalker:439765440749441794451774453790454760455747464810467799471739471774474815478747483809484796492790495756497770|Kolkar Wrangler:420248423266428237433264434210442216444237445226445380447395448204455221455235455254455404456414458375466227468385468419470406475246477394481409487392530366549374|Lost Barrens Kodo:401242412256415215421207421301424377437418438197448408458433472433514429520447527133527434535458536120538412538442546105548401553458559399571158571177601413616417|Razorfen Battleguard:457899458878465913467901469927471883478952480904481889481930481940484917489956|Razorfen Thornweaver:458876459903465923476929476955478906481941486897486952487914|Razormane Geomancer:568251570241587241591251|Savannah Highmane:496161507206517262550305|Savannah Huntress:491276496156500235500318510204512240513271517257534272539311543294548305558166|Silithid Creeper:421694425711425721432692437711438730439700447716449726452702471700473713481695491691|Southsea Cannoneer:625495629440635459637493639439642468642478|Southsea Cutthroat:613482613493614443619456622434623476|Sunscale Screecher:398315402241407202419342426385429256438187442415456303488417501453503131522359528430530468531194533119543162546084548396557444560335563113571364576148580205586454588399595106595177601296608233617469636060|Theramore Marine:601542602521606553611536612521616548616561621531625568|Theramore Preserver:604548610537614557618547622564|Thunderhead:425602435622438606444640452649452666454632454678458690462639464619467685471631471651471670475609478641481578483599484624485610490590494626500611502598|Venture Co. Overseer:596028596038606038612055617033|Venture Co. Supervisor:355457362524363465363493365478369516371486377474377507383498386480|Venture Co. Worker:359522361497362463366481370492370514371526372458373502375468376482382494385476386505390485396476|Witchwing Slayer:372162379136380148382126382161385175387117388107389143390133392157395168399119402160|Witchwing Windcaller:378163381148382132383117384171388105391141396120405151|Zhevra Charger:363281375262393289395251424146435159439135442427448154464436468144479117479454480499483485489468498492522467525504526489535473536523547483551501563488564507566475582067582507590530592323599498603112606327613501617344626330",
[1416]="Crushridge Brute:428312442349452314457349465584465609473364475445476404477330477386481435485572488598489420496542502562507453512386512578513526514475516546521440524456524475536456|Crushridge Enforcer:357491369510369564379492381599382513382525382545392547395562399492404544405510|Crushridge Ogre:415306439328439365449602452294453379463328463631464399465352476600488544488615489369489432492391499328499421500345501527503593511403512468512562514365517454524384525526526421531456533480536360537544545433545527555406558543|Crushridge Warmonger:349534357510357555358539359528368491368580370532370545381560384578392545392596405530|Elemental Slave:101782108806118745124770149775162785168761184559190577190770193735199540199762200565208605216619218643219558224586229595|Frostwolf Battleguard:639589655540666517|Giant Yeti:296492297529297562297600298540309475309509309545321529322454322490328429338397354671355737357706358378359355368366368690373662375672391650404670405634414692415617416652419633427626428669440651|Jimmy the Bleeder:475824586693|Lo'Grosh:476326521469|Snapjaw:106545129546142530165522176505199468202491229458242438263405267426288397297348297371307320317132319300334119334269355258358135358233366201673955675852676919678812681780681883689745723683736662764641788626796596809559827539848513869488892470|Syndicate Assassin:374155380137385154392192395151399200405168406225412210423203|Syndicate Sentry:461198469180474169484178511296519306528232529254533203539216554305555264556275559341573310575294583307583361589293601324|Syndicate Spy:566469568453576440578417579488587429588412600463601418606439614431614455622440622472623412630421634451635438642416",
[1417]="Boulderfist Brute:495786496756506798509765514728519743520769523715529740531759533728538746542756543810545737545786551726|Boulderfist Magus:504743515778524756530770533744537800541718542777546813|Boulderfist Shaman:176685187663195646199685200675209657216670216684|Burning Exile:244295244305245327246285257299264285264327265310|Cresting Exile:653284653298653313665300671285671313678297680280|Daggerspine Raider:170884182902189850190866191839201869206853210895211869212843218855224899226868230843232881242884245867247853251894254912255874|Daggerspine Sorceress:182870205848213841218898225844237896238849|Giant Plains Creeper:373246379269384254384293393278402291403317420341425323427295441311449368457348460745466367478772512666526610532589534564535660544549545563558546560591565578567605569620569675570690574650588646597658599685604644607672614659617690|Highland Fleshstalker:456795457766467758468785475807476752480824495689500704502639504674511687522646523681532688537678541647551675|Highland Strider:171421189381206450237354237396267240283173303211327361373503398464400619411742412534413414428796449655467395468530482337496494514395521449523324551492587411597452603372634422640505643464656380671563672340676423687491698270740483763311|Highland Thrasher:180472190552191487201450208477211549216494301561311576313652321603326566341618349643363331365355369666370382371299375646387691394384395659399299399342402368402411410648410699417396430364439340439382465351541576545596560688588673624653|Mesa Buzzard:198521339661341619365663377267392305404669433387452354503709543654560557567687614698|Nimar the Slayer:646737661641708699734653|Plains Creeper:169437173498182355199547226452236382266257283209291346327609328544349662361339386629394454397709400519412382412588420756431645458409476364479576487508506418523355560453564332587507608397628301643436656507681560684465689354718505|Prince Nazjak:199910203856208889214838226844241867247909271833|Rumbling Exile:346591348605349559349574357588364561366576366608375562375591377605|Summoned Guardian:178687191673|Syndicate Highwayman:291284292271301243303280306257310298316312319329321248329324335315339265339327340295347271347313348284|Syndicate Mercenary:309261310279315300321253321309325267336292338273|Thundering Exile:505508505534511498514520518510523480523493532507533493|Vilebranch Aman'zasi Guard:779231793240796211799229800199809231809252813197816186816222817153824180826164835178839193853207|Witherbark Axe Thrower:598741605725612716616728628676635728640682645727651740653674656645660629668637669617682607707588708605709617720591730648732603732658737638|Witherbark Berserker:229651240652243662|Witherbark Headhunter:599716626731635715643688660819671703672808677771678820680787683801686766687734690719690787692817698780700687700716706696709674712659719630727644742459|Witherbark Shadow Hunter:663805670791670823675805686809686823697794|Witherbark Troll:319465351462356494375409741455|Young Mesa Buzzard:179436198374202470253351267248271380281344291198424566434612502420600415665408684532688496693372693524739466|Zalas Witherbark:668801679787692797",
[1418]="Buzzard:486555495638501779503600580738618556633541|Crag Coyote:467441470358471480478398483380484498485345489424496461498415502352503400511379512509523205524247525397529146532520537177537217537480549248550499551480581465|Dustbelcher Mauler:080741080820095759095802096820096839107759130737135755|Dustbelcher Mystic:129733647256663221667233|Dustbelcher Ogre Mage:071908076857077895078881080924081909096893097882|Dustbelcher Warrior:644235657220657235672219678247|Elder Crag Coyote:104671105637129658129674135638141681169657188539209568228582233516243586256559264530271620275604283721284477294680297641307623307742309600310709323660324579326596334545336711346616350643357735359611373578376630379668379691392674401686417719|Feral Crag Coyote:444720459735486762524606530566534519535582535613542747550520551638552583553685555567555672556538562590564680567610578641578680579599580565588504588543589555591519592708593605595678604719606557607633608481609502616657631513|Giant Buzzard:122679123710150618151600154586162617171599172584175491189776244762253739258619288720334598|Greater Rock Elemental:008786015800015820017845028782028821029801041801041822042779049837055768055823056801066738067761068800133841135860135881137901147903149865151879160902162855162881170843|Lesser Rock Elemental:132396136378149377150416165381168427177412189429189458193413201432203479212459213442216479225437230480235453|Ridge Huntress:297455301499306479315516318469322499341491348512355560369499376486391599399731403580403615404641414510415670417599432695435750444728445476459466467497469767476518495584496601502571518581536395538459567466567750593446607623631640631737650684|Ridge Stalker:335433336409347417351404361433381465401377429402436383448357452405462376538155552151571283591256606305606438618393620299626463631296653371|Rock Elemental:122342136337139363150339150359163359351754361757366741374759385735389777404758404782410793416820417771418837426784428882430821430842430863442858443841444806444819456811461776|Scalding Whelp:697538711517722646723574728524732629739679752660763327772634779344794356799567807374814301814327821391824346827429832327833337837305841397847284848298|Scorched Guardian:774538792519797479806499806539810455819478819518819559832538832579847558|Shadowforge Chanter:397276406289407257413298418271421308434284439313|Shadowforge Tunneler:519318533327537307541334545314|Shadowforge Warrior:401265408292413345418277423301426331429290434301442295444337445316453306457338|Stonevault Bonesnapper:471699484720485700497640497719500673510639510699511660511680511720523698524661524680|Stonevault Shaman:482685495699496665499684508674",
[1419]="Ashmane Boar:550290550307559321560291569306569335579291579350582304583273609278611305618290619261629276|Black Slayer:454356461187478235491194499170536391545363547443560364567374582443586283610268625261|Doomguard Commander:346637380692400787401633401665417785429741431772443753448730569581595578|Dreadlord:346642349708372711381723392737392771|Dreadmaul Ogre Mage:411125413136417146422126431109433154441121|Dreadmaul Warlock:470430471409473455478422481443486459489432491409497426|Felguard Elite:342610343543349590352531358515360544369558370591372531381541382579382605383661389560389648390618392533392680395752400577400695401545401608402727410591410649411620411677413558418578420634422608422663430589441598565567576555590554593572|Felguard Sentry:549515577506579493602524618523|Manahound:350608364533379558396751397715398769402646420675421627433589434751441612571564589563|Marsh Oracle:707169708156717141717174719131723190723200726158728172734184|Nethergarde Elite:635163642225650168654213672184|Nethergarde Soldier:600142602154602185602196604167604223607205610138612175613229617219618188619202621152622175629197630242637190640207644262652148653191656267659202660158668139668232671203676169680181|Scorpok Stinger:439255440292441231442201449338450276451216455247460172460201461351467144471186480232481201490217490365491157491246508281510303512400524572532381540410550426557252560176566219586410589454590365602383609443610366|Shadowsworn Adept:618421619411620397628426629407629485631457632392632445632471638301639321639409639423640350641483643338643466647309649326650350658337659303660317671293671313681303687312|Shadowsworn Cultist:618421619411620397628426629407629485631457632392632445632471638301639321639409639423640350641483643338643466647309649326650350658337659303660317671293671313681303687312|Shadowsworn Thug:618421619411620397628426629407629485631457632392632445632471638301639321639409639423640350641483643338643466647309649326650350658337659303660317671293671313681303687312|Snickerfang Hyena:449338461351490365512400516388524572532381540410550426589454590365590441602383609443609455|Starving Snickerfang:439255440292441231442201450276451188451216451246460172460201460231467144467209471186478197480172480232486245490187490217491157493168508281510303525305557252560176566219567234571188586410",
[1420]="Decrepit Darkhound:375451380415386475394520400437402563403397413496419424444533445570480586486537500474500498552533578527595569605404610444612556624470626394631541633508636417641566643590644483648618651374659400661503661556662579672635675526684578686544696638|Greater Duskbat:365473373435375388401527401556403486411422430573431462445501453546455589472464474563492596495497519484525635542659555634563575571542593561593616600418609385622566623439629358632497638614643460647404647585651546667623670566671518690539710638|Mindless Zombie:307639308618320635329643339652341642346628|Ravaged Corpse:491555498538513516513538514528516577519474520454520593521464521487521504522522522565529540533502534562535463536474536486536583536606539450541513544501544569544596545541552481554514558571561476561499564464|Ravenous Darkhound:796495802424815452820470821436822483830504832474833417836460839442844415851440851460859395860451861379870453882438882464882485883417889449894479895439898418903471904406|Rotting Dead:491555498538513516513538514528516577519474520454520593521464521487521504522522522565529540533502534562535463536474536486536583536606539450541513544501544569544596545541552481554514558571561476561499564464|Scarlet Preserver:809294814337815303816324822295822361823351823372828307829285829335837294837350838368839307845340848360857348869356|Scarlet Scout:809294814337815303816324822295822361823351823372828307829285829335837294837350838368839307845340848360857348869356|Tirisfal Farmer:346507357505365516375516378506|Vampiric Duskbat:406600416634431671447603469664475622507617645366662317686283697328698607702537712369712468713501727653728306728583729426737339742715745473750530761637764303778461782702786734792590801623804677811482819743822528825428837663848391887428|Vicious Night Web Spider:824548834556837524845472845501847528851510852483854551857525859493859537859573867484867505874493874561875538881504882550889537891498895525903493911505918495|Vile Fin Muckdweller:253474255485268468299415305428343436348424348450358414364426365384365406380351381295386306395347409350644297652304653286660274662298669263674294676273678258691255701250704271712262720252720272725261733272735250741262748271756264|Vile Fin Puddlejumper:294451301436303456307446344443346413356422362392370419577261577283586269586288597289607272608284616294617279618269626307631275|Wretched Zombie:304635314613315626322606326621326641332612333649335630338659340620342642",
[1421]="Dalaran Warder:625639627624634655635631|Ferocious Grizzled Bear:441520442482445247446504449473460260463496469335470465476196480233488263488329491142494174497227500199501363502434504185506408508449510149510384511425513167519216522196536398543382545439|Giant Grizzled Bear:345153352196354172367215371177377166389160390135397149412182421217425181425195436188444170453161460183494703502694505672513553515528516591516625516667525613529518529671532540534650542562547695554650555710556517561671|Lake Frenzy:600285601252606226615306617284627174638372654390666162670407682150694410711144711408714115728400731127747126753384759141766363791340793173818267823290|Mist Creeper:342097345083351103351114354089|Moss Stalker:342152342173348127350144350162359137365149373160|Mottled Worg:445254445268464256470228476219476257477247489201492225494154501136505179509195509218523175545128555173562102562125564080564162571108574158577088578100579141585068589105592136595160597089610090612119621085631109|Pyrewood Sentry:427730438728448738452714455753462742472735|Pyrewood Watcher:428731438720446744447733452718456749466730474740477720|Raging Rot Hide:651232652247659239663250|Ravenclaw Drudger:567704577698583720591705601721603740|Ravenclaw Slave:457544470530470541480526481513482502516140521152530141530162540154|Reef Frenzy:334247342235342478345373346360348298348448349488351506366329371826374767389757|Rot Hide Brute:646233647250651309655274658291662258663306664340666328669245674338676255678357683315690362694349|Rot Hide Plague Weaver:644236650264660340662280666350668264669231674363675255676314677244682351683332697369|Sickly Refugee:442835450828452848456861465856|Snapjaw:705423717424728426730413745407752396764390767371776365777375787365796351803341810329813343821328829316833291|Vile Fin Lakestalker:644197645432646213646413653186656449657471659422659434659460660199664185668212668472669456673174673445676494680188689171691198697210699222706175706194714218725166736195737175738161750187753159754170|Vile Fin Oracle:642419651411653435669486674195674453683206699182711173713184728174729186731163|Vile Fin Shredder:557282565259569193570238571220577212579246584184586172599165601149607135611145613159621128623139634128642114646125651135658125670117|Vile Fin Tidecaller:753314753328758301762339768329777300779311784326785292791282793303800324801283801293802270809318816292|Vile Fin Tidehunter:560272573190578200580179591178605175609164617142629130646125651135661128|Worg:432524442479458502465459479481580083637074638111648055648073650112658053660104661088666063671029676084683063688049691078698069699043",
[1422]="Carrion Lurker:411484431468441565448448449424450376450402450598457413457437464599465378465425465449465472466401473390473460473483474413474437480401486585486602488390489283489619490367498356504634510329511644512310512506515605520342|Carrion Vulture:299547323624|Decaying Horror:616362620338|Diseased Grizzly:522543525584529495534483534601544519550458552645554530558586558636566506567621571535577584580601582621590516590610602505604541605494605519619470619518629499644470650530653503655551659440663478666564667534674553676461681485|Diseased Wolf:396485425541426563435402435553443458448470449495450321450402457413457437457483458460459367465378466297466401473283473390473460473483474437480473481272488261494596496273497378503345503469511531518470520610525704|Freezing Ghoul:519654521667522640528679531646533662534636538679543648546661|Haunting Vision:607582617575618591621606627580628570630558630611632596637585638571642559646594647577|Hungering Wraith:607582617575618591621606627580628570630558630611632596637585638571642559646594647577|Plague Lurker:527517534506534620542611543471543494549622550507556540558496559610560514566575566600588505589541591596608510608535622485628506633464636452644497651464660574661458664545668499672482681455|Plaguehound Runt:661238675334685306702375720565730548734526740569741434744558748422752448753564758409759524760574762479769516769548774484774586775561786571824685828616828641841690|Rotting Behemoth:612356615368620332621376624354636326640344645367666391|Scarlet Hunter:386560403522473513514441|Scarlet Medic:386560403522473513514441|Scarlet Spellbinder:543355548235554343|Searing Ghoul:379705380680387694395679401725403740404703406664418740419682419704421723422654433611434630434726435740441683446697449621449750450646456715458635458658461683463733464748465621473645474704480681483620487656497692503658|Skeletal Flayer:356570359559361585365548368567371583373594378551381538383564389549473804473820474843481785481829484800489819494771495761496829499780499806502750508761539801545809|Skeletal Sorcerer:356565361585366543370571374551375595376581380542385574386551539799539809|Skeletal Terror:450520459505460495465515471505473494481512|Skeletal Warlord:404719426657439631455695467717|Slavering Ghoul:360564367549371562371576376592378539384557389573481785484800489819494771495761496829499780499806502750508761538804547810|Venom Mist Lurker:289560291592298567300610310622321635324623326646332541334590334614340554341645342668343576355668356646358623372646379613387645399621|Wailing Death:607582617575618591621606627580628570630558630611632596637585638571642559646594647577",
[1423]="Abomination:270538276550285512287560289502289536293526301491303538316473319445320434324462340410340430348399361434758317765329|Blighted Horror:433421440410451419619254624284628269|Blighted Surge:519673525696531713533660546665549688549711553699556676|Cannibal Ghoul:111255134236141244141255151271184137184155210260214296215248221256229202237234262275263244277271300225310266311167316227317176319260324188325292331282341177354154355201362189362259368215374163|Carrion Devourer:146209152222191313270321273342274368306319378329403319424319424213439365454336465303474262490312510399515258524201535174538254541269549364554301558233559256572213585246591365602269603203604285606338612403616381617420631361648319659260|Carrion Grub:036376074484100658134634137550143679170585196682208772210825216597262665263731274534286606308707350588370713384782402679408626411558412516444447446669478410480497500690510457539739573545578605582476613631615704620529635453663628664492666570|Crypt Fiend:056312056324068305095266107258111236114249130258343195|Crypt Horror:061325065287074280085267089280099248593319|Crypt Slayer:062313087279097251323412334446336403336423348457352415359448361394361412576303720382730350731313736325736340755356755376|Crypt Walker:064300067287084275095266111236118243122254145263195159248177|Dark Adept:323412334446336403336423348457352415359448361394361412576303720382730350731313736325736340755356755376|Dark Caster:505582513573516602524563539565|Dark Summoner:521593538583|Death Singer:270538276550285512287560289536301491303538316473319445324431340410340430348399361434610223612249626226629254633239664417666430674398681412682449688435690375696467704358720329720358727304743363744299746330762356|Diseased Flayer:270538276550285512287560289502289536301491303538316473319445324431324462340410340430348399361434563315572330573307577285587330664417666430674398681389681412682449688435690375696467704358720329720340720358727304743363743375744299746330762356|Frenzied Plaguehound:160195163167189280263294264339297328297351383290388317416231420295427320444283448245451313454350480230491376504144507275519218533257540294545234545392546182547337563358571259579237593199603288609341610376612409635303635335|Living Decay:440584449595454568458589474597486565487583496558632569638512638535647554652537657505667474667530671493677484679516|Monstrous Plaguebat:153188156290159214171143179297250339262317271353285317375349396321399291411215429187439291443212447340448364459180481149484258486348524245524389529270543306544228553197555271569358584229593421594265612314628352658285660250|Mossflayer Scout:555176564160600143610118614097618080622126628117|Mossflayer Shadowhunter:567154573163586154600141612086613137622081623103627115627132632069638124639096643086|Noxious Plaguebat:387571392547409537423490423523425571430552434450440533444504452469459532463415481440483421490521491458503441503493524457524498532476546529566543569584582535583502590555601473601606606521619457633618636523642461649500672504687612711598|Plague Ravager:513681521691525654525676531686539679540701564690570701572679578695|Plaguebat:039351053448081488099679113639119547140593147662165556194682201614203799206729215566241599261703264540282648284584300723315615343575361702362637380593385763433652476691478643529736552629603682631716|Plaguehound:401527417527427466454522461484470512472481477448480491495493508510559467563510570593576492581572582588595538597491613565618616623512643450655587659610665530672575682563701597705610|Plaguehound Runt:039351053448081488099679113639119547140593147662165556194682201614203799206729215566241599261703264540282648284584300723315615343575361702362637380593385763433652476691478643529736552629603682631716|Putrid Gargoyle:111662135559156578167679188132203131203608211783212254298706308250310619334156351263360189364656383710398599424682427505457445492651502513504681506484534491556737621481680533688558|Scarlet Cleric:594710674652679691680711684635689667699697702713702729711725713737723723732679733728734668741693742655746678749665750689|Scarlet Curate:745746754737757710761682765702767737769748773689779733|Scarlet Enchanter:593712679700680683691689692740708714709733720703720719720680727727728666729712732678735740736660736702740670745682746634753641|Scarlet Praetorian:738740740715747704748752751715751735756695756726765688768738770703771728776745780734|Scarlet Warder:587724595705602722677710678684682726685659685674688692697747702700702730704687705719712738713710715687716728726711727681728693729743733726737646741671742693749655|Scourge Champion:270538276550285512287560289502289536301491303538309481319445323478324431324462340410340430348399361434664417666430674398681389681412682449688435690375696467704358720329720340720358727304743363743375744299746330762356|Scourge Guard:565327567294571281578315579330589283589307594325601309603330|Scourge Soldier:116252133240141249142284145224147272170246191143217230222239233274246274283281294273301281321270330303341177355201362189365283366309371294386205393186|Scourge Warder:222175256191288167316244324188510595533596533619|Shadowmage:323412334446336403336423348457352415359448361394361412576303720382730350731313736325736340755356755376|Slaughterhouse Protector:274237321141|Stitched Horror:178140178222184204191121201245206235214252217267230317236178254236270243271176271232279212286223291242294190300200301258309190311215318143320132348145348282358273362189369177370273380257495575501596507535516622533573542584|Unliving Mossflayer:223724230735231711232749239723|Unseen Servant:505575524616",
[1424]="Cursed Paladin:132833158766173766184765184781190806197766|Daggerspine Screamer:600789608809628773629841638769639852654801654863665829667804668861|Daggerspine Shorestalker:601757609774615764617786640785640821644775650803659836660822662852663796670866|Daggerspine Siren:532642544622552614552640557697565653566663567713569738570773572683578652584686586660589702592716599731617818|Dun Garok Mountaineer:689795690782700750701726702779705797712806715787720798723809726820|Dun Garok Rifleman:693766700794701784713742715786715802716814726802|Elder Gray Bear:224213242577246521267363275147282308289661294554296209319167345566350644359335361509398567412477430524430635450576624489681614693290703220703507719669730619745335748275748524751575771665793361818524835468847333858391897427|Elder Moss Creeper:570524586618594555602527604579607686611632612554620540628722634708639664639736658709660726664776665678673659683679689699692605725695732679742704750678|Giant Moss Creeper:216199227261235510239571261353276678284127285287286202287541310613338128346296348541364635402496403583446616609478629556673382687489695321703603713207733558750296757619776513815320831490856361881413|Gray Bear:173448189436190498200522215428220565234439234482244401263382264418307481542089548134554160562086569281576151576236579337591327595366598309615360631301632064632115641086644287644340644378654359661231666346668157669288671196672259682120688095|Hillsbrad Miner:270580273568278541281512282563284551289573292535297550297565302584304531308551313579314541314595315524322555|Hulking Mountain Lion:359226369210411242413271435292437225471191475155488164516211816019817052|Mountain Lion:346100348137348226349242350159356175356257361116366194369210371181383218388246390210397221411242413271417260423290433255442288463172518142737008|Mudsnout Shaman:626636629622637592641619654604663611|Syndicate Shadow Mage:649471654487667460667500679472753403756427766429767419777393787419787435798434798469801397809458809469811447819396834406|Syndicate Watchman:658485670462671477672502744405748391751379753421757441762408764464766429767442772452773390777441778404781465782432783414787452788476792402794468796418797432797446805407806460807438810417817398817475818446820432827415829403829444838409|Torn Fin Coastrunner:221640221685224708231644237663240746242694244648244709248672256707269759270718280729286741298728298760309742317729319763327723327744333697346707350740|Torn Fin Muckdweller:204646212667232642234727244650247664251705253728256764261717265741279725298736321724331700339728|Torn Fin Oracle:357664361687372691374662380727404712407692427692439687443666443711444677460668461691462630474682484665|Torn Fin Tidehunter:362702373703386711401727403688407699411679425726427707432680439672450686460640464664474648487646494676|Vicious Gray Bear:385377388418401368404448406426409395410345443414445507446386447371454349454403456436457468465388478364481472491370495431499335499447515315515378520332523460529309531479533425548464548523549395563432566396665395701355705335711349740345765491|Writhing Mage:134809140841147820155774162849163822171807",
[1425]="Jade Ooze:447429455383455403456393468401475416476516482481495486495531501511512529556410560427562390565450570410570421574436575460576399582409582448583385584426592392592433603425|Primitive Owlbeast:361595370577381590381613382636384494386433386524386575387456396434396484401461403564405477407638409526410616412460414425416568421646423473426450429551434580435564441547443597446535457515458541462570495598509578513501514422518635|Saltwater Snapjaw:746683747709761652762840767683773618773642773669774865783706785652790592791619798578799736803719806773807618807694813448814503815530815551815605818420824488826461826592831504833553834421836578840646844619849454851550853418860618860648|Silvermane Stalker:508614515543522491535560542428564462583547584519588475607540612480625503627566630429631524642489654533666606667486668578674515693498694450695540698564712616715548716595729578731520740559747486764535780522|Silvermane Wolf:247511266553269581278534279616279694288632296542310646318607321634322552337536341461342611344588350441352526355477358450358490361440367526373497375551376521381531|Trained Razorbeak:152492162508179532204482|Verdantine Boughguard:586184589307597255606312615159616277628307649336653249657230663281666178675306684279697144|Verdantine Oracle:586184589307597255606312615159616277628307649336653249657230663281666178675306684279697144|Verdantine Tree Warder:586184589307597255606312615159616277628307649336653249657230663281666178675306684279697144|Vicious Owlbeast:237494253533256629259684262639262671263543265613266532268596271634279659297553310528311630338589339632341520341616342510344555358508361553365457366478372442|Vilebranch Blood Drinker:583728584671584681604682604740605646613721629778631834635797635822641832646821659804660824666813670781|Vilebranch Hideskinner:576666592661613679621664621692628708636731640786644741650770654756660745668803675762683753|Vilebranch Scalper:443670452628455682461644468696495655503632506659522397538397539386652448662432668441698492704473716468719485|Vilebranch Shadow Hunter:591713600651601731621683622702624715625653632730649744650758660755666744666773680747680758|Vilebranch Shadowcaster:635658637714649713653734657720680732|Vilebranch Soothsayer:446655453667459681469630470676471656476665481674488644488690496629531392662443706485|Vilebranch Witch Doctor:476695633600659686673664673687685703|Witherbark Broodguard:295707306736307697310707310725320714321733332734333693341669348632348683351737353710358647365683370638377677|Witherbark Hideskinner:280580288565297578298604306567311585315599316565319576322586|Witherbark Sadist:254664306714317679319702321757326670350728353635357659365630366715367661397664",
[1426]="Caverndeep Pillager:188392204369218337|Crag Boar:300543314579327571337595344571362621366600386646392595395578405605412583419652422676423568423599432661439558442529442594443632444671448576448656454499459617460590461645474611477641481491486586487629491548493503501519515533518585|Frostmane Seer:403429407350411449416438418352421455422366426337430359|Frostmane Troll Whelp:201758204772210753214768214779221788227800237803257793258783268789269811280806283821287791290809295800305807306819|Gnomeregan Evacuee:237392706382|Large Crag Boar:343556356547363522370511373527381510385466387486396470412305414472417395435343435380439297451416452453473639480567481471492548494626497586504432504600505521559478568527587541598553624551642539653502670503|Leper Gnome:240433242396247418248448253398254438256454259379261407261428263356267366267418268438277370281359|Ragged Young Wolf:225782238780254779261692261710264747268701275713275742278732281754286721286741292759292780294734299745308729309758311690313739315702|Rockjaw Bonesnapper:701527705571706546708559710533716503717522723512728540730521747559757618762603780590784601796540796551798580|Rockjaw Skullthumper:671597672586679605687581687597695588697571701527705584707566708540710551712506712526714516722523725510725535732520|Rockjaw Trogg:194744201733207743214773218724218734227763228773229746232736233784241773243710248721254733261722261744288764288777298750299780300767307757311739313766317776318747318757328753|Scarred Crag Boar:709613712540730599735506735552740530741490749608757499757578787593789495794558796519797576798464801439802347802475814531816554825378827355831331847483849507863475867502|Small Crag Boar:195752197764199723199734201711207691207741207753213722214702215780220692220712226701227723234692235788241723241763244681247692247709247793254684255702261713266686266697274716280731314693322717|Snow Tracker Wolf:433465444453446471456462497445513454|Wendigo:389483392464397477402533405466409492413453414511416484419527419540420470424492426504427518436496|Winter Wolf:335436339410340422432471449414449424458472489446507525510450515496516464521487|Young Wendigo:392495418545429548",
[1427]="Anvilrage Overseer:252752252793277772278872294843298898311909321863|Anvilrage Warden:249793252771257885271847278872309832313884|Blazing Elemental:407367425386455478480494576450576467583770595436|Dark Iron Geologist:623624627581631596636614639604689332692342|Dark Iron Lookout:325549332533337518353620371608408361444622446609521589533584|Dark Iron Slaver:343462353585357428376398382321385379386451388505401321405511410438412233414289420561426316426336428364429406431549432240432519435281439336441316446355449519452540457396459287465253473502491400491446577420|Dark Iron Taskmaster:343462353585357428376398382321385379386451388505401321405511410438412233414289420561426316426336428364429406431549432240432519435281439336441316446355449519452540457396459287465253473502491400491446577420|Dark Iron Watchman:623624627581631596636614639604689332692342|Glassweb Spider:589526600699606688617511624704628542635508640683646753650383656482660345666530679386679686683456694507711184719162736166|Greater Lava Spider:222773228749249767260692263510264754269483271373276672277435280552281448282502289776291762293624296437297571304709311414311614311684326394378334404690438682|Heavy War Golem:326526327461339479351452355407355596365615372452384480401445406547416415416634431439446639448387459416459551476393509387520596|Incendosaur:434283446249451215463201478216485265495234499390501327504260512292512337516374|Inferno Elemental:279642299769311437388415392559398583524621|Magma Elemental:243541299574307644311750353398353752356774388415408571425386462618497514506380518457522504528534537552538472556406556439556469563774565544584749|Muck Splash:135360136376144346154353157375172384177426|Searing Lava Spider:474625481718488735492656500735505347511616513697522729534386534704553381559334559693561354562656564728567262568829575721576227576839580277598258598819|Slave Worker:343423344437350407355446364404367316367391369330371528372375374301380360383410389396390236391251392440393515398218399278401414402355402539406392407523408368409208415320416306416337416416419529422437429283430547438218438267447233448545467440|Twilight Fire Guard:144387160334168446175438181356184369196386207359220366221390222262234350235394236369240341250393252346261261287251295267308263",
[1428]="Black Broodling:810282814265846621849319869305878334882300895439905452905509906474915384916334917355|Blackrock Battlemaster:392350398328400338402348|Blackrock Slayer:388542393556399325410333412553424357435354437341438368498547512538553540560531|Blackrock Soldier:423560424547445506450568488592490570554544|Deathlash Scorpid:481292498282542670552658572266622577625556650609705280710452733648760270|Firegut Brute:782385782404791354792430795420796446804482806428810466814395814441815418824481830434836454844367847472850453858363|Firegut Ogre:744384745488746403746436746471747370751453755482758504761564768348768478768513771437772452777549779335782414783436792353792450800426802461805409814441816459816482821396823535824365826336834467835522836387838536870453870471870487|Firegut Ogre Mage:744384745488746403746436746471751453758504761564768348768478771437777549779335782385782404783453791354792430799446802461804482805409814395814441819420820466823535824365824481826336830434835522836387836454844367847472870453870471870487|Firetail Scorpid:224691244694256609267604273553278578293556324555|Flamekin Rager:345580355583356639368603510350653291703315|Flamekin Sprite:775510779753785504785734796470|Flamekin Torcher:345580355583356639368603510350653291703315|Flamescale Dragonspawn:199454202488214464216474223452234476300605300628307614312591317665324606324693325624325710329665336710337698345689347487357491369472372491|Greater Obsidian Elemental:291623357611411435441436548625555490619318663315|Obsidian Elemental:599579698599751692766383792374804342806506|Scalding Broodling:346554378625387462409488527260557644576316592323599639611312638573644606709621724282732271784275|Scarshield Sentry:326318332267332280344261346279359278|Thaurissan Firewalker:539405554369568360611420613370629395632363639409644366647343654415657401660428662442695386710362|Venomtip Scorpid:847227862300865576868597889454891313897555900297909329919443925370|War Reaver:525383546359557405565340583383594378608430609351617404628350643418659365668404674376686389",
[1429]="Coyote:168740175755176785197840|Defias Bandit:286598291589299582302647310575312651443752456762457738466752466855468830476741477811478831497809497838505831521592553599678781681805684820687767707789707812713767888782888800896793899782|Defias Rogue Wizard:289622291609295582507832526588717497717520723550725564726464731542734498734525736512740556744470745493745540746524760474767533768486772517894797|Forest Spider:285667314570319685335738358691360627365559381697382728385624390768395787408751419722439767447710|Hogger:258898264936268867274927|Kobold Geomancer:608496610565614517622557635583645566|Kobold Tunneler:361825362791366840373806376789376849379870380816380839381826387786390807390851391826399841402775403825405812411783411803419814|Kobold Vermin:469357476369480354490363495353505376512361517370|Kobold Worker:462327470337472325472350473368476314481331482358492353499343501331508380511356515366521358|Mangy Wolf:214743217764265756277713283674285748291696293728306681311713321562324767334582336734344653347624347755349675350700368608369632414582427622428550446578458554459685488686495583496610509705520638529713538604553698564590565615584606|Mine Spider:600487602476616469620479|Murloc Forager:523867564852570842593824612824619806634828647830658844678838686854700841745852756866762849767828768859773441778861779451783567783580786421786432788445788557791460792474792542793569793581795507803452|Prowler:654433666452699408714375718653721405736381752397755743762633762779775409777617791763792828793797802609808812815779822840832596838720846612850829856855859723864638869661871692871774874818880721896750903774904817912794|Rockhide Boar:430820433779445838446872450896464802466851473758479786483809495757501787519747521780526815527844542779546752547809549859564839571738572764580808591743602781605814621754629798650767657813673769695755697726707826718752726797729827|Servant of Azora:640696644684648706651695|Starving Dire Wolf:284998312983415973454944481931515913873893|Stonetusk Boar:309841311810313826315860322839324814330802332854333897334866341810352898353878362913370886371768374899376708381754386862388687388786388901390768397885399697406707408899409854409868409919410753410882417777418695426732427715428869437723441694|Young Wolf:415582426622427609429554445583454424454554455391456438457406458450462372467409467437468398470379475469480459481388484374491383494453509444519414",
[1430]="Deadwind Ogre Mage:524570524603539561578730583601590687595731|Deadwind Warlock:605617622758628771633753|Sky Shadow:356412366395379413381306400527409413413588414494432449447627472250481508501469|Unliving Resident:408783412724418772419716424758431732433744444786452780466791468773472811479794487749494768496779499750549751|Wailing Spectre:412724413700424758431732456768457722468744497790528794529781539769543806545796546824552742556811557784568786",
[1431]="Black Widow Hatchling:262523264470269503277408281447292533296466296494301512301552308360309325313565315465315499316424319343323394324547326482328360328517334459336341338497343541348595350324357558372575373595778584793514804541807628816521838576855517863503869531|Brain Eater:171333201287202273205300218284221270223297241275244288246306251346253272254288259361269342|Defias Enchanter:213720213734237720488775504774|Fetid Corpse:752366757357758340765369766308771327772350778339782349787361791339793315799329814325|Green Recluse:103415124551130510132584133692139648508203513193542204549220561204573223581210599219619232625204648224668225681227713237728215755227|Nefaru:635837740793|Nightbane Dark Runner:600396600409600452604745605422611735612412612754621427621744623389623479628757633508635408637734642516646692648428649661651674652700654759656775660481660691660739661751663448663679664764672497672692672775673708676459|Pygmy Venom Web Spider:079448080409090463092608094428095497097537097573103666105593106555108530116627117687120512120592125288132703238278288276340246371213401218465167476159539133545142608166663171683159697187721190748175847184|Rabid Dire Wolf:096405100464106610107516110323116336116573129692132305141277156261161297163272189253192278203289204254215305226256331294340281352261376257390238401221548184562196615195660180671226673201|Skeletal Fiend:152422152463160472162428163455177471206463214433218474222423226404230434238440|Skeletal Horror:141425144462148478163455163483175481177471206482214433216482226404230434230467243417244434792576793596796619803605806593811564811616812579820569|Splinter Fist Fire Weaver:349721351704363709363752393745404752|Splinter Fist Firemonger:339719340740365774371824373842378797|Starving Dire Wolf:106296107479126668129283141277165229192241220286228259234280253259273263291283305256315244316272324226336245336267353215356245367216377192390196401187413205425187439204450185465168578156588169639171771191804187862161|Unseen:143671175564176549181579192537194551212555213572518615537606537619544592551602653677660693662764775362785350786362|Venom Web Spider:093400105447106555107380108466121460131475145675153713154667157726169258173676189273221282319266418208476179498183522169542167563146575186602186625185662181667208686202708216738200760199780243|Young Black Ravager:178651182720201777220783221688244780248640257748263710267676276743283628284654307626325624375654404649429708435774469633478703478739488651500691512641521729523762534731535651541741546637555657560644564621598608610593661240672281693301",
[1432]="Cliff Lurker:463724487724505738553783566659581773602775625557626544647533656509675524697516712509|Elder Black Bear:189755208775238254248365263403272105274287275143291134294403301247305104306539325298341298360321371324372528378558395745397333404717407524|Forest Lurker:193835210718253378275180275215277419286570287168287306287488288519297185298470298506299226300198300446310523311306311416321171323325328306335405346542347361357528360344366308369739385316395730395747|Grizzled Black Bear:408667409623431637439613584691586750625433632802644735650453655697658473659742662427662760663455679493679733739553746506758549761517781687|Loch Crocolisk:515350531392536374538404540552542562545417551529555338557360561378565526569391574219574316584241588368588578601416613433619454624515|Loch Frenzy:430241431179432199434265435149443216444161444174456235456269469176480169491174504169514178516143528143530181539143539199541159547216566252570280|Mangy Mountain Boar:342626390513418553442628455666491688508716522734525747565636585613587658598637599595601618602656616573626603630575634507636470638657642593643569650634652484656580664689745524747725779737|Mountain Boar:243214253139272391277266286233291328299360299468305154306166318241329351333334339318343305347361355340370345372361372399374384383343383379385361396288|Mountain Buzzard:684505685758706741709526711724744725745643747677758705759723763748768637769556770740771583772573773753780724782760785580789592793633794668|Shadowforge Ruffian:343876343888350907354886359876365887368862379878383866391904395860401903413856|Stonesplinter Bonesnapper:330912343916359922362909373924375861375901381874517245522218526239527250529269531228540250540272542260552270|Stonesplinter Seer:274856279815279834282869289849290809292876301837313854328899336883340851342817346897350909351841352875353826355802360849362865363836363884365814366797368777465212477211478285480191480233486299490220500236504269506250513237|Stonesplinter Skullthumper:274856279815279834282869289849290809292876301837313854328899336883340851342817346897350909351841352875353826355802360849362865363836363884365814366797368777465212477211478285480191480233486299490220500236504269506250513237|Tunnel Rat Geomancer:350234354219355279362243363204364261",
[1433]="Black Dragon Whelp:239352239632270798274745277628278756307757320748333670334638339764345731349688358633360739364727370630378728424330426296435780436409463354483774501781519753538762548735577784579773586748605751614786622751659763|Blackrock Grunt:382412406414590437596422610428624414624453707787714748735785750814751838762805763827767744776861|Blackrock Outrunner:371452383412399401425179434402445194594443606430621445626414627455652616689784699767714748723817724801729746744788750814751743751838754726757636760846763827767744771665774857777673777694779733|Dire Condor:239352352705422324458358460775473325486350497338506749526390545398552461553734553768571762572417573449598761608783615764639764|Great Goretusk:145499153540168523174471177553179711183540185436194728198400247785254605270798278756284794290733304786312678313720321711336659339611340713384736423163452205462171464104469143485253572417|Greater Tarantula:478385506406519412527374529390537364539379540433551432563430569462672766|Lake Thresher:424644455561|Murloc Flesheater:391468401482402450405557419467420488425505435490439542463513477712483722487694502703560603577621579608585595594611594625609616|Murloc Scout:389539391468391516392487401482404447405557409464419467435490454510563554569528571512571546580520581574583534|Murloc Shorestriker:462691473662474708477683483722488701498658499720502703509693|Murloc Tidecaller:541528544557556539563513567539577511808615811593812604819612|Redridge Basher:167219176199183231186182194259194308195217195239219153227265231183235241236252274294275274283284283305285315288256299312310228319240323294340248351257353280|Redridge Mystic:169177202330207399214355227265233274237352237376239298248317256229266352270372271230277220281289285279294220311235323294330256336226345251361374375362392308397350418340|Servant of Ilgalar:788493789477801483|Shadowhide Darkweaver:740359755302762347790494791476797452798463798543800386800498802527804552813565824534834579848527855481|Tarantula:088770090851099768100864107806112796114933117727124770126782129852133931138821141757181717194723201654222672229757266758352752",
[1434]="Bloodsail Elder Magus:292884294894305897315543320558328565329883|Bloodsail Raider:257662260672273700289707320724330740|Bloodsail Sea Dog:292884294894305897315543320558328565329883|Bloodsail Swashbuckler:228539230528239538241560244529265835272827283824293814298874300806309811320795330773336866|Bloodscalp Berserker:194114194128203122205144207112209154210135213102227086227097228108237089237099246107247094|Bloodscalp Hunter:223131227120229110238132239122244112250094251134253105254122259084260094261134263113276110|Bloodscalp Mystic:223131227120229110238132239122244112250094251134253105254122259084260094261134263113276110|Bloodscalp Scout:223131227120229110238132239122244112250094251134253105254122259084260094261134263113276110|Elder Mistvale Gorilla:309600309667312679314654320598324580324686326654326666329677332634335623339676340646341664346654350644|Elder Saltwater Crocolisk:253192293223298255334325|Gurubashi Warrior:490174503160506183513167516177529167529177|Hakkari Priest:496175507167507183523167529183|Jungle Stalker:230497232515234482241496249512260499261514269487272498273434280472282450283434293436304419306441314418315407315433325371325418327392335372346389346401|Jungle Thunderer:408262408281418262419246419276419309419326429309430262430277434287435317444378445272445287447364455286456349461296465365466347477380481340482327482357492324492340|Kurzen Commando:442079454084463074483071|Kurzen Jungle Fighter:434098439071439121441087445098447110460120465097471074|Lashtail Raptor:303247306225306235320207321238334246340255356263376278377215378197384252388262389216393191|Lesser Water Elemental:194223199238204216210231210246220223220238|Mosh'Ogg Warmonger:464253479297481309487286492270492309499282502310|Murkgill Hunter:333222340207340233344217351233354207356242|Murkgill Warrior:333222340207340233344217351233354207356242|Naga Explorer:240636241623249595250605251637257615259595262624269637270606279616279646280631|Saltscale Oracle:243243248234|Saltwater Crocolisk:150100178121216160216177225193227177261190274207284206298231340318|Shadowmaw Panther:352370360339361356365391366378373452376364377332381393383347387372391399392411393455394333396355396426396442399376403317403396412363412409413348414382455253455268464225465284470296476274477223481202489239492216493204497255502230507206|Skullsplitter Axe Thrower:419360424350425333434348434364434395435330440372450340450379450403452323460379460403462320465388466301470398471325471341471418476388484417486402488375|Skullsplitter Beastmaster:443417444427446437450396456386456422458435474390474414|Skullsplitter Hunter:443417444427446437450396456386456422458435474390474414|Skullsplitter Mystic:419360424350425333434348434364434395435330440372450340450379450403452323460379460403462320465388466301470398471325471341471418476388484417486402488375|Skullsplitter Warrior:419360424350425333434348434364434395435330440372450340450379450403452323460379460403462320465388466301470398471325471341471418476388484417486402488375|Skullsplitter Witch Doctor:443417444427446437450396456386456422458435474390474414|Snapjaw Crocolisk:379326384314386299388285394250396215397175398160399308401229401284401295402273404194408247409177413153413215414191424166|Southern Sand Crawler:258859263841267870275859287876293823299857299873308817312881313859317870322825338765339859351878|Stranglethorn Raptor:237154245162257158260171267160275177278144|Stranglethorn Tigress:352370360339361356365391366378373452376364377332381393383347387372391399392411393455394333396355396426396442399376403317403396412363412409413348414382455253455268464225465284470296476274477223481202489239492216493204497255502230507206|Venture Co. Foreman:410436418416419426420447421462|Venture Co. Mechanic:286076420183430193|Venture Co. Miner:271080282080288069|Venture Co. Shredder:440228458218|Venture Co. Strip Miner:404433412419414438418452420426420463423443424414|Venture Co. Tinkerer:410436418416419426420447421462|Young Panther:350142361072365138373082377128390067393081403082405114413081413129414105423132424097431123|Young Stranglethorn Tiger:306076314085315099330097336111340129345140347175351121351165360129361153373116374143387154388136390067393081402100403082|Zanzil Hunter:344510344522386586387567387597396579396590407580408591413570|Zanzil Naga:344510344522386586387567387597396579396590407580408591413570|Zanzil Witch Doctor:344510344522386586387567387597396579396590407580408591413570|Zanzil Zombie:344510344522386586387567387597396579396590407580408591413570",
[1435]="Adolescent Whelp:115629127670128650139594143613153666162645173598|Deathstrike Tarantula:554623564610565657569621569644580625593636594602596659605603605619606689619653629676637664653699655651674789678684694675702799713688728799728828750829762889765774769867802839811891|Dreaming Whelp:114573115629126590127670128650145642167562|Enthralled Atal'ai:736483743473768488769478785450806474|Lost One Hunter:552251552303558291568251577240579262618227628240647231|Lost One Muckdweller:558341561319577299584285593240609284612253622194623267637174637216645260|Marsh Oracle:609837619824621812631804632849636870661776664831881782891785944302944525949601950511|Monstrous Crawler:789981793024893861914197920314928301931699934357934379934684935422935619943324949401949466949706950561951771960463970718972543972629|Mummified Atal'ai:767411770396777414779402782385802483802497809444809465|Murk Spitter:767462771387778396794404|Nethergarde Engineer:387762392733470665473613487687500668508714548614552642571737573699580712598750601672602646612662617729|Nethergarde Foreman:393663403715433610442655448676459611469627470705483730528734547638553746561630588775615692617715619748|Sawtooth Crocolisk:477433484391522410534473535424536556547367550496552413561565565346565391565523566480577461594346607324623303633320695151698186720198721153|Sawtooth Snapper:751146755194763974767058770132780146780284782197782237794267797074797306806968810198812326813237826259826995827309828123834363838954840648841333842153853632862200865341868566873386|Scalebane Captain:595409621446735388753411756670766469771653780682809424813518821410839519878453|Silt Crawler:737053760030760052775052787080789053803074805939812093827126830155832847844119844148845831856825865864870182880205880783891183898804902238|Swamp Jaguar:121595146461167601202428224579231424235387235601253413260475260608264343270396272640287436291341300525317294319500332350332432337540347303364392365484372452374309376371390392391473399313403368404453419434438414475405532384538416555452|Swampwalker:114388130369144347149387157366158409169388466370493357512365547321|Swampwalker Elder:084345086303101323101366112306114347129326130369|Tangled Horror:084345086303101323101366112306114347129326571415573504580359583555590454605362628337675245681321713235724736736316738271741715768309768731772811775776788719838729851673",
[1436]="Coyote:308393354422360289364260381236396208399293409277415350416190419320434291462311474153475265505450507292533379534221546277552408560224562268570182580167584147588225588281590108594305602377611397615263617291618208619322627365627423|Coyote Packleader:305364305382326402330303333316350391352427359298360336365365373251397265411181411262464205475148520351601364618234619322623420|Defias Digger:410765412778414747416789418758422768422780424724425749430737432771437780440740442771|Defias Looter:288495292511297470299457301497308484309430312446321440321577328567332586339570350538359531360546367538371559373579385576388696415699415712426693429682430708435669437693439681445657448687449671454703458693463672|Defias Pillager:288495292511297470299457301497308484309430312446321440321577328567332586339570350538359531360546367538371559373579385576388696415699415712426693429682430708435669437693439681445657448687449671454703458693463672|Defias Renegade Mage:371820531791|Defias Worker:386789391775392798394760397786407794416799422788432784432805440793|Dust Devil:333493343680354349382623401221418594428420456493466498543407604338608350628522685735|Fleshripper:299383331368333392352650355412362380370691375660382345390623391250392293393420395385397670401592405681419392428508432491436438438464439420447537457635459454469513484548487508494564502619505593512249524593557609590436599464607436613449|Ghoul:397670398680417292647667|Goretusk:317759336379337310343778352693354580357808372602372637373720378410381663391279408398409448412332413576423641429436430489437622438522440396446591456554463518472622495575514606539649541590561637571592590436609477613449|Harvest Golem:325364336467344475345461354472358459466659466691468669480334487323496329503340563360564350572340|Harvest Reaper:611608616620623592630577636614646619651603657611|Harvest Watcher:362508371522372493380478381507381536390493390550391521399536400507408522430357438350438364447379450333459361467350500214500228510200510229514249519214519235525322529229533308533336539352543322553336|Kobold Digger:446200448232453185462194|Murloc Coastrunner:339167412102420121428090430117439079448084474094519093522103530113531089538097553095556080565088|Murloc Hunter:237573246483252498252550252562255470261590262494265406266365266603267381267483269534270553271727273587274525276351276407277337277391277599278380278540283282283294284329287272288355292319293264294286302275303254308351337844338830|Murloc Minor Oracle:329175334151337165339187344157350169361221372158381163383153385143412102420121428090430117|Murloc Netter:290340304267318261329175334151337165339187344157346218348204350169358216372158381163383153385143|Murloc Oracle:237571255740260722261590265748266603266738268704269534270553271727272717272756273587274525277599277688278540278745282731284703337844338830341863346853348842|Murloc Tidehunter:237571255740260722265748266738268704272717272756277688278745282731284703338830340849341863348842350854|Murloc Warrior:237573246483252498252550252562255470262494265406266365267381267483276351276407277337277391278380283282283294284329287272288355290340292319293264294286302275303254308351318261346218348204358216|Riverpaw Bandit:477624482612496608528624534634543623558697562710562735563753572707572730587739600699607707608691626708630696638704|Riverpaw Herbalist:286654295497296508296523297483298638299596299663300566303579304537305517306507310696312493313706316523316723318734328294328680355615|Riverpaw Mystic:605730606754608741608776609766618730618757618778628770629721635732635758646766651751658767667754|Riverpaw Taskmaster:563744565701594728594741600692604709605730606754608741608776609766617722618757618778626678628770629721635732635758637702646766647690651751658767667754|Sand Crawler:396122407115461096467106479103498118499104507110|Shore Crawler:253639255657257668288778293804295793299815306830320827358879367884|Undead Excavator:405813408826416817421830|Young Fleshripper:363265381321382199419165429251430337436188446201460290478182484302484400486278489359494372495247505165514422519277524187527357537439542398552176562246571397590136598323600398601242609280610293613402620351628278|Young Goretusk:335345362350374307378259394338409301422237428282438322443305466193486192492416497235499368504294511207514237519490521412523178523449539409542264543424552194552438561208562423569161571392584124600336606300610365619278629236632382",
[1437]="Black Ooze:213522229595239484283457429263433278433291435245441257449244449266464248467266474254474277482244559249568295568337570312571445588449589289595401617443619375637446642497650461656516|Black Slime:533504540724544786546666549547553730554631563667567734567791572659577739591708591732594692598656606775616654618785654585654616664613|Bluegill Muckdweller:104337111327113305119337120316131328152316160363166316201363208354208379215338219377223390226355231374233398244364|Bluegill Murloc:109399119412122391125401127425135379135399136412148394158408169399178409185386186402199401207412|Bluegill Raider:087679087689087703087713095667095725102703103714112653118644119666127653131636192195200180207170218178232182241169248182257169264185270169280136282161289146291123298132303113314122316093|Bluegill Warrior:117286125254126275128230135345136269138223140328143209156208162308170217177207191328215365|Cave Stalker:457612467638469593484607486620495589498603498631508621514610|Crimson Ooze:438252440242|Crimson Whelp:613339620331620348621411628341629365636421637353637402643431646442659445660459677450679483681463688510691484699458699500|Cursed Marine:133296135309137241139287144233148246154234|Dark Iron Demolitionist:465187474150601244618266622280625290|Dark Iron Dwarf:472157478171484161489174595237599254619288630296|Dark Iron Saboteur:464162467172477161481151481181599245618260620276623297633288|Dark Iron Tunneler:456168468179475151480188598246615261615273625258|Dragonmaw Bonewarder:451426455454462470476469486460493475498457498510514508515484518495|Dragonmaw Raider:394469410398410455410465419406422448426424426436433412437428442448446438446463449421455474456449461420462433462460470482473470476451484476498485511473512462521448523460|Elder Razormaw:330130337149340124381157385169397171401184676316679275687313691282693298693329699320702284707308|Fen Lord:296282312223322267|Giant Wetlands Crocolisk:153292162262170269175235176291184270190248192230208240217200224209261226270194|Highland Lashtail:301208322195356250385231396210562225563273573254574234578354595303614221617231|Highland Razormaw:321146336170352204354187651287653302658313664328671309672380673295673363681329687278691288693351694321696335697304698374700387706292717391|Leech Stalker:461623462594468636479598490614490627500588503610504629512618517630527630530654540633547647548666553637560616561679563654570628573653573665|Lost Whelp:595327609443610368610405613383619416622458624442626373637475648487659512665485671519681507691514|Mosshide Brute:283295293324308331309293311303320295348276350299371291371301382288382307395274401265405278426321|Mosshide Fenrunner:265372323358346344354315386344396346400320432347447315452349454325512308522272525282533273596556596582607543610584627570635584636605645555645569|Mosshide Mongrel:557748595727605594607643610751611571612556613679615591615727617615619580622699629685635599638632650606654648|Mottled Raptor:198525207488214519224534225590230501232541233512239472241504242483252498260475264463273437282427294425295465315421371423|Red Whelp:595392596441596458598409620466627516634488637508643520658534667542|Scalebane Royal Guard:820693820714835694836714846711850691854678861705863663866695871654877663|Wetlands Crocolisk:172544182514190556193582201272206567213581217256240302248269254446281254286275295326298261320253326316335295337268343313361275362316365293379266388332393295397313410284410346418366419327438329446359450304462368466335475313486347|Young Wetlands Crocolisk:134547144516144599151477169521186472187493198451265412267325278396280344305388337354345376373346373371402363503320509371524327524396531376531423547312551457570483585508597533605636618568619618622749626594634664639726647689654710",
[1438]="Bloodfeather Fury:314316322323327296340300341277343289352263362283364259364273373280|Bloodfeather Harpy:338354343341350350352389353368360378364399366418368389372430373378375413379447385407387429|Bloodfeather Matriarch:314316322323327296340300341277343289352263362283364259364273373280|Bloodfeather Wind Witch:314316322323327296340300341277343289352263362283364259364273373280|Gnarlpine Defender:374663383656384679391670414719429612430591436600438618439574443585445605448561449573453588455599458781468779473769476785486781490769493674494661496626549752562766569750572760|Gnarlpine Gardener:647641653583653656654616655632658643661604668564673591674554674605|Gnarlpine Mystic:680525694532697552|Gnarlpine Shaman:374663383656384679391670414719429612430591436600438618439574443585445605448561449573453588455599458781468779473769476785486781490769493674494661496626549752562766569750572760|Grellkin:540383540397542442550387562385563346582334596350614351619388623357642422|Strigid Owl:459475464486498581519567522593524627530545535594542570543603548640554660576563579608587564589603612506620514627631630642634536635517641544641643647515649615654526657545672614675535681621|Strigid Screecher:376513382556384625388515393653395530395545411684413497419715422753427521428489429771439506456765462755482742519774531779533766576750581762589770642672643692655665|Webwood Lurker:459467471470510538510652516594517663522557526674529643535619543642583560596597602584608544608571611613633632639608641618671663672620680641695572695603|Webwood Venomfang:372474387479388596389617398600404486412760418750428526429747438544447745448775453731454702458789465716485751490760543742543761545774550732596761602750610734615750652691",
[1439]="Blackwood Totemic:397784425856427866445890506348519336|Coastal Frenzy:309645313725314631314706314795319736319762320614322751323663325716329676330610330639330705331657335693340764341736346656351678351702374254386225388202389247395239396218400251406197409167411248421187428156442155443170452157|Cracked Golem:351849361856|Deep Sea Threshadon:586063591044593029616043617011634031637011|Foreststrider:376788379724382737384766387705391750399764405708407773422708425690437705469311469336474285480268480337483306485322486347488291489273490336491366496284497260498305499322506293511325511338518347526354527262527279534289539261541305|Foreststrider Fledgling:348873381639382475382566382594384681385335388364393385393656403413404350411432414686416658419458426397428264428335429553431705439293439432439673440316442234452580454274454411457548458249459222472426472448476401479236|Giant Foreststrider:344868348880350823358800359891363915365943369928370816370836370882371956376900380914381812381830388948389901390804395819396936401919405895406811409823415881423805423893433822446916460914584142595126609103612149616089616123|Greymist Coastrunner:360508368617381285383298387218393278400265417312422322|Greymist Oracle:309856310877313835547118552129|Greymist Seer:358713368617381285383298387218393278400265417312422322|Greymist Tidehunter:309856310877313835547118552129|Moonkin:416485417471418501420446424527427483430493430507431444433522441460441491457486458529459447462507471464|Moonstalker:375634375773375790380597385775386645390668390706390724392692394638394678400660406700410674418715422674424642435678436699438657446248446687487271489255492325505270508286517256527294533272547219549301554208555233|Moonstalker Runt:352897366908375930380501381369389488392343394391395905401501403411410430420482420545421453426432427259429903435242436290440557441438445582448412451248452280455333457317462237464421464524465542472408472445483388487243596118610130626070|Pygmy Tide Crawler:347480350444350467351494352430354512355412359459359483360469360499361398362445364377364388367363368418369405377358|Rabid Thistle Bear:376732381566381677382526382655382706383617385546385790387589390767405711410662414632424683430228430647431707437254440311446630450668459244467335471312473282484263484356493292494334509311512344526288528256|Raging Moonkin:442509443479445456447539452493452506452526453448458466462492466482472448|Raging Reef Crawler:286908296904306897329890548183553171555192560149564125564163566114575145|Shatterspear Troll:678228681181682191690216691196692230702213|Stone Behemoth:351849361856|Stormscale Siren:547334547362550347565342|Thistle Bear:380486381470384386392372399395404350405380410485411419416339416569420471426558429249431229432426432442434269434334435300436549441322444259446432447602448272448308449339452236457289457415457553459264462249468226470419476238482408487222490383|Tide Crawler:355652355689360627364659366698367682371672412286415269416242416253416301417230422210423283431198|Wailing Highborne:421611428602431618432588438600439610|Wrathtail Priestess:233966242942246966248981253942253958258987260972|Writhing Highborne:411628413617418603422592423629433634434598434620",
[1440]="Ashenvale Bear:315407325425337358365700376602378394379622385703388641393408398672404426411711413620421645424443429598435460441638443659444513450534450580451613459426472528483652494511501451504551506475515503523544548513550538570558637772661865665787668839|Befouled Water Elemental:451693461687461699464674466717470706476691479719480681483708492719494698498711502722505695509674510714512734515702521722|Bleakheart Hellcaller:795501801491806509817482824500824517|Clattering Crawler:067130084170088311090161091146100297100354101334102146106321108155111286118327119138120273124229124284126160126303127188129266135211135285140294146214154274|Crazed Ancient:573314578391582414588361601388615433620445|Dark Strand Cultist:303310311303315292321300|Elder Ashenvale Bear:611635617621621635621645622669627620633683638552639537642585643568651603656631674501674622685615687502690595696566697509705500708546717491719521722482730474732509|Elder Shadowhorn Stag:525353536327541408545349550302558397558413563333569295571379572421580310581345582437587370587411603449606380606470610422618396620440622475639441644510658665663690670650679700680670684644692692695656713571727544728565758539759522759559762577|Emeraldon Boughguard:895396903388915389926371928395949398952373|Emeraldon Oracle:895396903388915389926371928395949398952373|Emeraldon Tree Warder:895396903388915389926371928395949398952373|Felguard:777835780846789819797809800820806649806682807665807701811798815692817665819678821770825690825710825793829666830681832699841716844734846751848779859785871793882785|Felslayer:212587217605217620234632247638252610263639277642284612285630288588|Foulweald Totemic:493605494615506604517605529630535609535639540648541630552622559634560649563620567641|Foulweald Warrior:493605494615506604517605529630535609535639540648541630552622559634560649563620567641|Ghostpaw Howler:535707545710545720547695550751552769558700561744564718566756568701573778576654576752577685577735580721584676588665591689595737599713609713622701|Ghostpaw Runner:157457165213165364178503184474188336190564192274195211218604219302219466229330232560238360245491254538257211258159270262271186274314283551296138298197301480305519332596609804627776636857663847722817733785760668|Giant Ashenvale Bear:826471829484889466|Horde Deforester:698840702827714819716799730795831611836572836596847589848568849632864588868634882529|Horde Grunt:717805729804882560885581889568897575908584910573|Horde Peon:692835705825717803729790834607836563837591837629843583844615851560852588853639856574859550867558869571874637877526880537885510886643890521|Horde Scout:693824695837709820709838715792724820725788734812736794831621841588852606853624857563858576863604865548866621869581870594871644875536876623881614882577887502891546892512893528894623896493919539|Horde Shaman:715810724795730807864603885553889566889583889597906576906587|Legion Hound:782839787825788799789847797809900765|Lesser Felguard:218598222586229623238634253634257613261626280595280631284609288622291595|Mannoroc Lasher:777835780846789804789814794823806649806682807665807701811798815692817665819678821770825690825710825793829666830681832699841716844734846751848779859785871793882785893770|Mystlash Flayer:068318068346069210069244071178080195|Saltspittle Puddlejumper:189413190403193431200451211405211431|Saltspittle Warrior:189413190403193431200451211405211431|Searing Infernal:777835780846789819797809800820806649806682807665807701811798815692817665819678821770825690825710825793829666830681832699841716844734846751848779859785871793882785|Shadethicket Bark Ripper:589792597786609768620749630716645674652801656655658817666644666840667797669813686629697603699579707560719543747465784612784630785597787535790579790725791649793664794701794736806625806734814637824641841648852690853675|Shadethicket Raincaller:308692314716315684318657320674327683327702327724331645332673335663339693342647344674345684354674|Shadethicket Wood Shaper:308692314716315684318657320674327683327702327724331645332673335663339693342647344674345684354674|Spined Crawler:059152062136073170078110083133083156086121090267090286090335095154095346097310098326106259107171108307112146113248114317118156118170125214129152135302136198136231141189142221150180|Thistlefur Totemic:380302397333398323404314409328411348423337423351|Warsong Shredder:725803831561846613853622866557884647|Wild Buck:153309159248163359165225165284167175170209170383176303179250187344190382191290198358202316211330216384222298223343223399235359238268253236254157262178262197263354266276274338277319280186283305286226286289287151288264305191315273321258334280|Wildthorn Lurker:810459820623829491829550835478838446885663887683889472893449898683899460907475907657909613909638910553912508918459921515929556933535|Wildthorn Stalker:153449170474177516189564207495214579227555229467246536257433260494286561293506310538310592320492321371330420344336348576355406355452377318382389407415418445425475442502615794639856686728704847706763735802737708771735783663|Wildthorn Venomspitter:541712554769557759558737563716569695570778572735576665576703622622640553658629667486674498686491709541724469725490734507740476|Withered Ancient:545341551331577418582337593421|Wrathtail Sea Witch:074134084283089257095247095301107242108271109286118266118319121300|Xavian Hellcaller:776462777448778425783437787453789465",
[1441]="Boiling Elemental:330345336335337325359348360358367369368380375391|Elder Cloud Serpent:150317175367187330194392516439542482554496555519556458562469562488572499591516596464|Galak Marauder:166226172188177224179198179209184236190214193230200221226243226255416323419343424315428329428350433310435339439328441354445339449328|Galak Mauler:166226172188177224179198179209184236190214193230200221226243226255416323419343424315428329428350433310435339439328441354445339449328|Galak Stormer:166226172188177224179198179209184236190214193230200221226243226255416323419343424315428329428350433310435339439328441354445339449328|Galak Windchaser:390381391325393369397356398346399332403365404380410390411414412349414371419384423406424375428359429391433380436405442369444358444384444415445396451407455435461419466403472419477406482429487411|Galak Wrangler:390381391325393369397356398346399332403365404380410390411414412349414371419384423406424375428359429391433380436405442369444358444384444415445396451407455435461419466403472419477406482429487411|Gravelsnout Surveyor:117228130168631456664493675585|Grimtotem Bandit:321301323327328272331354332381334367339390344369345381349310349320351392370324378353379268386278389406|Grimtotem Geomancer:321301323327328272331354332381334367339390344369345381349310349320351392370324378353379268386278389406|Grimtotem Stomper:321301323327328272331354332381334367339390344369345381349310349320351392370324378353379268386278389406|Needles Cougar:108087112164122133141267149195151326158166159351201392215419219367224380248428250298259284279428310473341541363478389505487558510442541470578554588510596588597485603463616466616601636598640473640485641495648556649614667623676598|Pesterhide Hyena:214406222382228425241261244437252374252469253290253325264270272400278286278447281303282418287400298514316471318522319494322507338528349517350296353462358549361495364291370469372510380527383337400558411577475546487540492576|Pesterhide Snarler:096093101157118215122153122258129110133131140144157308177199188339201333217342532467539547587492588578596537602574604555622603630459638565640505642606648528649487653513658499663621666508679575683619|Salt Flats Scavenger:703550703709850564871657882660|Salt Flats Vulture:710753730762730857779878801858832733842707842774860732|Saltstone Crystalhide:690777724772725801738762754665761697761858764879768868769647769846775896776858776880778673785890788869791701792858793676794560794896797882799870800517806553829643832621837694859585864601867631867722870796883744|Scalding Elemental:330345336335351336352348354359367369367392375377|Scorpid Reaver:693653701631704689708665713572713729716554716745724575724597737701739551739610752595754584755678761517761551770677776518780567783528783680784552784669799687827691829593829664837630845614864613866577|Scorpid Terror:700791708768709733716745731811735898814868825878828797831733838722852802866686871699882690|Screeching Roguefeather:260528260550262562267475271522271552272542273510276489282476285502|Silithid Hive Drone:636858651851653867670862671825679883681860686814689873690831692893693845700860701870702883706840708825710860|Sparkleshell Snapper:702780705768721788769684772709782721789538790516799663814562816535821548829540829700836562837586837746838607839674848644860582860610873611873744875710875733883791|Sparkleshell Tortoise:692656693671708551708665709641724597727584727686730558739551745631747564747609751531761562762586767543813527814551823541827551836562837540|Swirling Vortex:712573716905719661753528773714822627",
[1442]="Antlered Courser:375167388080396094401083401110401153407060411114443236444254449226450213453238454201462214466271468382471316504366518352|Blackened Ancient:309647329632|Bloodfury Ambusher:296626297636306625308613308653309592311578312639313604319588320666322649324637326607334650344620345608352632354643|Bloodfury Harpy:296626297636306625308613308653309592311578312639313604319588320666322649324637326607334650344620345608352632354643374491378441|Bloodfury Slayer:262683266700274691277674283702288685292711297693301675308689347680348692348707355666362674367693373657|Bloodfury Storm Witch:262683266700274691277674283702288685292711297693301675308689347680348692348707355666362674367693373657|Bloodfury Windcaller:296626297636306625308613308653309592311578312639313604319588320666322649324637326607334650344620345608352632354643|Burning Destroyer:300737311738316708326735332749353737364722|Cenarion Druid:279132283121285142295147295162303154|Charred Ancient:327728328635341676|Deepmoss Venomspitter:468462472474484441485486488454491473509396512424518473518566520542522755523584524420524609525739527622529724532430532554534449534749540615540739547728590607600616605630606597610664612573615649616637618610621628622594627603631614648609|Deepmoss Webspinner:529717541714594493601485607471613460617485681451692410696450702461730453736427741445743459748514749469751432755445757460757477757522761506762431765451768541769525771443773503786529793515|Enraged Stone Spirit:304660341654|Great Courser:363164392059399099400122|Grimtotem Sorcerer:714864733863743860747845754863756836775854785859795866809890818862825899849845|Raging Cliff Stormer:473336476366477349486364487349496334503354506331509386510346586545587484591598602448618693625659630642638630657610666592697422705586722402760425779557785500797517|Rogue Flame Spirit:341637345599351531365514371487373604440410|Singed Basilisk:278644293666327674360641360661|Venture Co. Builder:629408640388|Venture Co. Deforester:594523605515605535607549620543631461634553634567641490642472648511648527649449649566654462654542656492660517660582663565667459672552676482677499680572689542701564702503703535709552710441710484716564722492724515731540737553743591751552|Venture Co. Engineer:629408640388|Venture Co. Logger:594523605515605535607549620543631461634553634567641490642472648511648527649449649566654462654542656492660517660582663565667459672552676482677499680572689542701564702503703535709552710441710484716564722492724515731540737553743591751552|Venture Co. Machine Smith:628403645400|Windshear Digger:717600718622720611727630728594729605730583730616739607743590|Windshear Geomancer:732610735587757592",
[1443]="Aged Kodo:466150483603505566508612520561522606526574537567553099578711580875729589|Ambereye Reaver:297654325637340609347627364612366628|Burning Blade Augur:521289525300529323540278547246548235552301553224559274566235567221568300569246572280574263|Carrion Horror:480577490594493574500590502566508602515577515593530605533588536636|Dread Flyer:358388392392402510405374405432413389417458417485417503419420423536424569435468439524441545441592454481513452536493554466554491575511579531584473597456597496601513605564610479613544619446619589627520628485631573634604639470738112|Dread Swoop:357745382335419654430711434296442229443186443378466147470330478410483664484278500078513233514354545668557185565411574124574346589290598243611185648655654277655544656202657585679716691622697205701564702412703358715279739602740647750344806357|Dying Kodo:465607466150470589485569491556496583514590536580540609543632550582553100557627580875729589|Elder Thunder Lizard:284839304730315792316779417487420434433458433601434545435855436834446880508481508902511878518933522498523922533869541859553880564857574837579456590521599478603756605806608780612587612735618455624764626718628523634737737111775528|Enraged Reef Crawler:241424248395248460257388265411280375305319309244310357316282325338328266332304339332343359345291346259351225366246|Gelkis Marauder:348911356923363906388957389938399940401958403919|Gogger Geomancer:843149854185857155861166866182872165874176884181|Gritjaw Basilisk:387339433291446222483383492078492262494329509407521107523378535205552146569173570098581401583204583633605311609130611235621352634391642189646424656268662315671219671401690359694187694268698300712227724344745290753362761330790369|Hatefury Felsworn:708166715179715201723212730224731110731245735090736191737122738168745134745223745267746201752280753235760179767148767301768166774203774269782169782189784141789202789224789246791158799189806163|Hulking Gritjaw Basilisk:376393403396403464411483414512416434417642418400420580423551425447427493429597432636434534443478448514455459459636471506474448505465517491529445546489547456560479573489580523584470605522611555619455621478628599633501764547767445769522|Kolkar Battle Lord:696406701393701479704432708445708489709402715412715479716500722446722468727424729403730479731503736521737445738468741496745512747488|Kolkar Centaur:685522686390686412686435686501687457687479693401693424693445693468693489693512700501701412701457|Kolkar Windchaser:693401693489701393701479704432708445708467708489709402715412715435715456715479716500722468723401727424730479731503736521737431737445738468741496745512747488|Lesser Infernal:489770505737508702514756527722530860537801538823543711544836546736552795568711576771|Mage Hunter:531791536769557777559728567756567779583755|Magram Mauler:660806693778706752713714722784731746734734|Magram Windchaser:649779651759658723661797664713665737671834672722672812678735678758679823686724686767686812687711693735693822694702695758700768700812707680707735707801714790728778729668729735730723737677745690751681754700759759760712762734|Magram Wrangler:649779651759658723661797664713665737671834672722672812678735678758679823686724686767686812687711693735693822694702695758700768700812701746707680707735707801714790728778729668729735730723737677745690751681754700759759760712762734|Maraudine Stormer:288608289581291507293555305506|Nether Sorceress:507826518825518847523835|Outcast Necromancer:599899634894639905650903|Raging Thunder Lizard:372746374350389771389801412679413256423757424318426349434714437281446176447367448235463397470284472219478345492259492415497310528244553383559329577402592348617413654606656528660706681569685542693597693656699687711558717627744547747590|Rock Worm:266553279563286533288569293558297585|Scorpashi Lasher:369731380745404408418573427501429723441455452479455736555457571485585544608545627483641577659566678680688591703619705582714593716559716646733588776440|Scorpashi Snapper:503061522113523081531689542188543220544139560646573116577194584089589269595642599335610297625147633332635179636376641249641638655279655357663223671191678256686335704213705267711366715332719299752334768358783329798361|Slitherblade Myrmidon:270103277079292133299165300068300122309192314177317231320190322066325225327147330094338224339077343149346176|Slitherblade Naga:327239352277353266354220358238365204369244370219381212385237416188418200|Slitherblade Sea Witch:277090277126278101287125291090292079292112305164307110308079309099344081345099350168|Whirlwind Ripper:357734420291446203450744452390478345486334501090559201622273646424697654704551|Whirlwind Shredder:293811308814317806321696494881560850581907582862598745613769616801626792|Whirlwind Stormwalker:400456411510413414419520425541426614433624434443515500522468539480546446616506738101772537",
[1444]="Coast Crawl Deepseer:237555238492248448273608312610321590325299328336338349359530363429368521376487385471387444397427405469|Coast Crawl Snapclaw:260592281594332321340563354522360486368419368441372500379458396484397452|Elder Rage Scar:541325545339554329|Frayfeather Hippogryph:549608553648555622556632565623569640579629|Gordok Mauler:591360610271610292611319611335614306615261617281625327626269630360631317631337634281636307641265641331642295647361|Gordok Ogre-Mage:537448549454558435565449573428580457585440588419588485589395591360591472594452603424609442610271610292610360611319611335612396614306617381624436625327626269626456630360634281636307638337641265642295643455645360650439|Gordunni Battlemaster:575726578702582718584675586692589734593680595660596704599670600633604648605682607661607696607728614710621687621731629695637688|Gordunni Brute:586649593575593636604545604571604582614550614562745268746279747296749250750324751349754263754339761350762299763329775348786337794349804345805355|Gordunni Ogre Mage:745268746279747296749250750324751349754263754339761350762299763329775348786337794349805355|Gordunni Shaman:575726578702582718584675586692589734593680595660596704599670600633604648605682607661607696607728614710621687621731629695637688|Gravelsnout Digger:919490927452|Gravelsnout Surveyor:919490927452|Grimtotem Naturalist:659474664385665463670473673394678464687393688379688470690406696388699377699399|Grimtotem Raider:659474664385665463670473673394678464687393688379688470690406696388699377699399|Grimtotem Shaman:659474664385665463670473673394678464687393688379688470690406696388699377699399|Groddoc Ape:563549565601572572574535574607579555580579586587588616589603606612617640683521734537747514|Groddoc Thunderer:378234399186406205411171411241413159418216418233422090426118428250432231436257437083437222441203448122451198457221463294464242488348498327502299503287|Hatecrest Myrmidon:233643238624243654247670248623249634255644259622266651267637277621|Hatecrest Serpent Guard:248726254630254660258670259717261687268695271681275703278691283680286704|Hatecrest Siren:253543253553254502256532263551267506267521267566271537273549276528276572285507286528286574287543291516293563296530296552297575303543311570323564329551330572331530332500335515|Hatecrest Sorceress:233643238624243654247670248623248726249634253658255644257721258670259622261687266651267637268695271681275703277621278691282676286704|Hatecrest Warrior:253543253553254502256532263551267506267521267566271537273549276528276572285507286528286574287543291516293563296530296552297575303543311570323564329551330572331530332500335515|Ironfur Bear:547528571601578553579583590595609600613616681448694424697442703363709465710408712428716353726434731419748380759365761399776385780454789370792412793390795458799436812461817390828405829442833425834461843396852457857371858428861443866386896393|Jademir Boughguard:479139483077483104484124489157501068502161505103507076509180512162516118517076525055525105525162526090535148538163539105|Jademir Oracle:479139483077483104484124489157501068502161505103507076509180512162516118517076525055525105525162526090535148538163539105|Jademir Tree Warder:479139483077483104484124489157501068502161505103507076509180512162516118517076525055525105525162526090535148538163539105|Longtooth Howler:508480516469523459528495535487539473554491561466573489574505590514608500609511619511680585685506688611696635697618700592709607715621717588739528739543745588|Longtooth Runner:258472269441274462276483287450291472292495307526310485310508645486687423687488694440707453708362708403711422724435742391749363762387778411783379784447796402797466812390821452847385847457850404865420866451868378869397877437889392|Northspring Harpy:374156377122382139386161387112387125394141395101397119401155402134415144416119|Northspring Roguefeather:374156377122382139386161387112387125394141395101397119401155402134415144416119|Northspring Slayer:374156377122382139386161387112387125394141395101397119401155402134415144416119|Rabid Longtooth:383218395232396196404180415153417204426234427260431211433126436202437229444110445091445133450240458219466295488371490266491322495306506335|Rage Scar Yeti:518307524297525317544331|Sea Elemental:344356354349371331371361385336397369405377440392442497453636454657454680457607459593463567464636469536475521483497498517|Sea Spray:342333344346354349356366373349375331380362416388435393436653441687444675449486449522450463458564459517459639459651464615464629465534468553470569472597478502484513485487487532|Shore Strider:345340361334364365377345402386425469431530441491441501443466450665451619452529459579465596469579469622|Sprite Darter:644489651479664481670472675481684445685478685491691466694449701466703478|Thundering Boulderkin:901435911448915487921456924431|Wandering Forest Walker:440230540472574733735545739388|Wave Strider:345340361334364365377345402386425469431530441491441501443466450665451619452529459579465596469579469622|Woodpaw Mongrel:694508698536704510704522710535710549718385719367723399724356724377732363732392737373752544757532762542|Woodpaw Mystic:651525654537659514661524667534671544672558679536682554685566686544694550696564708574714559719573723550727565734556737572743550746565756559756572768560773574|Woodpaw Reaver:651525654537659514661524667534671544672558679536682554685566686544694550696564708574714559719573723550727565734556737572743550746565756559756572768560773574|Woodpaw Trapper:694508698536704510704522710535710549718385719367723399724356724377732363732392737373752544757532762542|Zukk'ash Tunneler:719635728646736635743618743651765662771628772653773643782638784626790650",
[1445]="Acidic Swamp Ooze:455447456500463520464462465478470487478515484548488536490519492499493555501504505576512514513565515593517575522543522585525526527575529561534547535530535584547545|Bloodfen Lashtail:313660315641320668326649337641337697338720340651342686342732345710350721351666361699364661369688378666380704381688|Bloodfen Raptor:340277357148371122377258389196394224396143402176405115409253415193426097437125437202440224458166463282482180484278491158502195508215508319513129522272523170523349548357555212563238563384573300585379588206600246601294602273608351621379636402|Bloodfen Razormaw:315641320668326649337697338720340651342686342732345710350721351666361699369688378666380704381688|Bloodfen Scytheclaw:332578339548354409354594358514358555373485374382375442382557385524391464398572401404401547402601408482409516410437416348422631430418432539434482438607440326443303450273450366453549455421460398466619467458479585483633485448490606|Darkfang Creeper:354452354594358555364567366491368522369558371576382364382557385512396556401547402474402524404563405534408482415504415528415604417476417592422631432539433617438551441490444535447595456600457561466619482592483633489621490606495637|Darkfang Lurker:340460347418354452375442383410389196389213392395394148402176405115405205410437412402415193425226426118426426427443433210441307442376450273455421460398469449479259496234496267513129523319528238553343563238574346588255615368629393|Darkfang Spider:377277389213399180421186435150437202463282479259484278486290496234503309521328522272523349526128526140528171528238528308529280533321542349552237553343562333573377579386588255602273608351621379629393|Darkfang Venomspitter:339548340460347418352487357148358514369541371576374382375442383410389510391464396556410437412402413261415504416348417476419598439530440326442376448487450286457561459433466619490606495637501306509338510153564194568394586210|Darkmist Recluse:306203307223326226328213336206338224343241344214345253349231350204|Darkmist Silkspinner:306208307223318215320225328213330228336206343232348243357211|Drywallow Crocolisk:359259368180370282372247373225376134380295387177389234400272402210402253414234418142424211427159428194443184449205462217494220503290504204507275511260514163518237521203522299534226534245537207537335546255548323569285573243573262584304591344|Drywallow Snapper:334426343469345338348584350498351556361442368608371416375350379468379540391505393431396587401331401383408548413290415633418417419455423490425600430372434566441439445469446512447393447621462541465596472643480502485567499532501599503633|Drywallow Vicejaw:334426345338348450357359364272370428371234380295380451382153388344392414400272401383402210404141407320411448417243418417423282424392428194436172441439449205487218511260512287513180518237521203537297537335561280562356573243584273584304591344|Elder Murk Thresher:646668646681655653662642668623669658680626695627708623720607|Firemane Flamecaller:481752482763485732502833504777504796504814509757509768509823510786516748516815521835528754533730534832539720540823547748547834557818565751566738567777567795573786574767|Firemane Scout:383664383682388646392730395661401652422672423732432659432695436717443700446664453653466827468776482670556704|Giant Darkfang Spider:488464492452499483507476514636516646521499523484526609526620526672531507534666536604545505547671551598557525560540561560562668564578|Mirefin Coastrunner:540152544140547165568156574167575147583161612184622175626196630270630291636176640280644291648271|Mirefin Murloc:547165566210573225576205580154589149|Mirefin Oracle:571113579100591099592109617180624072628180630190632272634070636290640280644268|Mirefin Warrior:575106583096592109599090624187630175630195630270630280630291636186642263643281644291|Muckshell Clacker:477329486316493324493373505387518397520435533398540440541424542461542633559437559616561453567634580495584452586464592444611460|Muckshell Scrabbler:491393506418532413534642540440547642548625549464557636559616562650565468566624577432591673593688604689609672|Mudrock Borer:583640587620592653596634600528604618609656615610622627|Mudrock Burrower:456341460313471340483391488362493407500397513420520435544477554425557487564458568427571409578484589515607478|Mudrock Snapjaw:570620587603595564598547599584604575607542608519608599617555|Mudrock Spikeshell:543114543129551143558159561091575078579064591068596145600077602186604165611111614210617281617308619077619227620266621091624157624253625056630301630339631357632375633171633201638254642306643090644187646072647397650422653301661281|Mudrock Tortoise:543114543129600154603109604165614210614273617308619227622288622335624253633201633364634293635382638254642306647397648408650248653301656281|Noxious Flayer:470272526140556190594318600216|Searing Hatchling:374743386759391742399704410742411776412759416702417795421652430692430809437644437662442741443817449675449763451787455731456838458652462818469725472779473673477700482808486786494674500690502721514742516710519675542704548730565703|Searing Whelp:374743386759391742399704410742411776412759416702417730417795421652423751425807430692430821437662442741443817449675449763450645451697456838462818468665469725472779477700482808485670486786514742516710519675527701542704548730550841565703|Strashaz Myrmidon:764184769171771195|Strashaz Serpent Guard:744167751142751177756220757185763195773175|Strashaz Warrior:748151755215770184773201|Swamp Ooze:332578339548341528352487354594358514358555364567366491369541385512391464396556398572402474402601405534413490415604417476421515421577422631432539433617434482438551439468448487453549456600466619470555479572479603481624488590495637|Theramore Deserter:352542362536|Theramore Infiltrator:366356376270380340380374381236381256389224390264396239404336406353409255417267440273|Withered Warrior:269744274754|Young Murk Thresher:456341460313469354470319477372479382480308488362490382494342501411504365513391514375520445523417528398529383531446547433549419553441566445570470583440596503",
[1446]="Centipaar Sandreaver:311440311458313471317511321457322447322480330431334410336420336471342398343453349433356448358427361394|Centipaar Stinger:301471305456308442313463313473314451315505316495320439321482323460325426327502329406333386333417333444333456336466338395338496342475345460347437349394349493353429356450357408357466358480359439367400|Centipaar Swarmer:301471305456308442313463313473314451315505316495320439321482323460325426327502329406333386333417333444333456336466338395338496342475345460347437349394349493353429356450357408357466358480359439367400|Centipaar Wasp:301471305456308442313463313473314451315505316495320439321482323460325426327502329406333386333417333444333456336466338395338496342475345460347437349394349493353429356450357408357466358480359439367400|Centipaar Worker:311440311458313471317511321457322447322480330431334410336420336471342398343453349433356448358427361394|Dunemaul Brute:376571379592383522384545389513399509399580401543405705405748408569411522415719415748421530425559429548468639478639|Dunemaul Ogre:385547386531386734387581389520391712393566396538396748399509401560401727405524408569410712412552415538420560420712420727420741425545454662463632463647464662473632473676478654483676|Dunemaul Warlock:378566381593383529385547386734387581391712393566396512396538396748399580401560401727405524406540410712411567412552420560420712420727420741422533425545454662463632463647464662473632473676478654483676|Fire Roc:367348377432404356415388428409434399440410449378453399458372469474473457475360482413483442486392488529489424498537523531551511552471586460|Glasshide Basilisk:344225344326345257367205367329372299398222405241407369407399409332421313428386433342444271444298445362454235456323462373463289465350481387484289485355493328497401511313512364512386522242531372542398560357578264579241607293636196652271|Glasshide Petrifier:252582255560256539260603275589280567289734291544297576299719299748300561300705300763308543309733320779328660330703337690337763338570338791356660357676357749358705367719368734395776426763435748453705456690463719473777474749483698493779|Ground Pounder:455306489317510323|Gusting Vortex:361641386425430466456460596581|Hazzali Sandreaver:516675530732531750535698536716537741542755545730548677548693548769550720553749557685557776560675560713560725564736565694570673572635572705573719580696|Hazzali Stinger:493720497756498741506709507663507722507771510677511749518696520725521665521762523748525779526684527714536655536669539723541630543755548769550646550659552737554703558630561683561753564647565668568717569762573703574654575628575741586668588656|Hazzali Swarmer:493720497756498741506709507663507722507771510677511749518696520725521665521762523748525779526684527714536655536669539723541630543755548769550646550659552737554703558630561683561753564647565668568717569762573703574654575628575741586668588656|Hazzali Wasp:493720497756498741506709507663507722507771510677511749518696520725521665521762523748525779526684527714536655536669539723541630543755548769550646550659552737554703558630561683561753564647565668568717569762573703574654575628575741586668588656|Hazzali Worker:516675530732531750535698536716537741542755545730548677548693548769550720553749557685557776560675560713560725564736565694570673572635572705573719580696|Land Rager:353564445587506517513489588544|Living Storm:304776498692|Rabid Blisterpaw:257564286574290719295489299777301692303609304532313560319749321637323589328778329675340560347646347749357689357719358605382677388761402639405450406492429507431473434775443444454748460707482495483763493693504460511494|Sandfury Firecaller:362258363246372255374244382213396212396277397292405299406277415220423232|Sandfury Hideskinner:362258363246372255374244382213396212396277397292405299406277415220423232|Scorpid Dunestalker:281602290759294530319556319734329691330632347580358543366498367355367609376749378443378661396415405473406677409604423649435587441474441674446748452549461445467589471501473720483559493617493763502489511449520601531560555589589530597588|Scorpid Hunter:473271482302483242483288492295492311504330512345520327520356529309531221531356540323541234546299546358551368552242558270558327559350570311572229579330584314585273619286625227628242635210635271657199658289661270|Scorpid Tail Lasher:347212348239348272366313396334397240404430406385425404429329435429444376445240457298463401464329473429474252483374502342502394502422520533521372522477532401544428550457551502560532563404576487579441599517609472618415618443642430|Searing Roc:292554319603320749328596366704367691396639409632411646421634|Southsea Freebooter:705430709458709473715481716438719451720472724486729465730452736484737473739459757451|Southsea Pirate:705430709458709473715481716438719451720472724486729465730452736484737473739459757451|Steeljaw Snapper:650251658223662208670189670380671277673179673202674393675362676249676263678215678297680285681238681343681378682196683275685327685353688391704393708411715399718412725423733430|Surf Glider:606817643617644632645647653603656593656631660619670575671604671620673589682572687581692571699557700579709557712572713547714536719563|Thistleshrub Dew Collector:276679278690281647282629290676294663303646307673313647|Thistleshrub Rootshaper:274657284654285669289618294639295676297664307673308662|Wastewander Assassin:584371584394589358599372604328604392618344618355633374634400637386647400652364652379|Wastewander Bandit:589234594247599226604248608235627305628329634293635312636341651327|Wastewander Rogue:584371584394589358599372604328604392617382618344618355633374634400637386647400652364652379|Wastewander Shadow Mage:584371584394589358599372604248604328604392609227618344618355627305628335633374634400637386638314647400652364652379|Wastewander Thief:589234594247599226604248608235627305628329634293635312636341651327",
[1447]="Arkkoran Clacker:724391732401745383751370758322758381763371763463764332765444770381775372782361783386788348789334790316796325802315810380817350|Arkkoran Oracle:727409737375745402753451757370764432765443767453770414775444778390783428784449785382787417|Blood Elf Reclaimer:553265553276554286557301564288566255567273570304574263580275583310586285|Blood Elf Surveyor:553265553276554286557301564288566255567273570304574263580275583310586285|Blue Dragonspawn:364729364746369758369787370798375737375807383747395764411769|Blue Scalebane:394838395856414774415758416846423832429741429846434809435826436757441817|Cliff Breaker:463834477857485708485757487794488834524817553851554813554899567798581820593834603817638873731166739144744185746269756162759203772185782171800144|Cliff Thunderer:435872445711463761473738486872498854500817501777527793541811541833544901545744565831567874577855581894624868659129703242705125707205718188720124734204752139773148785134825225|Cliff Walker:168538284501448855456691462716462799472775475817512835515796527854528754579780590794601897617836682125723144732241737117743233766221797186822183835167837205850187|Coralshell Lurker:453923473933522427526444533960547693562691562725591953606955615727630835631953638850654725658970684342684757698365712363719749723735732718752745778877779776790826791863803853844303857263857304863277869305869343881226882261888316890275920344|Coralshell Tortoise:685079823088837105848127849108854135875165876147|Draconic Mageweaver:364729364746369758369787370798375737375807383747389846390857395764403853411769420779422764423749430796430806430836435749|Great Wavethrasher:461937503956526952538688559717579952600943611869627963634976640960658717674861683878692730692751761907777942779754784886790847793928796874797796801918808838|Haldarr Trickster:192609192628192639199619202606205638210600211619|Highborne Apparition:135732140718147735159736165688166678166706166717166727171659177668179678179698180688|Highborne Lichling:135732140718147735159736165688166678166706166717166727171659177668179678179698180688|Legashi Hellcaller:501196507184513175518207521187600244606255607234612264618236621259626244652174653164658186659156664168664197670185680177|Legashi Rogue:501196507184513175518207521187600244606255607234612264618236621259626244652174653164658186659156664168664197670185680177|Legashi Satyr:501196507184513175518207521187600244606255607234612264618236621259626244652174653164658186659156664168664197670185680177|Lingering Highborne:352518363480388606391553394503403461|Makrinni Razorclaw:513954536697545679554704572961585960599707600728614883618716619935626730638709646719658865677745705748738737780816783795789939796894810877|Mosshoof Courser:352659366693396719431716439788456826462186467749475264476859481807503306507256507826508756521354523144534808534846552190560865561240572767585173586803586843612157618206639175644243664274684152705281729312731222763283783253810272812186830241|Mosshoof Runner:127753160529179597184513184528187542188587192674197709198509204651205542205565207491207685209695215576218552221641224544225618226581230468230561|Son of Arkkoroc:538568541605564578566501567420567541595647620380|Spitelash Battlemaster:654917657770665893666915671827672906678916679835692835692914698804698825698844698905705814705875705897718856720834|Spitelash Enchantress:654917657770665893666915671827672906678916679835692835692914698804698825698844698905705814705875705897718856720834|Spitelash Myrmidon:402531416481431620432452435420435589437509439483441563444539449607451412454516455440455579456475459671461550462632464397467600472500473572475530475649476430477453477472482620487491488510488588488667494437494560495637|Spitelash Screamer:238599244589253521256549257509258616261572271547274562277598285528289598290498290581295520300605303544310530311610316520316560319592325509325607329498331576336556339595342620345504350492353616357627366462382428389447|Spitelash Siren:344551350520355588363480371614376560381530390462390501398586402618409540416481426636432452435420435589437509441563452621455540456475459671462430464397467579472500475649477453482540482620494576494677495420|Spitelash Warrior:238599244589253521256549257509258616261572271547274562277598285528289598290498290581295520300605303544310530311610316520316560319592325509325607329498331576336556339595342620345504350492353616357627366462382428389447|Storm Bay Oracle:470922483920507941553953566957605716607766620951631717631741643782650965653710654847665961672788686719780840797833802816802895810796|Storm Bay Warrior:469148535399559390586087600087702373724085804451830078850311855283869133870156870284874309876334876350877236884304889167896305896382897195|Thunderhead Consort:449839455783463814465739474840487741488856529836569855578759578796590850607798638236647875650811652206652255672236675129700284700303714170716204719312730271731288736304738340739243753341764263769273789245789283790265815266817241823213851202|Thunderhead Hippogryph:164562166506169521178570179589180548180619181537182632185518191493191558191658192528199581211542212572|Thunderhead Patriarch:460778489816495700501800513819528796539748553796577838585882609826630877652234670263670282680273693254700264723305726285757295771165782247805263834184838232|Thunderhead Skystormer:471242474191474228482217482256484160494281500344501244506287512264517279518380520252520323527340535273538144539240546168553143553215561174567202571226580185583245586230588214592163595185605143605167607203612190619147626212641196|Thunderhead Stagwing:166798174787177798191794207787252797265798308809323798338819339796348843350441356821363429368846375410388388393418394401404373406409408324409344409419412312417276423232431366439347445366446323448352460337477348|Timbermaw Pathfinder:311462314433314448323461326429330441336422343432349391350402350412364361370353376372|Timbermaw Shaman:383324401196409204414218415195421204422187429195432180435254435264436275441195441205442215442226442244445261449274452220455254455284456233461214462293467283475294475313480324481304487293487314|Timbermaw Ursa:401196409204421195423214428184436275441195441205442215442226442244449255449274455284456233457245461214462293467283475294475313480324487293487314|Timbermaw Warrior:311462314433314448322454326429330441330461336422337432343412349391350402350420355380356357369351376372|Timberweb Recluse:244498250482297458304483317498320488370408370420376395385411387373403393404340408357412428413289451359461312470335",
[1448]="Angerclaw Bear:374719397701404780415753415787416701438828445839451727451849456820457838457874458742462865463755464772466725468742479746480760480872484788491797493855549838562837565898568849578875|Angerclaw Grizzly:496122509122513154521161532160533264535281545250551241554108556211560099561117561222561274563066564240567265576178602149606171618171619135625161630197636135646197|Angerclaw Mauler:376429377450379439382419382560388453393310396516400329412236417245420586423625430637433656436629438676440648445180447633450674462156468196480385491359497163|Deadwood Avenger:598062601074604087612077613059613105623092624064625116625126626077626104635116636083637060|Deadwood Gardener:463899468883474927483914484898490926497883|Deadwood Pathfinder:461899464889474934483895484914|Deadwood Shaman:598062601074604087612077613059613105623092624064625116625126626077626104635116636083637060|Deadwood Warrior:462891466920474927477887478941483909487919488889497883|Entropic Beast:401434403391412437413378416414418401427382428413434404445386445405|Entropic Horror:403391403412405422434388451410457386|Felpaw Scavenger:370393380528380544382472382508383397388460392473393388393506404253404343407329414343424577429241433222443225444694445683450240450709455185455682457700476160493326494355496336503154503326513316516300522309|Felpaw Wolf:373736377746411805415817420762422806433804446805464786474770474805479814480796487821491832497804497821503830504876512862514806521829525890526873532834534848537908550858551892563918|Infernal Sentry:407397412376445413454423|Ironbeak Hunter:381537382420385551386494392370395568406343413570415537418501426646432634449699450669452176479154495336502160517295|Ironbeak Owl:376728399690422815445815446828465877469738478772490815507821515856538843567909568836|Ironbeak Screecher:512162532116537270538162556233557108564214567264575159625160625194637219640183|Irontree Stomper:460241467252471228478263480280484292485212488194493185497292503186506208510249515217525246526212531236532221|Jadefire Betrayer:390221407198418191424171425144427161428187440138451143462144|Jadefire Felsworn:319661323673334667353666368688369669372699380691386814388832398858402845416857420870427833429881440889442864|Jadefire Rogue:319661323673334667353666368688369669372699380691|Jadefire Shadowstalker:319661323673334667353666368688369669372699380691|Jadefire Trickster:367568390221407198418191424171425144427161428187440138451143462144|Jaedenar Adept:345597351612363613377612386606389620392585|Jaedenar Cultist:345597351612363613377612386606389620392585|Jaedenar Legionnaire:361463363556377459378533379547386509400491|Jaedenar Warlock:356574361565365516365551367532372470375454376544378508381462392469399486|Toxic Horror:480239488246492265495231497274504238507225508270|Warpwood Moss Flayer:544169549157549178550196555166566178572210573197578185580224581204590210591199|Warpwood Shredder:544169549157549178550196555166566178572210573197578185580224581204590210591199",
[1449]="Bloodpetal Flayer:437287438602439255446710449369455669464222479276482615494706500651509345514602520145532708538311551667562617562802563224565156568289572497574257574545576737577465583198589837597415598611607542613489658429|Bloodpetal Lasher:563371567331581371592353603398611276627386631316636437637334645304653264658317660335665359669389670301671264678318678336679244684214689297695231705284706658707317709219710393716640727377730410732463735354735698742508746437750396752467|Bloodpetal Thresher:563371567331581371592353603398611276627386631316636437637334645304653264658317660335665359669389670301671264678318678336679244684214689297695231705284706658707317709219710393716640727377730410732463735354735698742508746437750396752467|Bloodpetal Trapper:248521250579263467269681277432284331290390294597295570308659308771309316322725324284328215336693342406344358347627353304355789356439364235365682372753379479382817389246392519392549393303394216395358407788412325413389415433419481423559|Devilsaur:321371347238500607574620575249743347|Diemetradon:430652432614440727446699462247463627465280467652467699489604489650500685504629508712509196513602522663527318532698534633545285549603563629563724564651571476572804577510578540586569588631598514603489609602|Elder Diemetradon:245542256574270602275661283440284561292734293629300761301385309683316780319359321302322384330687333707338470341644348768356611373438374385379713383236385678390760392614394835400561401345401812406502406673409414419706420587421762425736428467|Frenzied Pterrordax:202403204603223500233579237399251608257428265645266387271550275453283303310350311453312709318675329427329790347661353455356330363766365712366279366623368367376397384513392196397764398657400479401425416373425316|Glutinous Ooze:247440256455282359285607286673308744311601311794313415316328327463331622333347341758342284345368351666353727364654364735367405372497375356376814379316380563380789382599385424386212386735387333389386395468401400402621411465413641421505429547|Gorishi Tunneler:435813449836458887459846464855467829467874474852477867479841484820484853486873494829494842500811503795|Gorishi Wasp:427830431804433764438840439788445753446804450848453767455723464745465818465848472765478864481751481804487769495819500776500845501760512723512740515754518805520855521781521831530764533859538747541846543791548824554855|Ironhide Devilsaur:321371347238500607574620575249743347|Living Blaze:451485455519455560459468467538468454475506478440483516485480489465489558497440499533504481509471510496511450516518519549527457528426535512536444539549542472551447551488556577|Muculent Ooze:572384609376618254640370666235679364697316708256726395726681743355743548|Primal Ooze:385173435652442682444666453618461239461706473263483707490634512306512339514666518179518655543629555737561673572662573512575830580640581695582455599562610476615605|Ravasaur:574771580785583800592747596792596811597710607670607697607753609734613788614819624768625804626723629667634781636627639611642742645640648791651711652654663680663778664618668711672657675602675736679787681674|Ravasaur Runner:574771580785583800592747596792596811597710607670607697607753609734613788614819624768625804626723629667634781636627639611642742645640648791651711652654663680663778664618668711672657675602675736679787681674|Scorching Elemental:451485455519455560459468467538468454475506478440483516485480489465489558497440499533504481509471510496511450516518519549527457528426535512536444539549542472551447551488556577|Stegodon:265671283645300616300672303775304724355747365723372777390640390697409725411777|Stone Guardian:435315529375539368706389707777722705760541|Tar Creeper:464358466334471346472319476361479301486331490318491291581300590292590317592237599228599249599304600330608235609317617305618334635236643222645242|Tar Lurker:418210427197428222432166436182436209446170446196455182457155463169463195472183473209475151481224482194491182491208492235500224500278502253508264512240517277518251527264536255537199545237|Tyrant Devilsaur:321371347238500607574620575249743347|Un'Goro Gorilla:604167617182625170626196635183641163652166656147662173671153674173678138681159686169687151|Venomhide Ravasaur:624505626590627533627548635520638501641478643587645491655468657495664518666481669491671573675505675528680452683560689547690574696497696561697533703506705588706454707601708521709535716615718503",
[1451]="Cyclone Warrior:321832364596434787450622473595|Desert Rager:242900389676483898|Desert Rumbler:187171198155207139207168211106215178215403218127218158220116222086226196227145227174235098235153235181245111246140252097255125255154264142269110270155283140464534|Dredge Crusher:200473206426210368253410266278280414283441306396307464310435324313328411329616331487331657340437343379348521349558362660369371377556378629380601393503408527419612423644438513442482480548482629485585519572522657529612551568578590630620|Dredge Striker:314258341296345326348183365159369333378285393349420393426370451389508190514320522147527210536126539176541281541326560138564239584297586225590157599267602417604331606128618219624378625280640441644217650404663312675471682415688309704326716383|Dust Stormer:170249171267180295181325187199188256190222198297199182199320205231207255216298217213225254228282275181285225286198293155312160312183322141342135347255414371522337561235619170627313674211687326|Hive'Regal Spitfire:493827495733507834507928510771516798523897529960531739534996540857543789549749564812582895583841588800589995600983602725602877604858608802613752621952628813629735630890640743655833662775670834|Hive'Zora Tunneler:191668215523225710227727232586264618274687325641371636|Hive'Zora Wasp:168683173670181685185669190588198573199615201590206632211515219710234616251476258577259590268578270690271702274468275588277608279618281554311522312614328685361617367632377619|Rock Stalker:196774230793231886234841261746264815293770303834316725318678326800337759348865351698353911364830367737371661380883387700399817409733418675418858421768437828446698449922454872456746483696615671627738638704649863653768670802|Sand Skitterer:305256331211331293363340366236369167394371400313430411444371489134510303513196522247537122552168560270561224565326569095590133599205599281604386609430628241628312637160646453655272657376683320685427712355723400757332|Shade of Ambermoon:627498628509|Stonelash Flayer:196774230793231886234841261746264815293770303834316725318678326800337759348865351698353911364830367737371661380883387700399817409733418675418858421768437828446698449922454872456746483696615671627738638704649863653768670802|Stonelash Pincer:198341215399227442267430289270289387314344322488325425337621339552341668347388350586367511374642384556394608403667419547431591434450436499457658461617469528490560493599496657522629530572559552560612577647598601624640637604|Stonelash Scorpid:305256331211331293363340366236369167394371400313430411444371489134510303513196522247537122552168560270561224565326569095590133599205599281604386609430628241628312637160646453655272657376683320685427712355723400757332|Tortured Druid:588528598541598569604501609542609584618528619556626503627584635545637472639483640584649471657483|Twilight Avenger:168855170829179801188858196820196887207842207872217857236340244369247398254315262711263370264341274312275356283327370427371448378469388408390426392458407443407471649155651198656221670204675184676154709129726153743117|Twilight Geolord:168855170829170871179801181845187829188871196887206828207857215844236340244369246327247398254355262711263370264312264341274327275356282340284310291325370427371448378469379413390426392458398411404448407471408426418442673207|Twilight Overlord:649155651198656169656212658190662224666154666197673213675184676154676169686182709129723120726153743117",
[1452]="Anguished Highborne:502413503427507454509467517410517446517460525398531412531441535398535425545439555440563425568447|Berserk Owlbeast:583594592603619166619177621156630173630215632199633160633234637591639611640644641218643208643250644581644623647227648595649178651610652236653194654644656627657208657223658577659181660604662236663618664194667214669249672235680220|Chillwind Chimaera:552466555485556371562469571400577416580446588435597420597459612417634458634469649246654531656307661268663525665512666496668474671308676487680533682303682518|Chillwind Ravager:544218548198554229559215563241566256571206572228579135580191584160585255586215586235587175590143593194596123596235599174600214604148610211611158616139619259619547620299633621|Cobalt Broodling:533558545510548499561509573500578517580539590506600497608508619513|Cobalt Mageweaver:528551539545543499546530547518552505556495565500567517574530577493583512584482587545596519596531597492606536607498612509|Cobalt Scalebane:528551539545543499546530547518552505556495565500567517574530577493583512584482587545596519596531597492606536607498612509|Cobalt Whelp:525561544509545542568486572498578517582545601506602495|Cobalt Wyrmkin:528551539545543499546530547518552505556495565500567517574530577493583512584482587545596519596531597492606536607498612509|Elder Shardtooth:547202558222558236561194566264569249576195578126579153581167582140583605584208591121592165593237593259595151596137598179598203603127604246605144607211608640611587615273623295626249627262627551|Fledgling Chillwind:296485338446372445385385428350437438449422450363458449481427485452490408515387532377|Frostmaul Giant:581687582674595696598653601673611673619685619730626695636723638671643662643690655708657693|Frostsaber:498187505201507214531152531168537181540137544158545172548122555171563130564117568153569140|Frostsaber Huntress:486121487074492137493151494109498075498173504067508144508160513080517102520121526144531110549111|Frostsaber Pride Watcher:483095493123507074507088517089|Frostsaber Stalker:483140483152484177489160497144498173498187498200499156509132511152512194515215516142521152531122536158539108540137549151550165555143563159566172|Hederine Initiate:522847549795555842562803577887584878591839597766601781603832614836636792|Hederine Manastalker:522903524889534848554791565848567790568863570880581869584833585883589774593871607826616844642801|Hederine Slayer:509882519898524850532856562790574867577798592881594751604832605785610797623836649797|Ice Thistle Yeti:524324525338547301552332578290578334588340609327612313640398652424653396657447658462662412662426670442671455675412676429685414693400699412708394718402|Rabid Shardtooth:564714567693576708580722586706587740592715611729634744667706668693|Ragged Owlbeast:286483290450330393362443370356378406385376389363406353415341427370432345440376445428448383455359455429456463469376474428478355481464494351497399515393525381540372549377|Raging Owlbeast:513338549316550282560282566321580348587278589342597368598317604333606299619329622318|Shardtooth Bear:302472304394316393338391344439358393389392394380404372418363427341442430446379453440454458459349460419463467472370476359478443481348481457482467507392520387534370549377|Shardtooth Mauler:519326543490546455559383564460566308571390573286576461577403582438583413592448596344596418603454616439617317618481623464624334624448630317640287641265644320649277658308660260661514663483667544672314672529679327680286681502689538690483|Suffering Highborne:502413503427507454509467517410517446517460525398531412531441535398535425545439555440563425568447|Winterfall Den Watcher:296370306356324377330368394440397427414427658349665359670345675359679379681342|Winterfall Totemic:296370306356324377330368394440397427414427|Winterfall Ursa:653370662383667370671399679379681369695383|Winterspring Owl:508328509340552298554472564346571329572376575343577434581301581400590289591309591462592355593436594337607412609339612329626330629454632341632439633272635315635483642368645290649330655270661542664519672293673320673495683313683515|Winterspring Screecher:546206549233571132578210578252578270578597584177591118592190600616601144601159601553601599603582603645611606612210614241615623621539621552625279630636",
[1453]="Sewer Beast:324625355454498698499222664318669573",
}
