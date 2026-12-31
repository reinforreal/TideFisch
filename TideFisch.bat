<# :
@echo off
set "SELF=%~f0"
start "" conhost.exe powershell -NoProfile -STA -WindowStyle Hidden -ExecutionPolicy Bypass -Command "try { iex (Get-Content -LiteralPath $env:SELF -Raw -Encoding UTF8) } catch { Add-Type -AssemblyName System.Windows.Forms; [void][System.Windows.Forms.MessageBox]::Show($_.ToString(), 'TideFisch error') }"
exit /b
#>
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase, System.Windows.Forms, System.Drawing
$Version = 24
# Auto update: paste the https "raw" link to your hosted copy of this file between the quotes
$UpdateUrl = 'https://raw.githubusercontent.com/reinforreal/TideFisch/main/TideFisch.bat'
$data = @'
#Starter
Flimsy Rod|Free when you join
Training Rod|Marc’s shop, Moosewood · 300C$
Plastic Rod|Marc’s shop, Moosewood · 750C$
Carbon Rod|Marc’s shop, Moosewood · 2,000C$
Stone Rod|Unfinished lighthouse near Ancient Isle · 2,000C$
Decayed Rod|Toxic Grove, under Lost Jungle · 2,000C$
Long Rod|By a tent in Moosewood · 3,000C$
Fast Rod|Marc’s shop, Moosewood · 4,000C$
Lucky Rod|Marc’s shop, Moosewood · 4,500C$
Steady Rod|Near Alfie, Roslit Bay · 9,000C$
Firefly Rod|Castaway Cliffs campsite, 40% Bestiary · 9,500C$
Fortune Rod|Near Alfie, Roslit Bay · 11,000C$
Rapid Rod|Near Alfie, Roslit Bay · 12,000C$
Frog Rod|Mushgrove Swamp lily pad, 50% Bestiary · 12,000C$
Nocturnal Rod|Synth’s shop, Vertigo · 15,000C$
Magnet Rod|By the Merchant, Terrapin Island · 15,000C$
Magma Rod|Give a Pufferfish to the Orc, Roslit Bay · free
Fungal Rod|Give an Alligator to Agaric, Mushgrove Swamp · free
#Mid game
Reinforced Rod|Small cave, Desolate Deep · 20,000C$
Arctic Rod|By the Merchant, Northern Summit · 25,000C$
Splitbranch Twig|Thalor Virewood quest 2, Everturn Forest · 25,000C$
Coral Rod|Coral Bastion, 50% Bestiary · 30,000C$
Avalanche Rod|By a tent, Frigid Cavern · 35,000C$
Crystalized Rod|Overgrowth Caves two-player diamond puzzle · 35,000C$
Depthseeker Rod|Central Atlantis by the Merchant · 40,000C$
Wildflower Rod|Merchant’s shop, Terrapin Island · 40,000C$
Scurvy Rod|By Jack Marrow, Forsaken Shores · about 40,000C$
Boreal Rod|By Marvin, Boreal Pines · 42,000C$
Carrot Rod|Carrot Garden, Mushgrove, 100% Bestiary · 45,000C$
Phoenix Rod|Cave on Ancient Isle · 50,000C$
Treasure Rod|Canyon on Treasure Island · 50,000C$
Verdant Shear Rod|Lost Jungle, 75% Bestiary · about 50,000C$
Cinder Block Rod|Roof of The Laboratory · 50,000C$
The Boom Ball|Hidden room in Desolate Deep after many sea mine deaths · 50,000C$
Midas Rod|Travelling Merchant, sometimes · 55,000C$
Ice Warpers Rod|Frigid Cavern lever puzzle · 65,000C$
Aurora Rod|By Synth, Vertigo, during Aurora Borealis · 70,000C$
Blazebringer Rod|Roslit Volcano, 80% Bestiary · 70,000C$
Brine-Infused Rod|High ledge, Brine Pool · 75,000C$
Azure Of Lagoon|Lost Jungle, 85% Bestiary · 80,000C$
Artisan Rod|Kaito’s Weekly Shop, Skycrest · 80,000C$
Champions Rod|Central Atlantis by the Inn Keeper · 90,000C$
Mythical Rod|Travelling Merchant, sometimes · 90,000C$
Kings Rod|Keepers Altar · 100,000C$
Tempest Rod|Sunken Depths after Sunken Trial · 100,000C$, Lv 120
Volcanic Rod|Lava cave, Volcanic Vents · 150,000C$
Trident Rod|Tridents Temple: 5 Enchant Relics + area Bestiary · 150,000C$
Sweet-Stinger|Nectar Den, 100% Bestiary · 150,000C$
Fallen Rod|Tidefall by the Drowned Appraiser · about 175,000C$
Destiny Rod|Caleia at The Arch, 350 fish found · 190,000C$
Free Spirit Rod|Mineshaft, 100% Bestiary · 200,000C$
Moonlit Rod|Shady Bazaar Rod Dealer · 75 S$
Anchor n’ Chain|Craft: Anchor, 10 Scrap Metal · 5,000C$, Lv 25
Precision Rod|Craft: Amethyst, 2 Driftwood, Magic Thread · Lv 25
Riptide Rod|Craft: 3 Ruby, 3 Atlantean Driftwood, Magic Thread · Lv 30
Seasons Rod|Craft: 2 Opal, 3 Frozen Driftwood, Magic Thread · Lv 40
Resourceful Rod|Craft: 3 Amethyst, 2 Lunar Driftwood, Magic Thread · Lv 50
Wisdom Rod|Craft: Ruby, 2 Mythical Driftwood, Magic Thread · Lv 50
Lucid Rod|Craft: Lunar Thread, Lucid Reel, Cursed Touch Scrap Metal · 80,000C$, Lv 50
Vineweaver Rod|Craft: Vined Driftwood, Vine Line, Vined Mauve Pearl · 150,000C$, Lv 70
Voyager Rod|Craft: 3 Opal, 3 Void Wood, Magic Thread · Lv 80
Toxic Spire Rod|Craft: Poisoned Driftwood, Toxic Core, Murky Thread · 170,000C$, Lv 90
The Lost Rod|Craft: 3 Lapis Lazuli, 3 Ancient Wood, Ancient Thread · Lv 100
Scarlet Spincaster Rod|Craft: 3 Hexed Driftwood, Hexed Colossal Blue Dragon · 15,000C$, Lv 100
Auric Rod|Rare drop, Sunken Chests
Sunken Rod|Treasure Chests, guaranteed by 50
Friendly Rod|Rare Friend Quest spin, Moosewood
Spirit of the Forest|Thalor Virewood quest 3, Everturn Forest
Breeze Caster|Aero’s quest, Skycrest
Tranquility Rod|Sprout’s quest, Lost Jungle
Cheeto Rod|Carbon’s quests, The Bunker, Birch Cay
Nico’s Yarncaster|Crazy Cat Lady quest 2, Underground Music Venue
Luminous Rod|Dr. Vane quest 4, Outer Deep
Scavenger Rod|Dr. Crookspine’s quest, The Laboratory
Meteoric Rod|Meteor Maniac Matthew quest 2, Astral Observatory
#Late game
Rainbow Cluster Rod|Castaway Cliffs cave in Rainbow weather · 250,000C$
Great Dreamer Rod|Cursed Isle cabin, 50% Bestiary · 275,000C$
Abyssal Specter Rod|Ethereal Abyss, two puzzles · 300,000C$, Lv 170
Leviathan’s Fang Rod|Veil of the Forsaken after Scylla · 350,000C$
Challenger’s Rod|Challenger’s Deep by Ice Cave · 400,000C$, Lv 110
Wicked Fang Rod|Crimson Cavern during Eclipse · 400,000C$, Lv 300
Poseidon Rod|Poseidon Temple pedestal puzzle · 450,000C$, Lv 200
Summit Rod|Camp 3, Cryogenic Canal · 500,000C$
Zeus Rod|Zeus Trial, two puzzles · 500,000C$, Lv 250
Rod Of The Zenith|Abyssal Zenith · 700,000C$, Lv 150
Rod Of The Depths|Depths maze: Vertigo Bestiary, key, relics, diving gear · 750,000C$
Daybreaker Rod|Ashbrook Town, 50% Bestiary · 750,000C$, Lv 50
Heaven’s Rod|Glacial Grotto crystal puzzle · 800,000C$, Lv 220
Cerulean Fang Rod|Luminescent Cavern during Starfall · 800,000C$, Lv 400
Merlin’s Staff|Trade Merlin Shard of Time, Log, Iron Chunk · 800,000C$
Kraken Rod|Kraken Lair after Atlantis puzzles · 950,000C$, Lv 180
Luminescent Oath|Luminescent Cavern, 100% Bestiary · 1,000,000C$, Lv 500
Bloomspire|Living Garden: show planted seed a Flower Guardian · 1,250,000C$
Bloomspire: Twisted Toxins|Toxic Lotus on Bloomspire, Toxic Grove Bestiary · Lv 150
Bloomspire: Blooming Splendor|Living Lotus on Bloomspire, Living Garden Bestiary · Lv 350
Duskwire|Hollow’s quest, Music Venue · 1,750,001C$, Lv 275
Eidolon Rod|Sanctum, Cultist Lair, after 15 obelisks · 2,000,000C$, Lv 350
Great Rod of Oscar|Oscar’s Locker with Amulet on · 2,500,000C$, Lv 250
Ethereal Prism Rod|Calm Zone, Veil of the Forsaken Bestiary · 3,500,000C$, Lv 250
Marrow Rod|Craft: Drylands Mysterious Skull, Drylands Mysterious Spine, Drylands Mysterious Fang · 100,000C$, Lv 200
Terrotrapper|Craft: Photic Terrosunder, Marrow Terrosunder Skull, Fossilized Opal, Dune Thread · 100,000C$, Lv 200
Gardenkeeper Rod|Craft: Violet Lotus, Cyan Lotus, Canary Lotus, 10 Oversized Leaf · 150,000C$, Lv 150
Toxinburst Rod|Craft: Toxinburst Handle, Toxinburst Line, Toxinburst Shaft, Toxic Jellymass · 185,000C$, Lv 325
Titanium Rod|Craft: Titanium Shaft, Titanium Reel, 5 Refined Scrap · 200,000C$, Lv 250
Rod Of The Forgotten Fang|Craft: 2 Meg’s Fang, 2 Meg’s Spine, Lunar Thread · 500,000C$, Lv 450
Cusk Purger|Craft: 7 materials, incl. 3 Monstrous Cusk Tooth · 750,000C$, Lv 400
Tidemourner|Craft: 3 Tide Essence, 5 Iron Chunk, Tidemourner Head, Mourned Moonstone · 1,200,000C$, Lv 200
Elder Mossripper|Craft: Shrouded Golden Sea Pearl, Elder Mossjaw, Mossy Core · 2,500,000C$, Lv 350
Celestial Rod|Craft: 2 Moonstone, 3 Moon Wood, Ancient Thread · Lv 250
Rod Of The Eternal King|Craft: 2 Golden Sea Pearl, 3 Inferno Wood, Lunar Thread · Lv 400
Rod Of The Exalted One|Keeper’s Secret puzzle with mutated Enchant Relics · Lv 150
Hammyshork|Hammi’s quests, Shark Sanctuary · Lv 250
Pinion’s Aria|Mysterious Songstress quest, Music Venue · Lv 424
Crowbar|Doug’s quests, The Laboratory
Scalding Hook|Vesper of the Deep quests, Lower Deep
Nates Blade|Miso’s quests, Nate’s Cave, Sunstone Island
Stellarwave Melody|Lyren’s quests, Boreal Hollow, Celestial Congregation
Rod of the Singularity|Merlin’s quest, after showing a Dyson Sphere
Dave Rod|Dave’s quest · Lv 250
Random Rod|Daily Shop or random sea spots · 1–9,999,999C$, Lv 100
Brick Rod|Minish puzzle, Harvesters Spike, foggy summer nights · 13,337C$
Bellona’s Waraxe|Frenzy of War: full Bestiary, 3 guard quests · 5,000,000C$, Lv 200
Apollo’s Sunshot|Song of Light: full Bestiary, puzzle · 17,500,000C$, Lv 350
#Endgame
No-Life Rod|Reach Lv 500 · free
Seraphic Rod|Reach Lv 1000 · free
Spiritbinder|Craft: 2 Spirit Sea Mine, 3 Spirit Speed Core, 3 Lunar Thread · 500,000C$, Lv 500
Cryolash|Boreal Pines cabin, 100% Bestiary · 3,500,000C$, Lv 650
Igneous Rupturer|Scoria Guard, full Bestiary · 5,000,000C$, Lv 500
Chasm-Stalker|Obsidian Trench, full Bestiary · 5,000,000C$
Evil Pitchfork|Craft: Evil Sigil from Crimson King · 1,666,000C$, Lv 666
Ruinous Oath|Crimson Cavern, full Shiny and Sparkling Bestiary · 5,000,000C$, Lv 750
Dreambreaker|Restless One’s quests, Cultist Lair · 5,000,000C$, Lv 750
Abaia’s Spite|Craft: Line of the Skies, 2 Abaia fish, Petrified Empyrean Relic · 750,000C$, Lv 850
Dead Man’s Rod|Craft: Dead Man’s Tentacle, Dead Man’s Treasure, Dead Man’s Wood, Putrid Seaweed · 5,000,000C$, Lv 1000
Requiem|Craft: 5 Requis Essence, Requiem Core, Awakened Omnithal, Fossilized Plesiosaur · 15,000,000C$, Lv 1000
Verdant Oath|Verdant Pocket: Toxic Grove, Living Garden, Nectar Den Bestiaries · 12,500,000C$, Lv 1000
Poseidon’s Lance|Storm of Floods vault, full Bestiary · 13,000,000C$, Lv 500
Zeus’s Thundermaul|Thunder of Chaos, full Bestiary · 18,750,000C$, Lv 600
Hades’ Soul-Scythe|Underworld maze, full Bestiary · 25,000,000C$, Lv 750
Olympian Godbreaker|All Olympus Bestiaries + an Olympian Devil caught · 50,000,000C$, Lv 981
Thalassar’s Ruin|Thalassar’s Secret, Tidefall: essences and relics · 14,500,000C$
Plaguereaver|Plagued Reaper quests, Toxic Grove · 13,750,000C$, Lv 650
Wind Elemental|Wind Master quests, Glacial Grotto · Lv 800
Blade Of Glorp|Sophisticated Glorp quests, Roslit Bay · Lv 888
Tryhard Rod|RoRed’s quests, Roslit Volcano · Lv 999
Fabulous Rod|Fabulous Deity quests, Calm Zone · Lv 1000
Onirifalx|Nick’s 3 quests, The Depths · Lv 1000
Soulseamed Felina|Felina’s quests, Music Venue · Lv 1000
Gemstone Rod|Frost-Born Smith quests, Frozen Furnace, then craft · 1,500,000C$ + gems
Fallen Divinity|Sno’s trials, Snowcap Island · LEAVES JAN 9, 2027
Rod of The Nevermoor|Yorick’s riddles, Nevermoor
Ancient Idol Rod|Forgemaster Torin quests, Skycrest
Crew Rod|Crew House, 5,000 Crew Rating · 70,000C$, Lv 500
Shady Rod|Shady Bazaar Rod Dealer · 4,000 S$
Masterline Rod|Complete Bestiary and Rod Journal (not limiteds)
#Limited, events and paid
Fischer’s Rod|Shop Starter Pack · 99 Robux
Rose Rend|Code from some official plush toys
Scarlet Ravager|Code from some official plush toys
Fangsplitter Rod|Echo’s quests, Underground Music Venue
Santa’s Wishkeeper|Santa’s questline, Santa’s Factory · LEAVES JAN 9, 2027
Snowman Rod|Snowfall Village · 2,500 Peppermints · LEAVES JAN 9, 2027
Krampus-Kutter|Santa’s Factory · 10,000 Peppermints, Lv 650 · LEAVES JAN 9, 2027
Candy Cane-Clobber|Gingerbread Town · 20,000 Peppermints · LEAVES JAN 9, 2027
Fairylight Line|Lamplighter’s quest, Merrylight Meadow · 6,000 Peppermints · LEAVES JAN 9, 2027
Milk Rod|Snowfall Village, free · LEAVES JAN 9, 2027
Northstar Line|Snowfall Village · 12,000 Peppermints, Lv 500 · LEAVES JAN 9, 2027
Cookie Caster|Snowfall Village · 500 Peppermints · LEAVES JAN 9, 2027
Gift Rod|Fischmas 3 Advent Calendar · LEAVES JAN 9, 2027
Nutcracker Caster|Day 5 of the Advent Calendar, Moosewood · 49 Robux if missed · LEAVES JAN 9, 2027
'@

$notes = @{}; $need = @{}
foreach ($l in (@'
Flimsy Rod|Tiny common fish only.
Training Rod|Easy to reel, very low luck, 9 kg limit.
Plastic Rod|Small step up from Flimsy.
Carbon Rod|Best first buy. Balanced, 600 kg limit.
Stone Rod|Very high weight limit for little money, but slow.
Decayed Rod|Fast bites for its price.
Long Rod|Very long casts.
Fast Rod|Quick bites on small fish.
Lucky Rod|Rarer fish early, slow bites.
Steady Rod|Easy reeling and heavy fish, very slow bites.
Firefly Rod|Good for night fishing.
Fortune Rod|Rare fish on a small budget.
Rapid Rod|Fills the Bestiary with common fish fast.
Frog Rod|Perfect catches can spawn luck frogs.
Nocturnal Rod|Removes the wrong-time-of-day penalty.
Magnet Rod|For pulling up crates.
Magma Rod|Lets you fish in lava.
Fungal Rod|Free luck boost that often triggers.
Reinforced Rod|Fishes lava and brine.
Arctic Rod|Catches can be Frozen, good for money.
Coral Rod|Cheap all-rounder with Coral mutation.
Carrot Rod|Strong lure and luck for the price.
Midas Rod|Midas mutation, good for money.
Kings Rod|No weight limit, heavier fish.
Tempest Rod|Great value: 90% lure, 120% luck.
Trident Rod|Steady money with Atlantean mutation.
Destiny Rod|Very high luck for the price.
Precision Rod|Easiest strong craft, rewards Perfect Catches.
Wisdom Rod|For levelling with Perfect Catches.
Challenger’s Rod|Big all-round jump: 95% lure, 190% luck.
Rod Of The Depths|Extra fish every 3 catches.
Heaven’s Rod|250% luck, no weight limit.
Kraken Rod|Rare fish, can copy a catch.
No-Life Rod|Best free goal: bonus XP, fast bites.
Seraphic Rod|Free upgrade from No-Life.
Tryhard Rod|399% luck, very hard to control.
Fabulous Rod|Top all-round and money rod: 300% luck.
Masterline Rod|Collector reward: 1000% lure, 350% luck.
'@ -split "`r?`n")) { $n, $t = $l.Split('|'); $notes[$n] = $t }
foreach ($l in (@'
Magma Rod|Catch a Pufferfish (Roslit reef) and bring it to the Orc.
Fungal Rod|Catch an Alligator and bring it to Agaric.
Tryhard Rod|Level 999, talk to RoRed.\n1) 10 Perfect Catches in a row with the Flimsy Rod.\n2) 25 perfect casts and catches.\n3) Catch a Megalodon with a Hasty Tryhard Flimsy Rod using Tryhard Worm bait.
Fabulous Rod|Level 1000.\n1) 2 Shiny Sparkling Handfish, 1 Sunken Mutated Shark, 1 Nova Sparkling Frozen Walnut.\n2) 200 Dumbo Octopus, 1 Sunken Ancient Depth Serpent, 1 Shiny Rainbow Cluster Voltfish.\n3) 3 Sunken Spectral Serpent, Baby Pond Emperors (sources say 30 or 50, check in game), 1 Sparkling Sunken Brine Phantom.\n4) 1 Shiny Rainbow Cluster Crystallized Seadragon, 1 Sunken Scylla, return 1 Shiny Mosaic Whale Shark.
Fallen Divinity|1) 25 Blessed or Nice fish; 25 Sunken or Naughty fish as Perfect Catches.\n2) Catch a Phantom Manatee and a Frostbite Monstrous Cusk; show an Albino Olympian Devil or Darkened Krampus Kraken.\n3) 10 Shiny fish; 50 Heavenly Perfect Catches by day; bring a Shiny or Sparkling Blessed Blobfish.
Soulseamed Felina|Five fish quests: Skrunkly catfish, Fabulous squid, rubber duckies, Nova Baby Oaklings, Bubblegum dragons.
Scalding Hook|1) Catch 15 fish in the Lower Deep (some guides say 8).\n2) Craft the Titanic Scalder.\n3) Catch 15 Mythical, Exotic or Secret fish with it and bring 8 Abyssal Bio-Fluid to Vesper of the Deep.
Nates Blade|Start with Miso in Nate's Cave, Sunstone Island.\nFind the Crimson Centerpiece (fish beside Miso in Crimson Cavern) and the Broken Blade in The Depths Maze, then follow the rest of the rebuild steps.
Wind Elemental|Level 800. Three quests from the Wind Master in Glacial Grotto. The third needs a Shiny Blessed Whale Shark.
Blade Of Glorp|Level 888. Talk to Glorp at the UFO site, make a Translator and catch Gleebous fish. Check in game for amounts.
Splitbranch Twig|1) Thalor quest 1: catch 5 Everturn Forest fish.\n2) Thalor quest 2: 5 Perfect Catches at night.\n3) Buy the Twig near the Shipwright for 25,000C$.
Spirit of the Forest|1) Catch 5 Everturn Forest fish.\n2) 5 Perfect Catches at night.\n3) Bring a Rotting Glaciaseer, Floraseer, Solarseer or Umbraleaf Sturgeon (use Splitbranch Twig).
Friendly Rod|1% drop from Marlon Friend's Friend Quest spins in Moosewood; guaranteed after 100 spins.
Breeze Caster|1) Swift Winds: unlock the Swiftness Charm at the Hayate Idol.\n2) Strong Gusts: Charm to level 10 and travel 1,000 studs on the Cloud Glider, then choose Breeze Caster.
Tranquility Rod|Bring Sprout (Lost Jungle):\n1) 3 Lunar Clownfish\n2) 1 Mythical Clownfish\n3) 3 Lost Blue Tang\n4) 1 Exploded Great White Shark\n5) 1 Silver Great Hammerhead\n6) 3 Abyssal Shortfin Mako\n7) 1 Aurora Dumbo Octopus\n8) 3 Sparkling Butterflyfish\n9) 1 Midas Golden Seahorse\n10) 1 Mythical Treble Bass\n11) 2 Heavenly Trumpetfish\n12) 1 Aurora Pufferflute\n13) 1 Lunar Stringed Grouper\n14) 2 Midas Spotted Drum\n15) 2 Heavenly Siren Singer\n16) 1 Mythical Hidden Pipefish
Cheeto Rod|1) Get the Rusted Bunker Key on the turtle's head, Terrapin Island.\n2) Enter The Bunker on Birch Cay and talk to Carbon.\n3) Find the Bag of Chips in the hidden backroom and return it.
Nico’s Yarncaster|1) Kitten Kerfuffle 1: catch the fish in her riddle (random).\n2) Kitten Kerfuffle 2: catch the second riddle fish.
Luminous Rod|Sources disagree on the quest giver and count; check the quest panel.\n1) 3 Bioluminescent or Entrenched fish + 15 Bio-Fluid.\n2) Atlantean Pacific Footballfish + 25 Bio-Fluid.\n3) Big or larger mutated Deep-sea Anglerfish + 35 Bio-Fluid.
Scavenger Rod|1) Get 2 Silver Rusty Bolts.\n2) Catch and return 5 Scrap Metal.\n3) Get 1 Lunar String.
Meteoric Rod|1) Anomaly Investigation: SPACE CANDY (includes 1 Cosmic Relic).\n2) Anomaly Investigation: METEORS GALORE (includes 10 broken meteors and 5 gemstones).\nCheck the quest panel for the full item list.
Duskwire|1) Bring Hollow a Catfish.\n2) Buy the rod for 1,750,001C$. Some guides say 7,500,000C$, so check the price in game.
Pinion’s Aria|1) Show the Songstress a musical fish (Treble Bass or DJ Spinopus).\n2) Catch a Heavenly Harmonic Dove above the clouds.\nTo unrestrict: all 42 Crystal Cove fish with no missed notes, then a Megalodon, Scylla, Leviathan or Colossal Dragon.
Crowbar|Bring Doug:\n1) 1 Glass Diamond\n2) 1 Opal\n3) 1 Ruby\n4) 3 Amethyst\n5) 2 Gravitas Scrap Metal
Stellarwave Melody|Level 1000. Do Brayden's quests, then find Lyren in Boreal Hollow during Celestial Congregation.\n1) A Celestial Conjuring: 7 Perfect Mythical catches with each of three rods.\n2) Lyren quest 2 (see quest panel).\n3) Lyren quest 3: includes an Abyssal Umbral Shark at Keeper's Altar.
Rod of the Singularity|1) Give Corvus a Shiny or Sparkling Celestial Crowned Anglerfish, a Nova Hardened Glass, 12 Nova Gold Pieces and 12 Celestial Scrap Metal for the Dyson Sphere.\n2) Show Merlin the sphere and return his five items (check quest panel).
Dreambreaker|Return to the Restless One:\n1) Dreamer's Amulet\n2) Lucid Enchant Relic\n3) Lucid Speed Core\n4) Lucid Cathulid\n5) Phantom Cathulith\n6) Lucid or Profane Leviathan\n7) Pay 5,000,000C$ (level and price differ by guide)
Onirifalx|1) Bring Nick a Charred Boot.\n2) Level 500: bring a Wrath Scylla.\n3) Level 1000: third task, check with Nick.
Rod of The Nevermoor|1) Lunar Moonfish, Chilled Moon Idol, mutated Ancient Depth Serpent.\n2) Riddles: Electric King Jellyfish, Friend Fish, Melody or Harmonized Angelfish, Mourned Skull.\n3) Ten Nevermoor Chunks, each a different mutation.\n4) Nine riddle fish.\n5) Three Eternal Flames, then Permafrost Hydra.\n6) Craft the Nevermoor (3,000,000 coins).\n7) Five Nevermoor Chunks, then Heart of Ice.
Fangsplitter Rod|1) 7 Perfect Rubber Ducky catches with Nocturnal Rod.\n2) Shiny or Sparkling Withered Colossal Squid.\n3) Wait 7 in-game days.\n4) Shiny or Sparkling Distraught Enchant Relic.\n5) 7 Perfect Megalodon catches with Nocturnal Rod.
Fairylight Line|1) Finish the Lamplighter Elf’s lantern quest.\n2) Catch all 9 Merrylight Meadow Limited Fish.\n3) Pay the Merchant 6,000 Peppermints.
'@ -split "`r?`n")) { $n, $t = $l.Split('|'); $need[$n] = $t.Replace('\n', "`r`n") }
# A rod line ending in "LEAVES JAN 9, 2027" is limited. It closes at 17:00 UTC that day.
# To add another limited rod, end its line the same way with its own date.
$leavePattern = 'LEAVES [A-Z]{3} \d{1,2}, \d{4}'
function Get-End($h) {
  if ($h -notmatch 'LEAVES ([A-Z]{3} \d{1,2}, \d{4})') { return $null }
  $day = [DateTime]::ParseExact($matches[1], 'MMM d, yyyy', [Globalization.CultureInfo]::InvariantCulture)
  [DateTime]::SpecifyKind($day.AddHours(17), [DateTimeKind]::Utc)
}
function Test-Gone($r) { [bool]($r.end -and [DateTime]::UtcNow -ge $r.end) }
# Leave times are stored as UTC and shown in the chosen time zone
function Get-Leave($utc) {
  $zone = try { [TimeZoneInfo]::FindSystemTimeZoneById($S.tz) } catch { [TimeZoneInfo]::Local }
  $at = [TimeZoneInfo]::ConvertTimeFromUtc($utc, $zone)
  $off = $zone.GetUtcOffset($utc)
  $sign = if ($off.Ticks -lt 0) { '-' } else { '+' }
  "$($at.ToString('MMM d, yyyy h:mm tt', [Globalization.CultureInfo]::InvariantCulture)) (UTC$sign$($off.ToString('hh\:mm')))"
}
function Show-When($h) {
  $end = Get-End $h
  if (-not $end) { return $h }
  $word = if ([DateTime]::UtcNow -ge $end) { 'LEFT' } else { 'LEAVES' }
  $h -replace $leavePattern, "$word $(Get-Leave $end)"
}
# GPS positions are community-recorded (fan wikis and guides). Updates can move NPCs.
# name|GPS|spot|kind  (kind: giver = quest giver, spot = the rod or its seller)
$spots = @{}
foreach ($l in (@'
Flimsy Rod|350, 135, 250|Starter rod, you spawn with it at Moosewood|spot
Training Rod|465, 150, 230|Merchant stand, Moosewood|spot
Plastic Rod|465, 150, 230|Merchant stand, Moosewood|spot
Carbon Rod|465, 150, 230|Merchant stand, Moosewood|spot
Fast Rod|465, 150, 230|Merchant stand, Moosewood|spot
Lucky Rod|465, 150, 230|Merchant stand, Moosewood|spot
Stone Rod|5500, 143, -316|Crates by the building, Ancient Isle|spot
Phoenix Rod|5925, 281, 883|Hidden cave, Ancient Isle|spot
Steady Rod|-1515, 140, 765|Blacksmith area, Roslit Bay|spot
Fortune Rod|-1515, 140, 765|Blacksmith area, Roslit Bay|spot
Rapid Rod|-1515, 140, 765|Blacksmith area, Roslit Bay|spot
Magnet Rod|-195, 130, 1930|Shipwright area, Terrapin Island|spot
Magma Rod|-1848, 165, 160|Orc, Roslit Bay|giver
Fungal Rod|2600, 130, -730|Agaric, Mushgrove Swamp|giver
Kings Rod|1377, -811, -297|Keepers Altar|spot
Destiny Rod|980, 130, -1230|Caleia, The Arch|spot
Arctic Rod|19575, 135, 5310|Base camp merchant, Northern Summit|spot
Avalanche Rod|19770, 415, 5415|Third camp tent|spot
Crystalized Rod|20296, 272, 5463|Ice puzzle, Overgrowth Caves|spot
Summit Rod|20215, 735, 5715|Cryogenic Canal camp|spot
Ice Warpers Rod|19875, 630, 5380|First lever, Frigid Cavern|spot
Scurvy Rod|-2828, 214, 1519|Jack Marrow, Forsaken Shores|spot
Sunken Rod|-2828, 214, 1519|Jack Marrow repairs the treasure maps|spot
Merlin’s Staff|-931, 223, -988|Merlin|giver
Rod of the Singularity|-931, 223, -988|Merlin|giver
Crowbar|-1868, 224, -602|Doug, The Laboratory|giver
Breeze Caster|3216, 1673, 709|Aero, Skycrest|giver
'@ -split "`r?`n")) { $n, $gps, $where, $kind = $l.Split('|'); $spots[$n] = @{ gps = $gps; where = $where; kind = $kind } }
# Fallback by area: pattern|area|GPS. First match wins.
$areas = foreach ($l in (@'
Frenzy of War;Song of Light;Storm of Floods;Thunder of Chaos;Underworld;Olympus|Wrath of Olympus|-4265, -1117, 1825
Atlantis;Sunken Depths;Ethereal Abyss;Poseidon Temple;Zeus Trial;Kraken Lair|Atlantis|-4300, -580, 1800
Volcanic Vents|Volcanic Vents|-3435, -2273, 3766
Veil of the Forsaken;Challenger’s Deep;Abyssal Zenith;Calm Zone;Obsidian Trench|Mariana’s Veil|-1500, 125, 530
Music Venue|Underground Music Venue|1350, -604, 2330
Cultist Lair|Cultist Lair entrance|47, 154, 1988
Desolate Deep;Tridents Temple;Brine Pool;Luminescent Cavern;Crimson Cavern|Desolate Deep|-790, 125, -3100
Outer Deep;Lower Deep|The Deep|-194, 130, -4669
Vertigo;The Depths;Depths maze|Vertigo|-110, -515, 1040
Frigid Cavern;Glacial Grotto;Overgrowth;Cryogenic;Northern Summit;Frozen Furnace|Northern Expedition|20000, 133, 5300
Toxic Grove|Toxic Grove|-2638, -315, -2398
Lost Jungle;Living Garden;Nectar Den;Verdant Pocket|Lost Jungle|-2680, 154, -2078
Carrot Garden|Carrot Garden entrance|2675, 130, -642
Mushgrove|Mushgrove Swamp|2425, 130, -670
Skycrest|Skycrest|2900, 1620, 900
The Laboratory|The Laboratory|-1785, 130, -485
Forsaken Shores|Forsaken Shores|-2425, 135, 1555
Tidefall;Coral Bastion|Tidefall|3223, 130, 850
Terrapin|Terrapin Island|-200, 130, 1925
Roslit|Roslit Bay|-1450, 135, 750
Sunstone;Mineshaft|Sunstone Island|-935, 130, -1105
Snowcap|Snowcap Island|2600, 150, 2400
Castaway Cliffs|Castaway Cliffs|690, 135, -1693
Cursed Isle|Cursed Isle (only on foggy spring or autumn nights)|1860, 135, 1210
Boreal|Boreal Pines|21400, 135, 4123
Scoria;Ashbrook|Scoria Reach|-4781, 138, -1378
Drylands|Drylands|-6200, 180, -1500
Everturn|Everturn Forest|2365, 130, -2330
Treasure Island|Treasure Island|8582, 175, -17304
Snowfall Village|Snowfall Village|17588, 144, -14109
Harvesters Spike;Oscar|Ocean, no single GPS|
The Arch\b|The Arch|980, 130, -1230
Shady Bazaar;Moosewood|Moosewood|350, 135, 250
'@ -split "`r?`n")) { $m, $a, $gps = $l.Split('|'); [pscustomobject]@{ match = ($m -replace ';', '|'); area = $a; gps = $gps } }

function Get-Spot($r) {
  if ($spots[$r.n]) {
    $spot = $spots[$r.n]
    $label = if ($spot.kind -eq 'giver') { 'Quest giver' } else { 'Rod or seller' }
    return @{ gps = $spot.gps; text = "${label}: $($spot.where)" }
  }
  if ($r.h -match 'Travelling Merchant|Daily Shop|Chests|[Cc]ode from|Robux(?! if)|Reach Lv|Complete Bestiary') { return @{ gps = ''; text = 'No fixed location' } }
  if ($r.h -match '^Craft') { return @{ gps = '5957, 154, 482'; text = 'Crafted rod: Ancient Archives entrance, Ancient Isle (check the recipe in game)' } }
  $who = if ($r.h -match 'quest|trials|riddles') { 'Quest area (exact giver GPS not found)' } else { 'Area only' }
  foreach ($a in $areas) { if ($r.h -match $a.match) { return @{ gps = $a.gps; text = "${who}: $($a.area)" } } }
  @{ gps = ''; text = 'GPS not found yet' }
}

function Get-Guide($r) {
  $where, $cost = ($r.h -replace " \u00B7 $leavePattern") -split ' \u00B7 ', 2
  $type = if ($need[$r.n] -or $r.h -match 'quest|trials|riddles') { 'Quest: talk to the NPC and finish each step.' } elseif ($r.h -match '^Craft') { 'Craft: gather the materials, then use the anvil in the Ancient Archives.' } elseif ($r.h -match 'Bestiary') { 'Bestiary: catch the required share of that area first.' } else { '' }
  $out = @("$($r.n)  ($($r.g))", "How to get it: $where")
  $spot = Get-Spot $r
  $out += if ($spot.gps) { "GPS: $($spot.gps)  ($($spot.text))" } else { "GPS: $($spot.text)" }
  if ($cost) { $out += "Cost / level: $cost" }
  if ($r.end) { $out += "$(if (Test-Gone $r) { 'Left' } else { 'Leaves' }): $(Get-Leave $r.end)" }
  if ($type) { $out += $type }
  if ($notes[$r.n]) { $out += "Good for: $($notes[$r.n])" }
  if ($need[$r.n]) { $out += 'Quest needs:', $need[$r.n] }
  $out -join "`r`n"
}

$dir = Join-Path $env:APPDATA 'TideFisch'
$file = Join-Path $dir 'settings.json'
New-Item -ItemType Directory -Force $dir | Out-Null
$prev = Join-Path $env:APPDATA 'GameHub\settings.json'
if (-not (Test-Path $file) -and -not (Test-Path "$file.bak") -and (Test-Path $prev)) { Copy-Item $prev $file }
$S = @{ dark = $true; accent = '#FF7A62'; size = 10; tz = [TimeZoneInfo]::Local.Id; owned = @(); goal = ''; steps = @(); colors = @{}; bg = ''; dim = -1; panel = -1; motion = $false; money = ''; shady = ''; level = ''; sort = 0; presets = @{}; mint = ''; craft = @(); fish = @(); areas = @() }
function Read-Settings($path) {
  if (-not (Test-Path -LiteralPath $path)) { return $null }
  try { Get-Content -LiteralPath $path -Raw -Encoding UTF8 -ErrorAction Stop | ConvertFrom-Json } catch { $null }
}
$loadNote = ''
$j = Read-Settings $file
if (-not $j) {
  # the settings file is damaged or missing: keep what is there and use the last good copy
  if (Test-Path -LiteralPath $file) {
    try { Copy-Item -LiteralPath $file -Destination (Join-Path $dir 'settings.broken.json') -Force -ErrorAction Stop } catch {}
    $loadNote = 'Your settings file was damaged. A copy was kept as settings.broken.json.'
  }
  $j = Read-Settings "$file.bak"
  if ($j) { $loadNote = 'Your settings file was damaged or missing, so the last backup copy was loaded. Check your newest ticks.' }
}
if ($j) { foreach ($p in $j.PSObject.Properties) { $S[$p.Name] = $p.Value } }
$colors = @{}
if ($S.colors) { if ($S.colors -is [hashtable]) { $colors = $S.colors } else { foreach ($p in $S.colors.PSObject.Properties) { $colors[$p.Name] = $p.Value } } }
$S.colors = $colors
if (-not $S.smooth9) { $S.motion = $false; $S.smooth9 = $true }
function To-Table($o) {
  $h = @{}
  if ($o -is [hashtable]) { foreach ($k in $o.Keys) { $h[$k] = $o[$k] } }
  elseif ($o) { foreach ($p in $o.PSObject.Properties) { $h[$p.Name] = $p.Value } }
  $h
}
$S.presets = To-Table $S.presets
foreach ($k in @($S.presets.Keys)) { $S.presets[$k] = To-Table $S.presets[$k]; $S.presets[$k].colors = To-Table $S.presets[$k].colors }
$own = New-Object 'System.Collections.Generic.HashSet[string]'
foreach ($n in $S.owned) { [void]$own.Add($n) }
$done = New-Object 'System.Collections.Generic.HashSet[string]'
foreach ($n in $S.steps) { [void]$done.Add($n) }
$pick = New-Object 'System.Collections.Generic.HashSet[string]'
foreach ($n in $S.craft) { [void]$pick.Add($n) }
$caught = New-Object 'System.Collections.Generic.HashSet[string]'
foreach ($n in $S.fish) { [void]$caught.Add($n) }
$visited = New-Object 'System.Collections.Generic.HashSet[string]'
foreach ($n in $S.areas) { [void]$visited.Add($n) }
# Write to a second file first, then swap it in, so a crash never leaves half a file
function Write-Settings {
  try {
    $tmp = "$file.tmp"
    $S | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $tmp -Encoding UTF8 -ErrorAction Stop
    if (Test-Path -LiteralPath $file) { [IO.File]::Replace($tmp, $file, "$file.bak") } else { [IO.File]::Move($tmp, $file) }
  } catch {}
}
$saver = New-Object Windows.Threading.DispatcherTimer
$saver.Interval = [TimeSpan]::FromMilliseconds(400)
$saver.Add_Tick({ $saver.Stop(); Write-Settings })
function Save { $S.owned = @($own); $S.steps = @($done); $S.craft = @($pick); $S.fish = @($caught); $S.areas = @($visited); $saver.Stop(); $saver.Start() }

$rods = @(); $stage = ''
foreach ($line in ($data -split "`r?`n")) {
  if ($line.StartsWith('#')) { $stage = $line.Substring(1) }
  elseif ($line) { $n, $h = $line.Split('|'); $rods += [pscustomobject]@{ n = $n; h = $h; g = $stage; end = (Get-End $h) }; if ($rods[-1].end) { $rods[-1].g = 'Limited, events and paid' } }
}

# Limited rods drop off the list once they close, unless you own them
$rods = @($rods | Where-Object { -not (Test-Gone $_) -or $own.Contains($_.n) })

$bg64 = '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'
$xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" Title="TideFisch" Width="980" Height="660" MinWidth="820" MinHeight="560" WindowStyle="None" Background="#0D0618" ResizeMode="CanResizeWithGrip" WindowStartupLocation="CenterScreen" FontFamily="Segoe UI" FontSize="14" Foreground="{DynamicResource Ink}">
<WindowChrome.WindowChrome><WindowChrome CaptionHeight="0" ResizeBorderThickness="6" GlassFrameThickness="0" CornerRadius="0" UseAeroCaptionButtons="False"/></WindowChrome.WindowChrome>
<Window.Resources>
 <Style TargetType="ButtonBase" x:Key="Glow">
  <Setter Property="Foreground" Value="{DynamicResource Ink}"/><Setter Property="Margin" Value="0,4"/><Setter Property="Padding" Value="14,9"/><Setter Property="Cursor" Value="Hand"/><Setter Property="RenderTransformOrigin" Value="0.5,0.5"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ButtonBase">
   <Border x:Name="b" RenderTransformOrigin="0.5,0.5" CornerRadius="10" Background="{DynamicResource Card}" BorderBrush="Transparent" BorderThickness="2" Padding="{TemplateBinding Padding}"><Border.RenderTransform><ScaleTransform/></Border.RenderTransform><ContentPresenter/></Border>
   <ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="b" Property="BorderBrush" Value="{DynamicResource Accent}"/>
    <Trigger.EnterActions><BeginStoryboard><Storyboard><DoubleAnimation Storyboard.TargetName="b" Storyboard.TargetProperty="(UIElement.RenderTransform).(ScaleTransform.ScaleX)" To="1" Duration="0:0:0.15"/><DoubleAnimation Storyboard.TargetName="b" Storyboard.TargetProperty="(UIElement.RenderTransform).(ScaleTransform.ScaleY)" To="1" Duration="0:0:0.15"/></Storyboard></BeginStoryboard></Trigger.EnterActions>
    <Trigger.ExitActions><BeginStoryboard><Storyboard><DoubleAnimation Storyboard.TargetName="b" Storyboard.TargetProperty="(UIElement.RenderTransform).(ScaleTransform.ScaleX)" To="1" Duration="0:0:0.2"/><DoubleAnimation Storyboard.TargetName="b" Storyboard.TargetProperty="(UIElement.RenderTransform).(ScaleTransform.ScaleY)" To="1" Duration="0:0:0.2"/></Storyboard></BeginStoryboard></Trigger.ExitActions>
   </Trigger></ControlTemplate.Triggers>
  </ControlTemplate></Setter.Value></Setter>
 </Style>
 <Style TargetType="Button" BasedOn="{StaticResource Glow}"/>
 <Style TargetType="RadioButton" BasedOn="{StaticResource Glow}"><Style.Triggers><Trigger Property="IsChecked" Value="True"><Setter Property="Foreground" Value="{DynamicResource Accent}"/><Setter Property="FontWeight" Value="Bold"/></Trigger></Style.Triggers></Style>
 <Style TargetType="ListBox"><Setter Property="Background" Value="{DynamicResource Card}"/><Setter Property="BorderThickness" Value="0"/><Setter Property="Foreground" Value="{DynamicResource Ink}"/></Style>
 <Style TargetType="TextBox"><Setter Property="Background" Value="{DynamicResource Card}"/><Setter Property="BorderThickness" Value="0"/><Setter Property="Foreground" Value="{DynamicResource Ink}"/><Setter Property="Padding" Value="10"/><Setter Property="TextWrapping" Value="Wrap"/><Setter Property="VerticalScrollBarVisibility" Value="Auto"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="TextBox"><Border x:Name="b" CornerRadius="10" Background="{TemplateBinding Background}" BorderThickness="1" BorderBrush="{DynamicResource Hover}"><ScrollViewer x:Name="PART_ContentHost" Margin="{TemplateBinding Padding}"/></Border><ControlTemplate.Triggers><Trigger Property="IsKeyboardFocused" Value="True"><Setter TargetName="b" Property="BorderBrush" Value="{DynamicResource Accent}"/></Trigger></ControlTemplate.Triggers></ControlTemplate></Setter.Value></Setter></Style>
 <Style TargetType="ComboBoxItem"><Setter Property="Foreground" Value="{DynamicResource Ink}"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ComboBoxItem">
   <Border x:Name="b" Background="Transparent" Padding="8,5"><ContentPresenter/></Border>
   <ControlTemplate.Triggers><Trigger Property="IsHighlighted" Value="True"><Setter TargetName="b" Property="Background" Value="{DynamicResource Hover}"/></Trigger></ControlTemplate.Triggers>
  </ControlTemplate></Setter.Value></Setter></Style>
 <Style TargetType="ComboBox"><Setter Property="Foreground" Value="{DynamicResource Ink}"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ComboBox">
   <Grid>
    <ToggleButton Focusable="False" IsChecked="{Binding IsDropDownOpen, RelativeSource={RelativeSource TemplatedParent}, Mode=TwoWay}">
     <ToggleButton.Template><ControlTemplate TargetType="ToggleButton"><Border CornerRadius="8" Background="{DynamicResource Card}" BorderBrush="{DynamicResource Hover}" BorderThickness="1"><TextBlock Text="&#x25BE;" Foreground="{DynamicResource Ink}" HorizontalAlignment="Right" VerticalAlignment="Center" Margin="0,0,10,0"/></Border></ControlTemplate></ToggleButton.Template>
    </ToggleButton>
    <ContentPresenter IsHitTestVisible="False" Content="{TemplateBinding SelectionBoxItem}" Margin="10,6,28,6" VerticalAlignment="Center"/>
    <Popup x:Name="PART_Popup" IsOpen="{TemplateBinding IsDropDownOpen}" Placement="Bottom" AllowsTransparency="True" Focusable="False">
     <Border CornerRadius="8" Background="{DynamicResource Solid}" BorderBrush="{DynamicResource Hover}" BorderThickness="1" MinWidth="{TemplateBinding ActualWidth}" MaxHeight="300"><ScrollViewer><ItemsPresenter/></ScrollViewer></Border>
    </Popup>
   </Grid>
  </ControlTemplate></Setter.Value></Setter></Style>
 <Style TargetType="CheckBox"><Setter Property="Foreground" Value="{DynamicResource Ink}"/><Setter Property="Cursor" Value="Hand"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="CheckBox">
   <DockPanel Background="Transparent">
    <Border DockPanel.Dock="Left" x:Name="box" Width="16" Height="16" CornerRadius="4" Background="{DynamicResource Solid}" BorderBrush="{DynamicResource Hover}" BorderThickness="1" VerticalAlignment="Center"><TextBlock x:Name="tick" Text="&#x2713;" Visibility="Collapsed" FontSize="12" Foreground="{DynamicResource Accent}" HorizontalAlignment="Center" VerticalAlignment="Center"/></Border>
    <ContentPresenter Margin="6,0,0,0" VerticalAlignment="Center"/>
   </DockPanel>
   <ControlTemplate.Triggers><Trigger Property="IsChecked" Value="True"><Setter TargetName="tick" Property="Visibility" Value="Visible"/></Trigger><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="box" Property="BorderBrush" Value="{DynamicResource Accent}"/></Trigger></ControlTemplate.Triggers>
  </ControlTemplate></Setter.Value></Setter></Style>
 <Style TargetType="ListBoxItem"><Setter Property="Foreground" Value="{DynamicResource Ink}"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ListBoxItem">
   <Border x:Name="b" CornerRadius="6" Background="Transparent" Padding="6,2"><ContentPresenter/></Border>
   <ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="b" Property="Background" Value="{DynamicResource Card}"/></Trigger><Trigger Property="IsSelected" Value="True"><Setter TargetName="b" Property="Background" Value="{DynamicResource Hover}"/></Trigger></ControlTemplate.Triggers>
  </ControlTemplate></Setter.Value></Setter></Style>
 <Style TargetType="ScrollBar"><Setter Property="Width" Value="10"/><Setter Property="MinWidth" Value="10"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ScrollBar">
   <Border Background="Transparent"><Track x:Name="PART_Track" IsDirectionReversed="True">
    <Track.Thumb><Thumb><Thumb.Template><ControlTemplate TargetType="Thumb"><Border CornerRadius="4" Margin="2" Background="{DynamicResource Hover}"/></ControlTemplate></Thumb.Template></Thumb></Track.Thumb>
   </Track></Border>
  </ControlTemplate></Setter.Value></Setter>
  <Style.Triggers><Trigger Property="Orientation" Value="Horizontal"><Setter Property="Width" Value="Auto"/><Setter Property="Height" Value="10"/></Trigger></Style.Triggers></Style>
 <Style TargetType="Expander"><Setter Property="Foreground" Value="{DynamicResource Ink}"/><Setter Property="Margin" Value="0,0,6,6"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Expander">
   <Border CornerRadius="8" Background="{DynamicResource Card}"><StackPanel>
    <ToggleButton Cursor="Hand" IsChecked="{Binding IsExpanded, RelativeSource={RelativeSource TemplatedParent}, Mode=TwoWay}">
     <ToggleButton.Template><ControlTemplate TargetType="ToggleButton"><Border Background="Transparent" Padding="12,8"><TextBlock Text="{Binding Header, RelativeSource={RelativeSource AncestorType=Expander}}" Foreground="{DynamicResource Accent}" FontWeight="Bold"/></Border></ControlTemplate></ToggleButton.Template>
    </ToggleButton>
    <ContentPresenter x:Name="body" Visibility="Collapsed" Margin="12,0,12,10"/>
   </StackPanel></Border>
   <ControlTemplate.Triggers><Trigger Property="IsExpanded" Value="True"><Setter TargetName="body" Property="Visibility" Value="Visible"/></Trigger></ControlTemplate.Triggers>
  </ControlTemplate></Setter.Value></Setter></Style>
 <Style TargetType="ToolTip"><Setter Property="Background" Value="{DynamicResource Solid}"/><Setter Property="Foreground" Value="{DynamicResource Ink}"/><Setter Property="BorderBrush" Value="{DynamicResource Hover}"/></Style>
 <Style TargetType="CheckBox" x:Key="CraftCard"><Setter Property="Cursor" Value="Hand"/><Setter Property="Margin" Value="0,0,4,8"/>
  <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="CheckBox">
   <Border x:Name="c" CornerRadius="12" Padding="12,10" Background="{DynamicResource Card}" BorderThickness="2" BorderBrush="Transparent"><ContentPresenter/></Border>
   <ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="c" Property="BorderBrush" Value="{DynamicResource Hover}"/></Trigger><Trigger Property="IsChecked" Value="True"><Setter TargetName="c" Property="BorderBrush" Value="{DynamicResource Accent}"/><Setter TargetName="c" Property="Background" Value="{DynamicResource Hover}"/></Trigger></ControlTemplate.Triggers>
  </ControlTemplate></Setter.Value></Setter></Style>
</Window.Resources>
<Border x:Name="Root" RenderOptions.BitmapScalingMode="LowQuality" Background="#0D0618">
 <Grid>
  <Border><Border.Background><ImageBrush x:Name="Sky" Stretch="UniformToFill"><ImageBrush.RelativeTransform><ScaleTransform x:Name="Zoom" CenterX="0.5" CenterY="0.5"/></ImageBrush.RelativeTransform></ImageBrush></Border.Background></Border>
  <Border Background="{DynamicResource Shade}"/>
  <Grid Margin="18">
   <Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition/></Grid.RowDefinitions>
   <Grid.ColumnDefinitions><ColumnDefinition Width="180"/><ColumnDefinition/></Grid.ColumnDefinitions>
   <DockPanel x:Name="Bar" Grid.ColumnSpan="2" Background="Transparent">
    <Button x:Name="Close" DockPanel.Dock="Right" Content="✕"/><Button x:Name="Max" DockPanel.Dock="Right" Content="⛶" ToolTip="Fullscreen (F11)" Margin="0,4,8,4"/><Button x:Name="Min" DockPanel.Dock="Right" Content="—" Margin="0,4,8,4"/>
    <TextBlock Text="TideFisch" FontSize="32" FontWeight="Bold" Foreground="{DynamicResource Title}"/>
   </DockPanel>
   <DockPanel Grid.Row="1" Margin="0,12,14,0" LastChildFill="False">
    <RadioButton x:Name="N0" DockPanel.Dock="Top" Content="Fisch rods"/><RadioButton x:Name="N7" DockPanel.Dock="Top" Content="Bestiary"/><RadioButton x:Name="N1" DockPanel.Dock="Top" Content="Quests"/><RadioButton x:Name="N2" DockPanel.Dock="Top" Content="Crafting"/><RadioButton x:Name="N5" DockPanel.Dock="Top" Content="Locations"/><RadioButton x:Name="N3" DockPanel.Dock="Top" Content="Booster"/><RadioButton x:Name="N4" DockPanel.Dock="Top" Content="Customize"/><RadioButton x:Name="N6" DockPanel.Dock="Top" Content="Changelog"/>
    <StackPanel DockPanel.Dock="Bottom"><TextBlock Text="Ver. Stable 23." HorizontalAlignment="Center" FontSize="11" FontWeight="SemiBold" Foreground="{DynamicResource VerInk}" Margin="0,0,0,4"/><TextBlock Text="reinfr" HorizontalAlignment="Right" FontWeight="Bold" Margin="0,0,0,3"/><Image x:Name="Mark" Opacity="0.85" Height="95" HorizontalAlignment="Right" RenderOptions.BitmapScalingMode="HighQuality"/></StackPanel>
   </DockPanel>
   <Grid Grid.Row="1" Grid.Column="1" Margin="0,16,0,0">
    <Grid x:Name="P0">
     <Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition/></Grid.RowDefinitions><Grid.ColumnDefinitions><ColumnDefinition/><ColumnDefinition/></Grid.ColumnDefinitions>
     <StackPanel Grid.ColumnSpan="2" Margin="0,0,0,8">
      <WrapPanel><TextBox x:Name="Search" Width="220" Padding="6" ToolTip="Search rods"/><ComboBox x:Name="Pick" Width="250" Margin="8,0"/><CheckBox x:Name="Hide" Content="Hide owned" Foreground="{DynamicResource Ink}" VerticalAlignment="Center"/></WrapPanel>
      <WrapPanel Margin="0,4,0,0"><Button x:Name="SetGoal" Content="Pin selected rod" Padding="10,4" Margin="0,0,8,0"/><Button x:Name="ClearGoal" Content="Clear" Padding="10,4" Margin="0,0,12,0"/><CheckBox x:Name="Leaving" Content="Leaving soon, not owned" VerticalAlignment="Center"/></WrapPanel>
      <WrapPanel Margin="0,4,0,0"><TextBlock Text="My C$" VerticalAlignment="Center" Margin="0,0,4,0"/><TextBox x:Name="Money" Width="110" Padding="6,4" ToolTip="Like 250000, 250k or 1.5m"/><TextBlock Text="S$" VerticalAlignment="Center" Margin="8,0,4,0"/><TextBox x:Name="Shady" Width="70" Padding="6,4"/><TextBlock Text="Level" VerticalAlignment="Center" Margin="8,0,4,0"/><TextBox x:Name="Level" Width="60" Padding="6,4"/><CheckBox x:Name="Afford" Content="Can afford" VerticalAlignment="Center" Margin="8,0" ToolTip="Free, C$ or S$ priced rods within your money and level. Quest steps and crafting materials are not checked."/><ComboBox x:Name="Sort" Width="190"/></WrapPanel>
      <TextBlock x:Name="Timer" Margin="0,4,0,0" FontWeight="Bold" Foreground="{DynamicResource Accent}"/>
       <WrapPanel x:Name="MintRow" Margin="0,4,0,0"><TextBlock Text="My Peppermints" VerticalAlignment="Center" Margin="0,0,4,0"/><TextBox x:Name="Mint" Width="90" Padding="6,4" ToolTip="Like 8000 or 8k"/><TextBlock x:Name="MintPlan" VerticalAlignment="Center" Margin="10,0,0,0" TextWrapping="Wrap"/></WrapPanel>
       <TextBlock x:Name="Goal" Margin="0,4,0,0" TextTrimming="CharacterEllipsis" Foreground="{DynamicResource Accent}"/>
       <TextBlock x:Name="Count" Margin="0,4,0,4" TextTrimming="CharacterEllipsis"/><ProgressBar x:Name="Prog" Height="8" Foreground="{DynamicResource Progress}" Background="{DynamicResource Card}" BorderThickness="0"/>
     </StackPanel>
     <ListBox x:Name="List" ScrollViewer.CanContentScroll="True" VirtualizingPanel.ScrollUnit="Pixel" ScrollViewer.HorizontalScrollBarVisibility="Disabled" Grid.Row="1" Margin="0,0,8,0"/><DockPanel Grid.Row="1" Grid.Column="1"><Image x:Name="Pic" DockPanel.Dock="Top" MaxHeight="140" Margin="0,0,0,8" Visibility="Collapsed"/><WrapPanel x:Name="Acts" DockPanel.Dock="Bottom" Margin="0,4,0,0"><Button x:Name="CopyGps" Content="Copy GPS" Padding="10,4" Margin="0,0,8,0" Visibility="Collapsed"/><Button x:Name="ShowQuest" Content="Show quest steps" Padding="10,4" Margin="0" Visibility="Collapsed"/></WrapPanel><TextBox x:Name="Info" IsReadOnly="True" Text="Click a rod to see how to get it."/></DockPanel>
    </Grid>
    <DockPanel x:Name="P1"><DockPanel DockPanel.Dock="Top" Margin="0,0,0,8"><CheckBox x:Name="QHide" DockPanel.Dock="Right" Content="Hide owned" VerticalAlignment="Center" Margin="10,0,0,0"/><TextBox x:Name="QSearch" Padding="6" ToolTip="Search quest rods"/></DockPanel><ScrollViewer x:Name="QScroll" VerticalScrollBarVisibility="Auto"><StackPanel x:Name="QList"/></ScrollViewer></DockPanel>
     <StackPanel x:Name="P3" MaxWidth="420" HorizontalAlignment="Left"/>
     <Grid x:Name="P2">
      <Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition/></Grid.RowDefinitions><Grid.ColumnDefinitions><ColumnDefinition/><ColumnDefinition/></Grid.ColumnDefinitions>
      <DockPanel Grid.ColumnSpan="2" Margin="0,0,0,8"><Button x:Name="CClear" DockPanel.Dock="Right" Content="Clear picks" Padding="10,4" Margin="8,0,0,0"/><Button x:Name="CCopy" DockPanel.Dock="Right" Content="Copy list" Padding="10,4" Margin="8,0,0,0"/><TextBox x:Name="CSearch" ToolTip="Search by rod or material" Padding="8"/></DockPanel>
      <ScrollViewer x:Name="CScroll" Grid.Row="1" Margin="0,0,10,0" VerticalScrollBarVisibility="Auto"><StackPanel x:Name="CList"/></ScrollViewer>
      <ScrollViewer x:Name="CInfo" Grid.Row="1" Grid.Column="1" VerticalScrollBarVisibility="Auto"><StackPanel x:Name="CSum"/></ScrollViewer>
     </Grid>
    <DockPanel x:Name="P5"><TextBox x:Name="LSearch" DockPanel.Dock="Top" Padding="6" Margin="0,0,0,6" ToolTip="Search by rod, place or quest giver"/><TextBlock x:Name="LNote" DockPanel.Dock="Top" Margin="0,0,0,6" TextWrapping="Wrap" Text="Click a rod to copy its GPS. Positions come from fan guides, and updates can move things."/><ListBox x:Name="LList" ScrollViewer.CanContentScroll="True" VirtualizingPanel.ScrollUnit="Pixel" ScrollViewer.HorizontalScrollBarVisibility="Disabled"/></DockPanel>
    <DockPanel x:Name="P7"><StackPanel DockPanel.Dock="Top" Margin="0,0,0,8"><TextBlock x:Name="BCount" FontSize="18" FontWeight="Bold"/><ProgressBar x:Name="BProg" Height="8" Margin="0,6" Foreground="{DynamicResource Progress}" Background="{DynamicResource Card}" BorderThickness="0"/><WrapPanel><RadioButton x:Name="BRods" GroupName="B" Content="Rods" IsChecked="True" Margin="0,0,6,4"/><RadioButton x:Name="BFish" GroupName="B" Content="Fish" Margin="0,0,6,4"/><RadioButton x:Name="BAreas" GroupName="B" Content="Areas" Margin="0,0,12,4"/><TextBox x:Name="FSearch" Width="200" Padding="8" Margin="0,0,6,4" ToolTip="Search fish or area" Visibility="Collapsed"/><Button x:Name="FLoad" Content="Get all fish from wiki" Margin="0,0,6,4" Visibility="Collapsed"/><Button x:Name="FImport" Content="Import fish from clipboard" Margin="0,0,0,4" Visibility="Collapsed" ToolTip="One fish per line: Name | Area, Area. Rows copied from a wiki table also work."/></WrapPanel><TextBlock x:Name="BHelp" Text="Click a card to mark it owned. Right-click to open its guide." Opacity="0.7" TextWrapping="Wrap"/></StackPanel><Grid><ScrollViewer x:Name="BScroll" VerticalScrollBarVisibility="Auto"><StackPanel x:Name="BList"/></ScrollViewer><ListBox x:Name="FList" Visibility="Collapsed" ScrollViewer.CanContentScroll="True" VirtualizingPanel.ScrollUnit="Pixel"/></Grid></DockPanel>
    <TextBox x:Name="P6" IsReadOnly="True"/>
    <ScrollViewer x:Name="P4" VerticalScrollBarVisibility="Auto"><StackPanel x:Name="Look" MaxWidth="420" HorizontalAlignment="Left" Margin="0,0,12,0"/></ScrollViewer>
   </Grid>
  </Grid>
 </Grid>
</Border>
</Window>
'@
# Gives the app its own taskbar identity so Windows does not show the PowerShell icon
try {
  Add-Type -Namespace TideFisch -Name Shell -MemberDefinition '[DllImport("shell32.dll", CharSet = CharSet.Unicode)] public static extern int SetCurrentProcessExplicitAppUserModelID(string id);'
  [void][TideFisch.Shell]::SetCurrentProcessExplicitAppUserModelID('reinfr.TideFisch')
} catch {}
$win = [Windows.Markup.XamlReader]::Parse($xaml)
$ico64 = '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brruMq79zleqtnpxpDEmaF9W7GUQbAza8uuVkuR9n57ePq649EJu+uGlhEIemWxup0sOVu7d2mDb6O13PYTv6yHNnsVS0q62zhEtIw55HutaO5n+3n154p5f8umzT6OrtQM1AsJTzRR3ANbGa0g2Jkk215NsrKcuUYuUYtBdosVQrLO1lU+dewb3/v46ErU19O1k1YMVsRloMIwxPDzneg7afxLpdGbIybMgByCJJxP85a8P8tVv/ZR317XT2FA3bDsLiz3uWlvbueC8s7juyi8Rr4nS4zLQO4w2hrraOHnf57kXX2X+84vo6uolEglx8AH7cMS0A0g21NHT3QMwaNI3n/epb0yyYOEizvrMZXSn+qiJRip8Q9HQNgNVdArU8xTr2lL85b5HOWTa/pjeNEMN44q764plxAdN3ZuvX/kz7nvoKRrr6xBC7FAvumLjzb50hu9840K++dVPk83l6e11xr+jaG2oq0/wwENP84Of3crCF5fQm85gjUXIoIvxlL335MLzzuLznzqLbCbb331oc4RCHp0dXcyYtj93/e81fOiz36CnN004FKr6foSVGwIARhtqYlHm/nMB3e1dhELeJn0qB6NUZcRSSoy19PT2cf1/f40rLvvCQKJpJ3IvS4HWmrrGJL/5/d/44Kcv4+nnFhEJh2huSDKmuZ7mhiR18RqWr1zNf1z6Q756xU+oqYkFTUkHGRwhryAC0w/gz7/6LlobtNZVvxxb0XdnrKUmFuGlxct49MmF1MRjmO1oCDGcZcRKSvJ5n1RvHzdecwnnf+bDdLauQ+zES03DhdaaumSC3912L1+49IfU1sZIJuIYazdJAkajEcaNa+bnv/lLQQSiWDv42Ah5Hl3tnRx1+Hu54b+/Sk9vmnzer2oRqJo7u+2vD23apnobGI4yYqUUfZkstfEY9976Qz537hl0twXFJs70dwxjLbFohKXL3+KSq39GTSw6aE9AYwx532fsmEZu+PVfuOvv86itS2y1fZzneXR3pfjsJ87g3t//kERtDblcvmqTtRUvAKZQE/Dokwt5ZclyamIRzA70htveMmKlFH3pDHWJOHfe8n1OPukoujpTzuUfJowxhGqi3HbnXFrbOolGwkOKz621hMMhfn3bvfi+339GwmAoKens6Obkk47lx1d/mUw2Rxnmv4eFihcAS5DEaW3v4o6/z8OLRbcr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'
$icoBytes = [Convert]::FromBase64String($ico64)
$win.Icon = [Windows.Media.Imaging.BitmapFrame]::Create((New-Object IO.MemoryStream(,$icoBytes)), 'None', 'OnLoad')
$icoFile = Join-Path $dir 'TideFisch.ico'
try { [IO.File]::WriteAllBytes($icoFile, $icoBytes) } catch {}
$ui = @{}
foreach ($n in 'Sky','Zoom','Bar','Close','Min','Max','Mark','Search','Pick','Hide','Count','Prog','List','Info','QList','QSearch','QScroll','Pic','Goal','SetGoal','ClearGoal','N0','N1','N3','N4','P0','P1','P3','P4','Look','Leaving','Money','Level','Afford','Sort','Timer','Shady','N5','N6','P5','P6','LSearch','LNote','LList','N2','P2','CList','CInfo','CScroll','CClear','MintRow','Mint','MintPlan','CopyGps','ShowQuest','QHide','N7','P7','BList','BCount','BProg','BScroll','CSum','CSearch','CCopy','BRods','BFish','BAreas','FSearch','FImport','FList','BHelp','FLoad') { $ui[$n] = $win.FindName($n) }

$img = New-Object Windows.Media.Imaging.BitmapImage
$img.BeginInit(); $img.StreamSource = New-Object IO.MemoryStream(,[Convert]::FromBase64String($bg64)); $img.EndInit()
$ui.Sky.ImageSource = $img
$m = New-Object Windows.Media.Imaging.BitmapImage
$m.BeginInit(); $m.StreamSource = New-Object IO.MemoryStream(,[Convert]::FromBase64String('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')); $m.EndInit()
$ui.Mark.Source = $m

function Brush($hex) { New-Object Windows.Media.SolidColorBrush ([Windows.Media.ColorConverter]::ConvertFromString($hex)) }
function Apply-Look {
  $d = $S.dark
  $look = @{
    Accent   = $S.accent
    Title    = $S.accent
    Progress = $S.accent
    Ink      = $(if ($d) { '#EDE6FF' } else { '#1E0F3A' })
    Card     = $(if ($d) { '#CC1D1033' } else { '#E6D9CCF2' })
    Shade    = $(if ($d) { '#80120826' } else { '#99B7A3E0' })
    Solid    = $(if ($d) { '#FF1D1033' } else { '#FFD9CCF2' })
    Hover    = $(if ($d) { '#FF4B2E7A' } else { '#FFB29BE0' })
    VerInk   = $(if ($d) { '#B9A3E8' } else { '#4B2E7A' })
  }
  foreach ($key in @($look.Keys)) {
    $hex = $look[$key]
    if ($S.colors[$key]) {
      # keep the see-through amount, swap in the chosen color
      $alpha = if ($hex.Length -eq 9) { $hex.Substring(1, 2) } else { '' }
      $hex = '#' + $alpha + $S.colors[$key].Substring(1)
    }
    $pct = if ($key -eq 'Shade') { $S.dim } elseif ($key -eq 'Card') { $S.panel } else { -1 }
    if ($pct -ge 0) { $hex = '#{0:X2}{1}' -f [int]($pct * 2.55), $hex.Substring($hex.Length - 6) }
    $win.Resources[$key] = (Brush $hex).psobject.BaseObject
  }
  $win.FontSize = $S.size + 4
}
function Read-Image($path) {
  $b = New-Object Windows.Media.Imaging.BitmapImage
  $stream = New-Object IO.MemoryStream(,[IO.File]::ReadAllBytes($path))
  $b.BeginInit(); $b.CacheOption = 'OnLoad'; $b.DecodePixelWidth = 1920; $b.StreamSource = $stream; $b.EndInit()
  $b
}
function Apply-Background {
  $ui.Sky.ImageSource = $img
  if ($S.bg -and (Test-Path -LiteralPath $S.bg)) { try { $ui.Sky.ImageSource = Read-Image $S.bg } catch {} }
}
function Set-Motion {
  $x = [Windows.Media.ScaleTransform]::ScaleXProperty; $y = [Windows.Media.ScaleTransform]::ScaleYProperty
  if (-not $S.motion) { $ui.Zoom.BeginAnimation($x, $null); $ui.Zoom.BeginAnimation($y, $null); return }
  $z = Anim 1 1.08 18000; $z.AutoReverse = $true; $z.RepeatBehavior = [Windows.Media.Animation.RepeatBehavior]::Forever
  [Windows.Media.Animation.Timeline]::SetDesiredFrameRate($z, 30)
  $ui.Zoom.BeginAnimation($x, $z); $ui.Zoom.BeginAnimation($y, $z)
}
function Anim($from, $to, $ms) {
  $a = New-Object Windows.Media.Animation.DoubleAnimation($from, $to, [Windows.Duration][TimeSpan]::FromMilliseconds($ms))
  $a.EasingFunction = New-Object Windows.Media.Animation.CubicEase
  $a
}
function Fade($el) { }
function Show-Page($i) {
  foreach ($k in 0..7) { $ui["P$k"].Visibility = 'Hidden' }
  if ($i -eq 1) { Find-Quests }
  if ($i -eq 2) { Show-Craft }
  if ($i -eq 7) { Show-Bestiary }
  $p = $ui["P$i"]; $p.Visibility = 'Visible'; Fade $p
  if ($i -eq 0 -and $script:stale) { $script:stale = $false; Fill-List; Show-Goal }
}
foreach ($k in 0..7) { $ui["N$k"].Tag = $k; $ui["N$k"].Add_Checked({ Show-Page $this.Tag }) }
$ui.Bar.Add_MouseLeftButtonDown({ $win.DragMove() })
$ui.Close.Add_Click({ $win.Close() })
$ui.Min.Add_Click({ $win.WindowState = 'Minimized' })
function Switch-Full { $win.WindowState = if ($win.WindowState -eq 'Maximized') { 'Normal' } else { 'Maximized' } }
$ui.Max.Add_Click({ Switch-Full })
$win.Add_PreviewKeyDown({ param($src, $e)
  if ($e.Key -eq 'F11' -or ($e.Key -eq 'Escape' -and $win.WindowState -eq 'Maximized')) { Switch-Full; $e.Handled = $true }
})

# Rod pictures: fetched from the Fisch wikis in the background, then kept on this PC
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
$picDir = Join-Path $dir 'img'
New-Item -ItemType Directory -Force $picDir | Out-Null
$pics = @{}; $thumbs = @{}
$wikis = 'https://fischipedia.org/api.php', 'https://fisch.fandom.com/api.php'
$script:job = $null
function Show-Pic($name) {
  $ui.Pic.Source = $pics[$name]
  $ui.Pic.Visibility = if ($pics[$name]) { 'Visible' } else { 'Collapsed' }
}
function Set-Pic($name, $path) {
  try {
    $b = New-Object Windows.Media.Imaging.BitmapImage
    $b.BeginInit(); $b.CacheOption = 'OnLoad'; $b.DecodePixelWidth = 280; $b.UriSource = New-Object Uri $path; $b.EndInit()
    $pics[$name] = $b
    if ($thumbs[$name]) { $thumbs[$name].Source = $b }
    if ($script:current -eq $name) { Show-Pic $name }
    return $true
  } catch { Remove-Item -LiteralPath $path -ErrorAction SilentlyContinue; return $false }
}
$queue = New-Object System.Collections.Queue
# Rods neither wiki had a picture for are left alone for a week
$missFile = Join-Path $picDir 'missing.json'
$missing = To-Table (Read-Settings $missFile)
$weekAgo = [DateTime]::UtcNow.AddDays(-7).Ticks
foreach ($r in $rods) {
  $path = Join-Path $picDir (($r.n -replace '[^\w]', '_') + '.png')
  if ((Test-Path -LiteralPath $path) -and (Set-Pic $r.n $path)) { continue }
  if ($missing[$r.n] -and [long]$missing[$r.n] -gt $weekAgo) { continue }
  $queue.Enqueue(@{ name = $r.n; path = $path; wiki = 0; none = 0 })
}
function Start-Web($url) {
  $wc = New-Object Net.WebClient
  $wc.Headers.Add('User-Agent', 'TideFisch rod checklist')
  $wc.DownloadDataTaskAsync([Uri]$url)
}
$fetch = New-Object Windows.Threading.DispatcherTimer
$fetch.Interval = [TimeSpan]::FromMilliseconds(150)
$fetch.Add_Tick({
  $j = $script:job
  if (-not $j) {
    if ($queue.Count -eq 0) { $fetch.Stop(); return }
    $j = $queue.Dequeue()
    $title = [Uri]::EscapeDataString($j.name.Replace([string][char]0x2019, "'"))
    $j.step = 'find'
    $j.task = Start-Web "$($wikis[$j.wiki])?action=query&format=json&redirects=1&prop=pageimages&piprop=thumbnail&pithumbsize=280&titles=$title"
    $script:job = $j; return
  }
  if (-not $j.task.IsCompleted) { return }
  $ok = $false
  if ($j.task.Status -eq 'RanToCompletion') {
    try {
      if ($j.step -eq 'find') {
        $json = [Text.Encoding]::UTF8.GetString($j.task.Result) | ConvertFrom-Json
        $url = @($json.query.pages.PSObject.Properties.Value)[0].thumbnail.source
        if ($url) {
          if ($url -match 'wikia') { $url += '&format=original' }
          $j.step = 'get'; $j.task = Start-Web $url; return
        }
        $j.none = $j.none + 1
      } else {
        [IO.File]::WriteAllBytes($j.path, $j.task.Result)
        $ok = Set-Pic $j.name $j.path
      }
    } catch {}
  }
  if (-not $ok -and $j.wiki -eq 0) { $j.wiki = 1; $queue.Enqueue($j) }
  elseif (-not $ok -and $j.none -eq 2) {
    # both wikis answered and had nothing (a lost connection does not count)
    $missing[$j.name] = [DateTime]::UtcNow.Ticks
    try { $missing | ConvertTo-Json | Set-Content -LiteralPath $missFile -Encoding UTF8 -ErrorAction Stop } catch {}
  }
  $script:job = $null
})

# Rods
function Show-Count {
  $i = $ui.Pick.SelectedIndex
  $set = @($rods | Where-Object { ($i -le 0 -and -not $_.end) -or ($i -gt 0 -and $_.g -eq $stages[$i - 1]) })
  $c = @($set | Where-Object { $own.Contains($_.n) }).Count
  $name = if ($i -le 0) { 'All stages' } else { $stages[$i - 1] }
  $sum = 0; $shady = 0; $mint = 0; $robux = 0; $other = 0
  foreach ($r in ($set | Where-Object { -not $own.Contains($_.n) })) {
    if (Test-Gone $r) { continue }
    $price = Get-Price $r
    if ($r.h -match 'admin event') { $other++ }
    elseif ($price -gt 0) { $sum += $price }
    elseif ($null -ne (Get-Shady $r)) { $shady += Get-Shady $r }
    elseif ($r.h -match '([\d,]+) Peppermints') { $mint += [long]($matches[1] -replace ',') }
    elseif ($r.h -match '([\d,]+) Robux(?! if)') { $robux += [long]($matches[1] -replace ',') }
    else { $other++ }
  }
  $left = @("$($sum.ToString('N0'))C$")
  if ($shady) { $left += "$($shady.ToString('N0')) S$" }
  if ($mint) { $left += "$($mint.ToString('N0')) Peppermints" }
  if ($robux) { $left += "$($robux.ToString('N0')) Robux" }
  $ui.Count.Text = "Owned $c / $($set.Count) ($([math]::Floor(100 * $c / [math]::Max(1, $set.Count)))%)  |  Left: $($left -join ' + ')"
  $extra = if ($shady) { " Buying the S$ with C$ would cost $(($shady * 100000).ToString('N0'))C$ (100,000C$ = 1 S$)." } else { '' }
  $ui.Count.ToolTip = "$($name): listed prices of unticked rods.$extra $other have no fixed price (free, quests, crafts, admin events, Random Rod and the like)."
  $ui.Prog.Maximum = $set.Count; $ui.Prog.Value = $c
}
function Get-Price($r) {
  # a price range (Random Rod) is not a price
  if ($r.h -match '[\d,]+[\u2013\-][\d,]+C\$') { return $null }
  if ($r.h -match '([\d,]+)C\$') { return [long]($matches[1] -replace ',') }
  if ($r.h -match '\bfree\b(?! when)|Free when you join') { return [long]0 }
  $null
}
function Get-Shady($r) { if ($r.h -match '([\d,]+) S\$') { [long]($matches[1] -replace ',') } }
function Get-Level($r) { if ($r.h -match '\bLv ([\d,]+)') { [int]($matches[1] -replace ',') } else { 0 } }
function Read-Amount($text) {
  if (([string]$text -replace '[,\s$]') -match '^(\d{1,12}(?:\.\d+)?)([kmb]?)c?$') {
    $mult = switch ($matches[2]) { 'k' { 1e3 } 'm' { 1e6 } 'b' { 1e9 } default { 1 } }
    return [long]([double]::Parse($matches[1], [Globalization.CultureInfo]::InvariantCulture) * $mult)
  }
  $null
}
function Test-Afford($r) {
  if ($r.h -match 'admin event' -or (Test-Gone $r)) { return $false }
  $price = Get-Price $r; $cost = Get-Shady $r
  if ($null -eq $price -and $null -eq $cost) { return $false }
  $money = Read-Amount $S.money; $level = Read-Amount $S.level; $have = Read-Amount $S.shady
  if ($null -ne $price -and $null -ne $money -and $price -gt $money) { return $false }
  if ($null -ne $cost -and $null -ne $have -and $cost -gt $have) { return $false }
  if ($null -ne $level -and (Get-Level $r) -gt $level) { return $false }
  $true
}
function Sort-Rods($list, $mode) {
  if ($mode -le 0) { return $list }
  $i = 0
  $keyed = foreach ($r in $list) {
    $price = Get-Price $r; $lv = Get-Level $r
    $key = switch ($mode) {
      1 { if ($null -eq $price) { [long]::MaxValue } else { $price } }
      2 { if ($null -eq $price) { [long]::MaxValue } else { -$price } }
      3 { if ($lv) { $lv } else { [long]::MaxValue } }
      4 { if ($lv) { -$lv } else { [long]::MaxValue } }
      default { $r.n }
    }
    [pscustomobject]@{ r = $r; key = $key; i = $i++ }
  }
  $keyed | Sort-Object key, i | ForEach-Object { $_.r }
}
function Show-Timer {
  Show-Mint
  $next = @($rods | Where-Object { $_.end -and -not (Test-Gone $_) } | Sort-Object end | Select-Object -First 1)
  if (-not $next) { $ui.Timer.Visibility = 'Collapsed'; $ui.Leaving.Visibility = 'Collapsed'; $ui.Leaving.IsChecked = $false; return }
  $end = $next[0].end
  $left = $end - [DateTime]::UtcNow
  $gap = @($rods | Where-Object { $_.end -eq $end -and -not $own.Contains($_.n) }).Count
  $ui.Timer.Text = "Limited rods leave in $($left.Days)d $($left.Hours)h $($left.Minutes)m  |  $gap missing"
}
function Show-Mint {
  $all = @($rods | Where-Object { $_.h -match '[\d,]+ Peppermints' -and -not (Test-Gone $_) })
  if (-not $all) { $ui.MintRow.Visibility = 'Collapsed'; return }
  $want = @($all | Where-Object { -not $own.Contains($_.n) })
  if (-not $want) { $ui.MintPlan.Text = 'You own every Peppermint rod.'; return }
  $total = 0
  foreach ($r in $want) { if ($r.h -match '([\d,]+) Peppermints') { $total += [long]($matches[1] -replace ',') } }
  $have = Read-Amount $S.mint
  if ($null -eq $have) { $have = 0 }
  $short = [math]::Max(0, $total - $have)
  $text = "$($total.ToString('N0')) needed for $($want.Count) rod(s)"
  if (-not $short) { $ui.MintPlan.Text = "$text. You have enough."; return }
  $end = ($want | Sort-Object end | Select-Object -Last 1).end
  $days = [math]::Max(1, [math]::Ceiling(($end - [DateTime]::UtcNow).TotalDays))
  $ui.MintPlan.Text = "$text, $($short.ToString('N0')) to go: about $([math]::Ceiling($short / $days).ToString('N0')) a day for $days day(s)."
}
function Show-Actions($r) {
  $script:shown = Get-Spot $r
  $ui.CopyGps.Content = 'Copy GPS'
  $ui.CopyGps.Visibility = if ($script:shown.gps) { 'Visible' } else { 'Collapsed' }
  $ui.ShowQuest.Visibility = if ($quests[$r.n]) { 'Visible' } else { 'Collapsed' }
}
$ui.CopyGps.Add_Click({
  try { [Windows.Clipboard]::SetText($script:shown.gps); $ui.CopyGps.Content = 'Copied' } catch { Say "Could not copy. GPS: $($script:shown.gps)" }
})
$ui.ShowQuest.Add_Click({
  $e = $quests[$script:current]
  if (-not $e) { return }
  $ui.QSearch.Text = ''; $ui.QHide.IsChecked = $false
  $ui.N1.IsChecked = $true
  Find-Quests
  $e.IsExpanded = $true
  $script:jump = $e
  # wait for the page to be laid out before scrolling to it
  [void]$win.Dispatcher.BeginInvoke([Windows.Threading.DispatcherPriority]::Background, [Action]{ $script:jump.BringIntoView() })
})
$rows = @{}
function Get-Row($r) {
  if ($rows[$r.n]) { return $rows[$r.n] }
  $box = New-Object Windows.Controls.CheckBox -Property @{ Tag = $r; Margin = '4'; VerticalAlignment = 'Center' }
  $box.SetResourceReference([Windows.Controls.Control]::ForegroundProperty, 'Ink')
  $box.Add_Click({
    $r = $this.Tag; $script:current = $r.n; Show-Pic $r.n
    if ($this.IsChecked) { [void]$own.Add($r.n) } else { [void]$own.Remove($r.n) }
    $ui.Info.Text = Get-Guide $r; Show-Actions $r; Fade $ui.Info; Save; Show-Count; Show-Goal; Show-Timer; if ($ui.Hide.IsChecked -or $ui.Leaving.IsChecked -or $ui.Afford.IsChecked) { Fill-List }
  })
  $line = New-Object Windows.Controls.StackPanel -Property @{ Orientation = 'Horizontal' }
  $thumb = New-Object Windows.Controls.Image -Property @{ Width = 36; Height = 36; Margin = '0,0,6,0'; Source = $pics[$r.n] }
  $thumbs[$r.n] = $thumb
  [Windows.Media.RenderOptions]::SetBitmapScalingMode($thumb, 'LowQuality')
  [void]$line.Children.Add($thumb); [void]$line.Children.Add($box)
  $item = New-Object Windows.Controls.ListBoxItem -Property @{ Content = $line; Tag = $r }
  $item.Add_Selected({ $script:current = $this.Tag.n; Show-Pic $this.Tag.n; $ui.Info.Text = Get-Guide $this.Tag; Show-Actions $this.Tag; Fade $ui.Info })
  $rows[$r.n] = @{ item = $item; box = $box }
  $rows[$r.n]
}
function Fill-List {
  $ui.List.SelectedIndex = -1
  $ui.List.Items.Clear()
  $q = $ui.Search.Text.Replace("'", [string][char]0x2019)
  $show = @(foreach ($r in $rods) {
    if ($ui.Pick.SelectedIndex -gt 0 -and $r.g -ne $stages[$ui.Pick.SelectedIndex - 1]) { continue }
    if ($ui.Pick.SelectedIndex -le 0 -and $r.end -and -not $ui.Leaving.IsChecked) { continue }
    if ($ui.Hide.IsChecked -and $own.Contains($r.n)) { continue }
    if ($ui.Leaving.IsChecked -and (-not $r.end -or (Test-Gone $r) -or $own.Contains($r.n))) { continue }
    if ($ui.Afford.IsChecked -and ($own.Contains($r.n) -or -not (Test-Afford $r))) { continue }
    if ("$($r.n) $($r.h)".IndexOf($q, [StringComparison]::OrdinalIgnoreCase) -lt 0) { continue }
    $r
  })
  foreach ($r in @(Sort-Rods $show $ui.Sort.SelectedIndex)) {
    $row = Get-Row $r
    $row.box.IsChecked = $own.Contains($r.n)
    $row.box.Content = if (-not $r.end) { $r.n } elseif (Test-Gone $r) { "$($r.n)  (left the game)" } else { "$($r.n)  (leaves $(Get-Leave $r.end))" }
    [void]$ui.List.Items.Add($row.item)
  }
  if (-not $ui.List.Items.Count) { [void]$ui.List.Items.Add((New-Object Windows.Controls.ListBoxItem -Property @{ Content = 'No rods match these filters.'; IsEnabled = $false })) }
  Show-Count; Show-Timer
}
function Show-Goal {
  $r = $rods | Where-Object { $_.n -eq $S.goal } | Select-Object -First 1
  $ui.Goal.ToolTip = if ($r) { "$($r.n) - $(Show-When $r.h)" } else { $null }
  $ui.Goal.Text = if (-not $r) { 'Goal: none pinned' } elseif ($own.Contains($r.n)) { "Goal reached: $($r.n)" } else { "Goal: $($r.n) - $(Show-When $r.h)" }
}
$ui.SetGoal.Add_Click({ if ($script:current) { $S.goal = $script:current; Save; Show-Goal } else { Say 'Click a rod in the list first.' } })
$ui.ClearGoal.Add_Click({ $S.goal = ''; Save; Show-Goal })
$stages = @($rods.g | Select-Object -Unique)
[void]$ui.Pick.Items.Add("All stages ($(@($rods | Where-Object { -not $_.end }).Count))")
foreach ($g in $stages) { [void]$ui.Pick.Items.Add("$g ($(@($rods | Where-Object { $_.g -eq $g }).Count))") }
$ui.Pick.SelectedIndex = 0
$later = New-Object Windows.Threading.DispatcherTimer
$later.Interval = [TimeSpan]::FromMilliseconds(150)
$later.Add_Tick({ $later.Stop(); Fill-List })
function Request-List { $later.Stop(); $later.Start() }
$ui.Search.Add_TextChanged({ Request-List })
$ui.Pick.Add_SelectionChanged({ Fill-List; Fade $ui.List })
$ui.Hide.Add_Click({ Fill-List })
foreach ($o in 'Default order', 'Price: low to high', 'Price: high to low', 'Level: low to high', 'Level: high to low', 'Name: A to Z') { [void]$ui.Sort.Items.Add($o) }
$ui.Sort.SelectedIndex = [int]$S.sort
$ui.Money.Text = [string]$S.money; $ui.Level.Text = [string]$S.level; $ui.Shady.Text = [string]$S.shady; $ui.Mint.Text = [string]$S.mint
$ui.Mint.Add_TextChanged({ $S.mint = $ui.Mint.Text; Save; Show-Mint })
$ui.Leaving.Add_Click({ Fill-List })
$ui.Afford.Add_Click({ Fill-List })
$ui.Sort.Add_SelectionChanged({ $S.sort = $ui.Sort.SelectedIndex; Save; Fill-List })
$ui.Money.Add_TextChanged({ $S.money = $ui.Money.Text; Save; if ($ui.Afford.IsChecked) { Request-List } })
$ui.Shady.Add_TextChanged({ $S.shady = $ui.Shady.Text; Save; if ($ui.Afford.IsChecked) { Request-List } })
$ui.Level.Add_TextChanged({ $S.level = $ui.Level.Text; Save; if ($ui.Afford.IsChecked) { Request-List } })
$tick = New-Object Windows.Threading.DispatcherTimer
$tick.Interval = [TimeSpan]::FromSeconds(30)
$tick.Add_Tick({ Show-Timer })
$tick.Start()

# Quests
$qrods = @($rods | Where-Object { $need[$_.n] -or $_.h -match 'quest|trials|riddles' })
function Add-Line($panel, $text) {
  [void]$panel.Children.Add((New-Object Windows.Controls.TextBlock -Property @{ Text = $text; TextWrapping = 'Wrap'; Margin = '0,2' }))
}
$quests = @{}
function Update-Header($e) {
  $t = $e.Tag
  if (-not $t.total) { $e.Header = $t.n; return }
  $got = 0
  for ($i = 0; $i -lt $t.total; $i++) { if ($done.Contains("$($t.n)|$i")) { $got++ } }
  $e.Header = "$($t.n)  ($got/$($t.total))"
}
function Fill-Quests {
  $ui.QList.Children.Clear()
  $quests.Clear()
  foreach ($r in $qrods) {
    $panel = New-Object Windows.Controls.StackPanel
    Add-Line $panel "Where: $(Show-When $r.h)"
    if (-not $need[$r.n]) { Add-Line $panel 'Exact requirements not confirmed yet. Check the quest panel in game.' }
    $i = 0
    foreach ($line in @($need[$r.n] -split "`r`n" | Where-Object { $_ })) {
      if ($line -notmatch '^\d+\)') { Add-Line $panel $line; continue }
      $key = "$($r.n)|$i"; $i++
      $text = New-Object Windows.Controls.TextBlock -Property @{ Text = $line; TextWrapping = 'Wrap' }
      $box = New-Object Windows.Controls.CheckBox -Property @{ Content = $text; Tag = $key; IsChecked = $done.Contains($key); Margin = '0,3' }
      $box.Add_Click({
        if ($this.IsChecked) { [void]$done.Add($this.Tag) } else { [void]$done.Remove($this.Tag) }
        Update-Header $quests[$this.Tag.Substring(0, $this.Tag.LastIndexOf('|'))]; Save
      })
      [void]$panel.Children.Add($box)
    }
    $e = New-Object Windows.Controls.Expander -Property @{ Content = $panel; Tag = @{ n = $r.n; total = $i } }
    Update-Header $e
    $quests[$r.n] = $e
    [void]$ui.QList.Children.Add($e)
  }
}
function Find-Quests {
  $q = $ui.QSearch.Text.Replace("'", [string][char]0x2019)
  foreach ($e in $ui.QList.Children) {
    $hide = ($ui.QHide.IsChecked -and $own.Contains($e.Tag.n)) -or $e.Tag.n.IndexOf($q, [StringComparison]::OrdinalIgnoreCase) -lt 0
    $e.Visibility = if ($hide) { 'Collapsed' } else { 'Visible' }
  }
}
$ui.QSearch.Add_TextChanged({ Find-Quests })
$ui.QHide.Add_Click({ Find-Quests })
Fill-Quests

# Crafting shopping list
$crafts = @($rods | Where-Object { $_.h -match '^Craft: ' })
$craftBoxes = @{}
function Get-Recipe($r) {
  $parts = ($r.h -replace '^Craft: ') -split ' \u00B7 '
  if ($parts[0] -match 'materials, incl\. (.+)$') { return @{ items = @($matches[1]); partial = $true } }
  @{ items = @($parts[0] -split ', ' | ForEach-Object { $_ -replace ' from .+$' }); partial = $false }
}
function New-Text($text, $size = 14, $bold = $false, $color = 'Ink') {
  $t = New-Object Windows.Controls.TextBlock -Property @{ Text = $text; FontSize = $size; TextWrapping = 'Wrap' }
  if ($bold) { $t.FontWeight = 'Bold' }
  $t.SetResourceReference([Windows.Controls.TextBlock]::ForegroundProperty, $color)
  $t
}
function New-Chip($text) {
  $c = New-Object Windows.Controls.Border -Property @{ CornerRadius = '8'; Padding = '8,3'; Margin = '0,4,4,0'; BorderThickness = '1'; Child = (New-Text $text 12) }
  $c.SetResourceReference([Windows.Controls.Border]::BorderBrushProperty, 'Accent')
  $c
}
function Show-Craft {
  foreach ($r in $crafts) { $craftBoxes[$r.n].Opacity = if ($own.Contains($r.n)) { 0.45 } else { 1 } }
  $want = @($crafts | Where-Object { $pick.Contains($_.n) -and -not $own.Contains($_.n) })
  $ui.CSum.Children.Clear()
  $script:list = ''
  if (-not $want) { [void]$ui.CSum.Children.Add((New-Text 'Pick rod cards on the left to build a shopping list. Faded cards are rods you own.')); return }
  $sum = @{}; $money = 0; $level = 0; $partial = @()
  foreach ($r in $want) {
    $recipe = Get-Recipe $r
    foreach ($item in $recipe.items) {
      $count = 1; $name = $item
      if ($item -match '^(\d+) (.+)$') { $count = [int]$matches[1]; $name = $matches[2] }
      $sum[$name] = $count + $sum[$name]
    }
    if ($recipe.partial) { $partial += $r.n }
    $money += [long](Get-Price $r)
    $level = [math]::Max($level, (Get-Level $r))
  }
  [void]$ui.CSum.Children.Add((New-Text "Shopping list ($($want.Count) rods)" 20 $true 'Accent'))
  [void]$ui.CSum.Children.Add((New-Text "$($money.ToString('N0'))C$  |  highest level $level" 14 $true))
  $lines = foreach ($name in ($sum.Keys | Sort-Object)) {
    [void]$ui.CSum.Children.Add((New-Chip "$($sum[$name]) x $name"))
    "$($sum[$name]) x $name"
  }
  if ($partial) { [void]$ui.CSum.Children.Add((New-Text "Partial recipe, check in game: $($partial -join ', ')" 12)) }
  $script:list = $lines -join "`r`n"
}
foreach ($r in $crafts) {
  $body = New-Object Windows.Controls.StackPanel
  [void]$body.Children.Add((New-Text $r.n 16 $true))
  $chips = New-Object Windows.Controls.WrapPanel
  foreach ($item in (Get-Recipe $r).items) { [void]$chips.Children.Add((New-Chip $item)) }
  [void]$body.Children.Add($chips)
  $cost = ($r.h -split ' \u00B7 ', 2)[1]
  if ($cost) { [void]$body.Children.Add((New-Text $cost 12 $true 'Accent')) }
  $box = New-Object Windows.Controls.CheckBox -Property @{ Content = $body; Tag = $r.n; IsChecked = $pick.Contains($r.n); Style = $win.FindResource('CraftCard') }
  $box.Add_Click({ if ($this.IsChecked) { [void]$pick.Add($this.Tag) } else { [void]$pick.Remove($this.Tag) }; Save; Show-Craft })
  $craftBoxes[$r.n] = $box
  [void]$ui.CList.Children.Add($box)
}
$ui.CSearch.Add_TextChanged({
  $q = $ui.CSearch.Text.Replace("'", [string][char]0x2019)
  foreach ($r in $crafts) { $craftBoxes[$r.n].Visibility = if ("$($r.n) $($r.h)".IndexOf($q, [StringComparison]::OrdinalIgnoreCase) -ge 0) { 'Visible' } else { 'Collapsed' } }
})
$ui.CCopy.Add_Click({ if ($script:list) { try { [Windows.Clipboard]::SetText($script:list) } catch {} } })

# Bestiary mode: cards are built once, in small batches, then only changed cards are redrawn
$cards = @{}; $heads = @{}; $shades = @{}
$cardQueue = New-Object Collections.Queue
function Get-Shade($name) {
  if (-not $shades[$name]) {
    # draw the dark silhouette once and keep it as a flat picture
    $mask = New-Object Windows.Media.ImageBrush $pics[$name]; $mask.Stretch = 'Uniform'
    $v = New-Object Windows.Media.DrawingVisual
    $dc = $v.RenderOpen()
    $dc.PushOpacityMask($mask)
    $dc.DrawRectangle((Brush '#FF05020A'), $null, (New-Object Windows.Rect 0, 0, 96, 96))
    $dc.Pop(); $dc.Close()
    $b = New-Object Windows.Media.Imaging.RenderTargetBitmap 96, 96, 96, 96, ([Windows.Media.PixelFormats]::Pbgra32)
    $b.Render($v); $b.Freeze()
    $shades[$name] = $b
  }
  $shades[$name]
}
function Set-Card($c) {
  $n = $c.card.Tag.n
  $has = $own.Contains($n)
  $state = "$has|$([bool]$pics[$n])"
  if ($c.state -eq $state) { return }
  $c.state = $state
  $c.img.Source = if (-not $pics[$n]) { $null } elseif ($has) { $pics[$n] } else { Get-Shade $n }
  $c.mark.Visibility = if ($pics[$n]) { 'Collapsed' } else { 'Visible' }
  $c.label.Text = if ($has) { $n } else { '???' }
  $c.card.SetResourceReference([Windows.Controls.Border]::BorderBrushProperty, $(if ($has) { 'Accent' } else { 'Hover' }))
}
function Show-Counts {
  $have = @($rods | Where-Object { $own.Contains($_.n) }).Count
  $ui.BProg.Maximum = $rods.Count; $ui.BProg.Value = $have
  $ui.BCount.Text = "Rod Bestiary: $have / $($rods.Count) ($([math]::Floor(100 * $have / $rods.Count))%)"
  foreach ($g in $stages) {
    $group = @($rods | Where-Object { $_.g -eq $g })
    $heads[$g].Text = "$g  $(@($group | Where-Object { $own.Contains($_.n) }).Count)/$($group.Count)"
  }
}
function New-Card($r) {
  $art = New-Object Windows.Controls.Grid -Property @{ Width = 96; Height = 96 }
  $img = New-Object Windows.Controls.Image
  $mark = New-Text '?' 48 $true 'Hover'; $mark.HorizontalAlignment = 'Center'; $mark.VerticalAlignment = 'Center'
  [void]$art.Children.Add($img); [void]$art.Children.Add($mark)
  $label = New-Text '' 12 $true; $label.TextAlignment = 'Center'
  $body = New-Object Windows.Controls.StackPanel
  [void]$body.Children.Add($art); [void]$body.Children.Add($label)
  $card = New-Object Windows.Controls.Border -Property @{ Width = 130; Height = 150; Margin = '0,0,8,8'; Padding = '6'; CornerRadius = '14'; BorderThickness = '2'; Child = $body; Tag = $r; Cursor = 'Hand'; ToolTip = "$($r.n)`n$(Show-When $r.h)" }
  $card.SetResourceReference([Windows.Controls.Border]::BackgroundProperty, 'Card')
  $card.Add_MouseLeftButtonUp({
    $n = $this.Tag.n
    if (-not $own.Remove($n)) { [void]$own.Add($n) }
    Set-Card $cards[$n]; Show-Counts; Save
    $script:stale = $true
  })
  $card.Add_MouseRightButtonUp({
    $ui.Search.Text = $this.Tag.n; $ui.Pick.SelectedIndex = if ($this.Tag.end) { [array]::IndexOf($stages, $this.Tag.g) + 1 } else { 0 }; $ui.Hide.IsChecked = $false; $ui.Leaving.IsChecked = $false; $ui.Afford.IsChecked = $false
    $script:stale = $true; $ui.N0.IsChecked = $true
  })
  @{ card = $card; img = $img; mark = $mark; label = $label; state = '' }
}
$builder = New-Object Windows.Threading.DispatcherTimer([Windows.Threading.DispatcherPriority]::Background)
$builder.Interval = [TimeSpan]::FromMilliseconds(1)
$builder.Add_Tick({
  for ($i = 0; $i -lt 8 -and $cardQueue.Count; $i++) {
    $job = $cardQueue.Dequeue()
    $c = New-Card $job.rod
    $cards[$job.rod.n] = $c
    Set-Card $c
    [void]$job.panel.Children.Add($c.card)
  }
  if (-not $cardQueue.Count) { $builder.Stop() }
})
function Show-Bestiary {
  if ($script:mode -ne 'Rods') { Show-Fish; return }
  if (-not $heads.Count) {
    foreach ($g in $stages) {
      $heads[$g] = New-Text $g 18 $true 'Accent'
      $wrap = New-Object Windows.Controls.WrapPanel -Property @{ Margin = '0,6,0,12' }
      [void]$ui.BList.Children.Add($heads[$g]); [void]$ui.BList.Children.Add($wrap)
      foreach ($r in @($rods | Where-Object { $_.g -eq $g })) { $cardQueue.Enqueue(@{ rod = $r; panel = $wrap }) }
    }
    $builder.Start()
  }
  foreach ($c in $cards.Values) { Set-Card $c }
  Show-Counts
}

# Fish and area checklists
$fishFile = Join-Path $dir 'fish.txt'
$fish = @{}
# limited-time areas to leave out: add a name here (between | marks) if one slips through
$skipAreas = 'Santa|Snowfall Village|Gingerbread|Merrylight|Fischmas|FischFright|Halloween|Cults? Curse|FischFest|Fischgiving|Easter|Valentine|Valentides|Anniversary|Shamrock|Patriotic|New Years|Admin-Exclusive|Lunar New Year|LEGO|Event|Limited|^[\u2014\-]?$'
function Add-Fish($name, $where) {
  if (-not $name -or -not $where) { return }
  $name = $name.Replace("'", [string][char]0x2019)
  $where = (@($where.Replace("'", [string][char]0x2019) -split ',' | Where-Object { $_.Trim() -notmatch $skipAreas }) -join ',')
  if (-not $where.Trim(', ')) { return }
  if (-not $fish[$name]) { $fish[$name] = New-Object 'System.Collections.Generic.SortedSet[string]' }
  foreach ($a in ($where -split ',')) { if ($a.Trim()) { [void]$fish[$name].Add($a.Trim()) } }
}
foreach ($line in (@'
Abadhah Chromis|Outer Deep
Abaia|Skycrest
Abyss Dart|Second Sea
Abyss Flicker|Second Sea
Abyss Snapper|Atlantean Storm
Abyssacuda|Vertigo
Abyssal Bearded Seadevil|Abyssal Zenith
Abyssal Devourer|Kraken Lair
Abyssal Goliath|Poseidon Temple
Abyssal Grenadier|Cultist Lair
Abyssal King|Kraken Lair
Abyssal Skate|Gloomy Crevice
Abyssborn Monstrosity|Cursed Isle
Acanthodii|Ancient Isle
Adumbral Shark|Enchanted Crevice
Aegisbreaker Ray|Olympian Fissure
Aetherfin|Roslit Bay
African Butterflyfish|Skycrest
Akkorokamui|Ocean
Algae Lurker|Second Sea
Alligator|Mushgrove Swamp
Alligator Gar|Roslit Bay
Altarfin Grouper|Enchanted Crevice
Amberjack|Ocean
Amberleaf Carp|Everturn Forest
Amblypterus|Ancient Archives
Amethyst|Ancient Isle
Ancestral Abaia|Skycrest
Ancestral Pliosaur|Collapsed Ruins
Anchor|Tidefall
Ancient Algae|Regionless
Ancient Coelacanth|Drylands
Ancient Depth Serpent|The Depths
Ancient Eel|The Depths
Ancient Fragment|Ancient Isle
Ancient Goldwraith|Crowned Ruins
Ancient Hammerhead Shark|Ocean
Ancient Kraken|Kraken Lair
Ancient Lobster|Regionless
Ancient Megalodon|Ancient Isle
Ancient Orca|Ocean
Ancient Serpent Skull|Archeological Site
Ancient Serpent Spine|Archeological Site
Ancient Wood|Sunstone Island
Angelfish|Roslit Bay
Anglerfish|Ocean
Anglers Lantern|Abyssal Zenith
Anomalocaris|Ancient Isle
Antarctic Icefish|Boreal Pines
Antarctic Whitefish|Astral Observatory
Apex Leviathan|Second Sea
Aphrodite Anthias|Skycrest
Aquatic Tackle Box|Outer Deep
Arapaima|Roslit Bay
Arbiter Snailfish|Lower Deep
Arcflash Koi|Zeus's Thunder of Chaos
Arctic Char|Snowcap Island
Argosgeorgiae Snailfish|Gloomy Crevice
Armorhead|Crowned Ruins
Ash-Cloud Angelfish|Obsidian Trench
Ashclaw|Roslit Volcano
Ashcloud Archerfish|Ashfall
Ashen Gem|Scoria Reach
Ashscale Minnow|Second Sea
Atlantean Alchemist|Sunken Depths
Atlantean Guardian|Sunken Depths
Atlantic Dragonfish|Lower Deep
Atlantic Goliath Grouper|Coral Bastion
Atlantic Halosaur|Collapsed Ruins
Atolla Jellyfish|Luminescent Cavern
Auric Angelfish|Apollo's Song of Light
Aurora Gar|Astral Observatory
Aurora Pearl|Roslit Bay
Aurora Trout|Cryogenic Canal
Awakened Omnithal|Sunken Reliquary
Axolotl|Roslit Bay
Azure Prowler|Second Sea
Azureback Haddock School|Second Sea
Baby Bloop Fish|Ocean
Baby Oakling|Everturn Forest
Baby Pond Emperor|Snowcap Island
Bait Crate|Regionless
Banana|Ancient Isle
Banana Eel|Skycrest
Banded Dragonfish|Outer Deep
Banded Snailfish|Lower Deep
Banditfish|Desolate Deep
Barbed Shark|Desolate Deep
Barracuda|Ocean
Barracuda's Spine|Archeological Site
Barreleye Fish|The Depths
Basalt Behemoth|Obsidian Trench
Basalt Pike|Second Sea
Battlescarred Serpent|Atlantean Storm
Beamtail Koi|Apollo's Song of Light
Bearded Toadfish|Second Sea
Bee|Nectar Den
Beluga|Ocean
Bigeye Houndshark|Collapsed Ruins
Bigeye Trevally|Coral Bastion
Bigfin Squid|Lower Deep
Bigspine Spookfish|Lower Deep
Birgeria|Ancient Archives
Black Dragon Fish|The Depths
Black Ghost Knifefish|Lost Jungle
Black Grouper|Second Sea
Black Scabbardfish|Collapsed Ruins
Black Snoek|Crowned Ruins
Black Swallower|Second Sea
Black Veil Ray|Crypt
Black-mouth Beardfish|Lower Deep
Blackcap Basslet|Skycrest
Blackfin Barracuda|Collapsed Ruins
Blackfin Icefish|Collapsed Ruins
Blackfish|Snowcap Island
Blackmouth Catshark|Crowned Ruins
Blackspot Tuskfish|Crowned Ruins
Bladeback Perch|Bellona's Frenzy of War
Blazebelly|Second Sea
Blight Idol|Toxic Grove
Blight Pufferfish|Toxic Grove
Blind Swamp Eel|Cultist Lair
Blisterback Blenny|Volcanic Vents
Blistered Eel|Ashfall
Blobfish|Ocean
Blobfish School|Second Sea
Bloodfang Barracuda|Bellona's Frenzy of War
Bloomback Turtle|Living Garden
Bloomfin Trout|Everturn Forest
Bloomtail|Second Sea
Bloop Cosmetic Crate|Regionless
Bloop Fish|Ocean
Blue Energy Crystal|Regionless
Blue Foamtail|Second Sea
Blue Galapagos Octopus|Desolate Deep
Blue Langanose|Blue Moon
Blue Ribbon Eel|Luminescent Cavern
Blue Sea Slug|Luminescent Cavern
Blue Tang|Roslit Bay
Blue Whale|Ocean
Bluefin Tuna|Ocean
Bluefin Tuna School|Second Sea
Bluefish|Keepers Altar
Bluehead Wrasse|Second Sea
Boarfish|Second Sea
Bog Lantern Goby|Blue Moon
Bogscale|Second Sea
Bone Lanternfish|Crypt
Bone-Plate Dace|Drylands
Boots|Ocean
Boreal Man o' War|Astral Observatory
Borealis Snapper|Glacial Grotto
Boulder|Keepers Altar
Bowfin|Mushgrove Swamp
Brackscale|Second Sea
Breaker Moth|Second Sea
Brimstone Angler|Second Sea
Brine Phantom|Brine Pool
Brine Shrimp|Brine Pool
Brine Sovereign|Brine Pool
Bronze Corydoras|Lost Jungle
Brook Trout|Frozen Furnace
Brown Trout|Frozen Furnace
Buccaneer Barracuda|Forsaken Shores
Bull Shark|Ocean
Bumpy Snailfish|Tidefall
Burbot|Snowcap Island
Burnt Betta|Ashfall
Butterfly|Living Garden
Butterflyfish|Roslit Bay
Cabana Carp|Skycrest
Cactus-Feeder Barb|Drylands
Canary Seed|Living Garden
Canopy Tetra|Second Sea
Captain's Goldfish|Forsaken Shores
Capybass|Animals
Carbon Crate|Regionless
Carp|Moosewood
Carrot Eel|Carrot Garden
Carrot Minnow|Carrot Garden
Carrot Salmon|Carrot Garden
Carrot Shark|Carrot Garden
Carrot Snapper|Carrot Garden
Carrot Turtle|Carrot Garden
Cataclysm Carp|Moosewood
Catfish|Mushgrove Swamp
Cathulid|Cultist Lair
Cathulith|Cultist Lair
Caustic Starwyrm|Brine Pool
Cave Angel Fish|Cultist Lair
Celestial Koi|Sunken Depths
Channel Catfish|Frozen Furnace
Chargeback Bass|Zeus's Thunder of Chaos
Charred Coelacanth|Volcanic Vents
Charybdis|Ocean
Chasm Leech|Cursed Isle
Chillback Whitefish|Glacial Grotto
Chillfin Chimaera|Challenger's Deep
Chillfin Herring|Cryogenic Canal
Chillshadow Chub|Challenger's Deep
Chinfish|Sunstone Island
Chinook Salmon|Terrapin Island
Chlorophage|Toxic Grove
Chronos Deep Swimmer|Ethereal Abyss
Cinder Carp|Ashfall
Cinder Crystal|Scoria Reach
Cinder Dart|Second Sea
Cinder-Crust Gar|Obsidian Trench
Cindercoil Eel|Scoria Reach
Clam|Roslit Bay
Claw Gill|Archeological Site
Claypan Guppy|Drylands
Clout Carp|Streamer Hideout
Clownfish|Roslit Bay
Cluckfin|Animals
Coalfin Darter|Scoria Reach
Cobalt Angelfish|Castaway Cliffs
Cobia|Ancient Isle
Cockatoo Squid|Desolate Deep
Coconut Crabstle|Skycrest
Cod|Ocean
Coelacanth|Ocean
Coin Piranha|Treasure Island
Coin Squid|Treasure Island
Colossal Ancient Dragon|Crimson Cavern
Colossal Blue Dragon|Luminescent Cavern
Colossal Carp|Poseidon Temple
Colossal Ethereal Dragon|Luminescent Cavern
Colossal Flower|Living Garden
Colossal Saccopharynx|Abyssal Zenith
Colossal Squid|Ocean
Colossal Whale Shark|Ocean
Colossus Reef Titan|Coral Bastion
Comb Cluster|Nectar Den
Comb Jelly|Astral Observatory
Combscale Bass|Nectar Den
Common Crate|Regionless
Common Fangtooth|Lower Deep
Compact Disc|Regionless
Coney Grouper|Second Sea
Confetti Shark|Golden Tide
Conger Eel|Tidefall
Cookiecutter Shark|Ocean
Coral Emperor|Grand Reef
Coral Geode|Desolate Deep
Coral Guard|Grand Reef
Coralwing Guppy School|Second Sea
Cosmic Relic|Regionless
Countdown Perch|Golden Tide
Crab|Ocean
Crag-Crab|Scoria Reach
Cragscale|Second Sea
Crawling Angler|Cursed Isle
Crescent Fish|Astral Observatory
Crescent Madtom|Blue Moon
Crested Relic|Skycrest
Crestscale|Second Sea
Crevice Sturgeon|Enchanted Crevice
Crocokoi|Animals
Crown Bass|Ocean
Crowned Anglerfish|Abyssal Zenith
Crustal Colossus|Sunstone Island
Cryo Coelacanth|Challenger's Deep
Crystal Carp|Winter's Edge
Crystal Chorus|Sunken Depths
Crystal Corydoras|Calm Zone
Crystal Frilled Shark|Crystal Cove
Crystal Geode|Mineshaft
Crystal Lobster|Crystal Cove
Crystal Wrasse|Grand Reef
Crystallized Seadragon|Calm Zone
Currenttail Bass|Poseidon's Storm of Floods
Cursed Eel|Forsaken Shores
Cursed Thread|Second Sea
Cusk Eel|Sunken Reliquary
Cutlass Fish|Forsaken Shores
Cuttlefish|Astral Observatory
Cyan Seed|Living Garden
Cyclone Mako|Atlantean Storm
Cyclone Scorpionfish|Veil of the Forsaken
DJ Spinopus|Crystal Cove
Danionella Cerebrum|Skycrest
Dasyatis|Jurassic Island
Dawnflare Eel|Apollo's Song of Light
Deep Behemoth|Poseidon Temple
Deep Crownfish|Sunken Depths
Deep Emperor|Poseidon Temple
Deep Freeze Devilfish|Challenger's Deep
Deep One|Kraken Lair
Deep Pearl|Roslit Bay
Deep Sea Fragment|Ancient Isle
Deep Tackle Box|Outer Deep
Deep-sea Lizardfish|Outer Deep
Deeplight Footballfish|Abyssal Zenith
Deepwater Stingray|Sunken Reliquary
Delangle's Eelpout|Gloomy Crevice
Depth Drifter|Second Sea
Depth Lurker|Second Sea
Depth Octopus|The Depths
Devil Scorpionfish|Lower Deep
Diamond Daisy|Living Garden
Diamond Discus|Calm Zone
Dinoflagellates|Luminescent Cavern
Diplomystus|Jurassic Island
Diplurus|Ancient Archives
Divine Aberrant|Olympian Fissure
Doctorfish Tang|Second Sea
Dolphin|Ocean
Dreadfin|Ocean
Dreaming Aberration|Cursed Isle
Drift Claw|Second Sea
Driftfin|Second Sea
Drifting Gildfin|Second Sea
Dry Ice|Frozen Furnace
Duckfin Tuna|Animals
Dumbo Octopus|Roslit Bay
Dune Relic|Drylands
Dune-Stalker Eel|Drylands
Duneseat Crustacean|Drylands
Dunkleosteus|Ancient Isle
Duskbriar Gar|Everturn Forest
Duskwave Herring School|Second Sea
Dusky Blobfish|Atlantean Storm
Dustveil Ray|Drylands
Dwarf Pea Puffer|Skycrest
Dweller Catfish|Brine Pool
Earth Fragment|Ancient Isle
Echo Fisher|Ethereal Abyss
Echo Koi|Second Sea
Edestus|Jurassic Island
Eel|Moosewood
Eelpout|Boreal Pines
Elder Mossjaw|Lost Jungle
Eldritch Horror|Kraken Lair
Electric Blue Seahorse|Luminescent Cavern
Electric Eel|Lost Jungle
Ember Catfish|Ashfall
Ember Perch|Roslit Volcano
Ember Snapper|Roslit Volcano
Embertail Eel|Volcanic Vents
Emberwing|Second Sea
Emerald Elephantnose|Calm Zone
Emperor Angelfish|Coral Bastion
Emperor Jellyfish|Desolate Deep
Empyrean Relic|Skycrest
Empyrean Sunwhale|Apollo's Song of Light
Enchant Relic|Regionless
Escolar|Sunken Reliquary
Eternal Frostwhale|Golden Tide
Exalted Relic|Regionless
Experimental Salmon|The Takeover
Eye of Zero|Zero Pocket
Faceless Cusk|Gloomy Crevice
Fading Guppy|Hades' Underworld of Indefinite
Fairy Penguin|Astral Observatory
Fangborn Gar|Vertigo
Fangtooth|Second Sea
Fin Whale|Ocean
Firecrest|Second Sea
Fish Barrel|Regionless
Flamangler|Animals: Octophant
Floppy|Ancient Isle
Floraseer Sturgeon|Everturn Forest
Flounder|Moosewood
Flower Flounder|Living Garden
Flower Guardian|Living Garden
Flying Fish|Ocean
Flying Gurnard|Sunken Reliquary
Flying Pufferfish|Above The Clouds
Foamcrest Koi|Poseidon's Storm of Floods
Foamrunner|Second Sea
Fogstripe|Second Sea
Forbidden Plesiosaur|Tidefall
Formosa Seabass|Outer Deep
Forsaken Algae|Regionless
Fossil Fan|Archeological Site
Four Eyes Fish|Second Sea
Fourhorn Sculpin|Boreal Pines
French Grunt|Second Sea
Freshwater Pacu|Lost Jungle
Friend Fish|Regionless
Frigid Antlers|Overgrowth Caves
Frigid Crab|Overgrowth Caves
Frigid Mammoth Tusk|Frigid Cavern
Frigid Shrimp|Frigid Cavern
Frigid Taco|Frigid Cavern
Frilled Shark|The Depths
Frost Minnow|Cryogenic Canal
Frost Ray|Blue Moon
Frostbite Flounder|Glacial Grotto
Frostjaw Cod|Cryogenic Canal
Frostling Goby|Glacial Grotto
Frostwyrm|Boreal Pines
Frozen Fangfish|Winter's Edge
Frozen Glass|Astral Observatory
Frozen Leviathan|Challenger's Deep
Frozen Pike|Cryogenic Canal
Frozen Walnut|Overgrowth Caves
Fruity Abaia|Skycrest
Fulmina Serpent|Zeus's Thunder of Chaos
Furnace Leaper|Second Sea
Furred Salmon|Frozen Furnace
Furred Trout|Frozen Furnace
Gale Snapper|Second Sea
Galleon Goliath|Forsaken Shores
Garden Crab|Living Garden
Garra Andruzzii|Cultist Lair
Garra Typhlops|Cultist Lair
Gem Blobfish|Treasure Island
Gem Dolphin|Treasure Island
Gem Eel|Treasure Island
Gem Marlin|Treasure Island
Gemscale Mandarinfish|Treasure Island
Gemstone Whale Shark|Treasure Island
Geode Grouper|Calm Zone
Giant Grouper|Tidefall
Giant Lamprey|Jurassic Island
Giant Manta|Poseidon Temple
Giant Moray|Second Sea
Giant Seadevil|Abyssal Zenith
Gilded Pearl|Roslit Bay
Gillicus|Jurassic Island
Ginsu Shark|Ancient Isle
Glacial Bark Gar|Everturn Forest
Glacial Crab|Astral Observatory
Glacial Fragment|Snowburrow
Glacial Gulper|Challenger's Deep
Glacial Ice|Frozen Furnace
Glacial Squid|Boreal Pines
Glacial Sturgeon|Cryogenic Canal
Glaciaseer Sturgeon|Everturn Forest
Glacier Glowfish|Winter's Edge
Glacier Pike|Snowcap Island
Glacier Swordfish|Glacial Grotto
Glacierfish|Snowcap Island
Glade Lurker|Second Sea
Gladiator Eel|Bellona's Frenzy of War
Glass Diamond|Overgrowth Caves
Glassblue Herring|Enchanted Crevice
Glimmer Guppy|Second Sea
Globe Jellyfish|Brine Pool
Glowfin Skipper|Second Sea
Goblin Shark|The Depths
Gold Piece|Mineshaft
Goldband Butterflyfish|Treasure Island
Golden Dorado|Treasure Island
Golden Sea Pearl|Roslit Bay
Golden Seahorse|Forsaken Shores
Golden Smallmouth Bass|Terrapin Island
Golden Trout|Astral Observatory
Goldfin Octopus|Treasure Island
Goldfish|Moosewood
Goldwraith|Crowned Ruins
Goliath Siphonophore|Astral Observatory
Goliath Tigerfish|Lost Jungle
Gollum Snakehead|Cultist Lair
Gorgon Grouper|Veil of the Forsaken
Grand Reef Guardian|Grand Reef
Grandpa Horseshoe Crab|Desolate Deep
Grave Serpent|Hades' Underworld of Indefinite
Great Barracuda|Second Sea
Great Goldcursed Shark|Castaway Cliffs
Great Hammerhead Shark|Ocean
Great White Shark|Ocean
Greater Silver Hatchetfish|Outer Deep
Greater Weever|Crowned Ruins
Greater White Shark|Ocean
Green Energy Crystal|Regionless
Greenland Halibut|Boreal Pines
Grey Carp|Mushgrove Swamp
Gulf Toadfish|Second Sea
Gulper Eel|Tidefall
Gust Tail|Second Sea
Hagfish|Astral Observatory
Halibut|Ocean
Hallucigenia|Ancient Isle
Hammock Halibut|Skycrest
Handfish|Mushgrove Swamp
Harbinger Koi|Crypt
Hardened Glass|Astral Observatory
Harmonic Dove|Above The Clouds
Harvest Sunfish|Everturn Forest
Hawaiian Bobtail Squid|Luminescent Cavern
Hawaiian Shirt Shark|Skycrest
Hawaiian Ventralis Anthias|Skycrest
Heleobia|Astral Observatory
Helicoprion|Ancient Isle
Helios Ray|Sunken Depths
Helios Sunray|Apollo's Song of Light
Hellmaw Eel|Second Sea
Hexeye Snapper|Crypt
Hidden Filefish|Treasure Island
Hidden Pipefish|Castaway Cliffs
Him|Regionless
Hoarfrost Halibut|Challenger's Deep
Hoarfrost Pike|Everturn Forest
Hollow Flake Catfish|Winter's Edge
Hollow Pike|Hades' Underworld of Indefinite
Hollow Snapper|Second Sea
Hollowfin|Cursed Isle
Hollyscale Trout|Winter's Edge
Horizon Tetra|Second Sea
Hourglass Bass|Golden Tide
Humpback Whale|Ocean
Hyneria|Ancient Isle
Ice Anchovy|Overgrowth Caves
Ice Eel|Frigid Cavern
Ice Jellyfish|Frigid Cavern
Ice Octopus|Frigid Cavern
Icebeard Shark|Glacial Grotto
Iceberg Isopod|Challenger's Deep
Icebloom Koi|Everturn Forest
Icebreaker Haddock|Cryogenic Canal
Iced Perch|Cryogenic Canal
Icefang Barracuda|Glacial Grotto
Icelus Hypselopterus|Lower Deep
Icy Carp|Overgrowth Caves
Icy Daggerfish|Blue Moon
Icy Goldfish|Overgrowth Caves
Icy Salmon|Overgrowth Caves
Icy Tuna|Overgrowth Caves
Icy Walleye|Glacial Grotto
Idolfish|Second Sea
Igneous Pearl|Scoria Reach
Imprinted Relic|Regionless
Infant Giant Seadevil|Abyssal Zenith
Infernal Fragment|Scoria Reach
Infernal Halibut School|Second Sea
Infernal Iguanafish|Volcanic Vents
Infernal Isonade|Scoria Reach
Inferno Chaser|Second Sea
Inferno Wood|Roslit Volcano
Invincible Relic|Ancient Isle
Ion Pike|Zeus's Thunder of Chaos
Ironjaw Guppy|Bellona's Frenzy of War
Islandhopper Butterflyfish|Second Sea
Isonade|Vertigo
Jaco Eelpout|Lower Deep
Japanese Dragon Eel|Crimson Cavern
Japanese Linebelly Swallower|Outer Deep
John Dory|Sunken Reliquary
Jungle Phantom|Second Sea
Jurassic Helicoprion|Jurassic Island
Jurassic Mosasaurus|Jurassic Island
Keepers Guardian|Keepers Altar
Kerauno Wyrm|Zeus's Thunder of Chaos
Key of Oaths|Cultist Lair
Key of Whispers|Cultist Lair
King Crab|Boreal Pines
King Jellyfish|Ethereal Abyss
King Oyster|Terrapin Island
King's Crest Eel|Poseidon's Storm of Floods
Kitefin Shark|Luminescent Cavern
Kittyfish|Animals
Knifefish|Second Sea
Kokanee Salmon|Frozen Furnace
Krabbit|Animals
Kraken Koi|Veil of the Forsaken
Kraken's Herald|Kraken Lair
Lagoon Dart|Second Sea
Lagoon Lobster|Second Sea
Lake Whitefish|Boreal Pines
Langoustine|Regionless
Lantern Parasite|Toxic Grove
Lantern Snapper|Second Sea
Lapis Lazuli|Ancient Isle
Lapisjack|Keepers Altar
Lapisjaw Jack|Enchanted Crevice
Lava Bream|Second Sea
Lava Clam|Scoria Reach
Lava Lamprey|Ashfall
Leafscale Lemon Shark|Living Garden
Leedsichthys|Ancient Isle
Legionnaire Lamprey|Bellona's Frenzy of War
Leopard Shark|Astral Observatory
Lepidion|Lower Deep
Lepidotes|Ancient Archives
Leviathan|Cultist Lair
Leviathan Bass|Poseidon Temple
Lightning Pike|Zeus's Sanctuary
Lingcod|Snowcap Island
Lithodes Megacantha|Crimson Cavern
Living Seed|Living Garden
Livyatan|Ancient Isle
Lobster King|Second Sea
Long Pike|Ocean
Long-Barbel Snailfish|Gloomy Crevice
Longnose Chimaera|Collapsed Ruins
Longnose Lancetfish|Outer Deep
Longnose Spiny Eel|Gloomy Crevice
Longtail Bass|Sunstone Island
Lumen Bass|Apollo's Song of Light
Lumilotl|Desolate Deep
Lumin-Lure Lanternfish|Abyssal Zenith
Luminescent Minnow|The Depths
Luminous Hake|Lower Deep
Lumpclinger|Second Sea
Lunar Monkfish|Blue Moon
Lurking Crescent Pike|Blue Moon
Lusca|Ocean
Maelstorm Shark|Atlantean Storm
Mage Marlin|Ethereal Abyss
Magician Narwhal|Ocean
Magma Leviathan|Volcanic Vents
Magma Pike|Second Sea
Magma Tang|Roslit Volcano
Magma-Glass Marlin|Obsidian Trench
Magmatic Hermit Crab|Scoria Reach
Mahi Mahi|Sunstone Island
Mained Lionfish|Animals
Manatee|Terrapin Island
Mandarinfish|Castaway Cliffs
Manta Ray|Roslit Bay
Marble Maiden|Sunken Depths
Marrow Pike|Drylands
Marsh Gar|Mushgrove Swamp
Massive Marlin|Poseidon Temple
Mauve Pearl|Roslit Bay
Meg's Fang|Ancient Isle
Meg's Spine|Ancient Isle
Megalodon|Ancient Isle
Megamouth Shark|Ocean
Mero Goby|Outer Deep
Metal Strongbox|Tidefall
Midnight Axolotl|Desolate Deep
Minnowse|Animals
Mirage Fin|Drylands
Mirage Toadfish|Castaway Cliffs
Mire Krakenling|Toxic Grove
Moby|Ocean
Moenkhausia Pitanga|Skycrest
Molten Banshee|Roslit Volcano
Molten Minnow|Ashfall
Molten Moray|Volcanic Vents
Molten Ripple|Roslit Volcano
Molten Serpent|Scoria Reach
Moltenstripe|Second Sea
Monstrous Cusk|Gloomy Crevice
Moon Idol|Blue Moon
Moon Jellyfish|Astral Observatory
Moon Wood|Snowcap Island
Moonfish|Ocean
Moonridge Catfish|Blue Moon
Moonstone|Ancient Isle
Moonveil Salmon School|Second Sea
Moray Eel|Tidefall
Mosaic Swimmer|Ethereal Abyss
Mosasaurus|Ancient Isle
Mossjaw|Lost Jungle
Mossjaw Jaw|Jungle's Echo
Mossjaw Scapula|Jungle's Echo
Mossjaw Skull|Jungle's Echo
Mossjaw Spine|Jungle's Echo
Mossjaw Tail|Jungle's Echo
Mosslurker|Ocean
Motoro Stingray|Lost Jungle
Murkback Bass|Hades' Underworld of Indefinite
Murkdrifter|Second Sea
Murkfin|Second Sea
Murkslither|Cursed Isle
Mushgrove Algae|Regionless
Mushgrove Crab|Mushgrove Swamp
Musical Crab|Crystal Cove
Mustard|Ocean
Mutated Crystal Shrimp|Crystal Cove
Mutated Shark|The Depths
Mycotide Serpent|Toxic Grove
Myloplus Sauron|Skycrest
Mythic Fish|Ocean
Napoleonfish|Sunstone Island
Narwhal|Ocean
Nautilus|The Depths
Nebulous Comb Jelly|Astral Observatory
Nectar Koi|Living Garden
Nessie's Spine|Archeological Site
Net Wolffish|Treasure Island
Nevermoor Chunk|Frozen Furnace
Nkosi Pygmy Pipehorse|Outer Deep
Northern Pike|Astral Observatory
Northern Snakehead|Lost Jungle
Nurse Shark|Ocean
Oak Stripetail|Second Sea
Oakling|Everturn Forest
Oarfish|Ocean
Obsidian Fragment|Scoria Reach
Obsidian Gaveltooth|Obsidian Trench
Obsidian Koi|Second Sea
Obsidian Pearl|Scoria Reach
Obsidian Ray|Scoria Reach
Obsidian Salmon|Roslit Volcano
Obsidian Swordfish|Roslit Volcano
Obsidian-Plated Piranha|Volcanic Vents
Ocean Triggerfish|Second Sea
Octophant|Animals: Octophant
Oilfish|Sunken Reliquary
Olm|Terrapin Island
Olympian Devil|Olympian Fissure
Omnithal|Sunken Reliquary
Onychodus|Ancient Isle
Opah|Collapsed Ruins
Opal|Ancient Isle
Opalescent Catfish|Crystal Cove
Oracle's Eye|Ethereal Abyss
Orca|Ocean
Orcanda|Animals: Octophant
Orchid Anglerfish|Living Garden
Oreochima|Jurassic Island
Oscar Cichlid|Lost Jungle
Oyster|Ocean
Oyster Toadfish|Second Sea
Ozark Cavefish|Cultist Lair
Pacific Blackdragon|Outer Deep
Pacific Flatnose|Gloomy Crevice
Pacific Footballfish|Lower Deep
Pacific Hatchetfish|Outer Deep
Pacific Longnose Chimaera|Lower Deep
Pacific Sleeper Shark|Gloomy Crevice
Palaeoniscum|Ancient Archives
Pale Crevice Tang|Enchanted Crevice
Pale Ghost Lumpfish|Blue Moon
Pale Tang|Keepers Altar
Papillated Redbait|Outer Deep
Paradox Piranha|Lost Jungle
Paresca Whipnose Anglerfish|Lower Deep
Parktail Spinesnapper|Second Sea
Parotocinclus Halys|Skycrest
Parrotfish|Animals
Payara|Lost Jungle
Pelagic Stingray|Gloomy Crevice
Pelican Eel|Second Sea
Penguin|Snowburrow
Pengwhal|Animals
Permafrost Hydra|Zero Pocket
Petal Ray|Living Garden
Petaldrift Koi|Everturn Forest
Phanerorhynchus|Ancient Archives
Phantom Brine|Second Sea
Phantom Koi|Second Sea
Phantom Megalodon|Ancient Isle
Phantom Ray|Desolate Deep
Philosopher's Fish|Sunken Depths
Photic Terrosunder|Drylands
Piglet Pike|Animals
Pike|Moosewood
Pine Zephyrfish|Second Sea
Pineapple Pufferfish|Skycrest
Pink-Spotted Shrimpgoby|Skycrest
Piraiba|Lost Jungle
Piranhamunk|Animals
Pirarucu|Lost Jungle
Pirate Captain's Goldfish|Forsaken Shores
Planterech|Toxic Grove
Plesiosaur|Tidefall
Pliosaur|Collapsed Ruins
Polar Alligator|Frigid Cavern
Polar Cod|Boreal Pines
Polar Prowler|Challenger's Deep
Pond Emperor|Snowcap Island
Populi Blind Catfish|Skycrest
Porcufish|Animals
Porcupinefish|Sunken Reliquary
Prawn|Ocean
Prickly Gurnard|Drylands
Primordial Devourer|Olympian Fissure
Primordial Levi|Second Sea
Prismatic Parrotfish|Calm Zone
Prismfin Trout|Apollo's Song of Light
Profane Leviathan|Cultist Lair
Psychedelic Frogfish|Second Sea
Pufferfish|Ocean
Pufferflute|Crystal Cove
Pufferling School|Second Sea
Pumpkinseed|Roslit Bay
Pupfish|Second Sea
Pyre Fang|Second Sea
Pyrite Pufferfish|Volcanic Vents
Pyro Pike|Ashfall
Pyrogrub|Roslit Volcano
Quality Bait Crate|Regionless
Quartz Glass|Astral Observatory
Queen Angelfish|Treasure Island
Queen Bee Serpent|Nectar Den
Rabbitfish|Ocean
Racuda|Animals
Radiant Crystal|Mineshaft
Radiant Guppy|Apollo's Song of Light
Radiant Triplewart Seadevil|Abyssal Zenith
Rainbow Grouper|Second Sea
Razorfin|Castaway Cliffs
Red Crabsquid|Crimson Cavern
Red Energy Crystal|Regionless
Red Fangtooth|Crimson Cavern
Red Tang|Sunstone Island
Redeye Bass|Terrapin Island
Redeye Piranha|Lost Jungle
Redlip Batfish|MiguRod
Redwood Duskray|Second Sea
Reed Striker|Second Sea
Reef Goby|Grand Reef
Reef Parrotfish|Grand Reef
Reef Titan|Coral Bastion
Reef Triggerfish|Roslit Bay
Reefdart|Second Sea
Reefrunner Snapper|Forsaken Shores
Regal Angelfish|Coral Bastion
Relic Dart|Second Sea
Reliquia Caloris Vivi|Frozen Furnace
Renate's Eelpout|Gloomy Crevice
Reservoir Squalus|Drylands
Resin|Mushgrove Swamp
Revenant Eel|Hades' Underworld of Indefinite
Rhizodus|Jurassic Island
Ribbon Eel|Roslit Bay
Riftia|Astral Observatory
Ringle|Snowcap Island
Ripple Spine|Second Sea
Rock Gunnel|Second Sea
Rock Hind|Second Sea
Rock Lobster|Second Sea
RocketFuel|Mushgrove Swamp
Rockstar Hermit Crab|Desolate Deep
Rose Pearl|Roslit Bay
Rose-Veiled Fairy Wrasse|Skycrest
Roslit Ray Lobster|Regionless
Rotbloom|Toxic Grove
Rotcoil Eel|Toxic Grove
Rotfin Eel|Crypt
Rotjaw|Cursed Isle
Rotted Seed|Toxic Grove
Royal Tigerfish|Animals: Octophant
Rubber Ducky|Vertigo
Ruby|Ancient Isle
Ruby Lionfish|Treasure Island
Ruby Neon Eviota|Skycrest
Ruby Rasbora|Calm Zone
Sacabambaspis|Outer Deep
Saffron Cod|Boreal Pines
Sailfish|Ocean
Salmon|Ocean
Salmoose|Animals
Sand Dollar|Ocean
Sand Tiger Shark|Coral Bastion
Sandbar Loach|Drylands
Sapflow Eel|Everturn Forest
Sapphire Stargazer|Calm Zone
Sarcastic Fringehead|Second Sea
Sardine|Ocean
Sardines School|Second Sea
Sawfish|Ocean
Scalding Swordfish|Volcanic Vents
Scallop|Ocean
Scalloped Hammerhead|Castaway Cliffs
Scalloped Spiny Lobster|Regionless
Scaly Dragonfish|Cultist Lair
Scooty Salmon|Ashfall
Scorchray|Second Sea
Scoria Scorpionfish|Obsidian Trench
Scoria Swordfish|Scoria Reach
Scorpionfish|Coral Bastion
Scrawled Filefish|Second Sea
Screaming Fluke|Cursed Isle
Scurvy Sailfish|Forsaken Shores
Scylla|Veil of the Forsaken
Sea Angel|Astral Observatory
Sea Bass|Ocean
Sea Bunny|Astral Observatory
Sea Leviathan|Second Sea
Sea Mine|Desolate Deep
Sea Pickle|Ocean
Sea Raven|Crimson Cavern
Sea Snake|The Depths
Sea Turtle|Terrapin Island
Sea Urchin|Ocean
Seacow|Animals
Searfin|Second Sea
Seasonal Glass|Astral Observatory
Seaspawn Shrimp School|Second Sea
Sei Whale|Ocean
Seraphfin|Regionless
Seraphic Whale|Atlantean Storm
Sergeant Major|Second Sea
Serpent Surgeonfish|Veil of the Forsaken
Shadow Ray|Hades' Underworld of Indefinite
Shadowfang Snapper|Kraken Lair
Shard-Tooth Salmon|Drylands
Shark Fang|Archeological Site
Shatter-Tooth Shark|Obsidian Trench
Shatterjaw Shark|Obsidian Trench
Shieldbearer Koi|Bellona's Frenzy of War
Shimmering Silverside|Calm Zone
Shipwreck Barracuda|Forsaken Shores
Shiver Swarmfish School|Second Sea
Shiverfin Haddock|Glacial Grotto
Shortfin Mako Shark|Forsaken Shores
Shortnose Chimaera|Collapsed Ruins
Shortspine Thornyhead|Gloomy Crevice
Shrimp|Ocean
Shrimpanzee|Animals: Octophant
Silt-Crusted Carp|Drylands
Silver Arowana|Lost Jungle
Silver Pike|Frozen Furnace
Silver Roughy|Crowned Ruins
Silver Scuttler|Blue Moon
Singularity Control Unit|Astral Observatory
Sinocyclocheilus|Cultist Lair
Siren Sculpin|Veil of the Forsaken
Siren Sheep|Animals
Siren Singer|Ethereal Abyss
Siren's Guppy|Crypt
Sixgill Shark|Tidefall
Skeletal Leviathan|Scoria Reach
Skeletal Serpent|Regionless
Skipjack Tuna|Snowcap Island
Skolopendra|Obsidian Trench
Sky Bass|Above The Clouds
Skybreaker Leviathan|Zeus's Thunder of Chaos
Slain Maw|Crypt
Slate Tuna|Desolate Deep
Sleek Snailfish|Lower Deep
Slender Snipe Eel|Gloomy Crevice
Slipper Lobster|Second Sea
Sloane's Viperfish|Cultist Lair
Slurpfloth|Animals: Octophant
Small Spine Chimera|The Depths
Small-Spotted Catshark|Sunken Reliquary
Smallmouth Bass|Terrapin Island
Smeltjaw Snapper|Scoria Reach
Smogfish|Second Sea
Smolderfang|Second Sea
Smoldering Stingray|Volcanic Vents
Smooth Toadfish|Second Sea
Smoothie Stingray|Skycrest
Snakehead|Second Sea
Snipefish|Outer Deep
Snook|Moosewood
Snow Crab|Boreal Pines
Snowback Char|Cryogenic Canal
Snowcap Algae|Regionless
Snowcap Lobster|Regionless
Snowfish|Frigid Cavern
Snowflake Smelt|Cryogenic Canal
Snowgill Dace|Glacial Grotto
Sockeye Salmon|Moosewood
Solar Fragment|Ancient Isle
Solarseer Sturgeon|Everturn Forest
Solstice Ray|Apollo's Song of Light
Song of the Deep|Regionless
Sovereign Oarfish|Enchanted Crevice
Sovereign Relic|Regionless
Spadefish|Second Sea
Sparkfin Minnow|Zeus's Thunder of Chaos
Sparkfin Tetra|Zeus's Sanctuary
Speartail Pike|Bellona's Frenzy of War
Spectral Serpent|Brine Pool
Spectral Whale|Hades' Underworld of Indefinite
Speed Core|Sunstone Island
Spider Crab|The Depths
Spiderfish|Vertigo
Spine Blade|Archeological Site
Spine Bone|Archeological Site
Spined Fin|Archeological Site
Spiny Hatchetfish|Cultist Lair
Spiny Snailfish|Gloomy Crevice
Spiny Sunstone Lobster|Regionless
Splendid Toadfish|Second Sea
Splinterfin Carp|Bellona's Frenzy of War
Split Eye Snapper|Cursed Isle
Splitfin Koi|Olympian Fissure
Spore Lurker|Toxic Grove
Spotted Drum|Crowned Ruins
Spotted Moray Eel|Second Sea
Sprayfin|Second Sea
Squid|Roslit Bay
Squirrelfish|Second Sea
Squirrelray|Animals
Stabilizer Core|Astral Observatory
Starbellied Wolf Fish|Blue Moon
Starfall Glass|Astral Observatory
Starfish|Ancient Isle
Starlit Seahorse|Astral Observatory
Starlit Weaver|Ethereal Abyss
Static Guppy|Zeus's Thunder of Chaos
Static Ray|Zeus's Sanctuary
Stellar Wiring|Astral Observatory
Stinger Skipper|Nectar Den
Stingray|Ocean
Stoplight Loosejaw|Cultist Lair
Stoplight Parrotfish|Second Sea
Storm Eel|Zeus's Sanctuary
Storm Skipper|Second Sea
Stormbound Leviathan|Atlantean Storm
Stormcloud Angelfish|Zeus's Sanctuary
Stormgazer|Brine Pool
Stormscale Eel|Zeus's Thunder of Chaos
Stout Blacksmelt|Lower Deep
Strata-Bound Bass|Drylands
Stringed Grouper|Crystal Cove
Studster|Second Sea
Sturgeon|Snowcap Island
Styx Angler|Hades' Underworld of Indefinite
Sub-Zero Relic|Frozen Furnace
Subzero Stargazer|Challenger's Deep
Suckermouth Catfish|Roslit Bay
Sulfur Fragment|Scoria Reach
Sulfur Pearl|Scoria Reach
Sulfur Snapper|Second Sea
Sun-Blistered Perch|Drylands
Sunbed Stingray|Skycrest
Sunder-Whelp Jaw|Drylands
Sunfish|Sunstone Island
Sunflare Tetra|Second Sea
Sunken Silverscale|Sunken Depths
Sunleaf Sunfish|Everturn Forest
Sunray Sunscale|Second Sea
Sunscale Tetra|Apollo's Song of Light
Sunscale Tortoise|Atlantean Storm
Surftail Guppy|Poseidon's Storm of Floods
Surge Pickerel|Poseidon's Storm of Floods
Surge Pike|Second Sea
Swamp Bass|Mushgrove Swamp
Swamp Scallop|Mushgrove Swamp
Swampfish|Cultist Lair
Swampjaw|Second Sea
Sweetfish|Sunstone Island
Swordfish|Ocean
Tarnished Moongill|Blue Moon
Tartaruga|Sunstone Island
Tectonic Toadfish|Obsidian Trench
Telescopefish|Second Sea
Tempest Colossus|Atlantean Storm
Tempest Ray|Atlantean Storm
Temple Drifter|Ethereal Abyss
Temple Perch|Second Sea
Tentacle Eel|Kraken Lair
Tentacled Horror|Kraken Lair
Terrapin Lobster|Regionless
Terrosunder|Drylands
Terrosunder Skull|Drylands
The Depths Key|Vertigo
The Kraken|Kraken Lair
Thicket Leviabass|Everturn Forest
Thorn Ribbon Eel|Living Garden
Thornfish|Second Sea
Three-eyed Fish|The Depths
Thunder Bass|Zeus's Sanctuary
Thunder Serpent|Zeus's Sanctuary
Thunderclap Crab|Zeus's Thunder of Chaos
Thundering Seahorse|Atlantean Storm
Tidal Pike|Golden Tide
Tidallow|Second Sea
Tide Fang|Second Sea
Tidecaller Squid|Atlantean Storm
Tidecrasher Archon|Poseidon's Storm of Floods
Tidepool Minnow|Poseidon's Storm of Floods
Tilefish|Second Sea
Titan Tuna|Poseidon Temple
Titanfang Grouper|Poseidon Temple
Titanic Black Seadevil|Abyssal Zenith
Titanic Sturgeon|Poseidon Temple
Titanspawn Serpent|Olympian Fissure
Tompot Blenny|Crowned Ruins
Torrential Catfish|Drylands
Toxic Guardian|Living Garden
Toxified Crab|Toxic Grove
Treble Bass|Moosewood
Trevally|Castaway Cliffs
Tridentfish|Poseidon's Storm of Floods
Tripod Fish|Outer Deep
Triton's Herald|Sunken Depths
Tropical Bait Crate|Regionless
Tropicspike|Second Sea
Trout|Moosewood
Trumpetfish|Sunstone Island
Tsunami Whale|Poseidon's Storm of Floods
Tumor Pike|Cursed Isle
Tuskmaw|Ocean
Twilight Eel|Vertigo
Twilight Glowfish|Sunken Depths
Twilight Tentaclefish|Veil of the Forsaken
Twisted Relic|Regionless
Typhleotris|Cultist Lair
Typhoon Devourer|Atlantean Storm
Typhoon Tailfin|Veil of the Forsaken
Typhoon Tuna|Atlantean Storm
Umbral Matrix|Astral Observatory
Umbral Shark|Keepers Altar
Umbraleaf Sturgeon|Everturn Forest
Unstable Crystal|Astral Observatory
Vampire Squid|Crimson Cavern
Veiled Charybdis|Obsidian Trench
Veilfin Koi|Hades' Underworld of Indefinite
Veinfin Tetra School|Second Sea
Veinspawn|Cursed Isle
Velvet Belly Lanternshark|Second Sea
Venom Maw|Toxic Grove
Verdant Mirage|Second Sea
Verdant Spiritfish|Everturn Forest
Vibranium Fairy Wrasse|Skycrest
Vinefish|Second Sea
Violet Seed|Living Garden
Viperfish|Crimson Cavern
Void Angler|Atlantean Storm
Void Emperor|Kraken Lair
Void Wood|Keepers Altar
Void-Drifter Jelly|Abyssal Zenith
Voidfin Mahi|Vertigo
Voidglow Ghostfish|Abyssal Zenith
Voidscale Guppy|Ethereal Abyss
Volcanic Geode|Roslit Volcano
Volcanic Prowler|Second Sea
Voltfin Carp|Zeus's Sanctuary
Voltfish|Sunstone Island
Voltstripe Carp|Zeus's Thunder of Chaos
Vortex Barracuda|Atlantean Storm
Vortex Ray|Second Sea
Walleye|Terrapin Island
Walrus|Snowcap Island
Warlord Sturgeon|Bellona's Frenzy of War
Warstripe Bass|Bellona's Frenzy of War
Warty Angler|Second Sea
Warty Frogfish|Castaway Cliffs
Warty Oreo|Crowned Ruins
Watching Glowfin|Second Sea
Watermelon Walrus|Skycrest
Wave Piercer|Second Sea
Waveborne Lobster|Second Sea
West Australian Lanternshark|Lower Deep
Western Rock Lobster|Second Sea
Whale Shark|Ocean
Whalefish|Outer Deep
Whiptail Catfish|Moosewood
Whirlpool Marlin|Atlantean Storm
Whirlpool Snapper|Poseidon's Storm of Floods
Whisker Bill|Moosewood
Whisper Eel|Second Sea
White Bass|Terrapin Island
White Perch|Mushgrove Swamp
White Sturgeon|Snowburrow
Widow Bloom|Toxic Grove
Wiifish|Sunstone Island
Winged Carp|Above The Clouds
Wispfin Minnow|Hades' Underworld of Indefinite
Witherbloom|Toxic Grove
Wobbegong Shark|Coral Bastion
Wraith-Whisper Ray|Veil of the Forsaken
Wraithfin|Crypt
Wyvern|Above The Clouds
X-ray Tetra|Lower Deep
Xiphactinus|Ancient Isle
Yellow Boxfish|Roslit Bay
Yellow Energy Crystal|Regionless
Yellowfin Tuna|Moosewood
Yeti Crab|Gloomy Crevice
Zebrafishlet|Animals
Zeus' Herald|Zeus's Sanctuary
🐋|Regionless
🐟|Regionless
🐡|Regionless
🦈|Regionless
🦋|Living Garden
🦑|Regionless
'@ -split "`r?`n")) { $n, $a = $line.Split('|'); Add-Fish $n $a }
if (Test-Path -LiteralPath $fishFile) { foreach ($line in (Get-Content -LiteralPath $fishFile -Encoding UTF8)) { $n, $a = $line.Split('|'); Add-Fish $n $a } }
# An area is ticked when every fish listed there is ticked
function Sync-Areas {
  $all = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
  $open = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
  foreach ($n in $fish.Keys) {
    $has = $caught.Contains($n)
    foreach ($a in $fish[$n]) { [void]$all.Add($a); if (-not $has) { [void]$open.Add($a) } }
  }
  $visited.Clear()
  foreach ($a in $all) { if (-not $open.Contains($a)) { [void]$visited.Add($a) } }
}
# Areas ticked before the two lists were linked pass their tick on to their fish
function Merge-Areas {
  $old = @($visited)
  foreach ($n in $fish.Keys) { foreach ($a in $fish[$n]) { if ($old -contains $a) { [void]$caught.Add($n); break } } }
  Sync-Areas
}
if (-not $S.linked) { Merge-Areas; $S.linked = $true; Save } else { Sync-Areas }
$script:mode = 'Rods'
$ticks = @{}
function Get-Tick($key, $name, $label, $set) {
  if (-not $ticks[$key]) {
    $box = New-Object Windows.Controls.CheckBox -Property @{ Tag = @{ n = $name; set = $set }; Margin = '6' }
    $box.SetResourceReference([Windows.Controls.Control]::ForegroundProperty, 'Ink')
    $box.Add_Click({
      $t = $this.Tag
      $names = @($t.n)
      if ($script:mode -eq 'Areas') { $names = @($fish.Keys | Where-Object { $fish[$_] -contains $t.n }) }
      foreach ($n in $names) { if ($this.IsChecked) { [void]$caught.Add($n) } else { [void]$caught.Remove($n) } }
      Sync-Areas
      foreach ($b in $ticks.Values) { $b.IsChecked = $b.Tag.set.Contains($b.Tag.n) }
      Save; Show-FishCount
    })
    $ticks[$key] = $box
  }
  $ticks[$key].Content = $label
  $ticks[$key].IsChecked = $set.Contains($name)
  $ticks[$key]
}
function Show-FishCount {
  $isFish = $script:mode -eq 'Fish'
  $names = @(if ($isFish) { $fish.Keys } else { $fish.Values | ForEach-Object { $_ } | Sort-Object -Unique })
  $set = $visited
  if ($isFish) { $set = $caught }
  $have = @($names | Where-Object { $set.Contains($_) }).Count
  $ui.BProg.Maximum = [math]::Max(1, $names.Count); $ui.BProg.Value = $have
  $ui.BCount.Text = "$($script:mode) checklist: $have / $($names.Count) listed ($([math]::Floor(100 * $have / [math]::Max(1, $names.Count)))%)"
}
function Show-Fish {
  Sync-Areas
  $q = $ui.FSearch.Text.Replace("'", [string][char]0x2019)
  $ui.FList.Items.Clear()
  if ($script:mode -eq 'Fish') {
    foreach ($n in ($fish.Keys | Sort-Object)) {
      $label = "$n  |  $($fish[$n] -join ', ')"
      if ($label.IndexOf($q, [StringComparison]::OrdinalIgnoreCase) -ge 0) { [void]$ui.FList.Items.Add((Get-Tick "f|$n" $n $label $caught)) }
    }
  } else {
    $count = @{}
    foreach ($v in $fish.Values) { foreach ($a in $v) { $count[$a]++ } }
    foreach ($a in ($count.Keys | Sort-Object)) {
      if ($a.IndexOf($q, [StringComparison]::OrdinalIgnoreCase) -ge 0) { [void]$ui.FList.Items.Add((Get-Tick "a|$a" $a "$a  ($($count[$a]) listed fish)" $visited)) }
    }
  }
  Show-FishCount
}
function Set-Mode($mode) {
  $script:mode = $mode
  $isRods = $mode -eq 'Rods'
  $ui.BScroll.Visibility = if ($isRods) { 'Visible' } else { 'Collapsed' }
  foreach ($k in 'FList', 'FSearch', 'FImport', 'FLoad') { $ui[$k].Visibility = if ($isRods) { 'Collapsed' } else { 'Visible' } }
  $ui.BHelp.Text = if ($isRods) { 'Click a card to mark it owned. Right-click to open its guide.' } else { 'Fish and areas are linked: ticking an area ticks its fish. Fish list from Fischipedia. Limited-time areas are left out.' }
  Show-Bestiary
}
$ui.BRods.Add_Checked({ Set-Mode 'Rods' })
$ui.BFish.Add_Checked({ Set-Mode 'Fish' })
$ui.BAreas.Add_Checked({ Set-Mode 'Areas' })
$ui.FSearch.Add_TextChanged({ Show-Fish })
$ui.FImport.Add_Click({
  $added = 0
  foreach ($line in ([Windows.Clipboard]::GetText() -split "`r?`n")) {
    $c = @($line.Trim(' |').Split([char[]]"|`t") | ForEach-Object { $_.Trim() })
    if ($c.Count -lt 2 -or $c[0] -match '^(Fish|Name|-+)$') { continue }
    # wiki tables usually read: fish, rarity, location
    $where = if ($c.Count -gt 2 -and $c[1] -match 'Trash|Common|Unusual|Rare|Legendary|Mythical|Exotic|Secret|Special|Limited|Apex') { $c[2] } else { $c[1] }
    if ($c.Count -ge 9) { $where = $c[$c.Count - 5] }
    Add-Fish $c[0] $where
    $added++
  }
  if (-not $added) { Say 'Copy lines like: Fish name | Area, then click Import.'; return }
  Save-Fish
  Show-Fish
  Say "Imported $added line(s)."
})

# Full fish list from the wiki's All Fish page
function Save-Fish { $fish.Keys | ForEach-Object { "$_|$($fish[$_] -join ', ')" } | Set-Content -LiteralPath $fishFile -Encoding UTF8 }
function Read-WikiFish($raw) {
  $html = ($raw | ConvertFrom-Json).parse.text
  if ($html -isnot [string]) { $html = $html.'*' }
  $found = @(foreach ($row in [regex]::Matches($html, '(?s)<tr[^>]*>(.*?)</tr>')) {
    $cells = @([regex]::Matches($row.Groups[1].Value, '(?s)<td[^>]*>(.*?)</td>') | ForEach-Object {
      $t = $_.Groups[1].Value -replace '<br\s*/?>|</li>|</p>', ', ' -replace '<[^>]+>'
      [Net.WebUtility]::HtmlDecode($t).Trim(" ,`r`n".ToCharArray())
    })
    if ($cells.Count -lt 9) { continue }
    $name = if ($cells[0]) { $cells[0] } else { $cells[1] }
    , @($name, $cells[$cells.Count - 5])
  })
  if ($found.Count -lt 500) { throw 'The wiki page did not look as expected.' }
  $fish.Clear()
  foreach ($f in $found) { Add-Fish $f[0] $f[1] }
  Save-Fish
}
$getFish = New-Object Windows.Threading.DispatcherTimer
$getFish.Interval = [TimeSpan]::FromMilliseconds(300)
$getFish.Add_Tick({
  if (-not $script:fishTask.IsCompleted) { return }
  $getFish.Stop()
  $ui.FLoad.IsEnabled = $true; $ui.FLoad.Content = 'Get all fish from wiki'
  try {
    Read-WikiFish ([Text.Encoding]::UTF8.GetString($script:fishTask.Result))
    Show-Bestiary
    Say "Loaded $($fish.Count) fish."
  } catch {
    Say "Could not get the list from the wiki. Open fischipedia.org/wiki/All_Fish in your browser, select the whole table, copy it, then click Import fish from clipboard."
  }
})
$ui.FLoad.Add_Click({
  $ui.FLoad.IsEnabled = $false; $ui.FLoad.Content = 'Downloading...'
  $script:fishTask = Start-Web "$($wikis[0])?action=parse&page=All_Fish&prop=text&format=json"
  $getFish.Start()
})

# Locations
foreach ($r in $rods) {
  $spot = Get-Spot $r
  $line = New-Object Windows.Controls.StackPanel
  [void]$line.Children.Add((New-Object Windows.Controls.TextBlock -Property @{ Text = $(if ($spot.gps) { "$($r.n)   |   $($spot.gps)" } else { $r.n }); FontWeight = 'Bold'; TextWrapping = 'Wrap' }))
  [void]$line.Children.Add((New-Object Windows.Controls.TextBlock -Property @{ Text = $spot.text; TextWrapping = 'Wrap'; FontSize = 12 }))
  $item = New-Object Windows.Controls.ListBoxItem -Property @{ Content = $line; Tag = @{ n = $r.n; gps = $spot.gps; find = "$($r.n) $($spot.text)" }; Margin = '0,2' }
  $item.Add_Selected({
    $i = $this.Tag
    if (-not $i.gps) { $ui.LNote.Text = "$($i.n) has no GPS to copy."; return }
    try { [Windows.Clipboard]::SetText($i.gps); $ui.LNote.Text = "Copied $($i.gps) for $($i.n)." } catch { $ui.LNote.Text = "Could not copy. GPS: $($i.gps)" }
  })
  [void]$ui.LList.Items.Add($item)
}
$ui.LSearch.Add_TextChanged({
  $q = $ui.LSearch.Text.Replace("'", [string][char]0x2019)
  foreach ($i in $ui.LList.Items) { $i.Visibility = if ($i.Tag.find.IndexOf($q, [StringComparison]::OrdinalIgnoreCase) -lt 0) { 'Collapsed' } else { 'Visible' } }
})

# Changelog: add a new block on top with every update
$ui.P6.Text = @'
Ver. Stable 23
- Percentages for rods owned and for the fish and area checklists.

Ver. Stable 22
- Fish and area checklists are linked. Ticking an area ticks its fish.

Ver. Stable 21
- Limited rods are no longer in All stages. Find them under Limited, events and paid.

Ver. Stable 20
- Removed the Open DeepFish macro button.

Ver. Stable 19
- The fish and area lists are now built in.

Ver. Stable 18
- Admin-only and more limited-time fish areas are now left out.

Ver. Stable 17
- Get all fish from the wiki, without limited-time areas.

Ver. Stable 16
- Fixed the crash on the Fish and Areas buttons.
- Fixed rod pictures no longer downloading.

Ver. Stable 15
- Bestiary now has separate Fish and Areas checklists with search and import.

Ver. Stable 14
- Much faster Bestiary, lighter rod lists, fewer animations.

Ver. Stable 13
- Bestiary mode, new crafting cards with search and copy, auto update.
- Rounded text boxes. Ctrl+1 to 8 switches pages, Ctrl+F searches.
- Removed admin event only rods.

Ver. Stable 12
- Limited rods you own stay on the list after they leave the game.
- Each limited rod now has its own leave date.
- Peppermint planner on the rods tab: what is left to earn and how many a day.
- New Crafting tab: tick rods to total their materials and C$ cost.
- Copy GPS and Show quest steps buttons under a rod's info.
- Quest step counts, and Hide owned on the Quests tab.
- Safer saving, with a backup copy that loads if the settings file is damaged.
- Random Rod's price range is no longer counted as 9,999,999C$. Admin event rods are no longer added to the C$ left.
- Rods with no wiki picture are only checked again after a week.
- Shortened crafting material names written out in full.
- Duskwire quest note now agrees with the listed price.
- "Clear temporary files" replaced with a button that opens Windows Storage settings.

Ver. Stable 11
- Fixed the "Cannot index into a null array" error that stopped the app opening.

Ver. Stable 10
- New Locations tab: GPS for rods, sellers and quest givers. Click to copy.
- GPS line added to each rod's info.
- New Changelog tab.

Ver. Stable 9
- Faster tab switching and scrolling.
- Solid window instead of see-through. Background zoom turned off (can be turned back on).

Ver. Stable 8
- New TideFisch logo for the window and taskbar.
- Button to put a shortcut with the logo on your desktop.

Ver. Stable 7
(includes changes made before the version number started going up)
- Own background picture, colors for each part of the UI, tint and panel sliders.
- Limited rod countdown, "Can afford" filter, sorting, theme presets, backup and restore.
- S$, Peppermints and Robux counted in the amount left.
- Smaller watermark with the name reinfr on top.
- Smoother scrolling and search.
- Removed Oppressor Rod.
'@

# Booster and Customize
function Show-Box($text, $yesNo) {
  $box = [Windows.Markup.XamlReader]::Parse(@'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" Title="TideFisch" Width="380" SizeToContent="Height" WindowStyle="None" AllowsTransparency="True" Background="Transparent" ResizeMode="NoResize" WindowStartupLocation="CenterOwner" FontFamily="Segoe UI">
 <Border CornerRadius="12" Background="{DynamicResource Solid}" BorderBrush="{DynamicResource Hover}" BorderThickness="2" Padding="18">
  <StackPanel><TextBlock x:Name="Msg" TextWrapping="Wrap" Foreground="{DynamicResource Ink}"/>
   <StackPanel Orientation="Horizontal" HorizontalAlignment="Right" Margin="0,16,0,0"><Button x:Name="Yes" MinWidth="80" IsDefault="True"/><Button x:Name="No" Content="No" MinWidth="80" Margin="8,4,0,4" IsCancel="True"/></StackPanel>
  </StackPanel>
 </Border>
</Window>
'@)
  $box.Resources.MergedDictionaries.Add($win.Resources)
  $box.Owner = $win; $box.FontSize = $win.FontSize
  $box.FindName('Msg').Text = $text
  $yes = $box.FindName('Yes'); $no = $box.FindName('No')
  foreach ($b in $yes, $no) { $b.SetResourceReference([Windows.FrameworkElement]::StyleProperty, [Windows.Controls.Button]) }
  $yes.Content = if ($yesNo) { 'Yes' } else { 'OK' }
  if (-not $yesNo) { $no.Visibility = 'Collapsed' }
  $yes.Add_Click({ [Windows.Window]::GetWindow($this).DialogResult = $true })
  $box.ShowDialog() -eq $true
}
function Ask($text) { Show-Box $text $true }
function Say($text) { [void](Show-Box $text $false) }
function Add-Action($parent, $text, $action) {
  $b = New-Object Windows.Controls.Button -Property @{ Content = $text }
  $b.SetResourceReference([Windows.FrameworkElement]::StyleProperty, [Windows.Controls.Button])
  $b.Add_Click($action); [void]$parent.Children.Add($b)
}
Add-Action $ui.P3 'Clear temporary files (Windows Storage)' { Start-Process 'ms-settings:storagesense' }
Add-Action $ui.P3 'High Performance power plan' { powercfg /setactive SCHEME_MIN; if ($LASTEXITCODE -eq 0) { Say 'High Performance is on.' } else { Say 'Your PC does not offer this plan.' } }
Add-Action $ui.P3 'Balanced power plan' { powercfg /setactive SCHEME_BALANCED; if ($LASTEXITCODE -eq 0) { Say 'Balanced is on.' } else { Say 'Could not switch plans.' } }
Add-Action $ui.P3 'Close background apps' {
  foreach ($a in 'OneDrive', 'ms-teams', 'Discord', 'Spotify', 'chrome', 'msedge') {
    if ((Get-Process $a -ErrorAction SilentlyContinue) -and (Ask "Save your work first. Close $a?")) { taskkill /im "$a.exe" | Out-Null }
  }
  Say 'Done. Some apps may stay in the tray.'
}
Add-Action $ui.P3 'Startup apps' { Start-Process 'ms-settings:startupapps' }
Add-Action $ui.P3 'Game Mode settings' { Start-Process 'ms-settings:gaming-gamemode' }


function Add-Head($text) {
  $h = New-Object Windows.Controls.TextBlock -Property @{ Text = $text; FontWeight = 'Bold'; Margin = '0,12,0,4' }
  $h.SetResourceReference([Windows.Controls.TextBlock]::ForegroundProperty, 'Accent')
  [void]$ui.Look.Children.Add($h)
}
function Add-Slider($label, $min, $value) {
  Add-Line $ui.Look $label
  $spot = New-Object Windows.Controls.Slider -Property @{ Minimum = $min; Maximum = 100; Value = $value; Margin = '0,2,0,6'; IsMoveToPointEnabled = $true }
  [void]$ui.Look.Children.Add($spot)
  $spot
}
function Sync-Sliders {
  $script:syncing = $true
  $dimBox.Value = if ($S.dim -ge 0) { $S.dim } elseif ($S.dark) { 50 } else { 60 }
  $panelBox.Value = if ($S.panel -ge 0) { $S.panel } elseif ($S.dark) { 80 } else { 90 }
  $script:syncing = $false
}

Add-Head 'Background'
Add-Action $ui.Look 'Use my own picture' {
  $d = New-Object System.Windows.Forms.OpenFileDialog
  $d.Filter = 'Pictures|*.jpg;*.jpeg;*.png;*.bmp;*.gif'
  if ($d.ShowDialog() -ne 'OK') { return }
  try {
    [void](Read-Image $d.FileName)
    # keep a copy so moving or deleting the original changes nothing
    $copy = Join-Path $dir 'background.img'
    Copy-Item -LiteralPath $d.FileName -Destination $copy -Force -ErrorAction Stop
    $S.bg = $copy; Save; Apply-Background
  } catch { Say 'That picture could not be opened. Try a JPG or PNG.' }
}
Add-Action $ui.Look 'Use the original picture' { $S.bg = ''; Save; Apply-Background }
$dimBox = Add-Slider 'Tint over the picture' 0 50
$panelBox = Add-Slider 'Panel and button solidness' 30 80
Sync-Sliders
$dimBox.Add_ValueChanged({ if (-not $script:syncing) { $S.dim = [int]$this.Value; Apply-Look; Save } })
$panelBox.Add_ValueChanged({ if (-not $script:syncing) { $S.panel = [int]$this.Value; Apply-Look; Save } })
$move = New-Object Windows.Controls.CheckBox -Property @{ Content = 'Slow zoom on the picture'; IsChecked = [bool]$S.motion; Margin = '0,4' }
$move.Add_Click({ $S.motion = [bool]$this.IsChecked; Set-Motion; Save })
[void]$ui.Look.Children.Add($move)

Add-Head 'Colors'
$parts = [ordered]@{
  Accent = 'Highlights and headings'; Title = 'TideFisch title'; Progress = 'Progress bar'; Ink = 'Main text'
  Card = 'Buttons and panels'; Solid = 'Menus and pop-ups'; Hover = 'Selection and scrollbar'; VerInk = 'Version text'; Shade = 'Picture tint'
}
foreach ($key in $parts.Keys) {
  $row = New-Object Windows.Controls.StackPanel -Property @{ Orientation = 'Horizontal' }
  $dot = New-Object Windows.Controls.Border -Property @{ Width = 16; Height = 16; CornerRadius = '8'; BorderThickness = '1'; BorderBrush = 'Gray'; Margin = '0,0,8,0' }
  $dot.SetResourceReference([Windows.Controls.Border]::BackgroundProperty, $key)
  [void]$row.Children.Add($dot)
  [void]$row.Children.Add((New-Object Windows.Controls.TextBlock -Property @{ Text = $parts[$key] }))
  $b = New-Object Windows.Controls.Button -Property @{ Content = $row; Tag = $key; Margin = '0,2' }
  $b.SetResourceReference([Windows.FrameworkElement]::StyleProperty, [Windows.Controls.Button])
  $b.Add_Click({
    $d = New-Object System.Windows.Forms.ColorDialog
    $d.FullOpen = $true
    $now = $win.Resources[$this.Tag].Color
    $d.Color = [System.Drawing.Color]::FromArgb($now.R, $now.G, $now.B)
    if ($d.ShowDialog() -ne 'OK') { return }
    $hex = '#{0:X2}{1:X2}{2:X2}' -f $d.Color.R, $d.Color.G, $d.Color.B
    if ($this.Tag -eq 'Accent') { $S.accent = $hex; $S.colors.Remove('Accent') } else { $S.colors[$this.Tag] = $hex }
    Apply-Look; Fill-List; Save
  })
  [void]$ui.Look.Children.Add($b)
}
Add-Action $ui.Look 'Reset colors' { $S.accent = '#FF7A62'; $S.colors.Clear(); $S.dim = -1; $S.panel = -1; Apply-Look; Sync-Sliders; Fill-List; Save }

Add-Head 'General'
Add-Action $ui.Look 'Switch dark / light' { $S.dark = -not $S.dark; Apply-Look; Sync-Sliders; Fill-List; Save }
Add-Action $ui.Look 'Bigger text' { if ($S.size -lt 14) { $S.size++; Apply-Look; Save } }
Add-Action $ui.Look 'Smaller text' { if ($S.size -gt 9) { $S.size--; Apply-Look; Save } }

Add-Line $ui.Look 'Time zone for leave dates:'
$zones = @([TimeZoneInfo]::GetSystemTimeZones())
$tzBox = New-Object Windows.Controls.ComboBox -Property @{ Margin = '0,4' }
foreach ($z in $zones) { [void]$tzBox.Items.Add($z.DisplayName) }
$tzBox.SelectedIndex = [array]::IndexOf(@($zones.Id), $S.tz)
$tzBox.Add_SelectionChanged({
  if ($tzBox.SelectedIndex -lt 0) { return }
  $S.tz = $zones[$tzBox.SelectedIndex].Id; Save; Fill-List; Fill-Quests; Find-Quests; Show-Goal
  $r = $rods | Where-Object { $_.n -eq $script:current } | Select-Object -First 1
  if ($r) { $ui.Info.Text = Get-Guide $r; Show-Actions $r }
})
[void]$ui.Look.Children.Add($tzBox)
function Refresh-All {
  Apply-Look; Apply-Background; Set-Motion; Sync-Sliders
  $move.IsChecked = [bool]$S.motion
  $tzBox.SelectedIndex = [array]::IndexOf(@($zones.Id), $S.tz)
  $ui.Money.Text = [string]$S.money; $ui.Shady.Text = [string]$S.shady; $ui.Level.Text = [string]$S.level; $ui.Sort.SelectedIndex = [int]$S.sort; $ui.Mint.Text = [string]$S.mint
  Sync-Craft; Fill-Presets; Fill-List; Fill-Quests; Find-Quests; Show-Goal
}
function Copy-Picture($path) {
  if (-not $path -or -not (Test-Path -LiteralPath $path)) { return '' }
  $copy = Join-Path $dir ('picture_' + [guid]::NewGuid().ToString('N') + '.img')
  Copy-Item -LiteralPath $path -Destination $copy -ErrorAction Stop
  $copy
}
function Remove-Preset($name) {
  $old = $S.presets[$name]
  if (-not $old) { return }
  if ($old.bg -and (Test-Path -LiteralPath $old.bg)) {
    if ($S.bg -eq $old.bg) { $S.bg = Join-Path $dir 'background.img'; Copy-Item -LiteralPath $old.bg -Destination $S.bg -Force }
    Remove-Item -LiteralPath $old.bg -ErrorAction SilentlyContinue
  }
  $S.presets.Remove($name)
}
function Save-Preset($name) {
  $p = @{ dark = $S.dark; accent = $S.accent; colors = $S.colors.Clone(); size = $S.size; dim = $S.dim; panel = $S.panel; motion = $S.motion; bg = (Copy-Picture $S.bg) }
  Remove-Preset $name
  $S.presets[$name] = $p
}
function Use-Preset($name) {
  $p = $S.presets[$name]
  if (-not $p) { return }
  foreach ($k in 'dark', 'accent', 'size', 'dim', 'panel', 'motion', 'bg') { $S[$k] = $p[$k] }
  $S.colors = $p.colors.Clone()
}
# A backup holds progress, look and pictures.
function Pack-Picture($path) { if ($path -and (Test-Path -LiteralPath $path)) { [Convert]::ToBase64String([IO.File]::ReadAllBytes($path)) } else { '' } }
function Unpack-Picture($data) {
  if (-not $data) { return '' }
  $copy = Join-Path $dir ('picture_' + [guid]::NewGuid().ToString('N') + '.img')
  [IO.File]::WriteAllBytes($copy, [Convert]::FromBase64String($data))
  $copy
}
function Read-Look($o) {
  $c = @{}
  $from = To-Table $o.colors
  foreach ($k in $from.Keys) { if ($from[$k] -match '^#[0-9A-Fa-f]{6}$') { $c[$k] = $from[$k] } }
  @{ dark = [bool]$o.dark; accent = $(if ($o.accent -match '^(#[0-9A-Fa-f]{6}|[A-Za-z]+)$') { [string]$o.accent } else { '#FF7A62' })
     colors = $c; size = [math]::Max(9, [math]::Min(14, [int]$o.size)); dim = [math]::Max(-1, [math]::Min(100, [int]$o.dim))
     panel = [math]::Max(-1, [math]::Min(100, [int]$o.panel)); motion = [bool]$o.motion }
}
function Export-Backup($path) {
  Save
  $copy = @{ app = 'TideFisch' }
  foreach ($k in 'dark', 'accent', 'colors', 'size', 'dim', 'panel', 'motion', 'tz', 'owned', 'steps', 'goal', 'money', 'shady', 'level', 'sort', 'mint', 'fish', 'areas', 'craft') { $copy[$k] = $S[$k] }
  $copy.picture = Pack-Picture $S.bg
  $copy.presets = @{}
  foreach ($name in $S.presets.Keys) { $p = $S.presets[$name].Clone(); $p.picture = Pack-Picture $p.bg; $p.Remove('bg'); $copy.presets[$name] = $p }
  $copy | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $path -Encoding UTF8 -ErrorAction Stop
}
function Import-Backup($path) {
  $j = Get-Content -LiteralPath $path -Raw -Encoding UTF8 -ErrorAction Stop | ConvertFrom-Json
  if ($j.app -ne 'TideFisch') { throw 'Not a TideFisch backup.' }
  # read it all first, so a damaged file changes nothing
  $look = Read-Look $j
  $look.bg = Unpack-Picture $j.picture
  $presets = @{}
  $saved = To-Table $j.presets
  foreach ($name in $saved.Keys) { $p = Read-Look $saved[$name]; $p.bg = Unpack-Picture $saved[$name].picture; $presets[$name] = $p }
  $sort = [math]::Max(0, [math]::Min(5, [int]$j.sort))
  foreach ($name in @($S.presets.Keys)) { Remove-Preset $name }
  foreach ($k in @($look.Keys)) { $S[$k] = $look[$k] }
  $S.presets = $presets
  $S.tz = [string]$j.tz; $S.goal = [string]$j.goal; $S.money = [string]$j.money; $S.shady = [string]$j.shady; $S.level = [string]$j.level; $S.sort = $sort; $S.mint = [string]$j.mint
  $own.Clear(); foreach ($n in $j.owned) { [void]$own.Add([string]$n) }
  $done.Clear(); foreach ($n in $j.steps) { [void]$done.Add([string]$n) }
  $pick.Clear(); foreach ($n in $j.craft) { [void]$pick.Add([string]$n) }
  $caught.Clear(); foreach ($n in $j.fish) { [void]$caught.Add([string]$n) }
  $visited.Clear(); foreach ($n in $j.areas) { [void]$visited.Add([string]$n) }
  Merge-Areas
  Save
}

Add-Head 'Shortcut'
Add-Action $ui.Look 'Put TideFisch on my desktop' {
  try {
    $link = (New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path ([Environment]::GetFolderPath('Desktop')) 'TideFisch.lnk'))
    $link.TargetPath = $env:SELF
    $link.WorkingDirectory = Split-Path $env:SELF
    $link.IconLocation = "$icoFile,0"
    $link.WindowStyle = 7
    $link.Save()
    Say 'Done. Open TideFisch from the new desktop icon. If you move the .bat file, press this again.'
  } catch { Say 'The shortcut could not be created.' }
}

Add-Head 'Theme presets'
Add-Line $ui.Look 'Name for the current look:'
$presetName = New-Object Windows.Controls.TextBox -Property @{ Padding = '6'; MaxLength = 40; Margin = '0,2' }
[void]$ui.Look.Children.Add($presetName)
Add-Action $ui.Look 'Save preset' {
  $name = $presetName.Text.Trim()
  if (-not $name) { Say 'Type a name for the preset first.'; return }
  if ($S.presets[$name] -and -not (Ask "Replace the preset '$name'?")) { return }
  try { Save-Preset $name; Save; Fill-Presets; $presetBox.SelectedItem = $name } catch { Say 'The preset could not be saved.' }
}
Add-Line $ui.Look 'Saved presets (pick one to switch):'
$presetBox = New-Object Windows.Controls.ComboBox -Property @{ Margin = '0,4' }
[void]$ui.Look.Children.Add($presetBox)
function Fill-Presets {
  $script:filling = $true
  $presetBox.Items.Clear()
  foreach ($name in ($S.presets.Keys | Sort-Object)) { [void]$presetBox.Items.Add($name) }
  $script:filling = $false
}
Fill-Presets
$presetBox.Add_SelectionChanged({
  if ($script:filling -or -not $presetBox.SelectedItem) { return }
  Use-Preset $presetBox.SelectedItem; Save; Apply-Look; Apply-Background; Set-Motion; Sync-Sliders; $move.IsChecked = [bool]$S.motion; Fill-List
})
Add-Action $ui.Look 'Delete selected preset' {
  $name = $presetBox.SelectedItem
  if (-not $name -or -not (Ask "Delete the preset '$name'?")) { return }
  Remove-Preset $name; Save; Fill-Presets
}

Add-Head 'Backup'
Add-Action $ui.Look 'Back up to a file' {
  $d = New-Object System.Windows.Forms.SaveFileDialog
  $d.Filter = 'TideFisch backup|*.tidefisch'; $d.FileName = 'TideFisch backup.tidefisch'
  if ($d.ShowDialog() -ne 'OK') { return }
  try { Export-Backup $d.FileName; Say 'Backup saved.' } catch { Say 'The backup could not be saved there.' }
}
Add-Action $ui.Look 'Restore from a file' {
  $d = New-Object System.Windows.Forms.OpenFileDialog
  $d.Filter = 'TideFisch backup|*.tidefisch'
  if ($d.ShowDialog() -ne 'OK') { return }
  if (-not (Ask 'This replaces your current ticks, quest steps, crafting picks, look and presets. Continue?')) { return }
  try { Import-Backup $d.FileName; Refresh-All; Say 'Backup restored. Reopen TideFisch to see any owned rods that have left the game.' } catch { Say 'That file could not be restored.' }
}

Add-Head 'Reset'
Add-Action $ui.Look 'Reset everything' {
  if (-not (Ask 'Are you sure? This clears your rod ticks, quest steps, crafting picks, goal and look. Saved presets stay.')) { return }
  $own.Clear(); $done.Clear(); $pick.Clear(); $caught.Clear(); $visited.Clear(); $script:current = $null
  $ui.Mint.Text = ''; $ui.CopyGps.Visibility = 'Collapsed'; $ui.ShowQuest.Visibility = 'Collapsed'
  $S.dark = $true; $S.accent = '#FF7A62'; $S.size = 10; $S.goal = ''; $tzBox.SelectedIndex = [array]::IndexOf(@($zones.Id), [TimeZoneInfo]::Local.Id); $S.Remove('jinshi')
  $S.colors.Clear(); $S.bg = ''; $S.dim = -1; $S.panel = -1; $S.motion = $false; $move.IsChecked = $false; $ui.Money.Text = ''; $ui.Shady.Text = ''; $ui.Level.Text = ''; $ui.Sort.SelectedIndex = 0
  Save; Apply-Look; Apply-Background; Set-Motion; Sync-Sliders; Fill-List; Fill-Quests; Find-Quests; Sync-Craft; Show-Goal
}

# Smooth mouse wheel scrolling
function Find-Scroller($el) {
  if ($el -is [Windows.Controls.ScrollViewer]) { return $el }
  for ($i = 0; $i -lt [Windows.Media.VisualTreeHelper]::GetChildrenCount($el); $i++) {
    $found = Find-Scroller ([Windows.Media.VisualTreeHelper]::GetChild($el, $i))
    if ($found) { return $found }
  }
}
$script:sv = $null; $script:to = 0
$script:gliding = $false
$clock = New-Object Diagnostics.Stopwatch
$glide = [EventHandler]{
  $dt = [math]::Min(0.05, $clock.Elapsed.TotalSeconds); $clock.Restart()
  $script:to = [math]::Min($script:to, $script:sv.ScrollableHeight)
  $left = $script:to - $script:sv.VerticalOffset
  if ([math]::Abs($left) -lt 1) {
    $script:sv.ScrollToVerticalOffset($script:to)
    [Windows.Media.CompositionTarget]::remove_Rendering($glide); $script:gliding = $false
    return
  }
  $script:sv.ScrollToVerticalOffset($script:sv.VerticalOffset + $left * (1 - [math]::Exp(-32 * $dt)))
}
foreach ($el in $ui.List, $ui.QScroll, $ui.Info, $ui.LList, $ui.P6, $ui.CScroll, $ui.CInfo, $ui.BScroll, $ui.FList) {
  $el.Add_PreviewMouseWheel({ param($src, $e)
    $v = Find-Scroller $src
    if (-not $v) { return }
    if (-not $script:gliding -or -not [object]::ReferenceEquals($v, $script:sv)) { $script:sv = $v; $script:to = $v.VerticalOffset }
    $script:to = [math]::Max(0, [math]::Min($v.ScrollableHeight, $script:to - $e.Delta * 0.8))
    if (-not $script:gliding) { $clock.Restart(); [Windows.Media.CompositionTarget]::add_Rendering($glide); $script:gliding = $true }
    $e.Handled = $true
  })
}

Apply-Look
Apply-Background
Fill-List
$fetch.Start()
Show-Goal
# Rounded corners on Windows 11 (Windows 10 keeps square ones)
$win.Add_SourceInitialized({
  try {
    Add-Type -Namespace TideFisch -Name Dwm -MemberDefinition '[DllImport("dwmapi.dll")] public static extern int DwmSetWindowAttribute(IntPtr hwnd, int attr, ref int value, int size);'
    $round = 2
    [void][TideFisch.Dwm]::DwmSetWindowAttribute((New-Object Windows.Interop.WindowInteropHelper $win).Handle, 33, [ref]$round, 4)
  } catch {}
})
# Auto update
function Install-Update($text) {
  if (-not $text.StartsWith('<# :') -or $text -notmatch '(?m)^\$Version = (\d+)') { return }
  $new = [int]$matches[1]
  if ($new -le $Version) { return }
  $errs = $null
  [void][Management.Automation.PSParser]::Tokenize($text, [ref]$errs)
  if ($errs.Count -or -not (Ask "Version $new is available. Update and restart now?")) { return }
  try {
    Copy-Item -LiteralPath $env:SELF -Destination "$env:SELF.old" -Force -ErrorAction Stop
    [IO.File]::WriteAllText($env:SELF, ($text -replace "`r?`n", "`r`n"), (New-Object Text.UTF8Encoding $false))
    Start-Process -FilePath $env:SELF
    $win.Close()
  } catch { Say "Update failed: $_" }
}
$check = New-Object Windows.Threading.DispatcherTimer
$check.Interval = [TimeSpan]::FromSeconds(1)
$check.Add_Tick({
  if (-not $script:dl.IsCompleted) { return }
  $check.Stop()
  if (-not $script:dl.IsFaulted) { Install-Update $script:dl.Result.TrimStart([char]0xFEFF) }
})
$win.Add_PreviewKeyDown({ param($src, $e)
  if ([Windows.Input.Keyboard]::Modifiers -ne 'Control') { return }
  $nav = 'N0','N7','N1','N2','N5','N3','N4','N6'
  if ("$($e.Key)" -match '^D([1-8])$') { $ui[$nav[[int]$matches[1] - 1]].IsChecked = $true; $e.Handled = $true }
  elseif ($e.Key -eq 'F') { $ui.N0.IsChecked = $true; [void]$ui.Search.Focus(); $ui.Search.SelectAll(); $e.Handled = $true }
})
$win.Add_Loaded({
  if ($UpdateUrl -like 'https://*') {
    $web = New-Object Net.WebClient; $web.Encoding = [Text.Encoding]::UTF8
    $script:dl = $web.DownloadStringTaskAsync($UpdateUrl); $check.Start()
  }
  $win.WindowState = 'Normal'; [void]$win.Activate()
  Fade $win
  Set-Motion
  $ui.N0.IsChecked = $true
  if ($loadNote) { Say $loadNote }
})
$win.Add_Closing({ if ($saver.IsEnabled) { $saver.Stop(); Write-Settings } })
[void]$win.ShowDialog()
