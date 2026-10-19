G_Scrolls = false
G_ScriptStartTime = nil
G_Time = 0.0 -- PC.Level.TimeSeconds ?
G_Unattanded = false
G_ChampionProtection = true
G_Seeds = {5032} -- Seed: Great Cobol
G_Manufacture = false
G_Feeding = false
G_Assist = nil
G_TargettedBuff = true
G_Heal = false
G_LogChatMessage = false
G_MeleeAttack = true
G_SelfBuff = true
G_UseAShot = true
G_Debug = false
G_EquipedRHandItem = nil
G_EquipedLHandItem = nil
G_MagicBuffs = true
G_MeleeBuffs = true
G_ProximityWarning = false
--
G_Spoil = true
G_AgravateArea = false
G_SowSeed = true
G_LastBeep = nil
G_MakeCPPots = false
--
G_PickupCW = false
G_Beep = true
G_Detect = ""

G_DWD = false

G_AttackAtribute = "Dark"
-- Dark  Holy
-- Earth Wind 
-- Fire  Water

G_PrefferedWeaponType = "Blunt"

G_NormalHeal = false
G_BattleHeal = false
G_GroupHeal = false

G_PhysicalSkillConstant = 0.872942576
G_StepNext = 999
G_StepTime = 0

G_FailedPickups = {}
G_FailedPickupID = 0
G_FailedPickupCount = 0

G_ToggleSkillsOn = true

-- Rest
function NeedHealingPotion() return ((LineageII.PlayerHP()+50) >= LineageII.PlayerMaxHP()); end
G_NeedsToRestMPPct = .08 -- 8%
G_NeedsToRestHPPct = .98
G_Rest = false
G_NextRestTime = 0.0

--[=[
]=]--
function CWObtained()
  G_Beep = false
  G_Assist = nil
  G_Spoil = false
  G_Rest = false
  --G_Unattanded = false
  G_MeleeAttack = true
  G_NeedsToRestMPPct = .01
  G_NeedsToRestHPPct = .50
end


--[=[
]=]--
function SteppedAction()
  if (G_Time < G_StepTime) then
    return false
  end
  --
  if (G_StepNext == nil) then G_StepNext = 1 end
  --
  if (G_StepNext == 1) then 
    ChatWnd.ExecuteCommand("+WTS: Blah blah blah.") 
  end
  --
  if (G_StepNext == 2) then 
    ChatWnd.ExecuteCommand("+WTS: Blah blah blah.")  
  end
  --
  if (G_StepNext == 3) then 
    ChatWnd.ExecuteCommand("+WTB: Blah blah blah.") 
  end
  --
  if (G_StepNext == 4) then 
    ChatWnd.ExecuteCommand("+WTB: Blah blah blah.") 
  end
  --
  --
  G_StepTime = G_Time + 12.0
  G_StepNext = G_StepNext + 1;
  return true
end


--[=[
ShowWindow('UnrefineryWnd')
Wnd.m_RefineryWnd_Main.ShowWindow()

ShowWindow('RefineryWnd')
Wnd.m_RefineryWnd_Main.ShowWindow()
]=]--
function ShowWindow(Name)
  Wnd = SafeUObjects(string.format('%s Transient.%s0', Name, Name))
  Engine.Dump(Wnd)
  --Window = Engine.UObjects[Name]
  --if (Window ~= nil) then 
  --  Window.ShowWindow()
  --  Window.EnableWindow()
  --end
end



--[=[

Little Wing Quest Mobs
----------------------	        
G_FarmedNPCs = {"Resurrected Temple Knight"}	-- Pagan Temple		1   
G_FarmedNPCs = {"Pytan"}			-- Antharas' Lair	2
G_FarmedNPCs = {"Pterosaur"}			-- PI				                      
G_FarmedNPCs = {"Nephilim Commander"}		-- Dark Omens		4       
G_FarmedNPCs = {"Seal Archangel"}		-- ToI(10)		5
G_FarmedNPCs = {"Spiked Stakato Baby"}		-- Stakato Nest		6      
G_FarmedNPCs = {"Sairon"}			-- Devil Isle		7 
G_FarmedNPCs = {"Dark Water Dragon"}		-- CH			8	
G_FarmedNPCs = {"Guardian of the Holy Land"}	-- MoS			9                       

 8*15 120 Mold Lubricant
19*15 285 Mold Glue
37*15 555 Mold Hardener

G_FarmedNPCs = {"Tomb Preacher","Lilim Court Knight", "Nephilim Commander", "Lesser Ancient Warrior"}
PC.Pawn.Location.Z = PC.Pawn.Location.Z - 100

]=]--

--[=[
]=]--
function Augment()
  local aTargetItem = Engine.New(FItemID)
  --aTargetItem.ClassID = 6608
  --aTargetItem.ServerID = 268895046

  local aRefineItem = Engine.New(FItemID)
  --aRefineItem.ClassID = 8732 -- 8732 269261698 5 Life Stone: level 76 (24)
  --aRefineItem.ServerID = 269261698 

  local aGemStone = Engine.New(FItemID)
  --aGemStone.ClassID = 2131 -- 27  2131 269491813 5 Gemstone C (175)
  --aGemStone.ServerID = 269491813 

  CRefineryAPI.ConfirmTargetItem(aTargetItem) -- Weapon
  CRefineryAPI.ConfirmRefinerItem(aTargetItem,aRefineItem) --Stone
  CRefineryAPI.ConfirmGemStone(aTargetItem,aRefineItem,aGemStone,25) -- Gemstone
  CRefineryAPI.RequestRefine(aTargetItem,aRefineItem,aGemStone,25)
end


--[=[
]=]--
function DeAugment()
  local aTargetItem = Engine.New(FItemID)
  --aTargetItem.ClassID = 6608 -- 25  6608 268895046 0 Arcana Mace (1)
  --aTargetItem.ServerID = 268895046

  CRefineryAPI.ConfirmCancelItem(aTargetItem)
  CRefineryAPI.RequestRefineCancel(aTargetItem)
end

--Engine.Load('xxx.lua')
G_FarmingRange = 1000
G_BotOn=true



--[=[
--------
--------

Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
G_BotOn = true
ChatWnd.ExecuteCommand("/walk")
G_Beep=false
G_Heal = true
G_NormalHeal = true
ChatWnd.ExecuteCommand("/target Human Nuker Name") 
ChatWnd.ExecuteCommand("/invite Human Nuker Name") 


Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
G_BotOn = true
G_FarmingRange = 1000
G_FarmedNPCs = {"Solina Brother", "Silent Seeker"}
ChatWnd.ExecuteCommand("/walk")
G_Beep=false
G_PickupCW = false
G_NeedsToRestMPPct = .08
G_NeedsToRestHPPct = .90
G_LootDistance = 500

--------
--Dwarf Name
--------
Engine.Load('xxx.lua')
G_ProximityWarning = false
G_Manufacture=true
G_BotOn=true

--------
--Kamael Name
--------
Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
ChatWnd.ExecuteCommand("/target Dwarf Name") 
ChatWnd.ExecuteCommand("/invite Dwarf Name") 
G_PhysicalSkillConstant = 0.76
G_BotOn=true

--------
--Dwarf Name
--------
Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
G_FarmedNPCs = {"Torfe","Perum","Ossiud"}
G_FarmedNPCs = {"Delu Lizardman Commander", "Delu Lizardman Shaman"}
G_FarmingRange = 2500
G_Spoil=false
G_SowSeed=true
G_Rest=false
G_PickupCW = false
G_Beep = false
G_BotOn = true
G_LootDistance = 500

--------
--WoA
--------
--Human Name
Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
G_FarmingRange = 450
G_FarmedNPCs = {"Sly Hound Dog"}
G_ChampionProtection = true
G_TargettedBuff=true
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)
G_BotOn = true

--------
--PRAYER
--------
--Dwarf Name
Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
G_PhysicalSkillConstant = 0.70
G_Spoil = false
G_SowSeed = false
G_BotFast = true
G_ChampionProtection = false
G_FarmingRange = 750
G_FarmedNPCs = {"Failan's Guard"}
G_FarmedNPCs = {"Darion's Enforcer", "Darion's Executioner", "Keltas"}
G_FarmedNPCs = {"Dark Water Dragon", "Shade", "Water Dragon Detractor"}
--G_Unattanded = true
G_ScriptStartTime = PC.Level.TimeSeconds
G_ProximityWarning = true
G_AttackAtribute = "Holy"
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)
G_BotOn = true

G_FarmingRange = 75
G_FarmedNPCs = {"Darion's Enforcer", "Darion's Executioner", "Keltas"}

G_Spoil = true
G_SowSeed = false
G_AgravateArea = true
G_FarmedNPCs = {"Tomb Preacher","Lilim Court Knight", "Nephilim Commander", "Lesser Ancient Warrior"} -- EAA & Wings Quest

--G_Stand = true
--G_Detect = "Slayer"
G_FarmedNPCs = {"Pterosaur","Deinonychus","Wild Strider","Ornithomimus"}	                      
G_LootDistance = 50
G_FarmingRange = 400
G_Spoil = true
G_AgravateArea = true

--Orc Healer Name
Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
ChatWnd.ExecuteCommand("/target Dwarf Name") 
ChatWnd.ExecuteCommand("/invite Dwarf Name") 
G_PhysicalSkillConstant = 0.62 -- 525 Orc Healer Name Atk. Spd
--G_PhysicalSkillConstant = 0.68 -- 387 Elf Blade Dancer Name Atk. Spd
G_Heal = true
G_Beep = false
G_TargettedBuff=true
G_MeleeBuffs = true
G_MagicBuffs = false
--G_Unattanded = true
G_ProximityWarning = true
G_ScriptStartTime = PC.Level.TimeSeconds
G_AttackAtribute = "Holy"
G_BotOn = true
G_LootDistance = 250
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)

--Bishop Name -- Whitey healing
Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
G_Heal = true
G_NormalHeal = true
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)
G_DWD = true

------
-- MoS
------
--Human Nuker Name
Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
G_NeedsToRestMPPct = .90
G_NeedsToRestHPPct = .98
G_PhysicalSkillConstant = 0.80310717
G_ChampionProtection = false
G_FarmingRange = 900
G_FarmedNPCs = {"Silent Seeker", "Solina Brother"}
G_FarmedNPCs = {"Silent Seeker","Solina Brother","Solina Lay Brother","Monastic Crusader","Monastic Pilgrim"}
G_FarmedNPCs = {"Silent Seeker","Solina Brother","Solina Lay Brother","Monastic Crusader","Monastic Pilgrim","Monastery Guardian"}
--G_LootDistance = 0
--G_Unattanded = true
G_ScriptStartTime = PC.Level.TimeSeconds
G_ProximityWarning = true
G_MeleeAttack=false
G_Rest=false
ChatWnd.ExecuteCommand("/walk") 
G_AttackAtribute = "Dark"
G_BotOn = true
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)

G_FarmedNPCs = {"Disciples of Punishment", "Disciples of Authority"}


--Bishop Name
Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
ChatWnd.ExecuteCommand("/target Human Nuker Name") 
--ChatWnd.ExecuteCommand("/invite Human Nuker Name") 
G_PhysicalSkillConstant = 0.77 --Bishop Name 360 Atk Spd
--G_PhysicalSkillConstant = 0.70 --Elf Blade Dancer Name 392 Atk. Spd
--G_GroupHeal = true
G_PickupCW = true
G_Beep = false
G_TargettedBuff=true
G_MagicBuffs=true
--G_Unattanded = true
G_ProximityWarning = false
G_ScriptStartTime = PC.Level.TimeSeconds
ChatWnd.ExecuteCommand("/walk") 
G_MeleeBuffs = false
G_AttackAtribute = "Dark"
G_BotOn = true
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)
--G_Heal = true
--G_NormalHeal = true

--Human Name
Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
G_Assist = "Human Nuker Name"
ChatWnd.ExecuteCommand("/walk")
ChatWnd.ExecuteCommand("/invite Human Nuker Name") 
G_Spoil = false
G_SowSeed = false
G_NeedsToRestMPPct = .90
G_NeedsToRestHPPct = .98
G_ChampionProtection = false
G_FarmingRange = 5
G_FarmedNPCs = {"Dark Water Dragon"}
G_LootDistance = 0
--G_Unattanded = true
G_TargettedBuff=true
G_ScriptStartTime = PC.Level.TimeSeconds
G_ProximityWarning = true
G_Rest = false
G_MeleeBuffs = false
G_AttackAtribute = "Dark"
G_PhysicalSkillConstant = 0.82 --Human Name 334 Atk. Spd 
G_PhysicalSkillConstant = 0.72 --Human Name 384 Atk. Spd 
G_BotOn = true
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)

--Elf Blade Dancer Name
Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
G_Spoil = false
G_SowSeed = false
G_NeedsToRestMPPct = .90
G_NeedsToRestHPPct = .98
G_ChampionProtection = false
G_FarmingRange = 5
G_LootDistance = 0
--G_Unattanded = true
G_TargettedBuff = true
G_ScriptStartTime = PC.Level.TimeSeconds
G_ProximityWarning = true
G_Rest = false
G_MeleeBuffs = false
G_MagicBuffs = true
G_AttackAtribute = "Dark"
G_BotOn = true
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)

--------
-- KETRA
--------
Engine.Load('xxx.lua')
G_ScriptStartTime = PC.Level.TimeSeconds
G_Spoil = true
G_Rest = true
G_SowSeed = true
--G_BotFast = true
--G_Unattanded = true
G_FarmingRange = 400
G_ChampionProtection = false
G_FarmedNPCs = {"Ketra Orc Raider"}
G_FarmedNPCs = {"Ketra Orc Battalion Commander"}
G_ProximityWarning = true
G_Seeds = {6727}
G_BotOn = true
G_MakeCPPots = true
G_AttackAtribute = "Water"
G_Stand=false
G_BotOn = true
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)

--Poleaxing
G_PhysicalSkillConstant = 0.70
G_Rest = false
G_SowSeed = false
G_FarmedNPCs = {"Ketra Orc White Captain", "Ketra Orc General", "Ketra Orc Lieutenant"}
G_FarmedNPCs = {"Ketra Orc Grand Seer", "Ketra Prophet", "Prophet's Guard", "Prophet's Aide"}
G_FarmedNPCs = {"Ketra Orc Footman", "Ketra Orc Raider"} -- , "Ketra Orc Shaman"
--G_FarmedNPCs = {"Ketra Orc Warrior", "Ketra Orc Medium", "Ketra Orc Elite Soldier", "Ketra Orc White Captain"}
--G_FarmedNPCs = {"Crypt Preacher", "Lesser Ancient Scout", "Nephilim Royal Guard", "Lilim Slayer"}
G_FarmingRange = 85
G_Spoil = true
G_AgravateArea = true
G_Stand = true
G_LootDistance = 40
G_AttackAtribute = "Water"
G_EmergencyBSOEHPPercent = .05
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)

--Orc Healer Name
Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
ChatWnd.ExecuteCommand("/target Dwarf Name") 
ChatWnd.ExecuteCommand("/invite Dwarf Name") 
G_PhysicalSkillConstant = 0.62 -- 525 Orc Healer Name Atk. Spd
G_PhysicalSkillConstant = 0.70 -- 387 Elf Blade Dancer Name Atk. Spd
G_Heal = true
G_Beep = false
G_TargettedBuff=true
--G_Unattanded = true
G_ProximityWarning = false
G_ScriptStartTime = PC.Level.TimeSeconds
G_BotOn = true
G_LootDistance = 350
G_AttackAtribute = "Water"
G_Heal=true
G_MeleeBuffs = true
G_MagicBuffs = false
--G_NormalHeal = true
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)

--Elf Blade Dancer Name
Engine.Load('xxx.lua')
print('Player: '..LineageII.PlayerName())
G_Spoil = false
G_SowSeed = false
G_NeedsToRestMPPct = .90
G_NeedsToRestHPPct = .98
G_ChampionProtection = false
G_FarmingRange = 5
G_LootDistance = 0
--G_Unattanded = true
G_TargettedBuff = true
G_ScriptStartTime = PC.Level.TimeSeconds
G_ProximityWarning = true
G_Rest = false
G_MeleeBuffs = true
G_MagicBuffs = false
G_AttackAtribute = "Holy"
G_BotOn = true
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)

---------
-- Etc...
---------

-- Away
G_MeleeAttack = true
G_PickupCW = true
G_ProximityWarning = false
G_Beep = false
G_Unattanded = true
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*3)
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*1)
G_ScriptStartTime = PC.Level.TimeSeconds 

-- Attended
G_ProximityWarning = true
G_Beep = true
G_Unattanded = false
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)

--Go to TVT
G_Rest = false
G_MakeCPPots = false
G_ProximityWarning = false
G_Unattanded = false
G_BotOn = false

--CP Pots
Engine.Load('xxx.lua')
G_InCombat = false
G_MakeCPPots = true
G_ScriptStartTime = PC.Level.TimeSeconds + (3600*16)

Engine.Restart()

G_PickupCW = false
G_Beep = true

G_PickupCW = true
G_LootDistance = 350
G_Beep = false

G_Debug = false

G_Olympiad = true
G_PvP=true

PC.ConsoleCommand('JOYPAD InventoryOpen')
PC.ConsoleCommand('JOYPAD FixedDefaultCamera UP')

PC.ConsoleCommand('ghost')


PC.ConsoleCommand('flush')
PC.ConsoleCommand('obj garbage')
PC.ConsoleCommand('showactors')

PC.ConsoleCommand('setres 800x600x32')

ChatWnd.ExecuteCommand("/walk") 
G_NeedsToRestMPPct = .01
G_NeedsToRestHPPct = .01
G_TargettedBuff=true
G_MagicBuffs=true
G_Stand=true
G_MeleeAttack = false

PC.Pawn.Location.Z = PC.Pawn.Location.Z + 100
G_EmergencyBSOEHPPercent = .0001

]=]--

G_SpoiledNPCs = {"Triol's High Priest","Pronghorn Spirit","Satyr","Sacrificed Man","Kranrot","Ketra Orc Battalion Commander","Nephilim Royal Guard","Lilim Slayer","Magma Drake","Blazing Ifrit","Ketra Prophet","Grazing Elder Kookaburra","Sly Hound Dog"}

G_Olympiad = false
--
G_AutoAttackSkills = true
G_AttackingSkillsOn = true

-- Dead / Dying Target Actions
GlobalDeadTargetTime = 0.0
GlobalDyingTargetTime = 0.0

--Chat
G_LastChatMessage = nil

--MoveTo
G_MoveTo = true
G_NextMoveToTime = 0.0

G_EmergencyBSOE = false
G_EmergencyBSOEHPPercent = .15

-- C O M B A T
-- -----------
G_PvP = false
G_TvT = false
G_Force = false
G_Stand = false

G_NextCombatTime = 0.0
G_ToggleSkillTime = 0.0
G_InCombat = false
GlobalDeadTarget = 1
G_CombatStage = nil

GlobalLastPlayerHPDelta = 0
GlobalLastPlayerHP = 0
GlobalLastPlayerMPDelta = 0
GlobalLastPlayerMP = 0
GlobalLastTargetHPDelta = 0
GlobalLastTargetHP = 0

-- A B N O R M A L   S T A T E S
-- -----------------------------
G_Petrified = false
G_Stunned = false
G_Poisoned = false
G_Sleeping = false
G_Bleeding = false

-- Loot
G_LootDistance = 250
G_LootTime = 0.0
G_SpoilActivated = false
G_SeedActivated = false

G_NextKeyEventTime = 0
G_BotOn = false
G_BotFast = false

G_NextCastTime = 0.0
G_NextUseTime = 0.0
G_ReevaluationItemTime = {}
G_NextItemTime = {}
G_NextSkillTime = {}
G_DelayForPet = nil

G_AttackLagCount = 0
G_PetAttackLagCount = 0
G_MaxAttackLagCount = 6
G_CannotSeeTarget = false
G_FarmingRange = 100

G_FarmedNPCs = {"Gremlin"}	-- The start


G_DisgardItems = {
--   A     C     E     F     G     H     I     L     N     O     R     S     T    II         
--3875, 3876, 3877, 3878, 3879, 3880, 3881, 3882, 3883, 3884, 3885, 3886, 3887, 3888
3878, 3886, 3887,
--, 6403, 6404, 6405 -- Fireworks
--, 6392, 6393 -- Medals
-- (Not used) Material (Trunk, Thread, Coarse Bone Powder, Leather, Cord)
1663,1678,1687,1689,1692,
--Spellbooks
1047,1048,1049,1050,1051,1052,1053,1054,1055,1056,1057,1058,1059,1095,1096,1097,1098,1099,1150,1151,1152,1294,1294,1370,1371,1372,1377,1378,1379,1380,1381,1382,
1383,1384,1385,1386,1387,1388,1389,1390,1391,1392,1393,1394,1395,1396,1397,1398,1399,1400,1401,1402,1403,1404,1405,1406,1407,1408,1409,1410,1411,1412,1413,1414,
1415,1416,1417,1418,1512,1513,1514,1515,1516,1517,1667,1668,1669,1670,1671,3039,3040,3041,3042,3043,3044,3045,3046,3047,3048,3049,3050,3051,3052,3053,3054,3055,
3056,3057,3058,3059,3060,3061,3062,3063,3064,3065,3066,3067,3068,3069,3070,3071,3072,3073,3074,3075,3076,3077,3078,3079,3080,3081,3082,3083,3084,3085,3086,3087,
3088,3089,3090,3091,3092,3093,3094,3095,3096,3097,3098,3099,3100,3101,3102,3429,3430,3431,3432,3941,3942,3944,4200,4201,4203,4206,4207,4208,4906,4907,4908,4909,
4910,4911,4912,4913,4914,4916,4917,4918,4919,4920,4922,4923,4924,4928,4929,4930,4931,4932,4933,4934,4935,5013,5014,5015,5809,5810,5811,5812,5813,5814,5815,5816,
5916,6352,6398,7638,7639,7640,7641,7642,7643,7644,7645,7646,7647,7648,7649,7650,7651,7652,7653,7654,7655,7656,7657,7658,7659,7660,7661,7662,7663,7664,7665,7666,
7667,7668,7669,7670,7671,8380,8381,8382,8383,8384,8385,8386,8387,8388,8389,8392,8393,8394,8395,8396,8397,8398,8399,8400,8401,8402,8616,8617,8877,8878,8879,8880,
8881,8882,8883,8884,8890,8891,8899,8900,8901,8902,8903,8904,8905,8906,8907,8908,8945,8946,
10099,10100,10101,10102,10103,10104,10107,10108,10109,10110,10111,10203,
--Amulets
1518,1519,1520,1521,1522,1523,1524,1525,1526,1527,1528,1529,1530,1531,1532,1533,1534,1535,1536,1537,1856,3103,3104,3105,3106,3107,3108,3109,3110,3111,3112,3113,
3114,3115,3116,3117,3118,3943,4204,4205,4925,4926,4927,6350,6351,6395,6396,6397,7672,7673,7674,7675,7676,7835,8390,8391,8885,8886,8887,8888,8889,
10105,10106,
--Battle Manuals
10025,10026,10027,10028,10029,10030,10031,10032,10033,10034,10035,10036,10037,10038,10039,10040,10041,10042,10043,10044,10045,10046,10047,10048,10049,10050,10051,
10052,10053,10054,10055,10056,10057,10058,10059,10060,10061,10062,10063,10064,10065,10066,10067,10068,10069,10070,10071,10072,10073,10074,10075,10076,10077,10078,
10079,10080,10081,10082,10083,10084,10085,10086,10087,10088,10089,10090,10091,10092,10093,10094,10095,10096,10097,10098,10180,10181,10182,10183,10184,10185,10186,
10187,10188,10189,10190,10191,10192,10193,10194,10195,10196,10204,10275,10276,10596,10597,10598,10599,10600,10601,10602,10603,10604,10605,
--Herb of Doubt
10657,10656,10655 
}


G_Pickups = {"coin","drop_add_buffslot","drop_attack_speed_up","drop_bark","drop_bone","drop_box","drop_branch","drop_coin_of_fair",
"drop_coke","drop_critical_up","drop_cross_stick","drop_crystal","drop_dice","drop_earring","drop_jewel","drop_jewel_box","drop_leaf",
"drop_leather","drop_lesser_potion","drop_lump","drop_magic_flower","drop_magic_speed_up","drop_meat","drop_mineral_general",
"drop_mineral_rare","drop_mineral_unique","drop_mochi","drop_mold","drop_mouse","drop_move_up","drop_necklace","drop_nvidia",
"drop_paper","drop_penalty_recovery","drop_piece_of_jewel","drop_piece_of_metal","drop_piece_of_wood","drop_plate","drop_potion",
"drop_powder","drop_quiver","drop_recovery_set","drop_ring","drop_rune","drop_sack","drop_scroll","drop_skein","drop_spell_book",
"drop_spirit_bullet","drop_squares","drop_super_cp_potion","drop_super_hp_potion","drop_super_mp_potion","drop_sword_body",
"drop_talisman","drop_test_tube","drop_ticket","drop_trunk_of_a_tree","drop_warrior_set","drop_priest_set","drop_herb_of_bighead",
"drop_herb_of_vamprbic_rage"}



--[=[
]=]--
function AttributeResist()
  local AttributeSkill = nil
  local AttributeItem = nil

  if (G_AttackAtribute == "Fire") then
    AttributeSkill = 2336 -- Water Resist Potion Resistance to the element of water is increased.
    AttributeItem = 9998 -- Water Potion Increases defense against water attacks by 30 for 10 minutes.
  end
  if (G_AttackAtribute == "Water") then
    AttributeSkill = 2335 -- Fire Resist Potion Resistance to the element of fire is increased.
    AttributeItem = 9997 --  Fire Potion Increases defense against fire attacks by 30 for 10 minutes.
  end
  if (G_AttackAtribute == "Wind") then
    AttributeSkill = 2338 -- Earth Resist Potion Resistance to the element of earth is increased.
    AttributeItem = 9999 --  Earth Potion Increases defense against earth attacks by 30 for 10 minutes.
  end
  if (G_AttackAtribute == "Earth") then
    AttributeSkill = 2337 -- Wind Resist Potion Resistance to the element of wind is increased.
    AttributeItem = 10000 -- Wind Potion Increases defense against wind attacks by 30 for 10 minutes.
  end
  if (G_AttackAtribute == "Holy") then
    AttributeSkill = 2340 -- Unholy Resist Potion Increases the resistance to dark element.
    AttributeItem = 10001 -- Dark Potion Increases defense against dark attacks by 30 for 10 minutes.
  end
  if (G_AttackAtribute == "Dark") then
    AttributeSkill = 2339 -- Holy Resist Potion Increases the resistance to holy element.
    AttributeItem = 10002 -- Divine Potion Increases defense against divine attacks by 30 for 10 minutes.
  end

  if (AttributeItem == nil) then
    return false
  end 

  local RemainSkillTime = GetAbnormalRemainTime(AttributeSkill)
  if (RemainSkillTime == 0) then
    -- Keep re-evaluating for 2.5 seconds b4 allowing second part to succeed
    if (G_ReevaluationItemTime[AttributeItem] == nil) then
      G_ReevaluationItemTime[AttributeItem] = G_Time + 2.5
    else
      if (G_Time >= G_ReevaluationItemTime[AttributeItem]) then
        G_NextItemTime[AttributeItem] = 0.0
      end
    end
  else
    G_ReevaluationItemTime[AttributeItem] = nil
  end

  if (ItemCount(AttributeItem) > 0) then
    if ((G_NextItemTime[AttributeItem] == nil) or (G_Time >= G_NextItemTime[AttributeItem])) then
      if (UseItem(AttributeItem)) then
        --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(AttributeItem)))
        G_NextItemTime[AttributeItem] = G_Time + 1.0
        G_NextCastTime = G_Time + 1.0
        G_ReevaluationItemTime[AttributeItem] = nil
      end
    end
  end
end


--[=[
]=]--
G_ExpTimeStart = 0
G_ExpLowStart = 0
G_ExpHighStart = 0
G_ExpTimeLast = 0
G_ExpLowLast = 0
G_ExpHighLast = 0
G_ExpRate = "nil"
function CalculateExpRate()
  if (G_ExpLowLast ~= LineageII.PlayerExpLow()) then
    if (G_ExpLowLast == 0) then
      G_ExpTimeLast = PC.Level.TimeSeconds
      G_ExpLowLast = LineageII.PlayerExpLow()
      G_ExpHighLast = LineageII.PlayerExpHigh()
      G_ExpRate = "Starting"
    else
      G_ExpTimeLast = PC.Level.TimeSeconds
      G_ExpLowLast = LineageII.PlayerExpLow()
      G_ExpHighLast = LineageII.PlayerExpHigh()
      if (G_ExpLowStart == 0) then
        G_ExpTimeStart = PC.Level.TimeSeconds
        G_ExpLowStart = LineageII.PlayerExpLow()
        G_ExpHighStart = LineageII.PlayerExpHigh()
        G_ExpRate = "Initialised"
      else
        local ExpRate = ((G_ExpLowLast-G_ExpLowStart)*60)/(G_ExpTimeLast - G_ExpTimeStart) 
        if (ChatWnd ~= nil) then
          local ExpForLevel = ChatWnd.GetExpByPlayerLevel(LineageII.PlayerLevel(), ExpForLevel)
          local ExpForLevelPlus1 = ChatWnd.GetExpByPlayerLevel(LineageII.PlayerLevel()+1, ExpForLevelPlus1)
          local RatePerMin =  ExpRate / (ExpForLevelPlus1.nRight - ExpForLevel.nRight)
          G_ExpRate = string.format('Rate/min: %f%% ', RatePerMin*100)
          --G_ExpRate = string.format('Cummulative: %f', (G_ExpLowLast-G_ExpLowStart)*100 / (ExpForLevelPlus1.nRight - ExpForLevel.nRight))
          Engine.Log(G_ExpRate)
        end
      end
    end
  end
end


--[=[

--[=[
]=]--
function dropA()
  local ItemID = Engine.New(FItemID)
  ItemID.ClassID = 6656
  ItemID.ServerID = 268524954
  InventoryWnd.RequestDropItem(ItemID, 1, PC.Pawn.Location)
end


--[=[
]=]--
function list_iter(t)
  local i = 0
  local n = table.getn(t)
  return function ()
    i = i + 1
    if i <= n then return t[i] end
  end
end


--[=[
]=]--
function LVector(X, Y, Z)
  return {X=X, Y=Y, Z=Z} 
end


--[=[
]=]--
Polygon = { 
 LVector(10, 20, 0)
,LVector(30, 40, 0)
,LVector(50, 60, 0) 
} 
--http://www.ecse.rpi.edu/Homepages/wrf/Research/Short_Notes/pnpoly.html
function PosInPolygon(X, Y)
  local i
  local j
  local c = false

  i = 1
  j = # Polygon

  while (i <= # Polygon) do
    if ((((Polygon[i].Y <= Y) and (Y < Polygon[j].Y)) 
    or ((Polygon[j].Y <= Y) and (Y < Polygon[i].Y))) and (X < (Polygon[j].X - Polygon[i].X) * (Y - Polygon[i].Y) / (Polygon[j].Y - Polygon[i].Y) + Polygon[i].X)) then
      c = not c
    end
    j = i
    i = i + 1
  end 
  return c
end


--[=[
]=]--
function PosInCylinderRange(X, Y, Z, Range, Height)
  if (PC and PC.Pawn) then
     local Distance = math.sqrt((X-PC.Pawn.Location.X)^2 + (Y-PC.Pawn.Location.Y)^2)
     if (Distance <= Range) then
       if (math.abs(Z-PC.Pawn.Location.Z) <= Height) then
         return true
       end 
     end
  end
  return false
end


--[=[
]=]--
function PosInSphereRange(X, Y, Z, Range)
  if (PC and PC.Pawn) then
     local Distance = math.sqrt((X-PC.Pawn.Location.X)^2 + (Y-PC.Pawn.Location.Y)^2 + (Z-PC.Pawn.Location.Z)^2)
     if (Distance <= Range) then
         return true
     end
  end
  return false
end


--[=[
]=]--
function SetDirection(ToVector)
   local VDelta = Engine.New(FVector)
   local Rotation = Engine.New(FRotator)

   VDelta = PC.Subtract_VectorVector(ToVector, PC.Pawn.Location)
   --print('  VDelta.X='..tostring(VDelta.X)..'; VDelta.Y='..tostring(VDelta.Y)..'; VDelta.Z='..tostring(VDelta.Z))
   Rotation = PC.Vector2Rotator(VDelta)

   if (Rotation.Yaw > 65536) then Rotation.Yaw = Rotation.Yaw - 65536 end 
   if (Rotation.Yaw < 0) then Rotation.Yaw = Rotation.Yaw + 65536 end 
   --print('  Rotation.Roll='..tostring(Rotation.Roll)..'; Rotation.Pitch='..tostring(Rotation.Pitch)..'; Rotation.Yaw='..tostring(Rotation.Yaw))
   PC.Pawn.DesiredRotation.Yaw = Rotation.Yaw
end


--[=[
]=]--
function Shop()
  MultiSellWnd.OnEvent(2530, "shopID=313820003")
  MultiSellWnd.OnEvent(2540, "index=0 type=1 ID=100000 refineryOp1=0 refineryOp2=0 classID=7634 slotBitType=0 itemType=5 itemCount=1 enchant=0 OutputRefineryOp1=0 OutputRefineryOp2=0") 
  MultiSellWnd.OnEvent(2550, "ID=100000 refineryOp1=0 refineryOp2=0 ClassID=7187 count=55 enchant=0 inputRefineryOp1=0 inputRefineryOp2=0") 
  MultiSellWnd.OnEvent(2540, "index=0 type=1 ID=200000 refineryOp1=0 refineryOp2=0 classID=7619 slotBitType=0 itemType=5 itemCount=1 enchant=0 OutputRefineryOp1=0 OutputRefineryOp2=0") 
  MultiSellWnd.OnEvent(2550, "ID=200000 refineryOp1=0 refineryOp2=0 ClassID=7187 count=80 enchant=0 inputRefineryOp1=0 inputRefineryOp2=0") 
  MultiSellWnd.OnEvent(2540, "index=0 type=1 ID=300000 refineryOp1=0 refineryOp2=0 classID=7635 slotBitType=0 itemType=5 itemCount=1 enchant=0 OutputRefineryOp1=0 OutputRefineryOp2=0") 
  MultiSellWnd.OnEvent(2550, "ID=300000 refineryOp1=0 refineryOp2=0 ClassID=7187 count=55 enchant=0 inputRefineryOp1=0 inputRefineryOp2=0") 
  MultiSellWnd.OnEvent(2540, "index=0 type=1 ID=400000 refineryOp1=0 refineryOp2=0 classID=7629 slotBitType=0 itemType=5 itemCount=1 enchant=0 OutputRefineryOp1=0 OutputRefineryOp2=0")
  MultiSellWnd.OnEvent(2550, "ID=400000 refineryOp1=0 refineryOp2=0 ClassID=7187 count=150 enchant=0 inputRefineryOp1=0 inputRefineryOp2=0")
  MultiSellWnd.OnEvent(2540, "index=0 type=1 ID=500000 refineryOp1=0 refineryOp2=0 classID=7630 slotBitType=0 itemType=5 itemCount=1 enchant=0 OutputRefineryOp1=0 OutputRefineryOp2=0")
  MultiSellWnd.OnEvent(2550, "ID=500000 refineryOp1=0 refineryOp2=0 ClassID=7187 count=150 enchant=0 inputRefineryOp1=0 inputRefineryOp2=0")
  MultiSellWnd.OnEvent(2540, "index=0 type=1 ID=600000 refineryOp1=0 refineryOp2=0 classID=7631 slotBitType=0 itemType=5 itemCount=1 enchant=0 OutputRefineryOp1=0 OutputRefineryOp2=0")
  MultiSellWnd.OnEvent(2550, "ID=600000 refineryOp1=0 refineryOp2=0 ClassID=7187 count=150 enchant=0 inputRefineryOp1=0 inputRefineryOp2=0")
  MultiSellWnd.OnEvent(2540, "index=0 type=1 ID=700000 refineryOp1=0 refineryOp2=0 classID=7632 slotBitType=0 itemType=5 itemCount=1 enchant=0 OutputRefineryOp1=0 OutputRefineryOp2=0")
  MultiSellWnd.OnEvent(2550, "ID=700000 refineryOp1=0 refineryOp2=0 ClassID=7187 count=150 enchant=0 inputRefineryOp1=0 inputRefineryOp2=0")
  MultiSellWnd.OnEvent(2540, "index=0 type=1 ID=800000 refineryOp1=0 refineryOp2=0 classID=7633 slotBitType=0 itemType=5 itemCount=1 enchant=0 OutputRefineryOp1=0 OutputRefineryOp2=0")
  MultiSellWnd.OnEvent(2550, "ID=800000 refineryOp1=0 refineryOp2=0 ClassID=7187 count=500 enchant=0 inputRefineryOp1=0 inputRefineryOp2=0")
  MultiSellWnd.OnEvent(2560, "(null)") 
end


--[=[
]=]--
function PrintTextToChatWindow(Text)
  local Color = Engine.New(FColor)

  Color.R = 128
  Color.G = 128
  Color.B = 128
  Color.A = 255
  if (type(Text) == "string") then
    ChatWnd.NormalChat.AddString(Text, Color)
  end
end


--[=[
]=]--
function ItemCount(ClassID)
  if (InventoryWnd == nil) then
    return 0
  end
  local ItemID = Engine.New(FItemID)
  ItemID.ClassID = ClassID
  if (type(ClassID) == "number") then
    return InventoryWnd.GetInventoryItemCount(ItemID)
  else
    return 0
  end
end


--[=[
]=]--
function ItemExists(ServerID)
  if (InventoryWnd == nil or InventoryWnd.m_invenItem == nil) then
    return 0
  end
  local ReturnValue = false
  local Info = nil
  for Index = 0,InventoryWnd.m_invenItem.GetItemNum()-1 do
    ReturnValue, Info = InventoryWnd.m_invenItem.GetItem(Index, Info, ReturnValue)
    if (ReturnValue) then
      if (Info.Id.ServerID == ServerID) then
        return true
      end
    end
  end
  return false
end


--[=[
]=]--
function ListActiveSkills()
  if (MagicSkillWnd == nil) then
    return 0
  end
  local i
  for i=0,7 do
    local ReturnValue = false
    local Info = nil
    for Index = 0,MagicSkillWnd.m_Item[i].GetItemNum()-1 do
      ReturnValue, Info = MagicSkillWnd.m_Item[i].GetItem(Index, Info, ReturnValue)
      if (ReturnValue) then
        if (Info.Id.ClassID ~= -1) then
          print(string.format("%2.i %4.i %s (%i)", Index, Info.Id.ClassID, Info.Name, Info.Level))
        end
      end
    end 
  end
end


--[=[
]=]--
function ListPassiveSkills()
  if (MagicSkillWnd == nil) then
    return 0
  end
  local i
  for i=0,5 do
    local ReturnValue = false
    local Info = nil
    for Index = 0,MagicSkillWnd.m_Item_p[i].GetItemNum()-1 do
      ReturnValue, Info = MagicSkillWnd.m_Item_p[i].GetItem(Index, Info, ReturnValue)
      if (ReturnValue) then
        if (Info.Id.ClassID ~= -1) then
          print(string.format("%2.i %4.i %s (%i)", Index, Info.Id.ClassID, Info.Name, Info.Level))
        end
      end
    end 
  end
end


--[=[
ReturnValue = false
local Info = nil
ReturnValue, Info = InventoryWnd.m_invenItem.GetItem(0, Info, ReturnValue)
Engine.Dump(Info)
]=]--
function ListInventoryItems()
  if (InventoryWnd == nil or InventoryWnd.m_invenItem == nil) then
    return 0
  end
  local ReturnValue = false
  local Info = nil
  for Index = 0,InventoryWnd.m_invenItem.GetItemNum()-1 do
    ReturnValue, Info = InventoryWnd.m_invenItem.GetItem(Index, Info, ReturnValue)
    if (ReturnValue) then
      if (Info.Id.ClassID ~= -1) then
        print(string.format("%2.i %5.i %i %i %5.i %s (%i)", Index, Info.Id.ClassID, Info.Id.ServerID, Info.ItemType, Info.Weight*Info.ItemNum, Info.Name, Info.ItemNum))
      end
    end
  end
end


--[=[
]=]--
function ListAllAbout()
  if (PC.Pawn ~= nil) then
    Target = Engine.FindFirstAActor(CPawn)
    while Target do
      if #Target ~= #PC.Pawn then
        local Distance = math.sqrt((Target.Location.X-PC.Pawn.Location.X)^2 + (Target.Location.Y-PC.Pawn.Location.Y)^2)
        local Height = Target.Location.Z-PC.Pawn.Location.Z
        local Text = CUIDATA_USER.GetUserName(Target.CreatureID)
        if (Text ~= nil) then
          print(string.format('%5.0d %i %4.0f %4.0f "%s"', Target.NpcClassID, Target.CreatureID, Distance, Height, Text))
        end
      end
      Target = Engine.FindNextAActor(Target, CPawn)
    end
  end
end


--[=[
]=]--
function ListAllNPCs(Name)
  if (CUIDATA_NPC == nil) then
    return 0
  end
  local NPCID = CUIDATA_NPC.GetFirstID()
  while (NPCID > 0) do
    Text = CUIDATA_NPC.GetNPCName(NPCID)
    if (Text == nil) then
      Text = ""
    end
    if (string.find(Text, Name))
    or (Name == "")
    then
      print(string.format("%4.i %s", NPCID, Text))
    end
    NPCID = CUIDATA_NPC.GetNextID()
  end
end


--[=[
]=]--
function ListAllItems(Text)
  if (CUIDATA_ITEM == nil) then
    return 0
  end
  local ItemID = Engine.New(FItemID)
  ItemID = CUIDATA_ITEM.GetFirstID()
  while (ItemID.ClassID > 0) do
    if (ItemID.ClassID ~= -1) then
      --if (ItemID.ClassID > 9660) then
      Description = CUIDATA_ITEM.GetItemDescription(ItemID)
      if (Description == nil) then
        Description = ""
      end
      Name = CUIDATA_ITEM.GetItemName(ItemID)
      if (Name == nil) then
        Name = ""
      end
      if (string.find(Name, Text))
      or (string.find(Description, Text))
      then
        print(string.format("%4.i %s %s", ItemID.ClassID, Name, Description))
      end
    end
    ItemID = CUIDATA_ITEM.GetNextID()
  end
end


--[=[
]=]--
function ListItem(ID)
  if (CUIDATA_ITEM == nil) then
    return 0
  end
  local ItemID = Engine.New(FItemID)
  ItemID.ClassID = ID
  Text = CUIDATA_ITEM.GetItemDescription(ItemID)
  if (Text == nil) then
    Text = ""
  end
  print(string.format("%4.i %s %s", ItemID.ClassID, CUIDATA_ITEM.GetItemName(ItemID), Text))
end


--[=[
]=]--
function ListAllRecipes()
  if (CUIDATA_RECIPE == nil) then
    return 0
  end
  local Index = 0
  local Text = nil
  local ItemID = Engine.New(FItemID)
  for Index = 0, 9999 do
  --for Index = 600, 999 do
    RecipeMaterialItem = CUIDATA_RECIPE.GetRecipeMaterialItem(Index)
    if (RecipeMaterialItem ~= nil) then
      local RecipeSuccessRate = CUIDATA_RECIPE.GetRecipeSuccessRate(Index)
      ItemID.ClassID = CUIDATA_RECIPE.GetRecipeProductID(Index)
      --print(string.format("%5.i %s (%i%%)", Index, CUIDATA_ITEM.GetItemName(ItemID), RecipeSuccessRate))
      print(string.format("%i %s (%i%%)", Index, CUIDATA_ITEM.GetItemName(ItemID), RecipeSuccessRate))

      local EqualsStringPosition = string.find(RecipeMaterialItem, "=")
      local SpaceStringPosition = string.find(RecipeMaterialItem, " ")
      if (EqualsStringPosition ~= nil) then
        local Maximum = tonumber(string.sub(RecipeMaterialItem, EqualsStringPosition+1, SpaceStringPosition))
        --print('  '..Maximum)
        local ItemID = Engine.New(FItemID)
        for i = 0, Maximum-1 do 
          EqualsStringPosition = string.find(RecipeMaterialItem, "=", EqualsStringPosition+1)
          SpaceStringPosition = string.find(RecipeMaterialItem, " ", SpaceStringPosition+1)
          ItemID.ClassID = tonumber(string.sub(RecipeMaterialItem, EqualsStringPosition+1, SpaceStringPosition))
          local Name = CUIDATA_ITEM.GetItemName(ItemID)
          if (Name == nil) then Name = "" end
          EqualsStringPosition = string.find(RecipeMaterialItem, "=", EqualsStringPosition+1)
          SpaceStringPosition = string.find(RecipeMaterialItem, " ", SpaceStringPosition+1)
          local NeededNum = tonumber(string.sub(RecipeMaterialItem, EqualsStringPosition+1, SpaceStringPosition))
          --print('    '..ItemID.ClassID..' '..NeededNum)
          print('  '..Name..' ('..NeededNum..')')
        end
      end
      --print(string.format("%s", RecipeMaterialItem))
    end
  end
end


--[=[
]=]--
function ListAllObjects(Name)
  local i = 0
  for i = 0, #Engine.UObjects-1 do 
    if Engine.UObjects[i] then
      if (string.find(Engine.FullName(Engine.UObjects[i]), Name)) then
        print(tostring(i)..' = '..Engine.FullName(Engine.UObjects[i]))
      end
    end 
  end
end


--[=[
]=]--
function ListAllSkills(String)
  if (CUIDATA_SKILL == nil) then
    return 0
  end
  local ItemID = Engine.New(FItemID)
  local LastClassID = 0
  local Level = 1  
  ItemID = CUIDATA_SKILL.GetFirstID()
  while (ItemID.ClassID > 0) do
    if (ItemID.ClassID ~= -1) then
      if (LastClassID == ItemID.ClassID) then
        Level = Level + 1 
      else
        Level = 1 
      end 
      LastClassID = ItemID.ClassID
      local Name = CUIDATA_SKILL.GetName(ItemID, Level)
      local Description = CUIDATA_SKILL.GetDescription(ItemID, Level)
      if (Name == nil) then
        Name = "-"
      end
      if (Description == nil) then
        Description = "-"
      end
      if (string.find(Name, String))
      or (string.find(Description, String))
      or (String == "")
      then
        print(string.format("%4.i-%i %s %s", ItemID.ClassID, Level, Name, Description))
      end
    end
    ItemID = CUIDATA_SKILL.GetNextID()
  end
end


--[=[
]=]--
function ListSkill(ID)
  if (CUIDATA_SKILL == nil) then
    return 0
  end
  local ItemID = Engine.New(FItemID)
  ItemID.ClassID = ID
  if (ItemID.ClassID ~= nil) then
    local Name = CUIDATA_SKILL.GetName(ItemID, 1)
    local Description = CUIDATA_SKILL.GetDescription(ItemID, 1)
    if (Name == nil) then
      Name = "-"
    end
    if (Description == nil) then
      Description = "-"
    end
    print(string.format("%4.i-%i %s %s", ItemID.ClassID, 1, Name, Description))
  end
end


--[=[
-- == InventoryWnd.m_invenCount for the other
]=]--
function CountQuestItems()
  if (InventoryWnd == nil or InventoryWnd.m_questItem == nil) then
    return 0
  end
  local ReturnValue = false
  local Info = nil
  local Count = 0
  for Index = 0,InventoryWnd.m_questItem.GetItemNum()-1 do
    ReturnValue, Info = InventoryWnd.m_questItem.GetItem(Index, Info, ReturnValue)
    if (ReturnValue) then
      if (Info.Id.ClassID ~= -1) then
        Count = Count + 1
      end
    end
  end
  return Count
end


--[=[
e.g. Items = {735, 734, 1062, 1374, 6035, 6036}
]=]--
function UseItemsInstantly(Items)
  for Item in list_iter(Items) do
    if (ItemCount(Item) > 0) then
      if ((G_NextItemTime[Item] == nil) or (G_Time >= G_NextItemTime[Item])) then
        if (UseItem(Item)) then
          G_NextItemTime[Item] = G_Time + .5
          --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(Item)))
          return true
        end
      end
    end
  end
  return false
end


--[=[
UseItem(734) -- Haste Potion
]=]--
function UseItem(ClassID)
  if (InventoryWnd == nil) or (InventoryWnd.m_invenItem == nil) then
    return false
  end
  if (G_Time < G_NextUseTime) then
    return false
  end
  if (type(ClassID) == "number") then
    if (ItemCount(ClassID) == 0) then
      return false
    else
      local ItemID = Engine.New(FItemID)
      ItemID.ClassID = ClassID
      local Index = InventoryWnd.m_invenItem.FindItem(ItemID)
      if (Index == -1) then
        return false
      else
        local ReturnValue = false
        local Info = nil
        ReturnValue, Info = InventoryWnd.m_invenItem.GetItem(Index, Info, ReturnValue)
        if (ReturnValue) then
          InventoryWnd.RequestUseItem(Info.Id)
          PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(ItemID.ClassID)))
          G_NextUseTime = G_Time + .8
          return true
        else
          return false
        end
      end
    end
  end
end


--[=[
]=]--
function DestroyItem(ClassID)
  if (InventoryWnd == nil) or (InventoryWnd.m_invenItem == nil) then
    return false
  end
  if (type(ClassID) == "number") then
    local Count = ItemCount(ClassID) 
    if (Count == 0) then
      return false
    else
      local ItemID = Engine.New(FItemID)
      ItemID.ClassID = ClassID
      local Index = InventoryWnd.m_invenItem.FindItem(ItemID)
      if (Index == -1) then
        return false
      else
        local ReturnValue = false
        local Info = nil
        ReturnValue, Info = InventoryWnd.m_invenItem.GetItem(Index, Info, ReturnValue)
        if (ReturnValue) then
          if (InventoryWnd.IsStackableItem(Info.ConsumeType)) then
             InventoryWnd.RequestDestroyItem(Info.Id, Count)
          else
             InventoryWnd.RequestDestroyItem(Info.Id, 1)
          end
          return true
        else
          return false
        end
      end
    end
  end
end


--[=[
]=]--
function DisgardItems()
  if (G_LootTime == nil) or (G_Time >= G_LootTime) then
    for Item in list_iter(G_DisgardItems) do
      if (ItemCount(Item) > 0) then
        DestroyItem(Item)
        PrintTextToChatWindow(string.format("DestroyItem('%s')", InventoryWnd.MakeFullItemName(Item)))
        G_LootTime = G_Time + 2.0
        return
      end
    end
  end
end


--[=[
]=]--
function GiveItemToPet(ClassID)
  if (InventoryWnd == nil) or (InventoryWnd.m_invenItem == nil) then
    return false
  end
  if (CPetAPI == nil) then
    return false
  end
  if (type(ClassID) == "number") then
    local ItemCount = ItemCount(ClassID)
    if (ItemCount == 0) then
      return false
    else
      ItemCount = PetWnd.GetInventoryItemCount(ClassID) -- Check 2 c if its not already there!
      local ReturnValue = false
      ReturnValue = CUIAPI_WINDOW.IsShowWindow("PetWnd", ReturnValue)
      if (ItemCount == 0) 
      and (ReturnValue)
      then
        local ItemID = Engine.New(FItemID)
        ItemID.ClassID = ClassID
        local Index = InventoryWnd.m_invenItem.FindItem(ItemID)
        if (Index == -1) then
          return false
        else
          local ReturnValue = false
          local Info = nil
          ReturnValue, Info = InventoryWnd.m_invenItem.GetItem(Index, Info, ReturnValue)
          if (ReturnValue) then
            CPetAPI.RequestGiveItemToPet(Info.ServerID, ItemCount)
            CPetAPI.RequestPetUseItem(Info.ServerID)
            return true
          else
            return false
          end
        end
      end
    end
  end
end


--[=[
]=]--
function GetPetorServitorPawn(PetorServitorID)
  if (PC.Pawn ~= nil) and (PetorServitorID ~= -1) then
    Pawn = Engine.FindFirstAActor(CPawn)
    while Pawn do
      if #Pawn ~= #PC.Pawn then
        if (PetorServitorID == Pawn.CreatureID) then
          return Pawn
        end
      end
      Pawn = Engine.FindNextAActor(Pawn, CPawn)
    end
  end
  return nil
end


--[=[
]=]--
function SetInput()
  I0 = Engine.UObjects['Input Transient.Input0']
  if (I0 ~= nil) then 
    I0.F9="Gamma +"
    I0.F10="Brightness +"
    I0.F11="Contrast +"
    I0.f="Action"
    I0.S="MoveBackward"
    I0.W="MoveForward"
    I0.Escape="ShowMenu"
    I0.Tilde="Console"
    I0.Shift="FastMove"
    I0.Alt="Sprint"
    I0.Space="Jump"
    I0.Backslash="AltFire"
    I0.Comma="ZoomOut"
    I0.Period="ZoomIn"
    I0.home="LookToggle"
    I0.PageUp="LookUp"
    I0.PageDown="LookDown"
    I0.End="CenterView"
    I0.Insert="Strafe"
    I0.Up="LookUp"
    I0.Down="LookDown"
    I0.Left="TurnLeft"
    I0.Right="TurnRight"
  end
end


--[=[
EngineClasses.h
enum EInputKey{
	,IK_NumPad0=96
	,IK_NumPad1=97
	,IK_NumPad2=98
	,IK_NumPad3=99
	,IK_NumPad4=100
	,IK_NumPad5=101
	,IK_NumPad6=102
	,IK_NumPad7=103
	,IK_NumPad8=104
	,IK_NumPad9=105
	,IK_GreyStar=106
	,IK_GreyPlus=107
	,IK_Separator=108
	,IK_GreyMinus=109
	,IK_NumPadPeriod=110
	,IK_GreySlash=111
enum EInputAction{
	 IST_None=0
	,IST_Press=1
	,IST_Hold=2
	,IST_Release=3
	,IST_Axis=4
]=]--
function KeyEvent(Key, Action, Value)
  --Engine.Log('KeyEvent')
  DebugPrint('KeyEvent')
  if (Key ~= 1) and (Key ~= 228) and (Key ~= 229) then
    --print(Key..' '..Action..' '..Value)
  end

  if (PC ~= nil) and (PC.Pawn ~= nil) and (FVector ~= nil) then
    local Vector = Engine.New(FVector)
    Vector = PC.Rotator2Vector(PC.Pawn.Rotation, Vector)
    Vector = PC.Multiply_VectorFloat(Vector, 200.0)

    --Numpad5
    if (Key == 12) and (Action == 3) then
      if (G_Time >= G_NextKeyEventTime) then       
        G_PvP = not G_PvP
        --G_TvT = not G_TvT 
        G_Force = not G_Force 
        G_NextKeyEventTime = G_Time + .3
        G_NextSkillTime[440] = nil
      end
    end
    --Numpad.
    if (Key == 46) and (Action == 3) then
      if (G_Time >= G_NextKeyEventTime) then       
        G_BotOn = not G_BotOn
        G_NextKeyEventTime = G_Time + .3
      end
    end

    --IK_Separator=108
    if (Key == 108) and (Action == 1) then
      print("Separator")
    end

    --GreySlash=111
    --IK_GreySlash=111
    --if (Key == 111) and (Action == 1) then
    --  print("GreySlash")
    --end
    if (Key == 111) and (Action == 1) then
      print("GreySlash")
      if (G_Time >= G_NextKeyEventTime) then
        G_AutoAttackSkills = not G_AttackingSkillsOn   
        --G_AttackingSkillsOn = not G_AttackingSkillsOn
        --G_ToggleSkillsOn = not G_ToggleSkillsOn
        G_NextKeyEventTime = G_Time + .3
      end
    end
    --GreyStar=106
    if (Key == 106) and (Action == 1) then
      print("GreyStar")
      if (G_Time >= G_NextKeyEventTime) then       
        G_BotFast = not G_BotFast
        G_NextKeyEventTime = G_Time + .3
      end
    end
    --GreyMinus=109
    if (Key == 109) and (Action == 1) then
      print("GreyMinus")
      if (G_Time >= G_NextKeyEventTime) then       
        G_PvP = not G_PvP
        --G_TvT = not G_TvT 
        G_Force = not G_Force 
        G_NextKeyEventTime = G_Time + .3
      end
    end
    --GreyPlus=107
    if (Key == 0x6B) and (Action == 1) then
      print("GreyPlus")
      if (G_Time >= G_NextKeyEventTime) then       
        G_BotOn = not G_BotOn
        G_NextKeyEventTime = G_Time + .3
      end
    end

    --IK_NumPadPeriod=110
    if (Key == 110) and (Action == 1) then
      print("NumPad Period")
      if (G_Time >= G_NextKeyEventTime) then       
        G_Rest = not G_Rest
        G_NextKeyEventTime = G_Time + .3
      end
    end

    --IK_NumPad0=96
    if (Key == 0x60) and (Action == 1) then
      print("NumPad 0")
    end

    --Numpad1
    if (Key == 0x61) and (Action == 1) then
      print("NumPad 1")
      local MinimumDist = nil
      MinimumL2Pickup = nil
      L2Pickup = Engine.FindFirstAActor(CL2Pickup)
      while L2Pickup do
        Delta = PC.Subtract_VectorVector(L2Pickup.Location, PC.Pawn.Location)
        local Dist  = PC.VSize(Delta)
        if (MinimumDist == nil or Dist < MinimumDist) then 
          MinimumDist =  Dist
          MinimumL2Pickup = L2Pickup
        end
        L2Pickup = Engine.FindNextAActor(L2Pickup, CL2Pickup)
      end
      if (MinimumL2Pickup ~= nil) then
        print(string.format('%f %i %s %d %d'
        , MinimumDist, MinimumL2Pickup.CreatureID, Engine.FNames[MinimumL2Pickup.Class.Name]
        , L2Pickup.L2ServerObjectRealID
        , L2Pickup.L2ServerObjectID))
          return true
      end
--[=[
       if (Step == nil) then Step = 1 end
       if Step ==  1 then Vector.X=-53757; Vector.Y=187536; Vector.Z=-4745.2; SetDirection(Vector); PC.MoveTo(Vector, nil, true); end
       if Step ==  2 then Vector.X=-53743; Vector.Y=187094; Vector.Z=-4820.3; SetDirection(Vector); PC.MoveTo(Vector, nil, true); end
       Step = Step + 1;
       if Step >= 12 then Step = 1 end
]=]--
    end
    --Numpad2
    if (Key == 0x62) and (Action == 1) then
      print("NumPad 2")
      local MinimumDist = nil
      local MinimumL2Pickup = nil
      L2Pickup = Engine.FindFirstAActor(CL2Pickup)
      -- X =Engine.FindFirstAActor(CL2Pickup)
      while L2Pickup do
        Delta = PC.Subtract_VectorVector(L2Pickup.Location, PC.Pawn.Location)
        local Dist  = PC.VSize(Delta)
        if (MinimumDist == nil or Dist < MinimumDist) then 
          MinimumDist =  Dist
          MinimumL2Pickup = L2Pickup
        end
        L2Pickup = Engine.FindNextAActor(L2Pickup, CL2Pickup)
      end
      if (MinimumL2Pickup ~= nil) then
        Vector.X = MinimumL2Pickup.Location.X
        Vector.Y = MinimumL2Pickup.Location.Y
        Vector.Z = MinimumL2Pickup.Location.Z
        Vector.Z = Vector.Z - (MinimumL2Pickup.CollisionHeight/2) + (PC.Pawn.CollisionHeight/2) + 11
        print(MinimumL2Pickup)
        print(tostring(Vector.X)..' '..tostring(Vector.Y)..' '..tostring(Vector.Z))
        PC.Pawn.Location = Vector
        PC.Destination.X=Vector.X; PC.Destination.Y=Vector.Y; PC.Destination.Z=Vector.Z;     
        print(string.format('%f %i %s %d %d'
        , MinimumDist, MinimumL2Pickup.CreatureID, Engine.FNames[MinimumL2Pickup.Class.Name]
        , MinimumL2Pickup.L2ServerObjectRealID
        , MinimumL2Pickup.L2ServerObjectID))
          return true
      end
    end
    --Numpad3
    if (Key == 0x63) and (Action == 3) then
      print("NumPad 3")
      local i = 0
      for i = 0, #Engine.UObjects-1 do 
        if Engine.UObjects[i] then 
          Engine.Log(tostring(i)..' = '..Engine.FullName(Engine.UObjects[i]))
        end 
      end
      return true
    end
    --Numpad4
    if (Key == 0x64) and (Action == 1) then
      print("NumPad 4")
      PC.Pawn.Location.Z = PC.Pawn.Location.Z - 100
      return true
    end
    --Numpad5
    if (Key == 0x65) and (Action == 1) then
      print("NumPad 5")
      PC.Pawn.Location.Z = PC.Pawn.Location.Z + 100
      return true
    end
    --Numpad6
    if (Key == 0x66) and (Action == 1) then
      print("NumPad 6")
      Engine.Log(string.format('      if Step ==  1 then Vector.X=%.1f; Vector.Y=%.1f; Vector.Z=%.1f; SetDirection(Vector); PC.Destination.X=Vector.X; PC.Destination.Y=Vector.Y; PC.Destination.Z=Vector.Z; PC.MoveTo(Vector, nil, true); end', PC.Pawn.Location.X, PC.Pawn.Location.Y, PC.Pawn.Location.Z))
      Engine.Log(string.format('MoveTo(%.1f, %.1f, %.1f)', PC.Pawn.Location.X, PC.Pawn.Location.Y, PC.Pawn.Location.Z))
      return true
    end
    --Numpad7
    if (Key == 0x67) and (Action == 1) then
      print("NumPad 7")
      -- Going to the forgoton temple
      if (Step == nil) then Step = 1 end
      -- Jeremy
      -- ------
      if Step == 1 then Vector.X=149560.4; Vector.Y=-112645.5; Vector.Z=-2070.2; end
      -- Beolin
      -- ------
      if Step == 2 then Vector.X=147619.5; Vector.Y=-113234.9; Vector.Z=-2118.1; end
      -- Kuber
      -- -----
      if Step == 3 then Vector.X=141702.3; Vector.Y=-109428.3; Vector.Z=-3597.3; end
      -- Crocus
      -- ------
      if Step == 4 then Vector.X=140662.4; Vector.Y=-105559.2; Vector.Z=-3637.9; end
      -- Naff *
      -- ----
      if Step == 5 then Vector.X=155571.2; Vector.Y=-105621.3; Vector.Z=-2761.0; end
      -- Pulin
      -- -----
      if Step == 6 then Vector.X=157567.7; Vector.Y=-115380.7; Vector.Z=-1908.9; end
      -- Jeremy
      -- ------
      if Step == 7 then Vector.X=149606.1; Vector.Y=-112653.0; Vector.Z=-2070.2; end

      print(tostring(Vector.X)..' '..tostring(Vector.Y)..' '..tostring(Vector.Z))
      PC.Pawn.Location = Vector
      PC.Destination.X=Vector.X; PC.Destination.Y=Vector.Y; PC.Destination.Z=Vector.Z;     
 
      Step = Step + 1;
      return true
    end
    --Numpad8
    if (Key == 0x68) and (Action == 1) then
      print("NumPad 8")
      Vector = PC.Add_VectorVector(PC.Pawn.Location, Vector)
      PC.Destination.X=Vector.X; PC.Destination.Y=Vector.Y; PC.Destination.Z=Vector.Z;     
      PC.MoveTo(Vector, nil, true)
      return true
    end
    --Numpad9
    if (Key == 0x69) and (Action == 1) then
      print("NumPad 9")
      for i = 0, #Engine.UObjects-1 do 
        X = Engine.UObjects[i] 
        if X 
        and (string.find(Engine.FullName(X), 'zariche')
        or   string.find(Engine.FullName(X), 'aka')
        or   string.find(Engine.FullName(X), 'manaf')
        or   string.find(Engine.FullName(X), '_sword')
        ) then 
          print(tostring(i)..' '..Engine.FullName(X))
          --Engine.Dump(X)
        end
      end
      print('End of Object Dump')

      return true
    end

  end
  -- PC.Pawn.CollisionHeight , BaseMovementRate, GroundMaxSpeed, GroundSpeed
  DebugPrint('KeyEvent end')
  return false
end


--[=[
]=]--
function PostRender(Canvas)
  DebugPrint('PostRender')

  --Canvas.Font = Canvas.SmallFont
  Canvas.SetDrawColor(255, 0, 128, 128)
  Y = 88
  Canvas.SetPos(10, Y)

  --[=[
  T A R G E T   R E L A T E D
  ---------------------------
  ]=]--

  DebugPrint('T A R G E T   R E L A T E D')
  if (PC) and (PC.SelectedActor ~= nil) and (Engine.IsA(PC.SelectedActor, CPawn)) then
    local Text = CUIDATA_TARGET.GetTargetName()
    if (Text == nil) then
      Text = ""
    end
    Canvas.DrawText(string.format('%d %i %s'
    , PC.SelectedActor.NpcClassID
    , PC.SelectedActor.CreatureID 
    , Text
    ))
    Y = Y + 12; Canvas.SetPos(10, Y)

    if (CUIDATA_TARGET.IsCanBeAttacked()) then
      local Distance = math.sqrt((PC.SelectedActor.Location.X-PC.Pawn.Location.X)^2 + (PC.SelectedActor.Location.Y-PC.Pawn.Location.Y)^2 + (PC.SelectedActor.Location.Z-PC.Pawn.Location.Z)^2)

      Canvas.DrawText(string.format('HP : %d/%d %.1f %d %.1f', CUIDATA_TARGET.GetTargetMaxHP() - CUIDATA_TARGET.GetTargetHP(), CUIDATA_TARGET.GetTargetMaxHP(), (100.000000 * CUIDATA_TARGET.GetTargetHP())/CUIDATA_TARGET.GetTargetMaxHP(), GlobalLastTargetHPDelta, Distance))    
      Y = Y + 12; Canvas.SetPos(10, Y)

      Canvas.DrawText(string.format('MP : %d of %d', CUIDATA_TARGET.GetTargetMP(), CUIDATA_TARGET.GetTargetMaxMP()
      ))    
      Y = Y + 12; Canvas.SetPos(10, Y)

      local Name = ""

      if (PC.SelectedActor.NPrimeAction.ActionTarget ~= nil) then
        Name = Engine.FNames[PC.SelectedActor.NPrimeAction.ActionTarget.Name]
      end

      Canvas.DrawText(string.format('%d %d %s %s %d'
      ,  PC.SelectedActor.NPrimeAction.ActionID
      ,  PC.SelectedActor.NPrimeAction.Damage
      ,  tostring(PC.SelectedActor.NPrimeAction.bMiss)
      ,  Name 
      ,  PC.SelectedActor.NPrimeAction.SkillID
      ))    
      Y = Y + 12; Canvas.SetPos(10, Y) 
    end 
      Canvas.DrawText(string.format('%f %f %d %s'
      ,  PC.SelectedActor.SkinNotifyElapsedTime
      ,  PC.SelectedActor.SkinNotifyNextStartTime
      ,  PC.SelectedActor.SamePoseStat
      ,  tostring(PC.SelectedActor.bSameAnim)
      ))    
      Y = Y + 12; Canvas.SetPos(10, Y) 
  end  

  --[=[
  F I S H I N G   R E L A T E D
  -----------------------------
  ]=]--
  DebugPrint('F I S H I N G   R E L A T E D')
  Canvas.SetDrawColor(0, 255, 0, 128)
  --local 
  if (CL2Float ~= nil) then
  L2Float = Engine.FindFirstAActor(CL2Float)
  if (L2Float ~= nil) then
    Canvas.DrawText(string.format('%i %i %s %s %f %f' 
    , L2Float.State
    , L2Float.FishType
    , tostring(L2Float.Gut)
    , tostring(L2Float.Fake)
    , L2Float.WaterEffectTimer
    , L2Float.FakeEffectTimer
    ))
    Y = Y + 12; Canvas.SetPos(10, Y)
    --
    Canvas.DrawText(string.format('%f %i %s %s' 
    , L2Float.fEffectElapsedTime
    , L2Float.EffectType
    , Engine.FNames[L2Float.WaitAnimName]
    , Engine.FNames[L2Float.BattleAnimName]
    ))
    Y = Y + 12; Canvas.SetPos(10, Y)
  end
  end

  --[=[
  P E T   R E L A T E D
  ---------------------
  ]=]--
  DebugPrint('P E T   R E L A T E D')
  Canvas.SetDrawColor(0, 255, 0, 128)
  if (CUIDATA_PET ~= nil) then
  local PetorServitorID = CUIDATA_PET.GetPetID()
  if (PetorServitorID ~= -1) then
    Canvas.DrawText(string.format('%i %s Food: %i', PetorServitorID, CUIDATA_PET.GetPetName(), GetPetFoodCount(PetorServitorID)))
    Y = Y + 12; Canvas.SetPos(10, Y)

    local PetorServitorPawn = GetPetorServitorPawn(PetorServitorID)
    if (PetorServitorPawn ~= nil) then
      Canvas.DrawText(string.format('%d %i %s', PetorServitorPawn.NpcClassID, PetorServitorPawn.CreatureID, CUIDATA_NPC.GetNPCName(PetorServitorPawn.NpcClassID)))
      Y = Y + 12; Canvas.SetPos(10, Y)
    end

    Canvas.DrawText(string.format('Fatigue : %.1f%% %d/%d ', (100.000000 * CUIDATA_PET.GetPetFatigue())/CUIDATA_PET.GetPetMaxFatigue(), CUIDATA_PET.GetPetFatigue(), CUIDATA_PET.GetPetMaxFatigue()))    
    Y = Y + 12; Canvas.SetPos(10, Y)
    Canvas.DrawText(string.format('HP : %.1f%% %d/%d ', (100.000000 * CUIDATA_PET.GetPetHP())/CUIDATA_PET.GetPetMaxHP(), CUIDATA_PET.GetPetMaxHP()-CUIDATA_PET.GetPetHP(), CUIDATA_PET.GetPetMaxHP()))    
    Y = Y + 12; Canvas.SetPos(10, Y)
    --Canvas.DrawText(string.format('MP : %.1f%% %d/%d ', (100.000000 * CUIDATA_PET.GetPetMP())/CUIDATA_PET.GetPetMaxMP(), CUIDATA_PET.GetPetMaxMP()-CUIDATA_PET.GetPetMP(), CUIDATA_PET.GetPetMaxMP()))    
    --Y = Y + 12; Canvas.SetPos(10, Y)
    --Canvas.DrawText(string.format('W  : %.1f%% %d/%d ', (100.000000 * CUIDATA_PET.GetPetCarringWeight())/CUIDATA_PET.GetPetCarryWeight(), CUIDATA_PET.GetPetCarringWeight(), CUIDATA_PET.GetPetCarryWeight()))    
    --Y = Y + 12; Canvas.SetPos(10, Y)
    Canvas.DrawText(string.format('Exp: %d', CUIDATA_PET.GetPetLevel()))    
    Y = Y + 12; Canvas.SetPos(10, Y)
  end
  end

  --[=[
  M E   R E L A T E D
  -------------------
  ]=]--
  DebugPrint('M E   R E L A T E D')
  Canvas.SetDrawColor(255, 0, 0, 128)
  if (PC.Pawn)
  and (LineageII.PlayerRace() ~= nil)
  and (ChatWnd ~= nil)
  then
    Canvas.DrawText(string.format('%f ', PC.Level.TimeSeconds))    
    Y = Y + 12; Canvas.SetPos(10, Y)

    if (G_NextCombatTime <= G_Time and G_NextCastTime <= G_Time) then
      Canvas.SetDrawColor(0, 255, 0, 128)
    end
    Canvas.DrawText(string.format("Combat: %.1f Cast: %.1f %s %s", G_NextCombatTime - G_Time, G_NextCastTime - G_Time, tostring(IsNPCAlive()) , tostring(G_InCombat) ))    
    Y = Y + 12; Canvas.SetPos(10, Y)
    Canvas.SetDrawColor(255, 0, 0, 128)

    -- PC.WaitType 1 = Stand 0 = Sit
    Canvas.DrawText(string.format('%d %s %s %s %s %d %s %s %s %s %s'
    , LineageII.PlayerLevel()
    , LineageII.PlayerName()
    , LineageII.PlayerGender()
    , LineageII.PlayerRace()
    --, ChatWnd.GetClassType(LineageII.PlayerClassType())
    , ChatWnd.GetClassType(LineageII.PlayerActiveClassType())
    , PC.WaitType
    , tostring(G_BotOn)
    , tostring(G_BotFast)
    , tostring(G_Rest)
    , tostring(G_AutoAttackSkills)
    , tostring(G_PvP)
    ))   
    Y = Y + 12; Canvas.SetPos(10, Y)
    if (not LineageII.PlayerNotTransformed()) then
      Canvas.DrawText(string.format('NPCID: %d %s', LineageII.PlayerNPCID(), CUIDATA_NPC.GetNPCName(LineageII.PlayerNPCID())))    
      Y = Y + 12; Canvas.SetPos(10, Y)
    end
    Canvas.DrawText(string.format('CP : %.1f%% %d/%d ', (100.000000 * LineageII.PlayerCP())/LineageII.PlayerMaxCP(), LineageII.PlayerMaxCP() - LineageII.PlayerCP(), LineageII.PlayerMaxCP()))    
    Y = Y + 12; Canvas.SetPos(10, Y)
 
    Canvas.DrawText(string.format('HP : %.1f%% %d/%d %d', (100.000000 * LineageII.PlayerHP())/LineageII.PlayerMaxHP(), LineageII.PlayerMaxHP() - LineageII.PlayerHP(), LineageII.PlayerMaxHP(), GlobalLastPlayerHPDelta))    
    Y = Y + 12; Canvas.SetPos(10, Y)
    Canvas.DrawText(string.format('MP : %.1f%% %d/%d %d', (100.000000 * LineageII.PlayerMP())/LineageII.PlayerMaxMP(), LineageII.PlayerMaxMP() - LineageII.PlayerMP(), LineageII.PlayerMaxMP(),  GlobalLastPlayerMPDelta))    
    Y = Y + 12; Canvas.SetPos(10, Y)
    Canvas.DrawText(string.format('W  : %.1f%% %d/%d', (100.000000 * LineageII.PlayerCarryingWeight())/LineageII.PlayerCarryWeight(), LineageII.PlayerCarryingWeight(), LineageII.PlayerCarryWeight()))    
    Y = Y + 12; Canvas.SetPos(10, Y)
    Canvas.DrawText(string.format('Exp: %d %d %s', LineageII.PlayerExpHigh(), LineageII.PlayerExpLow(), G_ExpRate))    
    Y = Y + 12; Canvas.SetPos(10, Y)

    Canvas.DrawText(string.format('Seed: %s/%s Spoil: %s/%s', tostring(G_SowSeed), tostring(G_SeedActivated), tostring(G_Spoil), tostring(G_SpoilActivated)))    
    Y = Y + 12; Canvas.SetPos(10, Y)
 
    Canvas.DrawText(string.format('Pwn Loc: (%d %d %d) Yaw %d', PC.Pawn.Location.X, PC.Pawn.Location.Y, PC.Pawn.Location.Z
    , PC.Pawn.Rotation.Yaw))
    Y = Y + 12; Canvas.SetPos(10, Y)
    Canvas.DrawText(string.format('PC Location: (%d %d %d)', PC.Location.X, PC.Location.Y, PC.Location.Z))
    -- (%d) %i, PC.FovAngle, PC.PlayerNum
    Y = Y + 12; Canvas.SetPos(10, Y)

    Canvas.DrawText(string.format('PC Rotation: (%d %d %d)',PC.Rotation.Pitch, PC.Rotation.Yaw, PC.Rotation.Roll))

    Draw2DRadar(Canvas, PC.Pawn)
  else
    Canvas.DrawText('No pawn')    
  end    

  --[=[
  C H A T   R E L A T E D
  -----------------------
  ]=]--
  DebugPrint('C H A T   R E L A T E D')
  if (G_LastChatMessage ~= nil) then
    Y = Y + 12; Canvas.SetPos(10, Y)

    local Type = 0
    local Msg = ""
    local ColorR = 0 
    local ColorG = 0
    local ColorB = 0
    local SysType = -1
    ReturnValue, Type = ChatWnd.ParseInt(G_LastChatMessage, "Type", Type)
    ReturnValue, Msg = ChatWnd.ParseString(G_LastChatMessage, "Msg", Msg)
    ReturnValue, ColorR = ChatWnd.ParseInt(G_LastChatMessage, "ColorR", ColorR)
    ReturnValue, ColorG = ChatWnd.ParseInt(G_LastChatMessage, "ColorG", ColorG)
    ReturnValue, ColorB = ChatWnd.ParseInt(G_LastChatMessage, "ColorB", ColorB)

    if (string.find(Msg, "You hit for ") ~= nil)
    or (Msg =="Your shield defense has succeeded.")
    or (Msg =="Your attack has failed.")
    or (Msg =="Your excellent shield defense was a success!")
    or (string.find(Msg, "You use ") ~= nil)
    or (Msg =="Critical hit!")
    or (Msg =="You have missed.")
    then 
       ColorR = 0;  ColorG = 128; ColorB = 255
    end

    if (string.find(Msg, " hit you for ") ~= nil)
    or (string.find(Msg, " has resisted your ") ~= nil)
    or (string.find(Msg, " has received damage of ") ~= nil)
    or (string.find(Msg, "You have avoided ") ~= nil)
    then 
       ColorR = 255;  ColorG = 0; ColorB = 0
    end
    Canvas.SetDrawColor(ColorR, ColorG, ColorB, 128)

    if (Type == 5) then
      ReturnValue, SysType = ChatWnd.ParseInt(G_LastChatMessage, "SysType", SysType)
    end

    local TypeName = ""
    if (Type == 0) then TypeName = "Normal"; end
    if (Type == 1) then TypeName = "Shout"; end
    if (Type == 2) then TypeName = "Whisper"; end
    if (Type == 3) then TypeName = "Party"; end
    if (Type == 4) then TypeName = "Clan"; end
    if (Type == 5) then 
      TypeName = "System"; 
      if (SysType == 1) then TypeName = "Defence"; end
      if (SysType == 3) then TypeName = "Damage"; end
      if (SysType == 7) then TypeName = "Useitem"; end
    end
    if (Type == 6) then TypeName = "Petition Player"; end
    if (Type == 7) then TypeName = "Petition GM"; end
    if (Type == 8) then TypeName = "Trade"; end
    if (Type == 9) then TypeName = "Ally"; end
    if (Type == 10) then TypeName = "Announcement"; end
      --SysType == 1 Team vs Team
    if (Type == 15) then TypeName = "Party Room All"; end
    if (Type == 16) then TypeName = "Party Room Commander"; end
    if (Type == 17) then TypeName = "Hero"; end

    Canvas.DrawText(string.format('%d %d (%s) %s', Type, SysType, TypeName, Msg))
  end

  --[=[
  P I C K U P   R E L A T E D
  ---------------------------
  ]=]--
  DebugPrint('P I C K U P   R E L A T E D')
  Canvas.SetDrawColor(255, 255, 0, 128)
  if (CL2Pickup ~= nil) then
  L2Pickup = Engine.FindFirstAActor(CL2Pickup)
  local Index = 0
  while L2Pickup do
    local Delta = PC.Subtract_VectorVector(L2Pickup.Location, PC.Pawn.Location)
    local Distance  = PC.VSize(Delta)
    Y = Y + 12; Canvas.SetPos(10, Y)

    local Start
    local End
    local PickupName = ""
    if (L2Pickup.MeshContainer.FirstMeshComponent ~= nil) then
      if (L2Pickup.MeshContainer ~= nil 
      and L2Pickup.MeshContainer.FirstMeshComponent ~= nil 
      and L2Pickup.MeshContainer.FirstMeshComponent.Mesh ~= nil) then
        Start, End = string.find(Engine.FNames[L2Pickup.MeshContainer.FirstMeshComponent.Mesh.Name], "_m00")
        if (Start == nil) then
          Start, End = string.find(Engine.FNames[L2Pickup.MeshContainer.FirstMeshComponent.Mesh.Name], "_m01")
        end
        if (Start == nil) then
          Start, End = string.find(Engine.FNames[L2Pickup.MeshContainer.FirstMeshComponent.Mesh.Name], "_m02")
        end
        if (Start ~= nil) then
          PickupName = string.sub(Engine.FNames[L2Pickup.MeshContainer.FirstMeshComponent.Mesh.Name], 1, Start -1)
        else
          PickupName = Engine.FNames[L2Pickup.MeshContainer.FirstMeshComponent.Mesh.Name]
        end
      else
        if (L2Pickup.Mesh) then
          Start, End = string.find(Engine.FNames[L2Pickup.Mesh.Name], "_m00")
          if (Start ~= nil) then
            PickupName = string.sub(Engine.FNames[L2Pickup.Mesh.Name], 1, Start -1)
          else
            PickupName = Engine.FNames[Engine.FNames[L2Pickup.Mesh.Name]]
          end 
        end
      end
    end

    local bFoundPickup = false
    for Pickup in list_iter(G_Pickups) do
      if (PickupName == Pickup) then
	bFoundPickup = true
      end
    end

    local bPickup = true
    for G_FailedPickup in list_iter(G_FailedPickups) do
      if (L2Pickup.CreatureID == G_FailedPickup) then
        bPickup = false
      end
    end

    if (not bFoundPickup) and (bPickup)  then
      if (G_BotOn) then
        --if PC.LineOfSightTo(L2Pickup) then 
          print(PickupName)
        --end
      end
    end

    if (PickupName == "aka")
    or (PickupName == "manaf")
    or (PickupName == "unique_zariche")
    then
      --if (G_LootDistance > 0) then
      --  Engine.Dump(L2Pickup)
      --end
      if PC.LineOfSightTo(L2Pickup) then 
        if (G_PickupCW) then
          G_LootDistance = Distance + 100    
        else
          G_LootDistance = 0      
        end
        if (G_Beep) and (bPickup) then 
          if ((G_LastBeep == nil) or (G_Time >= G_LastBeep)) then
            print(string.char(7))
            G_LastBeep = G_Time + 1
         end
        end
      end
    end

    Canvas.DrawText(string.format('%i %s %.1f', L2Pickup.CreatureID, PickupName, Distance))
    Draw2DRadar(Canvas, L2Pickup)
    L2Pickup = Engine.FindNextAActor(L2Pickup, CL2Pickup)
    Index = Index + 1
    if (Index >= 14) then
      break
    end
  end
  end

  --[=[
  R A D A R   R E L A T E D
  -------------------------
  ]=]--
  DebugPrint('R A D A R   R E L A T E D')
  Targets = {}
  if (PC.Pawn ~= nil) then
    Target = Engine.FindFirstAActor(CPawn)
    while Target do
      if #Target ~= #PC.Pawn then
        if (PC.Pawn.RidePawn ~= nil and #Target ~= #PC.Pawn.RidePawn) 
        or (PC.Pawn.RidePawn == nil)
        then
          local Distance = math.sqrt((Target.Location.X-PC.Pawn.Location.X)^2 + (Target.Location.Y-PC.Pawn.Location.Y)^2)
          local Height = Target.Location.Z-PC.Pawn.Location.Z
          table.insert (Targets, {Pawn=Target, Distance=Distance, Height=Height})
        end
      end
      Target = Engine.FindNextAActor(Target, CPawn)
    end
  end
  table.sort(Targets, function(a,b) return (a.Distance+math.sqrt(a.Height^2))<(b.Distance+math.sqrt(b.Height^2)) end)
  for k,Target in pairs(Targets) do 
    local i = 0
    if (Engine.FNames[Target.Pawn.Class.Name] ~= 'Mimic') then
      if (i < 20) then
        Canvas.SetDrawColor(0, (Target.Pawn.NpcClassID - 20000)/2, 255-Target.Pawn.AttackItemClassID, 255)
        for FarmedNPC in list_iter(G_FarmedNPCs) do
          if ((CUIDATA_NPC.GetNPCName(Target.Pawn.NpcClassID) == FarmedNPC) 
          or (Target.Pawn.NpcClassID == 22171)) then
	    Canvas.SetDrawColor(255, (Target.Pawn.NpcClassID - 20000)/2, 255-Target.Pawn.AttackItemClassID, 255)
          end
        end

--[=[
        if (Target.Pawn.NpcClassID == 21470) 
        or (Target.Pawn.NpcClassID == 21475) 
        or (Target.Pawn.NpcClassID == 21476) 
        or (Target.Pawn.NpcClassID == 21477) 
        or (Target.Pawn.NpcClassID == 21478) 
        or (Target.Pawn.NpcClassID == 21479) 
        or (Target.Pawn.NpcClassID == 21483) 
        or (Target.Pawn.NpcClassID == 21484) 
        or (Target.Pawn.NpcClassID == 21485) 
        or (Target.Pawn.NpcClassID == 21486)
        then
	  Canvas.SetDrawColor(255, (Target.Pawn.NpcClassID - 20000)/2, 255-Target.Pawn.AttackItemClassID, 255)
        end 
]=]--

        local Text = nil
        if (Target.Pawn.NpcClassID == 0) then
          Canvas.SetDrawColor(0, 255, 0, 255)
        end
        Text = CUIDATA_NPC.GetNPCName(Target.Pawn.NpcClassID)
        Text = CUIDATA_USER.GetUserName(Target.Pawn.CreatureID)
        if (Text == nil) then
          Text = "None"
        end
        Y = Y + 12; Canvas.SetPos(10, Y)
        Canvas.DrawText(string.format('%d %i %s %.0f %.0f', Target.Pawn.NpcClassID, Target.Pawn.CreatureID, Text, Target.Distance, Target.Height))
        --Canvas.DrawText(string.format('%d %i %s %.1f (%.1f %.1f %.1f)', Target.Pawn.NpcClassID, Target.Pawn.CreatureID, CUIDATA_NPC.GetNPCName(Target.Pawn.NpcClassID), Target.Distance, Target.Pawn.Location.X, Target.Pawn.Location.Y, Target.Pawn.Location.Z))
        i = i + 1
      end  
      Draw2DRadar(Canvas, Target.Pawn)
    end 
  end
  DebugPrint('PostRender end')
end


--[=[
P E T   R E L A T E D
---------------------
2515, --Food For Wolves
9668, --Food For Geat Wolves
5169, --Deluxe Food for strider
6316, --Food for Wyvern
7582, --Baby Spice
4038, --Food For Hatchling
5168, --Food for strider
]=]--
function GetPetFoodCount(PetorServitorID)
  local foodCount = 0
  if (PetorServitorID ~= -1) then
    local PetorServitorPawn = GetPetorServitorPawn(PetorServitorID)
    if (PetorServitorPawn ~= nil) then
      --
      if (PetorServitorPawn.NpcClassID == 12077) then -- Wolf
        foodCount = ItemCount(2515) --+ PetWnd.GetInventoryItemCount(2515)
      end
      --
      if  (PetorServitorPawn.NpcClassID == 16034) -- Improved Baby Buffalo
      or  (PetorServitorPawn.NpcClassID == 16035) -- Improved Baby Kookaburra
      or  (PetorServitorPawn.NpcClassID == 16036) -- Improved Baby Cougar
      then
        foodCount = ItemCount(10425)
      end
      --
      if  (PetorServitorPawn.NpcClassID == 16019) -- Tiny Baby Buffalo
      or  (PetorServitorPawn.NpcClassID == 16021) -- Tiny Baby Cougar
      or  (PetorServitorPawn.NpcClassID == 16023) -- Tiny Baby Kookaburra
      then
        foodCount = ItemCount(7582)
      end
      --
      if  (PetorServitorPawn.NpcClassID == 12311) -- Hatchling of the Wind
      or  (PetorServitorPawn.NpcClassID == 12312) -- Hatchling of the Stars
      or  (PetorServitorPawn.NpcClassID == 12313) -- Hatchling of Twilight
      then
        foodCount = ItemCount(4038)
      end
      --
      if (PetorServitorPawn.NpcClassID == 12526) -- Wind Strider
      or (PetorServitorPawn.NpcClassID == 12527) -- Star Strider
      or (PetorServitorPawn.NpcClassID == 12528) -- Twilight Strider
      then 
        foodCount = ItemCount(5168)
      end
      --
      if (PetorServitorPawn.NpcClassID == 16025) -- Great Wolf
      or (PetorServitorPawn.NpcClassID == 16030) -- Great Wolf
      or (PetorServitorPawn.NpcClassID == 16041) -- Fenrir
      then 
        foodCount = ItemCount(9668)
      end
    end
  end
  return foodCount
end


--[=[
]=]--
function FindPawn(TargetPawnID)
  if (PC.Pawn ~= nil) then
    Target = Engine.FindFirstAActor(CPawn)
    while Target do
      if #Target ~= #PC.Pawn then
        Target.CreatureID = TargetPawnID
        return Target
      end
      Target = Engine.FindNextAActor(Target, CPawn)
    end
  end
  return nil
end


--[=[
]=]--
function PreRender(Canvas)
  --Engine.Log('PreRender')
  DebugPrint('PreRender')
  -- The following works to a degree ... 
  --Canvas.SetDrawColor(255, 255, 0, 128)
  --Canvas.SetDrawColor(255, 255, 255, 255)
  --Canvas.SetPos(3*Canvas.ClipX/7, 3*Canvas.ClipY/7 )
  --Canvas.DrawTile(TexWhite, Canvas.ClipX/7, Canvas.ClipY/7, 0, 0, 256, 193 )
--[=[
  if (PC.Pawn ~= nil) then
    CPawn = Engine.UObjects['Class Engine.Pawn']
    Pawn = Engine.FindFirstAActor(CPawn)
    while Pawn do
      if #Pawn ~= #PC.Pawn then
        --DrawPlayerRadar(Canvas, Pawn)
        --Draw2DRadar(Canvas, Pawn)
      end  
      Pawn = Engine.FindNextAActor(Pawn, CPawn)
    end
  end
]=]--
  DebugPrint('PreRender end')
end


--[=[
--
--  2D Radar
--
]=]--
function Draw2DRadar(Canvas, Actor)
  local DeltaV = Engine.New(FVector)
  local Rotation = Engine.New(FRotator)

  DeltaV = PC.Subtract_VectorVector(Actor.Location, PC.Pawn.Location)
  DeltaV.Z = 0
  local Distance = PC.VSize(DeltaV)
  --Distance = Distance / 20
  --Distance = math.log10(Distance) * 28.0
  Distance = Distance / 95

  Rotation = PC.Vector2Rotator(DeltaV)

  -- Yaw is the only one ever populated for Pawns
  Rotation.Pitch = 0
  Rotation.Roll = 0
  Rotation.Yaw = Rotation.Yaw - PC.Rotation.Yaw  - 16384 -- 32768

  if (Rotation.Yaw > 65536) then Rotation.Yaw = Rotation.Yaw - 65536 end 
  if (Rotation.Yaw < 0) then Rotation.Yaw = Rotation.Yaw + 65536 end 

  DeltaV = PC.Rotator2Vector(Rotation)
  DeltaV = PC.Multiply_VectorFloat(DeltaV, Distance)
  
  local X = 710-2;
  local Y = 90-10;

  Canvas.SetPos(X+DeltaV.X,Y+DeltaV.Y)
  Canvas.DrawText('.')
end


--[=[
]=]--
function DrawRect(Canvas, X, Y, W, H)
  Canvas.SetPos(X, Y)
  Canvas.DrawTile(TexWhite, 1, H, 0, 0, 2, 2)
  Canvas.DrawTile(TexWhite, W, 1, 0, 0, 2, 2)

  Canvas.SetPos(X, Y+H)
  Canvas.DrawTile(TexWhite, W+1, 1, 0, 0, 2, 2)
  
  Canvas.SetPos(X+W, Y)
  Canvas.DrawTile(TexWhite, 1, H, 0, 0, 2, 2)
end


--[=[
]=]--
function DebugPrint(Text)
  if G_Debug then
    --print(Text)
    Engine.Log(Text)
  end
end


--[=[
]=]--
function SafeObjectByClass(Name)
  local Class = Engine.UObjects[Name]
  local Object = nil

  if (Class ~= nil) then
    local i = 0
    for i = 0, #Engine.UObjects-1 do 
      local o = Engine.UObjects[i]
      if o then
        if (Engine.IsA(o, Class)) then
          Object = o
          break
        end
      end 
    end
  end
  if (Object == nil) then
    print(Name..' object cannot be resolved.')
    DebugPrint(Name..' object cannot be resolved.')
  end

  return Object
end


--[=[
dword = Engine.DwordDump(FishViewportWnd, 1); print(string.format("%.8x", dword))
dword = Engine.DwordDump(FishViewportWnd, 1); print(dword)
]=]--
function FishList()
  local i = 0
  for i = 0x01c4/4, 0x0250/4 do 
    local dword = Engine.DwordDump(FishViewportWnd, i)
    print(string.format("%i, %.8x, %i", i, dword, dword))
  end 
end


--[=[
]=]--
function SafeUObjects(Name)
  local Object = nil
  Object = Engine.UObjects[Name]
  if (Object == nil) then
    print(Name..' object cannot be resolved.')
    DebugPrint(Name..' object cannot be resolved.')
  end
  return Object 
end


--[=[
]=]--
function Tick(DeltaTime, ViewPort)
  DebugPrint('Tick')
  G_Time = G_Time + DeltaTime;
  PC = ViewPort.Actor

  --Check for a new level.
  if LevelName ~= Engine.FNames[PC.Level.Outer.Name] then
    LevelName = Engine.FNames[PC.Level.Outer.Name]
    print('New level: '..LevelName)
    if (LineageII.PlayerName() ~= nil) then
      print('Player: '..LineageII.PlayerName())
      Engine.Log(LineageII.PlayerName())
    end 
  
    FRotator   = SafeUObjects('Struct Object.Rotator')
    FVector    = SafeUObjects('Struct Object.Vector')
    FColor     = SafeUObjects('Struct Object.Color')
    FItemID    = SafeUObjects('Struct UIEventManager.ItemID')
    FSkillInfo = SafeUObjects('Struct UIEventManager.SkillInfo')
    --FINT64     = SafeUObjects('Struct UIEventManager.INT64')

    CActor     = SafeUObjects('Class Engine.Actor')
    CPawn      = SafeUObjects('Class Engine.Pawn')
    CL2Pickup  = SafeUObjects('Class Engine.L2Pickup')   
    CL2Float   = SafeUObjects('Class Engine.L2Float')

    TexWhite = SafeUObjects('Texture Engine.WhiteSquareTexture')

    LastLocation = Engine.New(FVector)

    ClanWnd = SafeUObjects('ClanWnd Transient.ClanWnd0') 
    ActionWnd = SafeUObjects('ActionWnd Transient.ActionWnd0') --Interface
    CalculatorWnd = SafeUObjects('CalculatorWnd Transient.CalculatorWnd0') --Interface
    ChatWnd = SafeUObjects('ChatWnd Transient.ChatWnd0') --Interface
    DeliverWnd = SafeUObjects('DeliverWnd Transient.DeliverWnd0') --Interface
    DialogBox = SafeUObjects('DialogBox Transient.DialogBox0') --Interface
    DuelManager = SafeUObjects('DuelManager Transient.DuelManager0') --Interface
    EventMatchGMFenceWnd = SafeUObjects('EventMatchGMFenceWnd Transient.EventMatchGMFenceWnd0') --Interface
    EventMatchGMMsgWnd = SafeUObjects('EventMatchGMMsgWnd Transient.EventMatchGMMsgWnd0') --Interface
    EventMatchGMWnd = SafeUObjects('EventMatchGMWnd Transient.EventMatchGMWnd0') --Interface
    EventMatchObserverWnd = SafeUObjects('EventMatchObserverWnd Transient.EventMatchObserverWnd0') --Interface
    EventMatchSpecialMsgWnd = SafeUObjects('EventMatchSpecialMsgWnd Transient.EventMatchSpecialMsgWnd0') --Interfac
    FishViewportWnd = SafeUObjects('FishViewportWnd Transient.FishViewportWnd0') --Interface
    GMSnoopWnd = SafeUObjects('GMSnoopWnd Transient.GMSnoopWnd0') --Interface
    GMWnd = SafeUObjects('GMWnd Transient.GMWnd0') --Interface
    HennaListWnd = SafeUObjects('HennaListWnd Transient.HennaListWnd0') --Interface
    InventoryWnd = SafeUObjects('InventoryWnd Transient.InventoryWnd0') --Interface
    ItemEnchantWnd = SafeUObjects('ItemEnchantWnd Transient.ItemEnchantWnd0') --Interface
    MacroEditWnd = SafeUObjects('MacroEditWnd Transient.MacroEditWnd0') --Interface
    MacroInfoWnd = SafeUObjects('MacroInfoWnd Transient.MacroInfoWnd0') --Interface
    MacroListWnd = SafeUObjects('MacroListWnd Transient.MacroListWnd0') --Interface
    MagicSkillWnd = SafeUObjects('MagicSkillWnd Transient.MagicSkillWnd0') --Interface
    MailBtnWnd = SafeUObjects('MailBtnWnd Transient.MailBtnWnd0') --Interface
    ManorCropInfoChangeWnd = SafeUObjects('ManorCropInfoChangeWnd Transient.ManorCropInfoChangeWnd0') --Interface
    ManorCropInfoSettingWnd = SafeUObjects('ManorCropInfoSettingWnd Transient.ManorCropInfoSettingWnd0') --Interfac
    ManorCropSellChangeWnd = SafeUObjects('ManorCropSellChangeWnd Transient.ManorCropSellChangeWnd0') --Interface
    ManorCropSellWnd = SafeUObjects('ManorCropSellWnd Transient.ManorCropSellWnd0') --Interface
    ManorInfoWnd = SafeUObjects('ManorInfoWnd Transient.ManorInfoWnd0') --Interface
    ManorSeedInfoChangeWnd = SafeUObjects('ManorSeedInfoChangeWnd Transient.ManorSeedInfoChangeWnd0') --Interface
    ManorSeedInfoSettingWnd = SafeUObjects('ManorSeedInfoSettingWnd Transient.ManorSeedInfoSettingWnd0') --Interfac
    MenuWnd = SafeUObjects('MenuWnd Transient.MenuWnd0') --Interface
    MinimapWnd = SafeUObjects('MinimapWnd Transient.MinimapWnd0') --Interface
    MinimapWnd_Expand = SafeUObjects('MinimapWnd_Expand Transient.MinimapWnd_Expand0') --Interface
    MultiSellWnd = SafeUObjects('MultiSellWnd Transient.MultiSellWnd0') --Interface
    ObserverWnd = SafeUObjects('ObserverWnd Transient.ObserverWnd0') --Interface
    PARTYWND = SafeUObjects('PARTYWND Transient.PARTYWND0') --Interface
    PCCafeEventWnd = SafeUObjects('PCCafeEventWnd Transient.PCCafeEventWnd0') --Interface
    PartyWndCompact = SafeUObjects('PartyWndCompact Transient.PartyWndCompact0') --Interface
    PetWnd = SafeUObjects('PetWnd Transient.PetWnd0') --Interface
    PetitionFeedBackWnd = SafeUObjects('PetitionFeedBackWnd Transient.PetitionFeedBackWnd0') --Interface
    PetitionWnd = SafeUObjects('PetitionWnd Transient.PetitionWnd0') --Interface
    PrivateShopWnd = SafeUObjects('PrivateShopWnd Transient.PrivateShopWnd0') --Interface
    QuestBtnWnd = SafeUObjects('QuestBtnWnd Transient.QuestBtnWnd0') --Interface
    QuestTreeWnd = SafeUObjects('QuestTreeWnd Transient.QuestTreeWnd0') --Interface
    RecipeBookWnd = SafeUObjects('RecipeBookWnd Transient.RecipeBookWnd0') --Interface
    RecipeShopWnd = SafeUObjects('RecipeShopWnd Transient.RecipeShopWnd0') --Interface
    RecipeTreeWnd = SafeUObjects('RecipeTreeWnd Transient.RecipeTreeWnd0') --Interface
    RefineryWnd = SafeUObjects('RefineryWnd Transient.RefineryWnd0') --Interface
    RestartMenuWnd = SafeUObjects('RestartMenuWnd Transient.RestartMenuWnd0') --Interface
    SelectDeliverWnd = SafeUObjects('SelectDeliverWnd Transient.SelectDeliverWnd0') --Interface
    ShopWnd = SafeUObjects('ShopWnd Transient.ShopWnd0') --Interface
    ShortcutWnd = SafeUObjects('ShortcutWnd Transient.ShortcutWnd0') --Interface
    SiegeInfoWnd = SafeUObjects('SiegeInfoWnd Transient.SiegeInfoWnd0') --Interface
    SkillTrainInfoWnd = SafeUObjects('SkillTrainInfoWnd Transient.SkillTrainInfoWnd0') --Interface
    SkillTrainListWnd = SafeUObjects('SkillTrainListWnd Transient.SkillTrainListWnd0') --Interface
    SystemMenuWnd = SafeUObjects('SystemMenuWnd Transient.SystemMenuWnd0') --Interface
    ToolTip = SafeUObjects('ToolTip Transient.ToolTip0') --Interface
    TradeWnd = SafeUObjects('TradeWnd Transient.TradeWnd0') --Interface
    TutorialBtnWnd = SafeUObjects('TutorialBtnWnd Transient.TutorialBtnWnd0') --Interface
    TutorialViewerWnd = SafeUObjects('TutorialViewerWnd Transient.TutorialViewerWnd0') --Interface
    UnionDetailWnd = SafeUObjects('UnionDetailWnd Transient.UnionDetailWnd0') --Interface
    UnionWnd = SafeUObjects('UnionWnd Transient.UnionWnd0') --Interface
    UnrefineryWnd = SafeUObjects('UnrefineryWnd Transient.UnrefineryWnd0') --Interface
    UserPetitionWnd = SafeUObjects('UserPetitionWnd Transient.UserPetitionWnd0') --Interface
    WarehouseWnd = SafeUObjects('WarehouseWnd Transient.WarehouseWnd0') --Interface
    ZoneTitleWnd = SafeUObjects('ZoneTitleWnd Transient.ZoneTitleWnd0') --Interface
    CPetAPI = SafeUObjects('Class NWindow.PetAPI')
    CUIDATA_USER = SafeUObjects('Class NWindow.UIDATA_USER')
    CUIDATA_TARGET = SafeUObjects('Class NWindow.UIDATA_TARGET')
    CUIDATA_STATICOBJECT = SafeUObjects('Class NWindow.UIDATA_STATICOBJECT')
    CUIDATA_SKILL = SafeUObjects('Class NWindow.UIDATA_SKILL')
    CUIDATA_REFINERYOPTION = SafeUObjects('Class NWindow.UIDATA_REFINERYOPTION')
    CUIDATA_RECIPE = SafeUObjects('Class NWindow.UIDATA_RECIPE')
    CUIDATA_RAID = SafeUObjects('Class NWindow.UIDATA_RAID')
    CUIDATA_QUEST = SafeUObjects('Class NWindow.UIDATA_QUEST')
    CUIDATA_PLAYER = SafeUObjects('Class NWindow.UIDATA_PLAYER')
    CUIDATA_PET = SafeUObjects('Class NWindow.UIDATA_PET')
    CUIDATA_PARTY = SafeUObjects('Class NWindow.UIDATA_PARTY')
    CUIDATA_NPC = SafeUObjects('Class NWindow.UIDATA_NPC')
    CUIDATA_MACRO = SafeUObjects('Class NWindow.UIDATA_MACRO')
    CUIDATA_ITEM = SafeUObjects('Class NWindow.UIDATA_ITEM')
    CUIDATA_HUNTINGZONE = SafeUObjects('Class NWindow.UIDATA_HUNTINGZONE')
    CUIDATA_HENNA = SafeUObjects('Class NWindow.UIDATA_HENNA')
    CUIDATA_GAMETIP = SafeUObjects('Class NWindow.UIDATA_GAMETIP')
    CUIDATA_CLAN = SafeUObjects('Class NWindow.UIDATA_CLAN')
    CUIAPI_ITEMWINDOW = SafeUObjects('Class NWindow.UIAPI_ITEMWINDOW')
    CUIAPI_WINDOW = SafeUObjects('Class NWindow.UIAPI_WINDOW')
    GameEngine = SafeUObjects('GameEngine Transient.GameEngine0')
    RadarMapWnd = SafeUObjects('RadarMapWnd Transient.RadarMapWnd0') --NWindow
    RadarMapCtrlHandle = SafeUObjects('RadarMapCtrlHandle Transient.RadarMapCtrlHandle0') --NWindow
    RadarOptionWnd = SafeUObjects('RadarOptionWnd Transient.RadarOptionWnd0') --NWindow
    CUIAPI_RADAR = SafeUObjects('Class NWindow.UIAPI_RADAR')
    CUIAPI_STATUSICONCTRL = SafeUObjects('Class NWindow.UIAPI_STATUSICONCTRL')
    StatusBarCtrl = SafeUObjects('CStatusBarCtrl Transient.CStatusBarCtrl0')
    StatusIconCtrl = SafeUObjects('CStatusIconCtrl Transient.CStatusIconCtrl0')
    DetailStatusWnd  = SafeUObjects('DetailStatusWnd Transient.DetailStatusWnd0') --Interface
    TargetStatusWnd  = SafeUObjects('TargetStatusWnd Transient.TargetStatusWnd0') --Interface
    AbnormalStatusWnd  = SafeUObjects('AbnormalStatusWnd Transient.AbnormalStatusWnd0') --Interface
    StatusWnd = SafeUObjects('StatusWnd Transient.StatusWnd0') --Interface
    FStatusIconInfo = SafeUObjects('Struct UIEventManager.StatusIconInfo')
    TargetStatusWnd = SafeUObjects('TargetStatusWnd Transient.TargetStatusWnd0') --Interface
    CUIAPI_TREECTRL = SafeUObjects('Class NWindow.UIAPI_TREECTRL')
    CRecipeAPI = SafeUObjects('Class NWindow.RecipeAPI')
    CRefineryAPI = SafeUObjects('Class NWindow.RefineryAPI')
    CEnchantAPI = SafeUObjects('Class NWindow.EnchantAPI')
    InteractionMaster = SafeUObjects('InteractionMaster Transient.InteractionMaster0')
    Input = SafeUObjects('Input Transient.Input0')
    PlayerInput = SafeObjectByClass('Class Engine.PlayerInput') -- 'PlayerInput LineagePlayerController2.PlayerInput2'
    ShortcutItemManager = SafeUObjects('CShortcutItemManager Transient.CShortcutItemManager0')
    NetworkHandler = SafeUObjects('NetworkHandler Transient.NetworkHandler0')
  end  

  if (Input ~= nil) then
    Input.GreySlash = nil
    Input.GreyStar = nil
    Input.GreyMinus = nil
    Input.GreyPlus = nil
    Input.NumPadPeriod = nil
    Input.NumPad9 = nil
    Input.NumPad8 = nil
    Input.NumPad7 = nil
    Input.NumPad6 = nil
    Input.NumPad5 = nil
    Input.NumPad4 = nil
    Input.NumPad3 = nil
    Input.NumPad2 = nil
    Input.NumPad1 = nil
    Input.NumPad0 = nil
  end

  if (RadarMapCtrlHandle ~= nil) then
    --RadarMapCtrlHandle.SetMapInvisible(false)
  end

  if (PC.Pawn ~= nil) and (FVector ~= nil) then
    LastLocation.X = PC.Pawn.Location.X
    LastLocation.Y = PC.Pawn.Location.Y
    LastLocation.Z = PC.Pawn.Location.Z
  end

  if (PC and PC.Pawn and G_BotFast) then
    local Multiplicant = 2

    --PC.Pawn.AttackItemEnchantedValue = 10
    PC.Pawn.BaseMovementRate = 240 / Multiplicant
    PC.Pawn.SitAnimRate = 1.275 * Multiplicant
    PC.Pawn.StandAnimRate  = 1.281 * Multiplicant
    PC.Pawn.AttackSpeedRate = 1.225 * Multiplicant
    PC.Pawn.NonAttackSpeedRate = 1.138 * Multiplicant
    PC.Pawn.SkillSpeedRate = 0.679 * Multiplicant
    PC.Pawn.PhysicalSkillSpeedRate = 1.003 * Multiplicant
    PC.Pawn.Atk01AnimRate[0] = 0.833 * Multiplicant
    PC.Pawn.Atk01AnimRate[1] = 0.833 * Multiplicant
    PC.Pawn.Atk01AnimRate[2] = 0.833 * Multiplicant
    PC.Pawn.Atk01AnimRate[3] = 0.833 * Multiplicant
    PC.Pawn.Atk01AnimRate[4] = 0.833 * Multiplicant
    PC.Pawn.Atk01AnimRate[5] = 0.833 * Multiplicant
    PC.Pawn.Atk01AnimRate[6] = 0
    PC.Pawn.Atk01AnimRate[7] = 0.833 * Multiplicant
    PC.Pawn.Atk02AnimRate[0] = 0.833 * Multiplicant
    PC.Pawn.Atk02AnimRate[1] = 0.833 * Multiplicant
    PC.Pawn.Atk02AnimRate[2] = 0.833 * Multiplicant
    PC.Pawn.Atk02AnimRate[3] = 0.833 * Multiplicant
    PC.Pawn.Atk02AnimRate[4] = 0.833 * Multiplicant
    PC.Pawn.Atk02AnimRate[5] = 0.833 * Multiplicant
    PC.Pawn.Atk02AnimRate[6] = 0
    PC.Pawn.Atk02AnimRate[7] = 0.833 * Multiplicant
    PC.Pawn.Atk03AnimRate[0] = 0.833 * Multiplicant
    PC.Pawn.Atk03AnimRate[1] = 0.833 * Multiplicant
    PC.Pawn.Atk03AnimRate[2] = 0.833 * Multiplicant
    PC.Pawn.Atk03AnimRate[3] = 0.833 * Multiplicant
    PC.Pawn.Atk03AnimRate[4] = 0.833 * Multiplicant
    PC.Pawn.Atk03AnimRate[5] = 0.833 * Multiplicant
    PC.Pawn.Atk03AnimRate[6] = 0
    PC.Pawn.Atk03AnimRate[7] = 0.833 * Multiplicant
    PC.Pawn.NPrimeAction.Damage = 120 * Multiplicant
    PC.Pawn.MagicInfo.AniDues[0] = 3.644 / Multiplicant
    PC.Pawn.MagicInfo.AniDues[0] = 4.186 / Multiplicant
    PC.Pawn.MagicInfo.AniDues[0] = 4.412 / Multiplicant
  end 

  if (G_ScriptStartTime == nil) then
    G_ScriptStartTime = PC.Level.TimeSeconds
  end
  --print((PC.Level.TimeSeconds - G_ScriptStartTime)/60)
  --if (PC.Level.TimeSeconds > (G_ScriptStartTime + (3600*12))) then
  --if (PC.Level.TimeSeconds > (G_ScriptStartTime + (3600*4.5))) then
  if (PC.Level.TimeSeconds > (G_ScriptStartTime + (3600*4))) then
  --if (PC.Level.TimeSeconds > (G_ScriptStartTime + (3600*3.5))) then
  --if (PC.Level.TimeSeconds > (G_ScriptStartTime + (3600*3))) then
  --if (PC.Level.TimeSeconds > (G_ScriptStartTime + (3600*2))) then
  --if (PC.Level.TimeSeconds > (G_ScriptStartTime + (3600*1))) then
  --if (PC.Level.TimeSeconds > (G_ScriptStartTime + (3600*1.5))) then
    Engine.Log("PC.ConsoleCommand('exit')")
    G_BotOn = false
    PC.ConsoleCommand('exit')
  end

  if (PC and PC.Pawn) then
    if (not G_Unattanded) and (G_ProximityWarning) then
      if (SightedOtherPlayer()) then
        if ((G_LastBeep == nil) or (G_Time >= G_LastBeep)) then
          print(string.char(7))
          G_LastBeep = G_Time + 1
        end
      end
    end  
  end
  if (PC and PC.Pawn) then
    if (G_Unattanded) then
      if (SightedOtherPlayer()) then
        G_BotOn = false
        PC.ConsoleCommand('exit')
      end
    end  
  end

  if (PC and PC.Pawn) then  
    if (GlobalLastPlayerHP ~= LineageII.PlayerHP()) then 
      GlobalLastPlayerHPDelta = LineageII.PlayerHP() - GlobalLastPlayerHP
      GlobalLastPlayerHP = LineageII.PlayerHP()
    end  
  else
    GlobalLastPlayerHPDelta = 0.0
    GlobalLastPlayerHP = 0.0
  end

  --if (GlobalLastPlayerHPDelta < 0 and LineageII.PlayerHP() ~= LineageII.PlayerMaxHP()) then
  --  EmergencyInCombat()
  --end

  if (PC and PC.Pawn) then  
    if (GlobalLastPlayerMP ~= LineageII.PlayerMP()) then 
      GlobalLastPlayerMPDelta = LineageII.PlayerMP() - GlobalLastPlayerMP
      GlobalLastPlayerMP = LineageII.PlayerMP()
    end  
  else
    GlobalLastPlayerMPDelta = 0.0
    GlobalLastPlayerMP = 0.0
  end

  --if (PC and PC.Pawn and G_BotOn) then
  --DisgardItems()
  --end

  if (PC and PC.Pawn and IsNPCAlive()) then   
    if (GlobalLastTargetHP ~= CUIDATA_TARGET.GetTargetHP()) then 
      GlobalLastTargetHPDelta = CUIDATA_TARGET.GetTargetHP() - GlobalLastTargetHP
      GlobalLastTargetHP = CUIDATA_TARGET.GetTargetHP()
    end  
  else
    GlobalLastTargetHPDelta = 0.0
    GlobalLastTargetHP = 0.0
  end

--print(LineageII.PopChatMessage())
--print(G_LastChatMessage)
  local ChatMessage = LineageII.PopChatMessage()
  while (ChatMessage ~= nil and ChatMessage ~= "") do
    local ReturnValue = false
    local Msg = ""
    local Type = 0

    if (G_LogChatMessage) then
      Engine.Log(ChatMessage) 
    end

    ReturnValue, Type = ChatWnd.ParseInt(ChatMessage, "Type", Type)
    ReturnValue, Msg = ChatWnd.ParseString(ChatMessage, "Msg", Msg)
    --Type=5 Msg=Ritmal Swordsman has resisted your Spoil. ColorR=176 ColorG=155 ColorB=121 SysType=0
    --Type=5 Msg=The Spoil condition has been activated. ColorR=176 ColorG=155 ColorB=121 SysType=0
    if (Msg == "The Spoil condition has been activated.") 
    or (Msg == "It has already been spoiled.") 
    then
      G_SpoilActivated = true
    end

    if (Msg == "You use Sowing.") or (Msg == "The seed was successfully sown.") then
      G_SeedActivated = true
    end
    if (Msg == "The seed was not sown.") then
      G_SeedActivated = false
    end

    if (string.find(Msg,"(.*)Demonic Sword Zariche(.*)"))
    or (string.find(Msg,"(.*)Blood Sword Akamanah(.*)"))
    or (string.find(Msg,"Demonic Sword Zariche(.*)"))
    or (string.find(Msg,"Blood Sword Akamanah(.*)"))
    then
      Engine.Log(ChatMessage) 
    end

    if (string.find(Msg,"(.*) has slaughtered (.*)"))
    or (string.find(Msg,"(.*) has defeated (.*)"))
    then
      Engine.Log(ChatMessage) 
    end

    local TypeName = ""
    if (Type == 0) then TypeName = "Normal"; end
    if (Type == 1) then TypeName = "Shout"; end
    if (Type == 2) then TypeName = "Whisper"; end
    if (Type == 3) then TypeName = "Party"; end
    if (Type == 4) then TypeName = "Clan"; end
    if (Type == 6) then TypeName = "Petition Player"; end
    if (Type == 7) then TypeName = "Petition GM"; end
    if (Type == 8) then TypeName = "Trade"; end
    if (Type == 9) then TypeName = "Ally"; end
    if (Type == 10) then TypeName = "Announcement"; end
    if (Type == 15) then TypeName = "Party Room All"; end
    if (Type == 16) then TypeName = "Party Room Commander"; end
    if (Type == 17) then TypeName = "Hero"; end
    if (TypeName ~= "") then
      if (not string.find(Msg,"Eye of Udan Mardui(.*)")) then
        Engine.Log(string.format('%d (%s) %s', Type, TypeName, ChatMessage)) 
      end
    end 

    if (G_EquipedRHandItem ~= nil)
    and ((G_EquipedRHandItem.Name == "Demonic Sword Zariche") or (G_EquipedRHandItem.Name == "Blood Sword Akamanah")) 
    then
      G_CursedWeaponName = G_EquipedRHandItem.Name
      CWObtained()
    end

    -- Type=5 Msg=Demonic Sword Zariche has disappeared. ColorR=176 ColorG=155 ColorB=121 SysType=0
    -- Type=5 Msg=Blood Sword Akamanah has disappeared. ColorR=176 ColorG=155 ColorB=121 SysType=0
    if  (Msg ~= nil)
    and (Type == 5)
    and (G_CursedWeaponName ~= nil)
    then    
      if (Msg == G_CursedWeaponName .. " has disappeared.") then
        G_EmergencyBSOE = true
        G_CursedWeaponName = nil
      end
    end

    if  (G_EquipedRHandItem ~= nil) 
    and (G_Beep)
    then 
      if ((G_EquipedRHandItem.Name == "Demonic Sword Zariche")
      or  (G_EquipedRHandItem.Name == "Blood Sword Akamanah")) 
      then 
        if ((G_LastBeep == nil) or (G_Time >= G_LastBeep))
        then
          print(string.char(7))
          G_LastBeep = G_Time + 1
        end
      end
    end

    if (string.find(Msg,"(Natives side)")) then
      print(Msg)
    end

    if (G_ProximityWarning == true) then
      if (TypeName == "Whisper")
      or (TypeName == "Normal")
      or (TypeName == "Announcement") then
        if (not string.find(Msg,"Fafurion Kindred"))
        and (not string.find(Msg,"Orator of Revelations"))
        and (not string.find(Msg,"Preacher of Doom"))
        then
          print(Msg)
          print(string.char(7))
        end
      end
      --
      if (TypeName == "Shout")
      or (TypeName == "Clan")
      or (TypeName == "Hero")
      or (TypeName == "Trade")
      or (TypeName == "Ally") then
        if (string.find(Msg, "Dwarf Name") ~= nil)
        or (string.find(Msg, "Dwarf Name") ~= nil)
        or (string.find(Msg, "Dwarf Name") ~= nil) then
          print(string.char(7))
        end
     end
    end 

    --Type=10 Msg=Announcements: GM Aoshi has logged on. ColorR=128 ColorG=255 ColorB=255
    --if (Type == 10) and (Msg == "Announcements: GM Aoshi has logged on.") and (G_BotOn) then
    if (Type == 10) and (string.find(Msg,"Announcements: GM (.*) has logged on.") ~= nil) and (G_BotOn) then
      --G_BotOn = false
    end

    if (Msg ~= nil and Msg == "You dont have the right elements for making this item") then
      G_Manufacture = false
    end
    --
    if (Msg ~= nil and Msg == "The effects of Heroic Valor flow through you.") then
      G_NextSkillTime[1374] = G_Time + (25 * 60)
    end
    -- With this technique u can mix mnual and auto
    if (Msg ~= nil and Msg == "The effects of Infernal Form flow through you.") then
      G_NextSkillTime[423] = G_Time + 60
    end
    if (Msg ~= nil and Msg == "The effects of Rage flow through you.") then
      G_NextSkillTime[94] = G_Time + 240 + 15
    end      
    if (Msg ~= nil and Msg == "You use Battle Roar.") then
      G_NextSkillTime[121] = G_Time + 600
    end   
    if (Msg ~= nil and Msg == "The effects of Majesty flow through you.") then
      G_NextSkillTime[82] = G_Time + 300
    end
    if (Msg ~= nil and Msg == "The effects of Iron Will flow through you.") then
      G_NextSkillTime[72] = G_Time + 1200
    end
    if (Msg ~= nil and Msg == "You use Summon CP Potion.") then
      G_NextSkillTime[1324] = G_Time + 1800 - 455
    end
    --Warlord 
    if (Msg ~= nil and Msg == "The effects of Battle Roar flow through you.") then
      G_NextSkillTime[121] = G_Time + 60 * 6 --600
    end
    if (Msg ~= nil and Msg == "The effects of Thrill Fight flow through you.") then
      G_NextSkillTime[130] = G_Time + 300
    end
    if (Msg ~= nil and Msg == "The effects of Howl flow through you.") then
      G_NextSkillTime[116] = G_Time + 15
    end  
    if (Msg ~= nil and Msg == "The effects of Detect Plant Weakness flow through you.") then
      G_NextSkillTime[104] = G_Time + 600
    end
    if (Msg ~= nil and Msg == "The effects of Detect Insect Weakness flow through you.") then
      G_NextSkillTime[75] = G_Time + 600
    end
    if (Msg ~= nil and Msg == "The effects of Detect Monster Weakness flow through you.") then
      G_NextSkillTime[80] = G_Time + 600
    end
    if (Msg ~= nil and Msg == "The effects of Detect Animal Weakness flow through you.") then
      G_NextSkillTime[87] = G_Time + 600
    end
    if (Msg ~= nil and Msg == "The effects of Detect Dragon Weakness flow through you.") then
      G_NextSkillTime[88] = G_Time + 600
    end
    if (Msg ~= nil and Msg == "The effects of Eye of Hunter flow through you.") then
      G_NextSkillTime[359] = G_Time + 600
    end
    if (Msg ~= nil and Msg == "The effects of Eye of Slayer flow through you.") then
      G_NextSkillTime[360] = G_Time + 600
    end

    if (Msg ~= nil and Msg == "The effects of Focus Attack flow through you.") then
      G_NextSkillTime[317] = G_Time + 60
    end
     
    if (Msg ~= nil and Msg == "You use Guard Stance.") then
      if (G_NextSkillTime[288] == nil) then
        G_NextSkillTime[288] = G_Time + 5.0 		-- Guard Stance on
      else
        G_NextSkillTime[288] = nil
      end   
    end
    if (Msg ~= nil and Msg == "You use War Frenzy.") then
      if (G_NextSkillTime[424] == nil) then
        G_NextSkillTime[424] = G_Time + 5.0 		-- War Frenzy on
      else
        G_NextSkillTime[424] = nil
      end   
    end
    if (Msg ~= nil and Msg == "You use Vicious Stance.") then
      if (G_NextSkillTime[312] == nil) then
        G_NextSkillTime[312] = G_Time + 5.0 		-- Vicious Stance on
      else
        G_NextSkillTime[312] = nil
      end   
    end
    if (Msg ~= nil and Msg == "Your skill was removed due to a lack of MP.") then
      G_NextSkillTime[288] = nil
      G_NextSkillTime[424] = nil
      G_NextSkillTime[312] = nil
    end

    if (Msg ~= nil and Msg == "You use CP Gauge Potion.") then
      G_NextItemTime[5592] =  G_Time + 0.4
    end
    if (Msg ~= nil and Msg == "You use Elixir of CP (Grade S).") then
      G_NextItemTime[8639] =  G_Time + 60.0*5
    end
    if (Msg ~= nil and Msg == "You use Elixir of Life (Grade S).") then
      G_NextItemTime[8627] =  G_Time + 60.0*5
    end
    if (Msg ~= nil and Msg == "Elixir of Mental Strength (Grade S).") then
      G_NextItemTime[8633] =  G_Time + 60.0*5
    end
    if (Msg ~= nil and Msg == "You use Braveheart.") then
      G_NextSkillTime[440] = G_Time + 60.0*10
    end

    if (Msg ~= nil and Msg == "You use Lesser Healing Potion.") then
      G_NextItemTime[1060] =  G_Time + 15.0
      G_NextItemTime[1539] =  G_Time + 15.0
      G_NextItemTime[1561] =  G_Time + 15.0
    end

    if (Msg ~= nil and Msg == "Chant of Victory is not available at this time: being prepared for reuse.") then
      G_NextSkillTime[1363] =  G_Time + 10.0
    end

    --if (Msg ~= nil and Msg == "Lesser Healing Potion is not available at this time: being prepared for reuse.") then
    --  G_NextItemTime[1060] =  G_Time + 1.0
    --end
    if (Msg ~= nil and (Msg == "Lesser Healing Potion has worn off.")) then
      G_NextItemTime[1060] = nil
      G_NextItemTime[1539] = nil
      G_NextItemTime[1061] = nil
    end

    if (Msg ~= nil and Msg == "You use Healing Potion.") then
      G_NextItemTime[1061] =  G_Time + 15.0
      G_NextItemTime[1539] =  G_Time + 15.0
      G_NextItemTime[1560] =  G_Time + 15.0
    end
    --if (Msg ~= nil and Msg == "Healing Potion is not available at this time: being prepared for reuse.") then
    --  G_NextItemTime[1061] =  G_Time + 1.0
    --end
    if (Msg ~= nil and (Msg == "Healing Potion has worn off.")) then
      G_NextItemTime[1061] = nil
      G_NextItemTime[1539] = nil
      G_NextItemTime[1060] = nil
    end

    if (Msg ~= nil and Msg == "You use Greater Healing Potion.") then
      G_NextItemTime[1539] =  G_Time + 15.0
      G_NextItemTime[1560] =  G_Time + 15.0
      G_NextItemTime[1561] =  G_Time + 15.0
    end
    if (Msg ~= nil and (Msg == "Greater Healing Potion has worn off.")) then
      G_NextItemTime[1539] = nil
      G_NextItemTime[1061] = nil
      G_NextItemTime[1060] = nil
    end

    if (Msg ~= nil and Msg == "You use Water Resist Potion.") then
      G_NextItemTime[9998] =  G_Time + 10*60
    end
    if (Msg ~= nil and Msg == "You use Fire Resist Potion.") then
      G_NextItemTime[9997] =  G_Time + 10*60
    end
    if (Msg ~= nil and Msg == "You use Earth Resist Potion.") then
      G_NextItemTime[9999] =  G_Time + 10*60
    end
    if (Msg ~= nil and Msg == "You use Wind Resist Potion.") then
      G_NextItemTime[10000] =  G_Time + 10*60
    end
    if (Msg ~= nil and Msg == "You use Unholy Resist Potion.") then
      G_NextItemTime[10001] =  G_Time + 10*60
    end
    if (Msg ~= nil and Msg == "You use Holy Resist Potion.") then
      G_NextItemTime[10002] =  G_Time + 10*60
    end

    if (Msg ~= nil and (Msg == "You use Potion of Alacrity." or Msg == "The effects of Potion of Alacrity flow through you.")) then
      G_NextItemTime[735] = G_Time + 1200 - math.random(10)
    end
    if (Msg ~= nil and (Msg == "Potion of Alacrity has worn off." or Msg == "Potion of Alacrity is not available at this time: being prepared for reuse.")) then
      G_NextItemTime[735] = G_Time + math.random(3)
    end

    if (Msg ~= nil and (Msg == "You use Magic Haste Potion." or Msg == "The effects of Magic Haste Potion flow through you.")) then
      G_NextItemTime[6035] = G_Time + 1200 - math.random(10)
    end
    if (Msg ~= nil and (Msg == "Magic Haste Potion has worn off." or Msg == "Magic Haste Potion is not available at this time: being prepared for reuse.")) then
      G_NextItemTime[6035] =  G_Time + math.random(3)
    end

    if (Msg ~= nil and (Msg == "You use Haste Potion." or Msg == "The effects of Haste Potion flow through you.")) then
      G_NextItemTime[734] = G_Time + 1200 - math.random(10)
    end
    if (Msg ~= nil and (Msg == "Haste Potion has worn off." or Msg == "Haste Potion is not available at this time: being prepared for reuse.")) then
      G_NextItemTime[734] =  G_Time + math.random(3)
    end

    if (Msg ~= nil and (Msg == "You use Instant Haste Potion." or Msg == "The effects of Haste Potion flow through you.")) then
      G_NextItemTime[10157] = G_Time + 1200 - math.random(10)
    end
    if (Msg ~= nil and (Msg == "Instant Haste Potion has worn off." or Msg == "Instant Haste Potion is not available at this time: being prepared for reuse.")) then
      G_NextItemTime[10157] =  G_Time + math.random(3)
    end

    if (Msg ~= nil and (Msg == "You use Scroll of Haste." or Msg == "The effects of Scroll of Haste flow through you.")) then
      G_NextItemTime[3930] = G_Time + 3600 - math.random(10)
    end
    if (Msg ~= nil and (Msg == "Scroll of Haste has worn off." or Msg == "Scroll of Haste is not available at this time: being prepared for reuse.")) then
      G_NextItemTime[3930] =  G_Time + math.random(3)
    end

    if (Msg ~= nil and (Msg == "You use Scroll of Might." or Msg == "The effects of Scroll of Might flow through you.")) then
      G_NextItemTime[3933] = G_Time + 3600 - math.random(10)
    end
    if (Msg ~= nil and (Msg == "Scroll of Might has worn off." or Msg == "Scroll of Might is not available at this time: being prepared for reuse.")) then
      G_NextItemTime[3933] =  G_Time + math.random(3)
    end

    if (Msg ~= nil and (Msg == "Deflect Arrow has worn off." or Msg == "Deflect Arrow is not available at this time: being prepared for reuse.")) then
      G_NextSkillTime[112] = math.random(3)
    end
    if (Msg ~= nil and (Msg == "Attack Aura has worn off." or Msg == "Attack Aura is not available at this time: being prepared for reuse.")) then
      G_NextSkillTime[77] =  G_Time + math.random(3)
    end
    if (Msg ~= nil and (Msg == "Defense Aura has worn off." or Msg == "Defense Aura is not available at this time: being prepared for reuse.")) then
      G_NextSkillTime[91] =  G_Time + math.random(3)
    end

    if (Msg ~= nil 
    and (Msg == "Cannot see target."
    --or   Msg == "Your target cannot be found." -- This state needs correctly cancelling
    )) then
      G_CannotSeeTarget = true
    end

    -- Debuffs
    if (Msg ~= nil and Msg == "The effects of Poison flow through you.") then
      G_Poisoned = true
    end
    if (Msg ~= nil and Msg == "The effects of Poison Blade Dance flow through you.") then
      G_Poisoned = true
    end
    if (Msg ~= nil and Msg == "The effects of Poisonous Cloud flow through you.") then
      G_Poisoned = true
    end
    if (Msg ~= nil and Msg == "The effects of Scapegoat's Grace flow through you.") then
      G_Poisoned = true
    end
    if (Msg ~= nil and Msg == "The effects of Seal of Poison flow through you.") then
      G_Poisoned = true
    end
    if (Msg ~= nil and Msg == "The effects of Special Ability: Critical Poison flow through you.") then
      G_Poisoned = true
    end
    if (Msg ~= nil and Msg == "The effects of Toxic Smoke flow through you.") then
      G_Poisoned = true
    end
    if (Msg ~= nil and Msg == "The effects of Venom flow through you.") then
      G_Poisoned = true
    end
    if (Msg ~= nil and Msg == "The effects of Venomous Poison flow through you.") then
      G_Poisoned = true
    end
    if (Msg ~= nil and Msg == "The effects of Corpse Plague flow through you.") then
      G_Poisoned = true
    end
    if (Msg ~= nil and Msg == "The effects of Curse: Poison flow through you.") then
      G_Poisoned = true
    end
    if (Msg ~= nil and Msg == "The effects of Dreaming Spirit flow through you.") then
      G_Sleeping = true
    end
    if (Msg ~= nil and Msg == "The effects of Sleeping Cloud flow through you.") then
      G_Sleeping = true
    end
    if (Msg ~= nil and Msg == "The effects of Trance flow through you.") then
      G_Sleeping = true
    end
    if (Msg ~= nil and Msg == "The effects of Sleep flow through you.") then
      G_Sleeping = true
    end
    if (Msg ~= nil and Msg == "The effects of Bleed flow through you.") then
      G_Bleeding = true
    end
    if (Msg ~= nil and Msg == "The effects of Ice Dagger flow through you.") then
      G_Bleeding = true
    end
    if (Msg ~= nil and Msg == "The effects of Special Ability: Critical Bleed flow through you.") then
      G_Bleeding = true
    end
    if (Msg ~= nil and Msg == "The effects of Sting flow through you.") then
      G_Bleeding = true
    end

    -- Dwarf Name has received damage of 127 from Ketra Orc Raider.
    -- You have avoided Ketra Orc Raider's attack.

    -- Dwarf Name has given Ketra Orc Raider damage of 1084.
    -- Dwarf Name has given Ketra Orc Raider damage of 638.
    -- You have missed.
    -- Your attack has failed.
    if (Msg ~= nil and string.find(Msg, " has given ") ~= nil and string.find(Msg, " damage of ") ~= nil ) 
    or (Msg ~= nil and string.find(Msg, "You have missed."))
    or (Msg ~= nil and string.find(Msg, "Your attack has failed.")) then
      G_AttackLagCount = 0
    end
    --
    -- Your pet hit for 388 damage.
    -- Your pet hit for 421 damage.
    if (Msg ~= nil and string.find(Msg, "Your pet hit for ") ~= nil and string.find(Msg, " damage.") ~= nil ) then
      G_PetAttackLagCount = 0
    end
    if (Msg ~= nil and string.find(Msg, "The summoned monster gave damage of ") ~= nil) then
      G_PetAttackLagCount = 0
    end

    -- Retrieve Target Name
    -----------------------
    local TargetName = nil
    --Theeder Piker hit you for 53 damage.
    if (Msg ~= nil and string.find(Msg, " hit you for ") ~= nil) then
       local Start
       local End
       Start, End = string.find(Msg, " hit you for ")
       --G_MsgTargetName = string.sub(Msg, 1, Start -1)
       TargetName = string.sub(Msg, 1, Start -1)
    end
    --"WWW has received damage of XX from YY."
    --Orc Healer Name has received damage of 30 from Giant Mist Leech.
    if (Msg ~= nil and string.find(Msg, " has received damage of ") ~= nil) then
       local Start
       local End
       local MsgFragment
       Start, End = string.find(Msg, " from ")
       MsgFragment = string.sub(Msg, End + 1)
       Start, End = string.find(MsgFragment, "%.", 1, plain)
       TargetName = string.sub(MsgFragment, 1, Start -1)
    end
    --You have avoided Theeder Piker's attack.
    if (Msg ~= nil and string.find(Msg, "You have avoided ") ~= nil) then
       local Start
       local End
       local MsgFragment
       Start, End = string.find(Msg, "You have avoided ")
       MsgFragment = string.sub(Msg, End + 1)
       Start, End = string.find(MsgFragment, "'s attack.", 1, plain)
       --G_MsgTargetName = string.sub(MsgFragment, 1, Start -1)
       TargetName = string.sub(MsgFragment, 1, Start -1)
    end
    if (Msg == "Your excellent shield defense was a success!") 
    or (Msg == "Your shield defense has succeeded.") 
    or (string.find(Msg, " hit you for ") ~= nil)
    or (string.find(Msg, " has received damage of ") ~= nil)
    or (string.find(Msg, "You have avoided ") ~= nil)
    then
      if (TargetName ~= nil and TargetName ~= "") then
        EmergencyInCombat(TargetName)
      end
    end
    G_LastChatMessage = ChatMessage
    ChatMessage = LineageII.PopChatMessage() 
  end

  --[=[
  P E T   R E L A T E D
  ---------------------
  ]=]--
  DebugPrint('P E T   R E L A T E D')
  if (PC and PC.Pawn and G_BotOn and (LineageII.PlayerHP() > 0) and (not G_InCombat)) then
    local PetorServitorID = CUIDATA_PET.GetPetID()
    if (PetorServitorID ~= -1) then 
    if (CUIDATA_PET.GetIsPetOrSummoned() == 2) then -- Pet
      local PetorServitorPawn = GetPetorServitorPawn(PetorServitorID)
      --Pet Resurrection
      if (PetorServitorPawn ~= nil and CUIDATA_PET.GetPetHP()/CUIDATA_PET.GetPetMaxHP() < .66 and CUIDATA_PET.GetPetHP() > 0) then
        ChatWnd.ExecuteCommand("/petrevert")
        PrintTextToChatWindow("/petrevert")
      end   
      --
      if (CUIDATA_PET.GetPetHP() == 0 and CUIDATA_PET.GetPetMaxHP() > 0) then 
        if ((G_LastBeep == nil) or (G_Time >= G_LastBeep)) then
          print(string.char(7))
          G_LastBeep = G_Time + 1
        end
      end
      --
      if (CUIDATA_PET.GetPetHP() == 0) then
        -- 6387 Blessed Scroll of Resurrection for Pets (34)
        -- 737  Scroll of Resurrection
        if (ItemCount(6387) > 0) then
          --if (PC.WaitType == 0) then -- 1 = Stand 0 = Sit
          --  if ((G_NextPetTime == nil) or (G_Time >= G_NextPetTime)) then
          --    ChatWnd.ExecuteCommand("/stand") 
          --    PrintTextToChatWindow("/stand")
          --    G_NextPetTime = G_Time + 1
          --  end
          --end
          G_NextRestTime = G_Time + 10
          -- 
          if (PC.SelectedActor) and (PC.SelectedActor.CreatureID ~= PetorServitorID) then
            if ((G_NextPetTime == nil) or (G_Time >= G_NextPetTime)) then
              local Command = string.format("MainWnd.RequestTargetUser(%s)", PetorServitorID) 
              PrintTextToChatWindow(Command)
              ChatWnd.RequestTargetUser(PetorServitorID)
              G_NextPetTime = G_Time + 1
            end
          end
          --
          if ((G_NextPetTime == nil) or (G_Time >= G_NextPetTime)) then
            if ((G_NextItemTime[6387] == nil) or (G_Time >= G_NextItemTime[6387])) then
              if (UseItem(6387)) then
                --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(6387)))
                G_NextItemTime[6387] = G_Time + 15
              end
            end
          end
        end
      end
      --Pet Food: Revert if running out of food
      if (PetorServitorPawn ~= nil and PC.Pawn ~= nil and PC.Pawn.RidePawn == nil) then
        if (GetPetFoodCount(PetorServitorID) < 6) then
          ChatWnd.ExecuteCommand("/petrevert")
          PrintTextToChatWindow("/petrevert")
        end
      end 
      --Detarget pet
      if (CUIDATA_PET.GetPetHP() > 0) then
        if PC.SelectedActor and PC.SelectedActor.CreatureID == PetorServitorID then
          ChatWnd.RequestTargetCancel() 
        end
      end
      --Pet Giving Stuff
      local Items = {}
      if (PetorServitorPawn ~= nil and PC.Pawn ~= nil and PC.Pawn.RidePawn == nil) then
        if (PetorServitorPawn.NpcClassID == 12077) then -- Wolf
          Items = {3906, 3907, 3908, 3910, 3911, 5188
          , 3891, 3892, 3893, 3894, 3895, 3896, 3897, 3898, 3899, 3900, 3901
          }
        end
        --
        if (PetorServitorPawn.NpcClassID == 12526) -- Wind Strider
        or (PetorServitorPawn.NpcClassID == 12527) -- Star Strider
        or (PetorServitorPawn.NpcClassID == 12528) -- Twilight Strider
        then
          Items = {5179
          , 5170, 5171, 5172, 5174, 5175, 5173
          }
        end
        --
        if  (PetorServitorPawn.NpcClassID == 12311) -- Hatchling of the Wind
        or  (PetorServitorPawn.NpcClassID == 12312) -- Hatchling of the Stars
        or  (PetorServitorPawn.NpcClassID == 12313) -- Hatchling of Twilight
        then
        end
        --
        --if (G_NextPetTime == nil) or (G_Time >= G_NextPetTime) then
        --  for Item in list_iter(Items) do
        --    if (ItemCount(Item) > 0) then
        --      GiveItemToPet(Item)
        --      PrintTextToChatWindow(string.format("GiveItemToPet('%s')", InventoryWnd.MakeFullItemName(Item)))
        --      G_NextPetTime = G_Time + 1.2
        --      break
        --    end
        --  end
        --end
      end
    end  
    end
  end

  DebugPrint('C U R S E D   W E A P O N  R E L A T E D')
  --          ----------------------------------------
  if (PC and PC.Pawn and G_PvP and (LineageII.PlayerHP() > 0) and (not G_InCombat)) then
    --if (CUIDATA_TARGET.GetTargetName() == "Dwarf Name")
    --if (CUIDATA_TARGET.GetTargetName() == "Human Nuker Name")
    --if (CUIDATA_TARGET.GetTargetName() == "Kamael Name")
    --if (CUIDATA_TARGET.GetTargetName() == "Bishop Name")
    --if (CUIDATA_TARGET.GetTargetName() == "Dwarf Name")
    if (CUIDATA_TARGET.GetTargetName() == "Orc Healer Name")
    --if (CUIDATA_TARGET.GetTargetName() == "Dwarf Name")
    --if (CUIDATA_TARGET.GetTargetName() == "Human Name")
    --and (CUIDATA_TARGET.GetTargetHP() == 0)
    and PC.SelectedActor.SamePoseStat == 2
    --and PC.SelectedActor.bSameAnim == true
    --and PC.SelectedActor.SkinNotifyElapsedTime == 0
    --and PC.SelectedActor.SkinNotifyNextStartTime == 0
    then
        -- 737  Scroll of Resurrection
        if (ItemCount(737) > 0) then
            if ((G_NextItemTime[737] == nil) or (G_Time >= G_NextItemTime[737])) then
              if (UseItem(737)) then
                --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(737)))
                G_NextItemTime[737] = G_Time + 18
              end
            end
        end
      end
  end

  --[=[
  M E   R E L A T E D
  -------------------
  ]=]--
  DebugPrint('M E   R E L A T E D') -- GENERAL
  if (PC and PC.Pawn) then
  if (LineageII.PlayerHP() > 0) then
  if (G_Manufacture) then
    if (G_NextUseTime == nil or G_Time >= G_NextUseTime) then
      if (RecipeManufactureWnd == nil) then
        RecipeManufactureWnd = SafeUObjects('RecipeManufactureWnd Transient.RecipeManufactureWnd0')
      else
        if (LineageII.PlayerMP() > CUIDATA_RECIPE.GetRecipeMpConsume(RecipeManufactureWnd.m_RecipeID)) then
          --RecipeManufactureWnd.OnClickButton("btnManufacture")
          CRecipeAPI.RequestRecipeItemMakeSelf(RecipeManufactureWnd.m_RecipeID)
        end
      end
      G_NextUseTime = G_Time + .7
    end
  end
  end
  end

  SteppedAction()

  if (PC and PC.Pawn) then
    CalculateExpRate()
    DragonBomber()
    PC.Pawn.bIsHero = false
    if (PC.Pawn.RidePawn ~= nil) then
      PC.Pawn.RidePawn.bIsHero = false
    end
    --  
    if (LineageII.PlayerHP() > 0) then
      EvaluateAbnormalStates()

      DebugPrint('Healing Pots & Elixirs')
      if (G_PvP) then
        if (not G_Olympiad)
        and (not G_Stunned) and (not G_Petrified)
        then
          CPPotion()
          Elixirs()
        end
      end
      if (not G_Olympiad)
      and (not G_TvT) 
      and (not G_Stunned) and (not G_Petrified)
      then
        HealingPotion()
      end
      if (not G_Olympiad)
      and (not G_Stunned) and (not G_Petrified)
      then
        ClearAbnormalDebuffs()
      end

      --if (GetSkill(1216) ~= nil)
      --and (not G_InCombat)
      --and (not G_Stunned) and (not G_Petrified)
      --then
      --  if ((LineageII.PlayerHP()+3) < LineageII.PlayerMaxHP())
      --  then
      --    if ((G_NextSkillTime[1216] == nil) or (G_Time >= G_NextSkillTime[1216]))
      --    and (LineageII.PlayerMP() > GetSkillMP(1216)) then
      --      if (UseSkill(1216)) then
      --        G_NextSkillTime[1216] = G_Time + 10
      --        --PrintTextToChatWindow("UseSkill('Self Heal')")
      --      end
      --    end
      --  end
      --end

      if (G_PvP)
      and (not G_Stunned) and (not G_Petrified)
      then
        --Braveheart
        if (GetSkill(440) ~= nil) then
          if  (((LineageII.PlayerCP()+1000) < LineageII.PlayerMaxCP())
          and ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) < .90))
          then
            if ((G_NextSkillTime[440] == nil) or (G_Time >= G_NextSkillTime[440]))
            and ((G_NextCastTime == nil) or (G_Time >= G_NextCastTime))
            and (LineageII.PlayerMP() > GetSkillMP(440)) then
              if (UseSkill(440)) then
                G_NextSkillTime[440] = G_Time + 2.0 -- Try every 2.0 seconds
                G_NextCastTime = G_Time + GetSkillCastTime(440)
                --PrintTextToChatWindow("UseSkill('Braveheart')")
              end
            end
          end
        end
      end

      if (not G_PvP) 
      and (not G_Stunned) and (not G_Petrified)
      and (G_MakeCPPots)
      and (not G_InCombat)
      then
        if (GetSkill(1324) ~= nil) then
          if ((G_NextSkillTime[1324] == nil) or (G_Time >= G_NextSkillTime[1324]))
          and ((G_NextCastTime == nil) or (G_Time >= G_NextCastTime))
          and (LineageII.PlayerMP() > GetSkillMP(1324))
          and (ItemCount(1785) >= 50) 
          then
            if (UseSkill(1324)) then
              G_NextSkillTime[1324] = G_Time + 30
              G_NextCastTime = G_Time + GetSkillCastTime(1324)
              --PrintTextToChatWindow("UseSkill('Summon CP Potion')")
            end
          end
        end
      end
    end
  end

  DebugPrint('M E   R E L A T E D II') -- PVP
  if (PC and PC.Pawn and G_PvP) then  
    if (LineageII.PlayerHP() > 0) then
      if (not G_Olympiad) and (not G_TvT) and (not G_Stunned) and (not G_Petrified)
      then
        Scroll()
        BoostPotion()
        AttributeResist()
        SelfBuff()
      end
      if (not G_Stunned) and (not G_Petrified)
      then
        EquipedItem()
      end
      if  (CUIDATA_TARGET.GetTargetName() ~= nil) 
      and ((G_Time >= G_NextCombatTime) or (G_NextCombatTime == nil))
      then
        G_NextCombatTime = G_Time
        if (not G_Stunned) and (not G_Petrified)
        then
          local ShotItems = {
            1463 -- Soulshot: D-grade
          , 1464 -- Soulshot: C-grade
          , 1465 -- Soulshot: B-grade
          , 1466 -- Soulshot: A-grade
          , 1467 -- Soulshot: S-grade
          , 1835 -- Soulshot: No Grade
          , 5789 -- Soulshot: No Grade for Beginners   
          }
          UseAShot(ShotItems)
          --
          if (not UseCombatSkill()) then
            if (G_MeleeAttack == true) then
              local Command = ""
              if (G_Force) then
                 Command = string.format("/attackforce %s", CUIDATA_TARGET.GetTargetName())
              else
                if (G_Stand) then
                  Command = string.format("/attackstand %s", CUIDATA_TARGET.GetTargetName())
                else
                  Command = string.format("/attack %s", CUIDATA_TARGET.GetTargetName())
                end
              end
              ChatWnd.ExecuteCommand(Command) 
              PrintTextToChatWindow(Command)
            end
            G_NextCombatTime = G_NextCombatTime + 500/LineageII.PlayerAttackSpeed()
          else
            G_NextCombatTime = G_NextCombatTime + 500/LineageII.PlayerAttackSpeed()
          end
        else
          G_NextCombatTime = G_NextCombatTime + 500/LineageII.PlayerAttackSpeed()
        end
      end
      ToggleSkills()
    end
  end

  if (PC and PC.Pawn and G_DWD) then  
    if (LineageII.PlayerHP() > 0) then
      DWD()
      BoostPotion()
    end
  end

  DebugPrint('M E   R E L A T E D III') -- PVE
  if (PC and PC.Pawn and G_BotOn) then
    if (LineageII.PlayerHP() > 0) then

      --if (G_NextCombatTime ~= nil and G_Time ~= nil and (G_NextCombatTime > G_Time)) then
      --  PrintTextToChatWindow(string.format("G_NextCombatTime delta %.1f %i)", G_NextCombatTime - G_Time, CUIDATA_TARGET.GetTargetHP()))
      --end

      if ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) < G_EmergencyBSOEHPPercent) and (LineageII.PlayerName() ~= "Human Nuker Name") then
        G_EmergencyBSOE = true
      end

      -- Champions are 7x HP
      if (CUIDATA_TARGET.GetTargetHP() >= (6 * LineageII.PlayerHP()))
      and (G_Unattanded)
      and (G_ChampionProtection)
      then
        G_BotOn = false
        PC.ConsoleCommand('exit')
        --G_EmergencyBSOE = true
      end

      -- Demonic Sword Zariche has disappeared.
      -- Blood Sword Akamanah has disappeared.
      if (not G_Stunned) and (not G_Petrified)
      then
        EmergencyBSOE()
      end

      if (not G_Stunned) and (not G_Petrified)
      then
        Scroll()
        BoostPotion()
        AttributeResist()
        EquipedItem()
      end

      if (G_EquipedRHandItem ~= nil and G_EquipedRHandItem.Name == "Salvation Bow") then
        SalvationBowHeal()
      end

      if ((ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Bishop") 
      or (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Cardinal") 
      or (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Shillien Elder")
      or (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Shillien Saint")
      or (G_EquipedRHandItem ~= nil and G_EquipedRHandItem.Name == "Salvation Bow"))
      --and (G_EquipedRHandItem.Name ~= nil) 
      and (LineageII.PlayerNotTransformed())
      --and (G_EquipedRHandItem.Name ~= "Demonic Sword Zariche") 
      --and (G_EquipedRHandItem.Name ~= "Blood Sword Akamanah") 
      then   
        G_NeedsToRestMPPct = .99 -- 99%
        --if (not SalvationBowHeal()) then
          if (not TargettedBuff()) then
          if (not PartyBuff()) then
          if (not SpectralDancerBuffs()) then
          if (not SwordMuseBuffs()) then
            if (not Heal()) then
              if (NeedsToRest()) then
                Rest()
              else
                if (FullyRested()) then
                  UnRest()
                end
              end
            end
          end
          end
          end
          end
        --end
          Loot()
      else
        if (IsNPCDead()) then
          GlobalDeadTarget = PC.SelectedActor.CreatureID
          Harvest()
          Sweep()
          --
          if ((ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Necromancer")
          or  (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Soultaker"))
          and (LineageII.PlayerNotTransformed())
          then
            SummonReanimatedMan()
          end
        end

        --if (CanSeeMob("Fafurion Kindred") > 0) then
        --  G_AttackingSkillsOn = false
        --else
        --  G_AttackingSkillsOn = true
        --end if

        if (not Combat()) then
          if (not Loot()) then
            if (not SwordMuseBuffs()) then
            if (not SpectralDancerBuffs()) then
            if (not PartyBuff()) then
            if (not SelfBuff()) then
            if (not Heal()) then
              if (NeedsToRest()) then
                Rest()
              else
                if (not SafeFindNewTarget(G_FarmedNPCs, false)) then
                  if (FullyRested()) then
                    UnRest()
                  end
                end
              end
            end
            end
            end
            end
            end
          end
        else
          -- if sitting stand up as you have got to abort resting
          if (PC.WaitType == 0) then -- 1 = Stand 0 = Sit
            PrintTextToChatWindow("In combat but sitting.")
            if (StandUp()) then
              G_NextRestTime = G_Time + 1.5
              G_NextCombatTime = G_Time + 1
            end
          else
            UseHerbs()
            Loot()
          end
        end

        ToggleSkills()
      end
    else
      if  (RestartMenuWnd ~= nil)
      and (RestartMenuWnd.m_bShow == true)
      and (RestartMenuWnd.m_bRestartON == true)
      and (RestartMenuWnd.m_bVillage == true)
      then
        G_BotOn = false
        G_BotFast = false
        --RestartMenuWnd.OnVillageClick()
      end
    end
  end

  DebugPrint('Tick end')
end


--[=[
print(InitalBSOECount)
]=]--
InitalBSOECount = 0
function EmergencyBSOE()
  if  (InventoryWnd ~= nil) 
  and (InventoryWnd.m_invenItem ~= nil)
  then 
    --classID=1538 name=Blessed Scroll of Escape
    --classID=5858 name=Blessed Scroll of Escape: Clan Hall
    local BSOECount = ItemCount(1538)
    local BSOECHCount = ItemCount(5858)
    if ((BSOECount+BSOECHCount) > InitalBSOECount) then
      InitalBSOECount = BSOECount+BSOECHCount
    end

    -- If count has not gone down use a BSOE
    if (G_EmergencyBSOE)
    and (InitalBSOECount == (BSOECount+BSOECHCount))
    and (InitalBSOECount > 0)
    then
      Engine.Log("Attempting to BSOE")
      if (BSOECount > 0) then
        UseItem(1538)
      else
        UseItem(5858)
      end
    end

    if (G_EmergencyBSOE)
    and (InitalBSOECount > (BSOECount+BSOECHCount))
    then
      -- Rationalle is at least stop fighting and look cool if u have just arrived in town
      G_BotOn = false
      G_EmergencyBSOE = false
      InitalBSOECount = 0
    end
  end
end


--[=[
]=]--
function EmergencyInCombat(Name)
  -- We are being attacked by something that is damaging
  if (not G_InCombat) then
  if (not G_Poisoned) then
    if (PC.SelectedActor == nil) then
      G_AttackLagCount = 0
      G_PetAttackLagCount = 0
      PrintTextToChatWindow(string.format("Emergency target %s.", Name))
      G_NextCombatTime = G_NextCombatTime + .5
      SafeFindNewTarget({Name}, true)
    end 
    G_InCombat = true
  end
  end
end


--[=[
]=]--
function DWD()
  if (not G_DWD) then
    return
  end
  if (ItemCount(9689) > 0) then -- Spirit of the Lake
  if ((G_NextItemTime[9689] == nil) or (G_Time >= G_NextItemTime[9689])) then
    if (CanSeeMob("Fafurion Kindred") > 0) then
      local TargetName = CUIDATA_TARGET.GetTargetName()
      if (TargetName == nil) then
        TargetName = ""
      end

      if (TargetName == "Fafurion Kindred") then
        if ((CUIDATA_TARGET.GetTargetHP()/CUIDATA_TARGET.GetTargetMaxHP()) < 1.0)
        and (CUIDATA_TARGET.GetTargetHP() > 0) then
          UseItem(9689)
          G_NextItemTime[9689] = G_Time + 6.0
        end
      else
        ChatWnd.ExecuteCommand("/target Fafurion Kindred")        
        PrintTextToChatWindow("/target Fafurion Kindred")
        G_NextItemTime[9689] = G_Time + 3.0
      end
    end
  end
  end
  --
  Heal()
end


--[=[
]=]--
function CanSeeMob(Name)
  if (PC.Pawn ~= nil) and (CPawn ~= nil) then
    Target = Engine.FindFirstAActor(CPawn)
    while Target do
      if (Name == CUIDATA_NPC.GetNPCName(Target.NpcClassID)) then
        if PC.LineOfSightTo(Target) then
          local Distance = math.sqrt((Target.Location.X-PC.Pawn.Location.X)^2 + (Target.Location.Y-PC.Pawn.Location.Y)^2)
          return Distance 
        end
      end
      Target = Engine.FindNextAActor(Target, CPawn)
    end
  end
  return 0
end


--[=[
]=]--
function SightedOtherPlayer()
  if (PC.Pawn ~= nil) and (CPawn ~= nil) then
    Target = Engine.FindFirstAActor(CPawn)
    while Target do
      if #Target ~= #PC.Pawn then
        if ((Target.NpcClassID == 0)
        or (Target.NpcClassID == 13077)
        or (Target.NpcClassID == 13078)
        or (Target.NpcClassID == 13079)
        --or (Target.NpcClassID == 13080) --268802861 RaGEZONE 13080
        or (Target.NpcClassID == 13081)
        or (Target.NpcClassID == 13082)
        or (Target.NpcClassID == 13083)
        or (Target.NpcClassID == 13084)
        or (Target.NpcClassID == 13085)
        or (Target.NpcClassID == 13086)
        or (Target.NpcClassID == 13087)
        or (Target.NpcClassID == 13088)
        or (Target.NpcClassID == 13089)
        or (Target.NpcClassID == 13090)
        or (Target.NpcClassID == 13091)
        or (Target.NpcClassID == 13092)
        or (Target.NpcClassID == 13093)
        or (Target.NpcClassID == 13094))
        then
          if PC.LineOfSightTo(Target) then
            Text = CUIDATA_USER.GetUserName(Target.CreatureID)
            if (Text == nil) then
              Text = "None"
            end
            if  (Text ~= "Dwarf Name")
            and (Text ~= "DE Name")
            and (Text ~= "Dwarf Name") 
            and (Text ~= "Dwarf Name")
            and (Text ~= "Dwarf Name")
            and (Text ~= "Dwarf Name")
            and (Text ~= "Bishop Name")
            and (Text ~= "Kamael Name")
            and (Text ~= "Orc Healer Name")
            and (Text ~= "Human Nuker Name")
            and (Text ~= "Dwarf Name")
            and (Text ~= "Human Name")
            and (Text ~= "Elf Blade Dancer Name")
            and (Text ~= "Elf Blade Dancer Name")
            and (Text ~= "Human Nuker Name")
            and (Text ~= "Juman Healer Name")
            and (Text ~= "None") then
              Engine.Log(string.format("%i %s %i", Target.CreatureID, Text, Target.NpcClassID))
              print(string.format("%i %s %i", Target.CreatureID, Text, Target.NpcClassID))
              return true
            end
            if (Target.NpcClassID ~= 0) then
              Engine.Log(string.format("%i %s %i", Target.CreatureID, Text, Target.NpcClassID))
              print(string.format("%i %s %i", Target.CreatureID, Text, Target.NpcClassID))
              return true
            end
          end
        end
      end
      Target = Engine.FindNextAActor(Target, CPawn)
    end
  end
  return false
end


--[=[
]=]--
function ToggleSkills()
  DebugPrint('ToggleSkills')

  if (not G_ToggleSkillsOn) then
    return false
  end

  if (G_Time <= G_ToggleSkillTime) then
    return false
  end

  -- 337 Arcane Power lv 1 Significantly increases M. Atk. power, but at an increased MP cost per skill. HP will be continuously consumed while in effect.
  if (GetSkill(337) ~= nil) then
    if (GetAbnormal(337)) then
      -- OFF
      if (IsNPCDead()) then
        UseSkill(337)
        --PrintTextToChatWindow("UseSkill(Arcane Power)")
        G_ToggleSkillTime = G_Time + 3.0
        return true
      end
    else
      -- ON 
      if (G_InCombat and IsNPCAlive() and (LineageII.PlayerMP() > GetSkillMP(337))) then
        if (PC.WaitType == 1) then -- 1 = Stand 0 = Sit
          UseSkill(337) 
          --PrintTextToChatWindow("UseSkill(Arcane Power)")
          G_ToggleSkillTime = G_Time + 3.0
          return true
        end
      end
    end
  end

  if (true == true) then
    return false
  end

  if (GetSkill(312) ~= nil) then
    if (G_NextSkillTime[312] ~= nil) and ((G_Time >= G_NextSkillTime[312]) or (IsNPCDead())
    and (G_ToggleSkillTime == nil or G_Time >= G_ToggleSkillTime)) then
      UseSkill(312)
      --PrintTextToChatWindow("UseSkill(Vicious Stance)")
      G_ToggleSkillTime = G_Time + .8
      G_NextSkillTime[312] = nil
    end 
    if (GlobalLastPlayerHPDelta < 0 and (G_ToggleSkillsOn) and (IsNPCAlive()) 
    and LineageII.PlayerMP() > 12*5) then
      if (PC.WaitType == 1) -- 1 = Stand 0 = Sit
      and (G_ToggleSkillTime == nil or G_Time >= G_ToggleSkillTime) then 
        if (G_NextSkillTime[312] == nil) then
          UseSkill(312)
          --PrintTextToChatWindow("UseSkill(Vicious Stance)")
          G_ToggleSkillTime = G_Time + .8
        else
          G_NextSkillTime[312] = G_Time + 5.0
        end
      end
    end
  end
  --
  if (GetSkill(288) ~= nil) then
    if (G_NextSkillTime[288] ~= nil) and ((G_Time >= G_NextSkillTime[288]) or (IsNPCDead())
    and (G_ToggleSkillTime == nil or G_Time >= G_ToggleSkillTime)) then
      UseSkill(288)
      --PrintTextToChatWindow("UseSkill(Guard Stance)")
      G_ToggleSkillTime = G_Time + .8
      G_NextSkillTime[288] = nil
    end 
    if (GlobalLastPlayerHPDelta < 0 and (G_ToggleSkillsOn) and (IsNPCAlive()) 
    and LineageII.PlayerMP() > 12*5) then
      if (PC.WaitType == 1) -- 1 = Stand 0 = Sit
      and (G_ToggleSkillTime == nil or G_Time >= G_ToggleSkillTime) then 
        if (G_NextSkillTime[288] == nil) then
          UseSkill(288) 
          --PrintTextToChatWindow("UseSkill(Guard Stance)")
          G_ToggleSkillTime = G_Time + .8
        else
          G_NextSkillTime[288] = G_Time + 5.0
        end
      end
    end
  end
  --
  if (GetSkill(424) ~= nil) then
    if (G_NextSkillTime[424] ~= nil) and ((G_Time >= G_NextSkillTime[424]) or (IsNPCDead())
    and (G_ToggleSkillTime == nil or G_Time >= G_ToggleSkillTime)) then
      UseSkill(424)
      --PrintTextToChatWindow("UseSkill(War Frenzy)")
      G_ToggleSkillTime = G_Time + .8
      G_NextSkillTime[424] = nil
    end 
    if (GlobalLastPlayerHPDelta < 0 and (G_ToggleSkillsOn) and (IsNPCDead())
    and LineageII.PlayerMP() > 12*5) then
      if (PC.WaitType == 1) -- 1 = Stand 0 = Sit
      and (G_ToggleSkillTime == nil or G_Time >= G_ToggleSkillTime) then 
        if (G_NextSkillTime[424] == nil) then
          UseSkill(424) 
          --PrintTextToChatWindow("UseSkill(War Frenzy)")
          G_ToggleSkillTime = G_Time + .8
        else
          G_NextSkillTime[424] = G_Time + 5.0
        end
      end
    end
  end
  DebugPrint('ToggleSkills end')
  return false
end


--[=[
]=]--
function IsNPCAlive()
  if (CUIDATA_TARGET ~= nil) then
  --and (CUIDATA_TARGET.IsHPShowableNPC()) -- Return false now on some NPC's
    if  (CUIDATA_TARGET.GetTargetHP() > 0) and (CUIDATA_TARGET.GetTargetMaxHP() > 0)
    and (CUIDATA_TARGET.IsCanBeAttacked())
    and (PC.SelectedActor ~= nil) and (Engine.IsA(PC.SelectedActor, CPawn))
    then
      return true
    else
      return false
    end
  else
    return false
  end
end


--[=[
]=]--
function IsNPCDead()
  if  (CUIDATA_TARGET.GetTargetHP() == 0) and (CUIDATA_TARGET.GetTargetMaxHP() > 0)
  and (CUIDATA_TARGET.IsCanBeAttacked())
  and (PC.SelectedActor ~= nil) and (Engine.IsA(PC.SelectedActor, CPawn))
  then
    return true
  else
    return false
  end
end


--[=[
]=]--
function SpoilActivated()
  if (G_SpoilActivated) 
  or ((PC.SelectedActor ~= nil) and (PC.SelectedActor.NSpoilEffect ~= nil)) --  e.g. NSpoilEffect [s_u008_spoil35]
  then
    return true
  else
    return false
  end
end


--[=[
]=]--
function UseHerbs()
  -- Life Force Absorption
  if (ItemCount(10655) > 1 ) then
    if (not GetAbnormal(2512) or ItemCount(10655) > 5) then
      if (UseItem(10655)) then
        --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(10655)))
        return true
      end
    end
  end
  --  Herb of Mortal Blow
  if (ItemCount(10656) > 1 ) then
    if (not GetAbnormal(2514) or ItemCount(10656) > 5) then
      if (UseItem(10656)) then
        --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(10656)))
        return true
      end
    end
  end
end

--[=[
]=]--
function Combat()
  DebugPrint('Combat')

  if (G_Assist ~= nil) then
    if (not G_InCombat) then
      if (IsNPCAlive()) then
        G_InCombat = true
      end
    end
  end 

  if (G_CombatStage == "/target") then
    if (IsNPCAlive()) then
      G_CombatStage = nil
    end
  end

  if (G_Time <= G_NextCombatTime) then
    return G_InCombat
  end
  G_NextCombatTime = G_Time


  if (not PC) or (not PC.Pawn) then
    return G_InCombat 
  end

  --if (PC.WaitType == 0) then -- 1 = Stand 0 = Sit
  --  PrintTextToChatWindow("Combat but sitting.")
  --  StandUp()
  --  return G_InCombat
  --end 

  local TargetDistance = 0.0
  if (PC) and (PC.SelectedActor ~= nil) and (Engine.IsA(PC.SelectedActor, CPawn)) then
    TargetDistance = math.sqrt((PC.SelectedActor.Location.X-PC.Pawn.Location.X)^2 + (PC.SelectedActor.Location.Y-PC.Pawn.Location.Y)^2 + (PC.SelectedActor.Location.Z-PC.Pawn.Location.Z)^2)
  end

  -- Post TargetNext problems
  if (G_InCombat) then
    if (IsNPCDead()) -- IsNPCDead() 
    or (PC.SelectedActor ~= nil and PC.SelectedActor.Class and Engine.FNames[PC.SelectedActor.Class.Name] == 'Mimic')
    or (CUIDATA_TARGET.GetTargetName() == "Elf Blade Dancer Name")
    or (CUIDATA_TARGET.GetTargetName() == "Human Name")
    or (CUIDATA_TARGET.GetTargetName() == "Orc Healer Name")
    then
      if  (not SpoilActivated() or not G_Spoil) 
      and (not G_SeedActivated or not G_SowSeed)
      then 
        G_InCombat = false 
        G_AttackLagCount = 0
        G_PetAttackLagCount = 0
        ChatWnd.RequestTargetCancel()
        PrintTextToChatWindow("ChatWnd.RequestTargetCancel() First")
        G_NextCombatTime = G_NextCombatTime + 500/LineageII.PlayerAttackSpeed()
        return G_InCombat
      end 
    end
    if (PC.SelectedActor == nil) then
      G_InCombat = false 
      G_AttackLagCount = 0
      G_PetAttackLagCount = 0
      return G_InCombat
    end
  end

  if (G_Feeding) then
    if (IsNPCAlive()) then
      -- 6643 Golden Spice (25)
      -- 6644 Crystal Spice (25)
      local spiceType = nil
      if (ItemCount(6643) > 1 and CUIDATA_ITEM ~= nil) then
        spiceType = 6643
      end
      if (ItemCount(6644) > 1 and CUIDATA_ITEM ~= nil) then
        spiceType = 6644
      end
      if (spiceType ~= nil) then
        if ((G_NextItemTime[spiceType] == nil) or (G_Time >= G_NextItemTime[spiceType])) then
          if (UseItem(spiceType)) then
            --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(spiceType)))
            return true
          end
        end
      end
    end
  end

  --Assist wil get here after 4s
  if (IsNPCAlive()) then
    -- Two types "Cannot see target" and attack lag, 
    -- . attack lag u need 2 sit, 
    -- . "Cannot see target" u need 2 select another
    -- Attack lag can also be like meshes interrupting movement ...
    if (G_AttackLagCount > G_MaxAttackLagCount) or (G_CannotSeeTarget == true) then
      ChatWnd.RequestTargetCancel() 
      GlobalDeadTarget = PC.SelectedActor.CreatureID
      PrintTextToChatWindow("ChatWnd.RequestTargetCancel() Second")
      G_NextCombatTime = G_NextCombatTime + 500/LineageII.PlayerAttackSpeed()
      if (G_AttackLagCount > G_MaxAttackLagCount) then
        G_AttackLagCount = 0
        --Jog to get fighting again if stalled
        if (not G_Stand) then
          if (PC.WaitType == 1) then -- 1 = Stand 0 = Sit
            ChatWnd.ExecuteCommand("/sit")
            PrintTextToChatWindow("/sit")
          end        
          G_NextRestTime = G_Time + 1.5
        end
      else
        G_CannotSeeTarget = false
        G_SpoilActivated = false
        G_SeedActivated = false
      end
    else
      if (not Sow()) then
        if (not G_Stunned) and (not G_Petrified)
        then
          local ShotItems = {
            1463 -- Soulshot: D-grade
          , 1464 -- Soulshot: C-grade
          , 1465 -- Soulshot: B-grade
          , 1466 -- Soulshot: A-grade
          , 1467 -- Soulshot: S-grade
          , 1835 -- Soulshot: No Grade
          , 5789 -- Soulshot: No Grade for Beginners   
          }
          --UseAShot(ShotItems)
          --
          if (not UseCombatSkill()) then
            if (G_MeleeAttack == true) then
              local Command = ""
              if (G_Force) then
                 Command = string.format("/attackforce %s", CUIDATA_TARGET.GetTargetName())
              else
                if (G_Stand) then
                  Command = string.format("/attackstand %s", CUIDATA_TARGET.GetTargetName())
                else
                  Command = string.format("/attack %s", CUIDATA_TARGET.GetTargetName())
                end
              end
              ChatWnd.ExecuteCommand(Command) 
              PrintTextToChatWindow(string.format("%s (%d) %d", Command, G_AttackLagCount, CUIDATA_TARGET.GetTargetHP()))
              --if (not G_Stand) then
                G_AttackLagCount = G_AttackLagCount + 1
              --end
              G_NextCombatTime = G_NextCombatTime + 500/LineageII.PlayerAttackSpeed()
            else
              G_NextCombatTime = G_NextCombatTime + 500/LineageII.PlayerAttackSpeed()
            end
          else
            G_AttackLagCount = G_AttackLagCount + 1
            G_NextCombatTime = G_NextCombatTime + 500/LineageII.PlayerAttackSpeed()
          end
          if (G_MeleeAttack == true) then
            if (not G_Stand) then
              G_NextCombatTime = G_NextCombatTime + (TargetDistance / PC.Pawn.BaseMovementRate)*.5
              if (G_BotFast) then
                G_NextCombatTime = G_NextCombatTime + (TargetDistance / PC.Pawn.BaseMovementRate)*.5
              end
            end
          end
        else
          -- Stunned
          --G_NextCombatTime = G_NextCombatTime + .5
        end
      else
         -- Sow
      end
      if (TargetDistance < 900) then
        PetorServitorCombat()
      end
    end 
  end
 
  UseASoulCrystal()

  DebugPrint('Combat end')
  return G_InCombat
end


--[=[
print(GetIDFromName("Dwarf Name"))
]=]--
function GetIDFromName(Name)
  local Target = Engine.FindFirstAActor(CPawn)
  while Target do
    if (#Target ~= #PC.Pawn) then
      if (Name == CUIDATA_USER.GetUserName(Target.CreatureID)) then
        return Target.CreatureID
      end
    end
    Target = Engine.FindNextAActor(Target, CPawn)
  end
  return nil
end


--[=[
if not IsTargetNamed(G_FarmedNPCs) then
  local closestTarget = ClosestNamedtarget(G_FarmedNPCs)
  if (closestTarget ~= nil and closestTarget < G_FarmingRange) then
    TargetNearestNamed(G_FarmedNPCs)
  end
end
were not targeting something that we should be
and something that we should target is in range
target nearest something
]=]--
function IsTargetNamed(Names)
  if (CUIDATA_TARGET.GetTargetName() ~= nil) then
    for Name in list_iter(Names) do
      if (CUIDATA_TARGET.GetTargetName() == Name) then
        return true
      end
    end
  end
  return false
end


--[=[
]=]--
function TargetNearestNamed(Names)
  local ShortestDistance = nil
  local ClosestTarget = nil
  local Target = Engine.FindFirstAActor(CPawn)
  while Target do
    if (#Target ~= #PC.Pawn) and Target.CreatureID ~= GlobalDeadTarget then
      local Distance = math.sqrt((Target.Location.X-PC.Pawn.Location.X)^2 + (Target.Location.Y-PC.Pawn.Location.Y)^2 + (Target.Location.Z-PC.Pawn.Location.Z)^2)
      for Name in list_iter(Names) do
        if (CUIDATA_USER.GetUserName(Target.CreatureID) == Name) then
        --if ((CUIDATA_NPC.GetNPCName(Target.NpcClassID) == Name) or (CUIDATA_USER.GetUserName(Target.CreatureID) == Name)) then
          if PC.LineOfSightTo(Target) then
            if (ShortestDistance == nil or ShortestDistance > Distance) then
              if (math.sqrt((Target.Location.Z-PC.Pawn.Location.Z)^2) < 300) then
                ShortestDistance = Distance
                ClosestTarget = Target
              end
            end
          end
        end
      end
    end
    Target = Engine.FindNextAActor(Target, CPawn)
  end
  if (ShortestDistance ~= nil and ClosestTarget ~= nil) then
    local Command = string.format("ChatWnd.RequestTargetUser(%s)",  ClosestTarget.CreatureID) 
    PrintTextToChatWindow(Command)
    ChatWnd.RequestTargetUser(ClosestTarget.CreatureID)
  end
end


--[=[
]=]--
function ClosestNamedtarget(Names)
  local ShortestDistance = nil
  local Target = Engine.FindFirstAActor(CPawn)
  while Target do
    if (#Target ~= #PC.Pawn) then
      local Distance = math.sqrt((Target.Location.X-PC.Pawn.Location.X)^2 + (Target.Location.Y-PC.Pawn.Location.Y)^2 + (Target.Location.Z-PC.Pawn.Location.Z)^2)
      for Name in list_iter(Names) do
        if (CUIDATA_NPC.GetNPCName(Target.NpcClassID) == Name) or (CUIDATA_USER.GetUserName(Target.CreatureID) == Name) then
          if PC.LineOfSightTo(Target) then
            if (ShortestDistance == nil or ShortestDistance > Distance) then
              if (math.sqrt((Target.Location.Z-PC.Pawn.Location.Z)^2) < 300) then
                ShortestDistance = Distance
              end
            end
          end
        end
      end
    end
    Target = Engine.FindNextAActor(Target, CPawn)
  end
  return ShortestDistance
end


--[=[
]=]--
function SafeFindNewTarget(Names, Emergency)
  DebugPrint('SafeFindNewTarget')
  if ((not G_InCombat) and (IsNPCDead() or (PC.SelectedActor == nil))) then
    FindNewTarget(Names, Emergency)
  end
  DebugPrint('SafeFindNewTarget end')
  return G_InCombat
end


--[=[
]=]--
function FindNewTarget(Names, Emergency)
    if (G_Assist ~= nil) then
      ChatWnd.RequestAssist(GetIDFromName(G_Assist), PC.Pawn.Location)
      G_NextCombatTime = G_Time + 2.0
      G_AttackLagCount = 0
      G_PetAttackLagCount = 0
    else
      local ShortestDistance = nil
      local ClosestTarget = nil
      local Target = Engine.FindFirstAActor(CPawn)
      while Target do
        if (#Target ~= #PC.Pawn) 
        and Target.CreatureID ~= GlobalDeadTarget
        and Target.CreatureID ~= 268581617
        and Target.CreatureID ~= 268888627
        and Target.CreatureID ~= 268890542
        and Target.CreatureID ~= 268890273
        then
          local Distance = math.sqrt((Target.Location.X-PC.Pawn.Location.X)^2 + (Target.Location.Y-PC.Pawn.Location.Y)^2 + (Target.Location.Z-PC.Pawn.Location.Z)^2)
          for Name in list_iter(Names) do
            if (CUIDATA_USER.GetUserName(Target.CreatureID) == Name) then
            --if (CUIDATA_NPC.GetNPCName(Target.NpcClassID) == Name) 
            --or (CUIDATA_USER.GetUserName(Target.CreatureID) == Name) 
            --then
              if PC.LineOfSightTo(Target) then
                if (ShortestDistance == nil or ShortestDistance > Distance) then
                  if (math.sqrt((Target.Location.Z-PC.Pawn.Location.Z)^2) < 300) then
                  --if (MobsWithinRange(Target, 500) == 0) then
                    ShortestDistance = Distance
                    ClosestTarget = Target
                  --end
                  end
                end
              end
            end
          end
        end
        Target = Engine.FindNextAActor(Target, CPawn)
      end
      if ((ShortestDistance ~= nil and ClosestTarget ~= nil) and (ShortestDistance < G_FarmingRange)) then
        if (PC.WaitType == 0) then -- 1 = Stand 0 = Sit
          if ((G_Time >= G_NextRestTime) or (G_NextRestTime == nil)) then
            PrintTextToChatWindow("New combat target found but sitting.")
            if (StandUp()) then
              G_NextRestTime = G_Time + 1.0
            end
          end
          return true
        else
          if (CUIDATA_TARGET.GetTargetName() == nil) then
            local Command = string.format("MainWnd.RequestTargetUser(%s)",  ClosestTarget.CreatureID) 
            PrintTextToChatWindow(Command)
            ChatWnd.RequestTargetUser(ClosestTarget.CreatureID)
            G_CombatStage = "/target"
            if (Emergency) or (not Emergency and not G_Feeding) then
              G_InCombat = true
            end
            G_AttackLagCount = 0
            G_PetAttackLagCount = 0
            G_NextCombatTime = G_Time + 2.0
            G_DelayForPet = G_Time + 5.0
          end
        end
      end
    end
end


--[=[
]=]--
function NeedsToRest()
  if ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) < G_NeedsToRestHPPct)
  or ((LineageII.PlayerMP() / LineageII.PlayerMaxMP()) < G_NeedsToRestMPPct)
  then
    return true
  end
  return false 
end


--[=[
]=]--
function FullyRested()
  if  (LineageII.PlayerHP() == LineageII.PlayerMaxHP())
  and (LineageII.PlayerMP() == LineageII.PlayerMaxMP())
  then
    return true
  end
  return false 
end


--[=[
]=]--
function UnRest()
  DebugPrint('UnRest')
  if (G_Rest) then
    if  (LineageII.PlayerHP() == LineageII.PlayerMaxHP())
    and (LineageII.PlayerMP() == LineageII.PlayerMaxMP())
    then 
      if (StandUp()) then
        G_NextRestTime = G_Time +  2.5
      end
    end
  end
  DebugPrint('UnRest end')
  return false 
end


--[=[
]=]--
function Rest()
  DebugPrint('Rest')
  if (G_Time < G_NextCastTime) then
    return true
  end
  -- If Zone is a peacefull zone no need to sit!
  if (G_Rest) then --and (math.random(20) == 1)
    if ((LineageII.PlayerHP()+250) < LineageII.PlayerMaxHP())
    or (LineageII.PlayerMP() ~= LineageII.PlayerMaxMP()) 
    then
      if (Sit()) then
        PrintTextToChatWindow("Needs to rest.")
        return true
      end 
    else
      if (StandUp()) then
        PrintTextToChatWindow("Finished resting.")
        G_NextRestTime = G_Time +  2.5
      end
    end
  end
  DebugPrint('Rest end')
  return false 
end


--[=[
]=]--
function Sit()
  if ((G_Time >= G_NextRestTime) or (G_NextRestTime == nil)) then
    if (PC.WaitType == 1) then -- 1 = Stand 0 = Sit
      if (GetSkill(226) ~= nil)
      and (not G_Poisoned) 
      then
        UseSkill(226)
        --PrintTextToChatWindow("UseSkill('Relax')")
      else
        ChatWnd.ExecuteCommand("/sit")
        PrintTextToChatWindow("/sit")
      end
      G_NextRestTime = G_Time + 2.5
      G_NextCombatTime = G_Time + .8
      return true
    end
  end
  return false
end


--[=[
]=]--
function StandUp()
  if ((G_Time >= G_NextRestTime) or (G_NextRestTime == nil)) then
    if (PC.WaitType == 0) then -- 1 = Stand 0 = Sit
      ChatWnd.ExecuteCommand("/stand")
      PrintTextToChatWindow("/stand")
      G_NextCombatTime = G_Time + .8
      G_NextRestTime = G_Time + 1.5
      return true
    end
  end
  return false
end


--[=[
]=]--
function Jog()
  local Vector = Engine.New(FVector)
  local Rotator = Engine.New(FRotator)
  Rotator.Roll=0; Rotator.Pitch=0; Rotator.Yaw=math.random(65535)
  Vector = PC.Rotator2Vector(PC.Pawn.Rotation, Vector)
  Vector = PC.Multiply_VectorFloat(Vector, 30.0)
  Vector = PC.Add_VectorVector(PC.Pawn.Location, Vector)
  PC.Destination.X=Vector.X; PC.Destination.Y=Vector.Y; PC.Destination.Z=Vector.Z;     
  PC.MoveTo(Vector, nil, true)
end


--[=[
P E T   R E L A T E D
---------------------
]=]--
function PetorServitorCombat()
  DebugPrint('PetorServitorCombat')
  local PetorServitorID = CUIDATA_PET.GetPetID()
  if (PetorServitorID ~= -1) then
    local PetorServitorPawn = GetPetorServitorPawn(PetorServitorID)
    if (PetorServitorPawn ~= nil) then
      if (G_PetAttackLagCount > G_MaxAttackLagCount) then
        G_PetAttackLagCount = 0
        --Pet can get stalled 2 (usually at same time as main char)
        ChatWnd.ExecuteCommand("/petmove")
        PrintTextToChatWindow("/petmove")
        return false
      end
      --SERVITOR
      --[=[
      /summonhold 			-- Keep your servitor from moving from it's current spot 
      /summonattack [target enemy] 	-- Have your servitor attack target 
      /summonstop 			-- Stop your servitors attack 
      /summonsiege     
      /summonpoison     
      /summoncorpse     
      /servitormove 			-- Move your servitor to a certain location 
      /unsummon 			-- Unsummon your servitor 
      ]=]--
      if (CUIDATA_PET.GetIsPetOrSummoned() == 1) then 
        if (CUIDATA_PET.GetPetHP()/CUIDATA_PET.GetPetMaxHP() > .05)
        and ((G_DelayForPet == nil) or (G_Time >= G_DelayForPet))
        then
          G_DelayForPet = nil
          ChatWnd.ExecuteCommand("/petattack")
          G_PetAttackLagCount = G_PetAttackLagCount + 1
          PrintTextToChatWindow("/petattack")
          return true
        end      
      end
      -- PET
      --[=[
      /mountdismount 		-- Toggle mounting and dismounting of a strider 
      /remaintime 		-- Remaining time a pet has 
      /pethold			-- Keep your pet from moving from it's current spot 
      /petattack [target enemy]	--  Have your pet attack target 
      /petstop 			-- Stop your pets attack 
      /petcollect 		-- Have your pet pick up nearby loot 
      /petrevert 		-- Unsummon your pet 
      /petmove 			-- Move your pet 
      /petspeciaskill 		-- Have your pet use it's skill 
      ]=]--
      if  (CUIDATA_PET.GetIsPetOrSummoned() == 2)
      and (PetorServitorPawn.NpcClassID ~= 12780) -- Baby Buffalo
      and (PetorServitorPawn.NpcClassID ~= 12781) -- Baby Kookaburra
      and (PetorServitorPawn.NpcClassID ~= 12782) -- Baby Cougar
      and (PetorServitorPawn.NpcClassID ~= 16034) -- Improved Baby Buffalo
      and (PetorServitorPawn.NpcClassID ~= 16035) -- Improved Baby Kookaburra
      and (PetorServitorPawn.NpcClassID ~= 16036) -- Improved Baby Cougar
      then 
        if (CUIDATA_PET.GetPetHP()/CUIDATA_PET.GetPetMaxHP() > .15)
        and ((G_DelayForPet == nil) or (G_Time >= G_DelayForPet))
        then
          --local ShotItems = {
          --  6645  -- Beast Soulshot
          --, 6646  -- Beast Spiritshot
          --, 6647  -- Blessed Beast Spiritshot
          --}
          --UseAShot(ShotItems) -- Does not work as weapon grade not ascertained
          G_DelayForPet = nil
          ChatWnd.ExecuteCommand("/petattack")
          G_PetAttackLagCount = G_PetAttackLagCount + 1
          PrintTextToChatWindow("/petattack")
          return true
        end     
      end
    end
  end
  DebugPrint('PetorServitorCombat end')
  return false
end


--[=[
]=]--
function MoveTo(X, Y, Z)
  if (G_MoveTo) then
    if (G_Time >= G_NextMoveToTime) then
        local Vector = Engine.New(FVector)
        Vector.X=X; Vector.Y=Y; Vector.Z=Z;
        if (PosInCylinderRange(Vector.X, Vector.Y, Vector.Z, 100, 10) == false) then
          SetDirection(Vector); PC.MoveTo(Vector, nil, true)
          local Distance = math.sqrt((Vector.X-PC.Pawn.Location.X)^2 + (Vector.Y-PC.Pawn.Location.Y)^2 + (Vector.Z-PC.Pawn.Location.Z)^2) --  
          local Time = (Distance/PC.Pawn.BaseMovementRate)
          if (Time < 5.0) then Time = 3.0; end
          PC.Destination.X=Vector.X; PC.Destination.Y=Vector.Y; PC.Destination.Z=Vector.Z; 
          LineageII.FLandMarkAddLandMark(Vector.X, Vector.Y, (Vector.Z-20))

          local Text = string.format("PC.MoveTo(%.1f, %.1f, %.1f)" ,Vector.X , Vector.Y, Vector.Z)    
          PrintTextToChatWindow(Text)
          G_NextMoveToTime = G_Time + Time
          return true
        end
    else
      return true
    end
  end
  return false
end


--[=[
]=]--
function Loot()
  DebugPrint('Loot')

  if (G_Stunned) or (G_Petrified) then
    return true
  end

  local ShortestDistance = nil
  local ClosestTarget = nil

  if (G_LootDistance > 0) then
    if (G_Time >= G_LootTime) then
      if (CL2Pickup ~= nil and ChatWnd ~= nil) 
      and (PC.WaitType == 1) -- 1 = Stand 0 = Sit
      then
        local X = PC.Pawn.Location.X
        local Y = PC.Pawn.Location.Y
        local Z = PC.Pawn.Location.Z
        if (G_EquipedRHandItem ~= nil and G_EquipedRHandItem.Name == "Salvation Bow") then
          if (PC.SelectedActor ~= nil) then
            X = PC.SelectedActor.Location.X
            Y = PC.SelectedActor.Location.Y
            Z = PC.SelectedActor.Location.Z
          end
        end
        --
        local L2Pickup = Engine.FindFirstAActor(CL2Pickup)
        while L2Pickup do
          local bPickup = true
          local Distance = math.sqrt((L2Pickup.Location.X-X)^2 + (L2Pickup.Location.Y-Y)^2)
          local Height = math.abs(L2Pickup.Location.Z-Z)
          if (Distance > G_LootDistance) then
             bPickup = false
          end
          if (Height > 100) then
             bPickup = false
          end
          for G_FailedPickup in list_iter(G_FailedPickups) do
            if (L2Pickup.CreatureID == G_FailedPickup) then
              bPickup = false
            end
          end
          if (bPickup) then
            if PC.LineOfSightTo(L2Pickup) then
              if (ShortestDistance == nil or (ShortestDistance > Distance)) then
                ShortestDistance = Distance
                ClosestTarget = L2Pickup
              end
            end
          end 
          L2Pickup = Engine.FindNextAActor(L2Pickup, CL2Pickup)
        end
        -- Find minumum distance then come here
        if (ShortestDistance ~= nil and ClosestTarget ~= nil) then
          if (G_Time < G_NextCastTime) then
            return true
          end
          if (G_FailedPickupID == 0) then
             G_FailedPickupID = ClosestTarget.CreatureID
          else
             G_FailedPickupCount = G_FailedPickupCount + 1
          end
          if (G_FailedPickupID ~= ClosestTarget.CreatureID) then
            G_FailedPickupID = ClosestTarget.CreatureID
            G_FailedPickupCount = 0
          end
          if (G_FailedPickupCount > 10) then
            table.insert(G_FailedPickups, ClosestTarget.CreatureID)
          end
          local Distance = math.sqrt((ClosestTarget.Location.X-PC.Pawn.Location.X)^2 + (ClosestTarget.Location.Y-PC.Pawn.Location.Y)^2)
          if (Distance > 50) then
            PC.Destination.X=ClosestTarget.Location.X; PC.Destination.Y=ClosestTarget.Location.Y; PC.Destination.Z=ClosestTarget.Location.Z;     
            SetDirection(ClosestTarget.Location); PC.MoveTo(ClosestTarget.Location, nil, true)
            PrintTextToChatWindow(string.format("PC.MoveTo(%.2f, %.2f, %.1f) %.1f" , ClosestTarget.Location.X , ClosestTarget.Location.Y, ClosestTarget.Location.Z, Distance))
            G_LootTime = G_Time + .3 + (Distance / PC.Pawn.BaseMovementRate)
            ChatWnd.ExecuteCommand("/pickup") -- Pick up nearest object 
            return true
          else
            ChatWnd.ExecuteCommand("/pickup") -- Pick up nearest object 
            ChatWnd.ExecuteCommand("/petcollect") -- Pick up nearest object 
            local Text = string.format("/pickup %i(%i) %i", #G_FailedPickups, G_FailedPickupCount, G_FailedPickupID)    
            PrintTextToChatWindow(Text)
            G_LootTime = G_Time + 1.0
            return true
          end
        else
          G_FailedPickupID = 0
          G_FailedPickupCount = 0
        end
      end
    else
      return true
    end
  end
  DebugPrint('Loot end')
  return false 
end


--[=[
print(InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType))
print(InventoryWnd.GetWeaponTypeString(4))
]=]--
function EquipedItem()
  DebugPrint('EquipedItem')
  local ReturnValue = false

  G_EquipedRHandItem = nil
  G_EquipedLHandItem = nil
  if (InventoryWnd ~= nil and PC.Pawn ~= nil and PC.Pawn.RidePawn == nil) then
    if (InventoryWnd.m_equipItem[5].GetItemNum() > 0) then
      ReturnValue, G_EquipedRHandItem = InventoryWnd.m_equipItem[5].GetItem(0, G_EquipedRHandItem, ReturnValue)
    end
    if (InventoryWnd.m_equipItem[7].GetItemNum() > 0) then
      ReturnValue, G_EquipedLHandItem = InventoryWnd.m_equipItem[7].GetItem(0, G_EquipedLHandItem, ReturnValue)
    end
    if (G_EquipedRHandItem == nil) then
      EquipRHandWeaponItem()
    end
    if (G_EquipedLHandItem == nil) then
      EquipLHandItem()
    end
  end
  DebugPrint('EquipedItem end')
end


--[=[
]=]--
function EquipLHandItem()
  local Index = 0
  local Info = nil
  local ReturnValue = false
  local Items = {
   5292, 641 -- sealed_dark_crystal_shield
  ,2498,5315 -- Shield of Nightmare / Sealed Shield of Nightmare
  ,6377,6678 -- Imperial Crusader Shield / Sealed Imperial Crusader Shield
  }
  if (InventoryWnd == nil or InventoryWnd.m_invenItem == nil) then
    return false
  end
  if (G_Time >= G_NextUseTime) then
    for Index = 0,InventoryWnd.m_invenItem.GetItemNum()-1 do
      local ReturnValue = false
      local Info = nil
      ReturnValue, Info = InventoryWnd.m_invenItem.GetItem(Index, Info, ReturnValue)
      if (ReturnValue) then
        for Item in list_iter(Items) do
          if (Item == Info.Id.ClassID) then
            if (UseItem(Info.Id.ClassID)) then
              --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(Info.Id.ClassID)))
              return true
            end
          end
        end
      end
    end
  end
  return false
end


--[=[
]=]--
function EquipRHandWeaponItem()
  local Index = 0
  local Info = nil
  local ReturnValue = false
  local EquipWeapon = false

  if (InventoryWnd == nil or InventoryWnd.m_invenItem == nil) then
    return false
  end
  if (G_Time >= G_NextUseTime) then
    for Index = 0,InventoryWnd.m_invenItem.GetItemNum()-1 do
      ReturnValue, Info = InventoryWnd.m_invenItem.GetItem(Index, Info, ReturnValue)
      if (ReturnValue and Info.ItemType == 0) then
        --9140 269179919 0 Salvation Bow (1)
        if (G_PvP) then
          if (G_PrefferedWeaponType == "Blunt") then
            --6597 268554623 0 Dragon Hunter Axe (1)
            --6585 268904966 0 Basalt Battlehammer (1)
            if (Info.Id.ClassID == 6585) then
              EquipWeapon = true
            end
          end
          if (G_PrefferedWeaponType == "Pole") then
            --6599 269106187 0 Saint Spear (1)
            if (Info.Id.ClassID == 6599) then
              EquipWeapon = true
            end
          end
        else
          if (G_PrefferedWeaponType == "Blunt") then
            --8798 268625911 0 Behemoth's Tuning Fork (1)
            if (Info.Id.ClassID == 8798) then
              EquipWeapon = true
            end
          end
          if (G_PrefferedWeaponType == "Pole") then
            --8805 268798994 0 Tiphon's Spear (1)
            if (Info.Id.ClassID == 8805) then
              EquipWeapon = true
            end
          end
        end
        if (EquipWeapon) then
        if (UseItem(Info.Id.ClassID)) then
          --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(Info.Id.ClassID)))
          return true
        end
        end
      end
    end
  end
  return false
end


--[=[
  S H O P  R E L A T E D
  ======================
]=]--
function PrivateShopWndAddItem(ClassID, Number, Price)
  local topIndex
  local topInfo = ""
  local bottomIndex
  local bottomInfo = ""
  local ReturnValue = false
  topIndex = CUIAPI_ITEMWINDOW.FindItemWithClassID("PrivateShopWnd.TopList", ClassID)
  if (topIndex >= 0) then
    ReturnValue, topInfo = CUIAPI_ITEMWINDOW.GetItem("PrivateShopWnd.TopList", topIndex, topInfo)
    bottomIndex = CUIAPI_ITEMWINDOW.FindItemWithClassID("PrivateShopWnd.BottomList", ClassID)
    if (bottomIndex < 0) then
      ReturnValue, bottomInfo = CUIAPI_ITEMWINDOW.GetItem("PrivateShopWnd.TopList", bottomIndex, bottomInfo)
      bottomInfo = topInfo
      bottomInfo.ItemNum = Number
      bottomInfo.Price = Price
      CUIAPI_ITEMWINDOW.AddItem("PrivateShopWnd.BottomList",bottomInfo)
      PrivateShopWnd.AdjustPrice()
      PrivateShopWnd.AdjustCount()
    end
  end
end


--[=[
  I T E M   R E L A T E D
  =======================
]=]--
function MonstersNearMe()
  local Count = 0
  if (PC.Pawn ~= nil) then
    local Target = Engine.FindFirstAActor(CPawn)
    while Target do
      if (#Target ~= #PC.Pawn) 
      and (Target.NpcClassID ~= 16013) -- Trained Buffalo
      and (Target.NpcClassID ~= 16014) -- Trained Buffalo
      and (Target.NpcClassID ~= 16015) -- Trained Cougar
      and (Target.NpcClassID ~= 16016) -- Trained Cougar
      and (Target.NpcClassID ~= 16017) -- Trained Kookaburra
      and (Target.NpcClassID ~= 16018) -- Trained Kookaburra
      and (Target.NpcClassID ~= 16019) -- Tiny Baby Buffalo
      and (Target.NpcClassID ~= 16020) -- Tame Tiny Baby Buffalo
      and (Target.NpcClassID ~= 16021) -- Tiny Baby Cougar
      and (Target.NpcClassID ~= 16022) -- Tame Tiny Baby Cougar
      and (Target.NpcClassID ~= 16023) -- Tiny Baby Kookaburra
      and (Target.NpcClassID ~= 16024) -- Tame Tiny Baby Kookaburra
      and (Target.NpcClassID ~= 16025) -- Great Wolf
      and (Target.NpcClassID ~= 16026) -- Beastly Agathion
      and (Target.NpcClassID ~= 16027) -- Rainbow Agathion
      and (Target.NpcClassID ~= 16028) -- Lord Agathion
      and (Target.NpcClassID ~= 16029) -- Fortress Agasion
      and (Target.NpcClassID ~= 16030) -- Great Wolf
      and (Target.NpcClassID ~= 16031) -- Little Angel Agathion
      and (Target.NpcClassID ~= 16032) -- Little Devil Agathion
      and (Target.NpcClassID ~= 16033) -- Rudolph Agathion
      and (Target.NpcClassID ~= 16034) -- Improved Baby Buffalo
      and (Target.NpcClassID ~= 16035) -- Improved Baby Kookaburra
      and (Target.NpcClassID ~= 16036) -- Improved Baby Cougar
      and (Target.NpcClassID ~= 16037) -- Great Snow Wolf
      and (Target.NpcClassID ~= 16038) -- Red Wind Strider
      and (Target.NpcClassID ~= 16039) -- Red Star Strider
      and (Target.NpcClassID ~= 16040) -- Red Twilight Strider
      and (Target.NpcClassID ~= 16041) -- Fenrir
      and (Target.NpcClassID ~= 16042) -- Snow Fenrir
      and (Target.NpcClassID ~= 12077) -- Wolf
      and (Target.NpcClassID ~= 12311) -- Hatchling of the Wind
      and (Target.NpcClassID ~= 12312) -- Hatchling of the Stars
      and (Target.NpcClassID ~= 12313) -- Hatchling of Twilight
      and (Target.NpcClassID ~= 12526) -- Wind Strider
      and (Target.NpcClassID ~= 12527) -- Star Strider
      and (Target.NpcClassID ~= 12528) -- Twilight Strider
      and (Target.NpcClassID ~= 12564) -- Sin Eater
      and (Target.NpcClassID ~= 12621) -- Wyvern
      and (Target.NpcClassID ~= 12780) -- Baby Buffalo
      and (Target.NpcClassID ~= 12781) -- Baby Kookaburra
      and (Target.NpcClassID ~= 12782) -- Baby Cougar
      then
        local Distance = math.sqrt((Target.Location.X-PC.Pawn.Location.X)^2 + (Target.Location.Y-PC.Pawn.Location.Y)^2 + (Target.Location.Z-PC.Pawn.Location.Z)^2)
        if (Distance < 200) then
          Count = Count + 1
        end
      end
      Target = Engine.FindNextAActor(Target, CPawn)
    end
  end
  if (Count == 0) then
    return 1
  else
    return Count 
  end
end


--[=[
]=]--
function UseAShot(ShotItems)
  local ReturnValue = false
  local Info = nil

  if (G_UseAShot)
  or ((LineageII.PlayerHP()/LineageII.PlayerMaxHP()) < .85)
  --((CUIDATA_TARGET.GetTargetHP()*MonstersNearMe()) > (LineageII.PlayerHP()*1.5))
  --or ((LineageII.PlayerHP()/LineageII.PlayerMaxHP()) < .25)
  --or ((CUIDATA_PET.GetPetHP())/CUIDATA_PET.GetPetMaxHP()) < .25)
  --or ((LineageII.PlayerMP()/LineageII.PlayerMaxMP()) < .20)
  then
    if (PC.SelectedActor) and (Engine.IsA(PC.SelectedActor, CPawn)) then
      for ShotItem in list_iter(ShotItems) do
        if (ItemCount(ShotItem) > 20 and CUIDATA_ITEM ~= nil) then
          local ItemID = Engine.New(FItemID)
          ItemID.ClassID = ShotItem
          ReturnValue, Info = CUIDATA_ITEM.GetItemInfo(ItemID , Info, ReturnValue)
          if (G_EquipedRHandItem ~= nil and Info.CrystalType == G_EquipedRHandItem.CrystalType) then
            if (UseItem(ShotItem)) then
              --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(ShotItem)))
            end
            return true
          end
        end
      end
    end
  end
  return false
end


--[=[
]=]--
function CPPotion()
  -- 5592 Greater CP Potion. Restores CP by 200.
  if (PC and PC.Pawn) then
    if ((LineageII.PlayerCP()+200) < LineageII.PlayerMaxCP()) then
      if ((G_NextItemTime[5592] == nil) or (G_Time >= G_NextItemTime[5592])) then
        if (ItemCount(5592) > 0) then
          if (UseItem(5592)) then
            --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(5592)))
            G_NextItemTime[5592] = G_Time + .5
          end
          return
        end
      end
    end
  end 
end


--[=[
]=]--
function Elixirs()
  --8639 Elixir of CP (S-Grade) - Regenerates CP. This item can only be used by a character whose level is 76 or higher. Re-use delay is 5 minutes. Restores CP by 1200.
  --8627 Elixir of Life (S-Grade) - Regenerates HP. This item can only be used by a character whose level is 76 or higher. Re-use delay is 5 minutes.
  --8633 Elixir of Mental Strength (S-Grade) - Regenerates MP. Can be used by characters above level 76 upon themselves. Re-use delay 5 minutes.
  if (PC and PC.Pawn) then
    if  (((LineageII.PlayerCP()+1200) < LineageII.PlayerMaxCP())
    and ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) < .75)) 
    then
      if ((G_NextItemTime[8639] == nil) or (G_Time >= G_NextItemTime[8639])) then
        if (ItemCount(8639) > 0) then
          if (UseItem(8639)) then
            --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(8639)))
            G_NextItemTime[8639] = G_Time + .5
          end
          return
        end
      end
    end
    if  ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) < .25)
    then
      if ((G_NextItemTime[8627] == nil) or (G_Time >= G_NextItemTime[8627])) then
        if (ItemCount(8627) > 0) then
          if (UseItem(8627)) then
            --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(8627)))
            G_NextItemTime[8627] = G_Time + .5
          end
          return
        end
      end
    end
  end 
end


--[=[
]=]--
StatusIconInfo = nil
function InitialiseStatusIconInfo()
  if (StatusIconInfo == nil) then
    StatusIconInfo = Engine.New(FStatusIconInfo)
  end
end


--[=[
]=]--
function GetAbnormalRemainTime(ClassID)
  if (AbnormalStatusWnd == nil or AbnormalStatusWnd.StatusIcon == nil) then
    return 0
  end
  local row, column
  InitialiseStatusIconInfo()
  --local StatusIconInfo = Engine.New(FStatusIconInfo)
  for row = 0,AbnormalStatusWnd.StatusIcon.GetRowCount()-1 do
    for column = 0,AbnormalStatusWnd.StatusIcon.GetColCount(row)-1 do
      StatusIconInfo = AbnormalStatusWnd.StatusIcon.GetItem(row, column, StatusIconInfo)
      if (StatusIconInfo.Id.ClassID == ClassID) then
        return StatusIconInfo.RemainTime
      end 
    end 
  end
  return 0
end


--[=[
]=]--
function GetAbnormalLevel(ClassID)
  if (AbnormalStatusWnd == nil or AbnormalStatusWnd.StatusIcon == nil) then
    return 0
  end
  local row, column
  InitialiseStatusIconInfo()
  --local StatusIconInfo = Engine.New(FStatusIconInfo)
  for row = 0,AbnormalStatusWnd.StatusIcon.GetRowCount()-1 do
    for column = 0,AbnormalStatusWnd.StatusIcon.GetColCount(row)-1 do
      StatusIconInfo = AbnormalStatusWnd.StatusIcon.GetItem(row, column, StatusIconInfo)
      if (StatusIconInfo.Id.ClassID == ClassID) then
        return StatusIconInfo.Level
      end 
    end 
  end
  return 0
end


--[=[
]=]--
function GetAbnormal(ClassID)
  if (AbnormalStatusWnd == nil or AbnormalStatusWnd.StatusIcon == nil) then
    return 0
  end
  local row, column
  InitialiseStatusIconInfo()
  --local StatusIconInfo = Engine.New(FStatusIconInfo)
  for row = 0,AbnormalStatusWnd.StatusIcon.GetRowCount()-1 do
    for column = 0,AbnormalStatusWnd.StatusIcon.GetColCount(row)-1 do
      StatusIconInfo = AbnormalStatusWnd.StatusIcon.GetItem(row, column, StatusIconInfo)
      if (StatusIconInfo.Id.ClassID == ClassID) then
        return true
      end 
    end 
  end
  return false
end


--[=[
]=]--
function ListAbnormalStates()
  if (AbnormalStatusWnd == nil or AbnormalStatusWnd.StatusIcon == nil) then
    return 0
  end
  InitialiseStatusIconInfo()
  --local StatusIconInfo = Engine.New(FStatusIconInfo)
  for row = 0,AbnormalStatusWnd.StatusIcon.GetRowCount()-1 do
    for column = 0,AbnormalStatusWnd.StatusIcon.GetColCount(row)-1 do
      StatusIconInfo = AbnormalStatusWnd.StatusIcon.GetItem(row, column, StatusIconInfo)
      print(string.format("%4.i %4.i %s lv %i %s", StatusIconInfo.Id.ClassID, StatusIconInfo.RemainTime, StatusIconInfo.Name, StatusIconInfo.Level, StatusIconInfo.Description))
    end 
  end
end


--[=[
]=]--
function EvaluateAbnormalStates()
  G_Stunned = false
  local StunnedDebuffSkills = {    48,  81,  92, 100, 101, 120, 260, 281, 352, 358, 361, 362,3016
  ,3070,3571,3584,3588,4072,4073,4075,4106,4120,4169,4172,4180,4208,4496,4584,4600,4670,4708,4710
  ,4724,4725,4726,4727,4728,4744,4745,4746,4747,4748,4759,4760,4761,4762,4763,4769,4770,4771,4772,4773}
  for Skill in list_iter(StunnedDebuffSkills) do
    if GetAbnormal(Skill) then
      G_Stunned = true
      print(os.date("%H:%M:%S %d/%b/%Y").." Stunned/Shocked")
      break
    end
  end
  G_Poisoned = false
  if (G_Poisoned == false or G_Poisoned == nil) then
    local PosionedDebuffSkills = {84, 103, 129,1095,1167,1168,1209,3024,3040,3041,3061,3062,4035,4036
    ,4052,4148,4182,4198,4243,4259,4320,4386,4582,4606,4649}
    for Skill in list_iter(PosionedDebuffSkills) do
      if GetAbnormal(Skill) then
        G_Poisoned = true
        print(os.date("%H:%M:%S %d/%b/%Y").." Posioned")
        break
      end
    end
  end
  G_Bleeding = false
  if (G_Bleeding == false or G_Bleeding == nil) then
    local BleedingDebuffSkills = {96, 223,1237,3005,3020,3021,3052,3053,3054,3055,4088,4149,4188,4204
    ,4579,4596,4597,4598,4615}
    for Skill in list_iter(BleedingDebuffSkills) do
      if GetAbnormal(Skill) then
        G_Bleeding = true
        print(os.date("%H:%M:%S %d/%b/%Y").." Bleeding")
        break
      end
    end
  end
  G_Sleeping = false
  if (G_Sleeping == false or G_Sleeping == nil) then
    local SleepingDebuffSkills = {1069,1072,1097,1394,4046,4185,4201,4640,4660,4661,4662}
    for Skill in list_iter(SleepingDebuffSkills) do
      if GetAbnormal(Skill) then
        G_Sleeping = true
        print(os.date("%H:%M:%S %d/%b/%Y").." Sleeping")
        break
      end
    end
  end
  --4578    7 Petrification lv 1 Petrified. Total immobilization.
  G_Petrified = false
  if (G_Petrified == false or G_Petrified == nil) then
    local PetrificationDebuffSkills = {4578}
    for Skill in list_iter(PetrificationDebuffSkills) do
      if GetAbnormal(Skill) then
        G_Petrified = true
        print(os.date("%H:%M:%S %d/%b/%Y").." Petrified")
        break
      end
    end
  end
end


--[=[
]=]--
function ClearAbnormalDebuffs()
  if (G_Poisoned == true) then
    local Items = {1831,1832} -- Antidote, Greater Antidote
    if (not UseItemsInstantly(Items)) then
      local Skills = {2042, 2043, 21, 1012} -- Antidote, Greater Antidote
      UseSkillsInstantly(Skills)
    end
    --G_Poisoned = false
  end
  if (G_Sleeping == true) then
    local Items = {6037} -- Waking Scroll
    --if (not UseItemsInstantly(Items)) then
    --  local Skills = {2170}
    --  UseSkillsInstantly(Skills)
    --end
    --G_Sleeping = false
  end
  if (G_Bleeding == true) then
    local Items = {1834, 1833} -- Emergency Dressing, Bandage
    if (not UseItemsInstantly(Items)) then
      local Skills = {2044,2045,61,34,44} -- Bandage x 2
      UseSkillsInstantly(Skills)
    end
    --G_Bleeding = false
  end
end

                                                   
--[=[
]=]--
function Scroll()
  if (G_Time < G_NextCastTime) then
    return
  end

  if (not G_Scrolls) then
    return
  end

  local ScrollItems = {
    3933 -- Scroll of Might
  , 3930 -- Scroll of Haste
  }

  for ScrollItem in list_iter(ScrollItems) do
    if (G_NextItemTime[ScrollItem] ~= nil)
    and ((G_NextItemTime[ScrollItem] - G_Time) <= (3600 - 30))
    then
      local RemainSkillTime = 0
      local ScrollSkills = nil

      if (ScrollItem == 3930) then 
	-- Potion of Alacrity, Herb of Atk. Spd., Greater Swift Attack Potion, Chant of Fury, Scroll of Haste     
        ScrollSkills = {2012, 2282, 2035, 1251, 2054, 1086, 4357, 4402, 4327, 7029}
      end
      if (ScrollItem == 3933) then                                               
        ScrollSkills = {1058, 1388, 2057}
      end

      for ScrollSkill in list_iter(ScrollSkills) do
        RemainSkillTime = RemainSkillTime + GetAbnormalRemainTime(ScrollSkill)
      end
      -- Need to think about transtion from herb to pot when herb = 0 and pot not returned
      if (RemainSkillTime == 0) then
        -- Keep re-evaluating for 5 seconds b4 allowing second part to succeed
        if (G_ReevaluationItemTime[ScrollItem] == nil) then
          G_ReevaluationItemTime[ScrollItem] = G_Time + 5
        else
          if (G_Time >= G_ReevaluationItemTime[ScrollItem]) then
            G_NextItemTime[ScrollItem] = 0.0
          end
        end
      else
        G_ReevaluationItemTime[ScrollItem] = nil
      end
    end

    if ((G_NextItemTime[ScrollItem] == nil)
    or (G_Time >= G_NextItemTime[ScrollItem]))
    then
      if (ItemCount(ScrollItem) > 0) then
        if (UseItem(ScrollItem)) then
          G_NextItemTime[ScrollItem] = G_Time + 4.0
          G_NextCastTime = G_Time + 4.0
          G_ReevaluationItemTime[ScrollItem] = nil
        end
      end
    end
  end
end

                                                   
--[=[
]=]--
function BoostPotion()
  if (G_Time < G_NextCastTime) then
    return
  end

  local BoostPotionItems = {
    10157 -- Instant Haste Potion 
  ,  734 -- Haste Potion
  , 735 -- Potion of Alacrity
  , 6035 -- Magic Haste Potion
  }

  for BoostPotionItem in list_iter(BoostPotionItems) do
    if (G_NextItemTime[BoostPotionItem] ~= nil)
    --and ((G_NextItemTime[BoostPotionItem] - G_Time) > 1.0)	-- May have just tried to use a potion
    and ((G_NextItemTime[BoostPotionItem] - G_Time) <= (1200 -1))
    then
      local RemainSkillTime = 0
      local BoostPotionSkills = nil

      if (BoostPotionItem == 734) then 
	-- Haste Potion, Herb of Speed, Greater Haste Potion, Pa'agrian Haste, Wind Walk(s)                                                   
        BoostPotionSkills = {2011, 2285, 2034, 1282, 2058, 230, 1204, 4342, 4391, 4322, 2398}		
      end
      if (BoostPotionItem == 10157) then 
	-- Haste Potion, Herb of Speed, Greater Haste Potion, Pa'agrian Haste, Wind Walk(s)                                                   
        BoostPotionSkills = {2011, 2285, 2034, 1282, 2058, 230, 1204, 4342, 4391, 4322, 2398}		
      end
      if (BoostPotionItem == 735) then 
	-- Potion of Alacrity, Herb of Atk. Spd., Greater Swift Attack Potion, Chant of Fury, Scroll of Haste     
        BoostPotionSkills = {2012, 2282, 2035, 1251, 2054, 1086, 4357, 4402, 4327, 7029}
      end
      if (BoostPotionItem == 6035) then
	-- Magic Haste Potion, Herb of Casting Spd., Greater Magic Haste Potion, The Wisdom of Pa'agrio                                                 
        BoostPotionSkills = {2169, 2283, 1004, 1085, 4355, 4400, 4329, 1002, 2053}
      end

      for BoostPotionSkill in list_iter(BoostPotionSkills) do
        RemainSkillTime = RemainSkillTime + GetAbnormalRemainTime(BoostPotionSkill)
      end
      -- Need to think about transtion from herb to pot when herb = 0 and pot not returned
      if (RemainSkillTime == 0) then
        -- Keep re-evaluating for 2.5 seconds b4 allowing second part to succeed
        if (G_ReevaluationItemTime[BoostPotionItem] == nil) then
          G_ReevaluationItemTime[BoostPotionItem] = G_Time + 2.5
        else
          if (G_Time >= G_ReevaluationItemTime[BoostPotionItem]) then
            G_NextItemTime[BoostPotionItem] = 0.0
          end
        end
      else
        G_ReevaluationItemTime[BoostPotionItem] = nil
      end
    end

    if ((G_NextItemTime[BoostPotionItem] == nil)
    or (G_Time >= G_NextItemTime[BoostPotionItem]))
    then
      if (ItemCount(BoostPotionItem) > 0) then
        if (UseItem(BoostPotionItem)) then
          --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(BoostPotionItem)))
          G_NextItemTime[BoostPotionItem] = G_Time + 1.0
          G_NextCastTime = G_Time + 1.0
          G_ReevaluationItemTime[BoostPotionItem] = nil
        end
      end
    end
  end
end


--[=[
]=]--
function HealingPotion()
  if (PC == nil or PC.Pawn == nil) then
    return
  end

  if (NeedHealingPotion()) then
    return
  end

  local HealingPotionItem = nil
  local HealingPotionSkill = nil

  if (HealingPotionItem == nil) then
  if (G_PvP) then
    if (ItemCount(1539) > 0) then
      HealingPotionItem = 1539 					-- 1539 Greater Healing Potion
      HealingPotionSkill = 2037
    end
  end
  end
  if (HealingPotionItem == nil) then
    if (ItemCount(1061) > 0) then
      HealingPotionItem = 1061					-- 1061 Healing Potion
      HealingPotionSkill = 2032
    end
  end
  if (HealingPotionItem == nil) then
    if (ItemCount(1060) > 0) then
      HealingPotionItem = 1060					-- 1060 Lesser Healing Potion
      HealingPotionSkill = 2031
    end
  end

  if (HealingPotionItem == nil) then
    return
  end

  if (G_NextItemTime[HealingPotionItem] ~= nil)
  and ((G_NextItemTime[HealingPotionItem] - G_Time) > 1.0) -- May have just tried to use a potion
  then
    if ((G_NextItemTime[HealingPotionItem] - G_Time) <= (15 -1)) then
      local RemainSkillTime = GetAbnormalRemainTime(HealingPotionSkill)
      if (RemainSkillTime == 0) then
        G_NextItemTime[HealingPotionItem] = nil
        --print((G_NextItemTime[HealingPotionItem] - G_Time))
      else
        --G_NextItemTime[HealingPotionItem] = RemainSkillTime
      end
    end
  end

  if ((G_NextItemTime[HealingPotionItem] == nil)
  or (G_Time >= G_NextItemTime[HealingPotionItem]))
  then
    if (UseItem(HealingPotionItem)) then
      --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(HealingPotionItem)))
      G_NextItemTime[HealingPotionItem] = G_Time + 1.0
    end
  end
end


--[=[
]=]--
function UseASoulCrystal() -- Just before death
  if (G_Time >= GlobalDyingTargetTime)
  and (CUIDATA_TARGET.GetTargetHP()/CUIDATA_TARGET.GetTargetMaxHP() < .40) 
  and (CUIDATA_TARGET.IsCanBeAttacked())
  then 
    --if (LineageII.PlayerRace() == "Dark Elf") then
    if TargetIsASoulCrystalMob() then
     --(Red Green Blue) Soul Crystals
      local SoulCrystalItems = {4629,4630,4631,4632,4633,4634,4635,4636,4637,4638,4639,4640,4641,4642,4643,4644,4645,
      4646,4647,4648,4649,4650,4651,4652,4653,4654,4655,4656,4657,4658,4659,4660,4661,4662,4663,4664,5577,5578,5579,
      5580,5581,5582,5908,5911,5914}
      for SoulCrystalItem in list_iter(SoulCrystalItems) do
        if (ItemCount(SoulCrystalItem) > 0) then
          if (UseItem(SoulCrystalItem)) then
            --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(SoulCrystalItem)))
          end
        end
      end 
    end
    GlobalDyingTargetTime = G_Time + 20.0
  end
end


--[=[
]=]--
function TargetIsASoulCrystalMob()
  local Mobs = {
  --  "Light Worm", "Nos", "Blade Stakato", "Blade Stakato Worker", "Blade Stakato Warrior"
  --, "Timak Orc", "Timak Orc Warrior", "Timak Orc Soldier", "Timak Orc Archer", "Timark Orc Troop Archer", "Timak Orc Troop Warrior"
  --, "Unpleasent Humming", "Light Bringer"
  --, "Forrest of Mirror Ghost", "Forrest of Mirror Ghost"
  --, "Blade Stakato Drone", "Water Giant", "Queen Undine Lads"
  --, "Timak Orc Overlord", "Timak Orc Shaman", "Timak Orc Troop Leader", "Timak Orc Troop Shaman"
  --, "Death Flyer", "Fiend Archer", "Musveren"
  --, "Mirror", "Forrest of Mirror Ghost"
  --, "Evas Seeker", "Theeder Piker", "Theeder Mages", "Garden Guard"
  --, "Zakens Royal Guard", "Kaim Vanul", "Pirate Zombie Captain"
  --, "Harit Lizardman", "Harit Lizardman Grunt", "Harit Lizardman Archer"
  --, "Doll Masters", "Garden Guard Leader" 
  --, "Doll Blader", "Sairon", "Sairons Doll", "Sairons Puppet ", "Vale Master" -- 6
  --, "Halingka", "Yintzu"	-- 6  
  --, "Paliote", "Hamrut"		-- 7		 
  --, "Kranrot" 			-- 8
  --, "Doom Servant"		-- 9 
    "Doom Guard", "Doom Archers", "Doom Knights"								-- 10
  , "Erin Edunce", "Platinum Tribe Series", "Angel Series"							-- 10
  , "Malruk Knight", "Malruk Beserker", "Malruk Lord", "Limal Karinness", "Karik", "Pytans", "Pytan Knight"	-- 10
  , "Anakim", "Baium", "Lilith", "Antharas", "Valakas", "Zaken", "Ember", "Anakazel"
  , "Antharas", "Valakas", "Ember", "Anakazel"
  }
  local InMobName = CUIDATA_TARGET.GetTargetName()
  if (InMobName ~= nil) then
    for Item in list_iter(Mobs) do
      if (Item == InMobName) then
        return true
      end
    end
  end
  return false
end


--[=[
  S K I L L   R E L A T E D
  =========================
]=]--
function UseSkill2(ClassID)
  if (MagicSkillWnd == nil) then
    return false
  end
  if (type(ClassID) == "number") then
    if (PC.WaitType == 0) then -- 1 = Stand 0 = Sit
      if ((G_Time >= G_NextRestTime) or (G_NextRestTime == nil)) then
        PrintTextToChatWindow("Need to use skill but sitting.")
        if (StandUp()) then
          G_NextRestTime = G_Time + 2.0
        end
      end
      return false
    end
    --
    local ItemID = Engine.New(FItemID)
    ItemID.ClassID = ClassID
    MagicSkillWnd.UseSkill(ItemID)

    local Command = ""
    Command = string.format("/useskill %s", GetSkillName(ClassID))
    PrintTextToChatWindow(Command)
    return true
  end
  return false
end


--[=[
]=]--
function UseSkill(ClassID)
  if (ChatWnd == nil) then
    return false
  end
  if (type(ClassID) == "number") then
    if (PC.WaitType == 0) then -- 1 = Stand 0 = Sit
      if ((G_Time >= G_NextRestTime) or (G_NextRestTime == nil)) then
        PrintTextToChatWindow("Need to use skill but sitting.")
        if (StandUp()) then
          G_NextRestTime = G_Time + 2.0
        end
      end
      return false
    end
    --
    local Command = ""
    if (G_Force) then
       Command = string.format("/useskillforce %s", GetSkillName(ClassID))
    else
      if (G_Stand) then
        Command = string.format("/useskillstand %s", GetSkillName(ClassID))
      else
        Command = string.format("/useskill %s", GetSkillName(ClassID))
      end
    end
    ChatWnd.ExecuteCommand(Command) 
    PrintTextToChatWindow(Command)
    return true
  end
  return false
end


--[=[
]=]--
function GetSkillName(ClassID)
  local ReturnValue
  local SkillInfo
  ReturnValue, SkillInfo = ChatWnd.GetSkillInfo(ClassID, 1, SkillInfo, ReturnValue)
  if (ReturnValue) then 
    return SkillInfo.SkillName
  else
    return ""
  end
end


--[=[
-- e.g. Skills = {735, 734, 1062, 1374, 6035, 6036}
]=]--
function UseSkillsInstantly(Skills)
  for Skill in list_iter(Skills) do
    if (GetSkill(Skill) ~= nil) then
      if ((G_NextSkillTime[Skill] == nil) or (G_Time >= G_NextSkillTime[Skill]))
      and (LineageII.PlayerMP() > GetSkillMP(Skill)) then
        if (UseSkill(Skill)) then
          G_NextSkillTime[Skill] = G_Time + GetSkillCastTime(Skill)
          G_NextCastTime = G_Time + GetSkillCastTime(Skill)
          return true
        end
      end
    end
  end
  return false
end


--[=[
-- For target less self buffs 
]=]--
function SelfBuff()
  if (not PC) or (not PC.Pawn) then
    return false
  end

  if (not G_SelfBuff) then
    return false
  end

  if (not LineageII.PlayerNotTransformed()) then
    return false
  end

  if (G_Time < G_NextCastTime) then
    return true
  end

  if (GetSkill(8) ~= nil) then
    if (DuelistEnergySaved() < GetASkillLevel(8)) then
      if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt")
      or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Sword") 
      or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Double Blades") then
        if ((G_NextSkillTime[8] == nil) or (G_Time >= G_NextSkillTime[8]))
        and (LineageII.PlayerMP() > GetSkillMP(8)) then
          if (UseSkill(8)) then
            G_NextSkillTime[8] = G_Time + 1 * G_PhysicalSkillConstant -- Try every 1 seconds
            --G_NextCastTime = G_Time + .9 * G_PhysicalSkillConstant
            G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("ChatWnd.UseSkill('Sonic Focus')")
            return true
          end
        end
      end
    end
  end
  --
    --Temporarily increases maximum HP.
    if (GetSkill(121) ~= nil) then
      if ((G_NextSkillTime[121] == nil) or (G_Time >= G_NextSkillTime[121]))
      and (LineageII.PlayerMP() > GetSkillMP(121)) then
        if (UseSkill(121)) then
          G_NextSkillTime[121] = G_Time + 600 * G_PhysicalSkillConstant -- Try every 600 seconds
          G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
          --PrintTextToChatWindow("ChatWnd.UseSkill('Battle Roar')")
          return true
        end
      end
    end
    --Momentarily increases one's attack power.
    if (GetSkill(78) ~= nil) then
      if ((G_NextSkillTime[78] == nil) or (G_Time >= G_NextSkillTime[78]))
      and (LineageII.PlayerMP() > GetSkillMP(78)) then
        if (UseSkill(78)) then
          G_NextSkillTime[78] = G_Time + 180 * G_PhysicalSkillConstant -- Try every 180 seconds
          G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
          --PrintTextToChatWindow("ChatWnd.UseSkill('War Cry')")
          return true
        end
      end
    end


  if (GetSkill(3142) ~= nil) then
    --3142 Item Skill: Wild Magic (10)
    --3142  943 Item Skill: Wild Magic lv 10 Active: Increases the critical attack rate of magic attacks temporarily.
    if (GetAbnormalRemainTime(3142) == 0) then
      if ((G_NextSkillTime[3142] == nil) or (G_Time >= G_NextSkillTime[3142]))
      and (LineageII.PlayerMP() > GetSkillMP(3142)) then
        if (UseSkill(3142)) then
          G_NextSkillTime[3142] = G_Time + 10
          PrintTextToChatWindow("UseSkill(Item Skill: Wild Magic)")
          G_NextCastTime = G_Time + 6
          return true
        end
      end
    end
  end
  if (GetSkill(3129) ~= nil) then
    -- 3129 Item Skill: Mana Gain (10)
    -- 3129 1188 Item Skill: Mana Gain lv 10 Active: Increases the recharge recover rate of MP.
    if (GetAbnormalRemainTime(3129) == 0) then
      if ((G_NextSkillTime[3129] == nil) or (G_Time >= G_NextSkillTime[3129]))
      and (LineageII.PlayerMP() > GetSkillMP(3129)) then
        if (UseSkill(3129)) then
          G_NextSkillTime[3129] = G_Time + 10
          PrintTextToChatWindow("UseSkill(Item Skill: Mana Gain)")
          G_NextCastTime = G_Time + 6
          return true
        end
      end
    end
  end

  if (GetSkill(5446) ~= nil) then
    --469-1 Rapid Attack Temporarily increase Atk. Spd. Consumes 1 Soul.
    if (GetAbnormalRemainTime(469) == 0) then
      if ((G_NextSkillTime[469] == nil) or (G_Time >= G_NextSkillTime[469]))
      and (LineageII.PlayerMP() > GetSkillMP(469)) then
        if (UseSkill(469)) then
          G_NextSkillTime[469] = G_Time + 1080
          PrintTextToChatWindow("UseSkill(Rapid Attack)")
          G_NextCastTime = G_Time + 3 
          return true
        end
      end
    end
  end
  if (GetSkill(5446) ~= nil) then
    --1441-1 Soul to Empower Temporarily increase your magic power. Consumes 1 Soul.
    if (GetAbnormalRemainTime(1441) == 0) then
      if ((G_NextSkillTime[1441] == nil) or (G_Time >= G_NextSkillTime[1441]))
      and (LineageII.PlayerMP() > GetSkillMP(1441)) then
        if (UseSkill(1441)) then
          G_NextSkillTime[1441] = G_Time + 1080
          PrintTextToChatWindow("UseSkill(Soul to Empower)")
          G_NextCastTime = G_Time + 3 
          return true
        end
      end
    end
  end
  if (GetSkill(82) ~= nil) then
    if (GetAbnormalRemainTime(82) == 0) then
      if ((G_NextSkillTime[82] == nil) or (G_Time >= G_NextSkillTime[82]))
      and (LineageII.PlayerMP() > GetSkillMP(82)) then
        if (UseSkill(82)) then
          G_NextSkillTime[82] = G_Time + 10
          --PrintTextToChatWindow("UseSkill('Majesty')")
          return true
        end
      end
    end
  end
  if (GetSkill(72) ~= nil) then
    if (GetAbnormalRemainTime(72) == 0) then
      if ((G_NextSkillTime[72] == nil) or (G_Time >= G_NextSkillTime[72]))
      and (LineageII.PlayerMP() > GetSkillMP(72)) then
        if (UseSkill(72)) then
          G_NextSkillTime[72] = G_Time + 6
          --PrintTextToChatWindow("UseSkill('Iron Will')")
          return true
        end
      end
    end
  end
  if (GetSkill(112) ~= nil) then
    if (GetAbnormalRemainTime(112) == 0) then
      if ((G_NextSkillTime[112] == nil) or (G_Time >= G_NextSkillTime[112]))
      and (LineageII.PlayerMP() > GetSkillMP(112)) then
        if (UseSkill(112)) then
          G_NextSkillTime[112] = G_Time + 1080
          PrintTextToChatWindow("UseSkill(Deflect Arrow)")
          G_NextCastTime = G_Time + 3 
          return true
        end
      end
    end
  end
  if (GetSkill(77) ~= nil) then
    if (GetAbnormalRemainTime(77) == 0) then
      if ((G_NextSkillTime[77] == nil) or (G_Time >= G_NextSkillTime[77]))
      and (LineageII.PlayerMP() > GetSkillMP(77)) then
        if (UseSkill(77)) then
          G_NextSkillTime[77] = G_Time + 1080
          PrintTextToChatWindow("UseSkill(Attack Aura)")
          G_NextCastTime = G_Time + 8 
          return true
        end
      end
    end
  end
  if (GetSkill(91) ~= nil) then
    if (GetAbnormalRemainTime(91) == 0) then
      if ((G_NextSkillTime[91] == nil) or (G_Time >= G_NextSkillTime[91]))
      and (LineageII.PlayerMP() > GetSkillMP(91)) then
        if (UseSkill(91)) then
          G_NextSkillTime[91] = G_Time + 1080
          PrintTextToChatWindow("UseSkill(Defense Aura)")
          G_NextCastTime = G_Time + 8 
          return true
        end
      end
    end
  end


if (GetSkill(1157) ~= nil) then
   if((LineageII.PlayerMP() / LineageII.PlayerMaxMP() < 0.65) 
     and LineageII.PlayerHP() / LineageII.PlayerMaxHP() > 0.5
     and (not G_InCombat)) then

	if ((G_NextSkillTime[1157] == nil) or (G_Time >= G_NextSkillTime[1157])) then
		UseSkill(1157)
		G_NextSkillTime[1157] = G_Time + 8
		PrintTextToChatWindow("UseSkill(Body to Mind)")
		G_NextCastTime = G_Time + 3 
		return true
	end
		
   end
end
  --
  if (GetSkill(123) ~= nil) then
    if (GetAbnormalRemainTime(123) == 0) then
      if ((G_NextSkillTime[123] == nil) or (G_Time >= G_NextSkillTime[123]))
      and (LineageII.PlayerMP() > GetSkillMP(123)) then
        if (UseSkill(123)) then
          G_NextSkillTime[123] = G_Time + 1200
          G_NextCastTime = G_Time + GetSkillCastTime(123)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Spirit Barrier')")
          G_NextCastTime = G_Time + 8 
          return true
        end
      end
    end
  end

  -- Grandeur  1 -- 80 Spirit Ores
  -- Valor    20 -- 80 Spirit Ores
  -- Berserk   1 -- 40 Soul Ores
  -- Miracle   1 -- 40 Soul Ores
  -- Dread     1 -- 80 Spirit Ores
  if (GetSkill(396) ~= nil) then
    if (GetAbnormalRemainTime(396) == 0) then
      if (ItemCount(1785) >= 40) then -- 1785 Soul Ore
        if ((G_NextSkillTime[396] == nil) or (G_Time >= G_NextSkillTime[396]))
        and (LineageII.PlayerMP() > GetSkillMP(396)) then
          if (UseSkill(396)) then
            G_NextSkillTime[396] = G_Time + 1500 
            G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("UseSkill('Heroic Berserker')")
            return true
          end
        end
      end
    end
  end
  if (GetSkill(395) ~= nil) then
    if (GetAbnormalRemainTime(395) == 0) then
      if (ItemCount(1785) >= 40) then -- 1785 Soul Ore
        if ((G_NextSkillTime[395] == nil) or (G_Time >= G_NextSkillTime[395]))
        and (LineageII.PlayerMP() > GetSkillMP(395)) then
          if (UseSkill(395)) then
            G_NextSkillTime[395] = G_Time + 1500 
            G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("UseSkill('Heroic Miracle')")
            return true
          end
        end
      end
    end
  end

  return false
end


--[=[
]=]--
function HasReanimatedMan()
  local PetorServitorID = CUIDATA_PET.GetPetID()
  if (PetorServitorID ~= -1) then
    local PetorServitorPawn = GetPetorServitorPawn(PetorServitorID)
    if (PetorServitorPawn ~= nil) then
      --if (PetorServitorPawn.NpcClassID == 14080) then
      if (PetorServitorPawn.NpcClassID == 14001) 
      or (PetorServitorPawn.NpcClassID == 14002) 
      or (PetorServitorPawn.NpcClassID == 14003) 
      or (PetorServitorPawn.NpcClassID == 14004) 
      or (PetorServitorPawn.NpcClassID == 14005) 
      or (PetorServitorPawn.NpcClassID == 14006) 
      or (PetorServitorPawn.NpcClassID == 14007) 
      or (PetorServitorPawn.NpcClassID == 14008) 
      or (PetorServitorPawn.NpcClassID == 14009) 
      or (PetorServitorPawn.NpcClassID == 14010) 
      or (PetorServitorPawn.NpcClassID == 14011) 
      or (PetorServitorPawn.NpcClassID == 14012) 
      or (PetorServitorPawn.NpcClassID == 14013) 
      or (PetorServitorPawn.NpcClassID == 14014) 
      or (PetorServitorPawn.NpcClassID == 14015) 
      or (PetorServitorPawn.NpcClassID == 14016) 
      or (PetorServitorPawn.NpcClassID == 14017) 
      or (PetorServitorPawn.NpcClassID == 14018) 
      or (PetorServitorPawn.NpcClassID == 14019) 
      or (PetorServitorPawn.NpcClassID == 14020) 
      or (PetorServitorPawn.NpcClassID == 14021) 
      or (PetorServitorPawn.NpcClassID == 14022) 
      or (PetorServitorPawn.NpcClassID == 14023) 
      or (PetorServitorPawn.NpcClassID == 14024) 
      or (PetorServitorPawn.NpcClassID == 14025) 
      or (PetorServitorPawn.NpcClassID == 14026) 
      or (PetorServitorPawn.NpcClassID == 14027) 
      or (PetorServitorPawn.NpcClassID == 14028) 
      or (PetorServitorPawn.NpcClassID == 14029) 
      or (PetorServitorPawn.NpcClassID == 14030) 
      or (PetorServitorPawn.NpcClassID == 14031) 
      or (PetorServitorPawn.NpcClassID == 14032) 
      or (PetorServitorPawn.NpcClassID == 14033) 
      or (PetorServitorPawn.NpcClassID == 14034) 
      or (PetorServitorPawn.NpcClassID == 14035) 
      or (PetorServitorPawn.NpcClassID == 14036) 
      or (PetorServitorPawn.NpcClassID == 14037) 
      then
        return true
      end
    end
  end
  return false
end


--[=[
]=]--
function SummonReanimatedMan() -- Just after death
  if (IsNPCDead() and not HasReanimatedMan()) then
    if (GetSkill(1129) ~= nil) then
      --if (TargetDistance <= 400+50) then
          if ((G_NextSkillTime[1129] == nil) or (G_Time >= G_NextSkillTime[1129]))
          and (LineageII.PlayerMP() > GetSkillMP(1129)) then
            UseSkill(1129)
            G_NextSkillTime[1129] = G_Time + 20 -- Try every 20 seconds
            G_NextCastTime = G_Time + 1.5/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("ChatWnd.UseSkill('Summon Reanimated Man')")
            G_NextCombatTime = G_Time + 3.0 	-- So Targetnext is not 2 fast
          end
      --end
    end
    --
--[=[
    if (GetSkill(1334) ~= nil) then
      --if (TargetDistance <= 400+50) then
        if ((G_NextSkillTime[1334] == nil) or (G_Time >= G_NextSkillTime[1334]))
        and (LineageII.PlayerMP() > GetSkillMP(1334)) then
          if (UseSkill(1334)) then
            G_NextSkillTime[1334] = G_Time + 20 -- Try every 20 seconds
            G_NextCastTime = G_Time + 1.5/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("ChatWnd.UseSkill('Summon Cursed Man')")
            G_NextCombatTime = G_Time + 3.0 	-- So Targetnext is not 2 fast
          end
        end
      --end
    end
]=]--
  end
end


--[=[
]=]--
function Sweep() -- Just after death
  if  (G_NextItemTime[5125] ~= nil) and (G_Time < G_NextItemTime[5125]) then
    return
  end

  if (IsNPCDead() and SpoilActivated() and (not G_SeedActivated)) then 
    if (GetSkill(42) ~= nil) then
      if ((G_NextSkillTime[42] == nil) or (G_Time >= G_NextSkillTime[42])) then
        UseSkill(42)
        G_NextSkillTime[42] = G_Time + 3.0	-- Give ourselves space so we are not sweeping like crazy
        --PrintTextToChatWindow("UseSkill('Sweeper')")
        G_NextCombatTime = G_Time + 1.5 	-- So Targetnext is not 2 fast
        G_SpoilActivated = false
      end
    end
  end
end


--[=[
]=]--
function Harvest()
  if (IsNPCDead() and G_SeedActivated) then
    if ((G_NextItemTime[5125] == nil) or (G_Time >= G_NextItemTime[5125])) then
      if (UseItem(5125)) then
        --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(5125)))
        G_NextItemTime[5125] = G_Time + 2.0
        G_NextCombatTime = G_Time + 2.0
        G_SeedActivated = false
      end
    end
  end
end


--[=[
]=]--
function Sow()
  if (G_Time < G_NextCastTime) then
    return false
  end

  if (G_Time < (G_NextCombatTime)) then
    return false
  end

  if (G_Stunned == true) or (G_Petrified) then
     return false
  end

  local TargetDistance = 0.0
  if (PC) 
  and (PC.SelectedActor ~= nil) 
  and (Engine.IsA(PC.SelectedActor, CPawn))
  then
    TargetDistance = math.sqrt((PC.SelectedActor.Location.X-PC.Pawn.Location.X)^2 + (PC.SelectedActor.Location.Y-PC.Pawn.Location.Y)^2 + (PC.SelectedActor.Location.Z-PC.Pawn.Location.Z)^2)
  end

  if CUIDATA_TARGET.IsCanBeAttacked()
  and (not G_PvP)
  and (PC.SelectedActor)
  and (Engine.IsA(PC.SelectedActor, CPawn))
  and TargetDistance ~= 0.0 
  and TargetDistance < 400.0
  and (PC.WaitType == 1) -- 1 = Stand 0 = Sit
  and (G_SowSeed)
  and ((LineageII.PlayerHP()/LineageII.PlayerMaxHP()) > .70)
  then
    if  (G_SeedActivated == false) then
      for Seed in list_iter(G_Seeds) do
        if (ItemCount(Seed) > 0) then
          if  ((G_NextItemTime[G_SeedItem] == nil) or (G_Time >= G_NextItemTime[G_SeedItem]))
          and ((G_NextSkillTime[2097] == nil) or (G_Time >= G_NextSkillTime[2097]))
          then
            if (UseItem(Seed)) then
              --PrintTextToChatWindow(string.format("UseItem('%s')", InventoryWnd.MakeFullItemName(Seed)))
              G_NextItemTime[Seed] = G_Time + 10.0
              G_NextSkillTime[2097] = G_Time + 10 -- Try every 10 seconds
              G_NextCastTime = G_Time + 1.8/(LineageII.PlayerMagicCastingSpeed()/333)
              G_DelayForPet = G_Time + 3.0
              return true
            end
          end
        end
      end
    end
  end
end


--ReturnValue, Info =  MagicSkillWnd.m_Item[0].GetItem(0, Info, ReturnValue)
--[=[
Engine.Dump(GetSkill(42))
]=]--
function GetSkill(ClassID)
  local i
  for i=0,7 do
    local nItemNum = MagicSkillWnd.m_Item[i].GetItemNum();
    if (nItemNum > 0) then
      --print(i..' '..nItemNum)
      local ItemID = Engine.New(FItemID)
      ItemID.ClassID = ClassID
      local Index = MagicSkillWnd.m_Item[i].FindItem(ItemID)
      if (Index ~= -1) then
        local ReturnValue
        local Info 
        ReturnValue, Info = MagicSkillWnd.m_Item[i].GetItem(Index, Info, ReturnValue)
        if (ReturnValue) then
          return Info 
        end 
      end 
    end 
  end
  return nil
end


--[=[
]=]--
function GetASkillLevel(SkillID)
  local Info = GetSkill(SkillID)
  if (Info ~= nil) then
    return Info.Level
  end
  return 0
end


--[=[
]=]--
function GetSkillInfo(SkillID)
  local Info = GetSkill(SkillID)
  if (Info ~= nil) then
    local SkillInfo = ""
    ReturnValue, SkillInfo = ChatWnd.GetSkillInfo(SkillID, Info.Level, SkillInfo, ReturnValue)
    if (ReturnValue) then
      return SkillInfo
    end
  end
  return nil
end


--[=[
]=]--
function GetSkillMP(SkillID)
  local Info = GetSkillInfo(SkillID)
  if (Info ~= nil) then
    return Info.MpConsume
  end
  return 0
end


--[=[
]=]--
function GetSkillCastTime(SkillID)
  local Info = GetSkillInfo(SkillID)
  if (Info ~= nil) then
    return Info.HitTime
  end
  return 0
end


--[=[
]=]--
--+4 wit +4 int -10 (or -8) men and +4con -5str (you don't need str at all anyways
--
--The first priority debuff is Curse: Gloom which greatly lowers the opponent's magical defense.
--The next is Silence to prevent the target from casting spells or using skills. 
--And then for against archers Curse: Weakness, against melee fighters Anchor. 
--And after that it's just an elementary succession of damage spells like death spike or vampiric claw.
--N.B. Curses run out either need to examine target state for some give away and repeatedly cast
--Currently ive just inceased time delay between casting
function NecromancerCombatSkill(TargetDistance)
  DebugPrint('NecromancerCombatSkill')
  if (G_AttackingSkillsOn) then
    if (TargetDistance <= 1400+50) then
      if (GetSkill(1263) ~= nil) then
        if ((G_NextSkillTime[1263] == nil) or (G_Time >= G_NextSkillTime[1263]))
        and (LineageII.PlayerMP() > GetSkillMP(1263)) then
          if (UseSkill(1263)) then 
            --G_NextSkillTime[1263] = G_Time + 8/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 8 seconds
            G_NextSkillTime[1263] = G_Time + 20/(LineageII.PlayerMagicCastingSpeed()/333)
            G_NextCastTime = G_Time + GetSkillCastTime(1263)/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("UseSkill('Curse Gloom')")
            return true
          end
        end
      end
    end
    --
    if ((LineageII.PlayerHP()/LineageII.PlayerMaxHP()) < .33) then 
    if (TargetDistance <= 1400+50) then
      if (GetSkill(1159) ~= nil) then
        if ((G_NextSkillTime[1159] == nil) or (G_Time >= G_NextSkillTime[1159]))
        and (LineageII.PlayerMP() > GetSkillMP(1159)) then
          if (UseSkill(1159)) then
            G_NextSkillTime[1159] = G_Time + 6/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 6 seconds
            G_NextCastTime = G_Time + 4/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("ChatWnd.UseSkill('Curse Death Link')")
            return true
          end
        end
      end
    end
    end
    --
    --if (not G_PvP) then
    if (TargetDistance <= 1400+50) then
      if (GetSkill(1343) ~= nil) then
        if ((G_NextSkillTime[1343] == nil) or (G_Time >= G_NextSkillTime[1343]))
        and (LineageII.PlayerMP() > GetSkillMP(1343)) then
          if (UseSkill(1343)) then
            G_NextSkillTime[1343] = G_Time + 60/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 60 seconds
            G_NextCastTime = G_Time + GetSkillCastTime(1343)/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("ChatWnd.UseSkill('Dark Vortex')")
            return true
          end
        end
      end
    end
    --end
    --
    if (TargetDistance <= 1400+50) then
      if (GetSkill(1148) ~= nil) then
        if (ItemCount(2508) >= 1) then --2508 Cursed Bone
          if ((G_NextSkillTime[1148] == nil) or (G_Time >= G_NextSkillTime[1148]))
          and (LineageII.PlayerMP() > GetSkillMP(1148)) then
            if (UseSkill(1148)) then 
              G_NextSkillTime[1148] = G_Time + 6/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 6 seconds
              G_NextCastTime = G_Time + GetSkillCastTime(1148)/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Death Spike')")
              return true
            end
          end
        end
      end
    end
    --
    if (TargetDistance <= 1400+50) then
      if (GetSkill(1234) ~= nil) then
        if ((G_NextSkillTime[1234] == nil) or (G_Time >= G_NextSkillTime[1234]))
        and (LineageII.PlayerMP() > GetSkillMP(1234)) then
          if (UseSkill(1234)) then 
            G_NextSkillTime[1234] = G_Time + 12/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 12 seconds
            G_NextCastTime = G_Time + GetSkillCastTime(1234)/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("UseSkill('Vampiric Claw')")
            return true
          end
        end
      end
    end
    --
    if (TargetDistance <= 1100+50) then
      if (GetSkill(1337) ~= nil) then
        if ((G_NextSkillTime[1337] == nil) or (G_Time >= G_NextSkillTime[1337]))
        and (LineageII.PlayerMP() > GetSkillMP(1337)) then
          if (UseSkill(1337)) then
            G_NextSkillTime[1337] = G_Time + 300/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 300 seconds
            G_NextCastTime = G_Time + 4/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("ChatWnd.UseSkill('Curse of Abyss')")
            return true
          end
        end
      end
    end
    --
    if (TargetDistance <= 1100+50) then
      if (GetSkill(1336) ~= nil) then
        if ((G_NextSkillTime[1336] == nil) or (G_Time >= G_NextSkillTime[1336]))
        and (LineageII.PlayerMP() > GetSkillMP(1336)) then
          if (UseSkill(1336)) then
            G_NextSkillTime[1336] = G_Time + 120/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 120 seconds
            G_NextCastTime = G_Time + 4/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("ChatWnd.UseSkill('Curse of Doom')")
            return true
          end
        end
      end
    end
    --
    if (TargetDistance <= 1100+50) then
      if (GetSkill(1064) ~= nil) then
        if ((G_NextSkillTime[1064] == nil) or (G_Time >= G_NextSkillTime[1064]))
        and (LineageII.PlayerMP() > GetSkillMP(1064)) then
          if (UseSkill(1064)) then 
            G_NextSkillTime[1064] = G_Time + 60/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 60 seconds
            G_NextCastTime = G_Time + GetSkillCastTime(1064)/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("UseSkill('Silence')")
            return true
          end
        end
      end
    end
    --
    if (LineageII.PlayerMP()+61 < LineageII.PlayerMaxMP()) then
    if ((LineageII.PlayerHP()/LineageII.PlayerMaxHP()) > .33) then 
      if (GetSkill(1157) ~= nil) then
        if ((G_NextSkillTime[1157] == nil) or (G_Time >= G_NextSkillTime[1157]))
        and (LineageII.PlayerMP() > GetSkillMP(1157)) then
          if (UseSkill(1157)) then
            G_NextSkillTime[1157] = G_Time + 20/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 20 seconds
            G_NextCastTime = G_Time + 4/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("UseSkill('Body To Mind')")
            return true
          end
        end
      end
    end
    end

  end
  DebugPrint('NecromancerCombatSkill end')
  return false
end


--[=[
]=]--
function BountyHunterCombatSkill(TargetDistance)
  if (G_AttackingSkillsOn) then
    if (TargetDistance <= 400+0) then
      if (GetSkill(260) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt") then
          if ((G_NextSkillTime[260] == nil) or (G_Time >= G_NextSkillTime[260]))
          and (LineageII.PlayerMP() > GetSkillMP(260)) then
            if (UseSkill(260)) then
              G_NextSkillTime[260] = G_Time + 13 * G_PhysicalSkillConstant -- Try every 13 seconds
              G_NextCastTime = G_Time + GetSkillCastTime(260) * G_PhysicalSkillConstant
              --PrintTextToChatWindow("UseSkill('Hammer Crush')")
              return true
            end
          end
        end
      end
    end
    if (TargetDistance <= 400+0) then
      if (GetSkill(362) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt") then
          if ((G_NextSkillTime[362] == nil) or (G_Time >= G_NextSkillTime[362]))
          and (LineageII.PlayerMP() > GetSkillMP(362)) then
            if (UseSkill(362)) then
              G_NextSkillTime[362] = G_Time + 15 * G_PhysicalSkillConstant -- Try every 15 seconds
              G_NextCastTime = G_Time + GetSkillCastTime(362) * G_PhysicalSkillConstant
              --PrintTextToChatWindow("UseSkill('Armor Crush')")
              return true
            end
          end
        end
      end
    end
    if (TargetDistance <= 400+0) then
      if (GetSkill(190) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Sword") 
        or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt") then
          if ((G_NextSkillTime[190] == nil) or (G_Time >= G_NextSkillTime[190]))
          and (LineageII.PlayerMP() > GetSkillMP(190)) then
            if (UseSkill(190)) then
              G_NextSkillTime[190] = G_Time + 13 * G_PhysicalSkillConstant -- Try every 13 seconds
              --PrintTextToChatWindow("UseSkill('Fatal Strike')")
              return true
            end
          end
        end
      end
    end
    --Attack that sends opponent into shock. May be used when armed with blunts. 
    if (TargetDistance <= 400+0) then
      if (GetSkill(100) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt") then
          if ((G_NextSkillTime[100] == nil) or (G_Time >= G_NextSkillTime[100]))
          and (LineageII.PlayerMP() > GetSkillMP(100)) then
            if (UseSkill(100)) then
              G_NextSkillTime[100] = G_Time + 13 * G_PhysicalSkillConstant -- Try every 13 seconds
              G_NextCastTime = G_Time + GetSkillCastTime(100) * G_PhysicalSkillConstant
              --PrintTextToChatWindow("UseSkill('Stun Attack')")
              return true
            end
          end
        end
      end
    end 
    if (TargetDistance <= 400+0) then
      if (GetSkill(245) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          if ((G_NextSkillTime[245] == nil) or (G_Time >= G_NextSkillTime[245]))
          and (LineageII.PlayerMP() > GetSkillMP(245)) then
            if (UseSkill(245)) then
              G_NextSkillTime[245] = G_Time + 17 * G_PhysicalSkillConstant -- Try every 17 seconds
              G_NextCastTime = G_Time + GetSkillCastTime(245) * G_PhysicalSkillConstant
              --PrintTextToChatWindow("UseSkill('Wild Sweep')")
              return true
            end
          end
        end
      end
    end
    if (G_PvP) then
    if (TargetDistance <= 400+0) then
      if (GetSkill(320) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          if ((G_NextSkillTime[320] == nil) or (G_Time >= G_NextSkillTime[320]))
          and (LineageII.PlayerMP() > GetSkillMP(320)) then
            if (UseSkill(320)) then
              G_NextSkillTime[320] = G_Time + 120 * G_PhysicalSkillConstant -- Try every 120 seconds
              G_NextCastTime = G_Time + GetSkillCastTime(320) * G_PhysicalSkillConstant
              --PrintTextToChatWindow("UseSkill('Wrath')")
              return true
            end
          end
        end
      end
    end
    end
    if (TargetDistance <= 400+0) then
      if (GetSkill(347) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          if ((G_NextSkillTime[347] == nil) or (G_Time >= G_NextSkillTime[347]))
          and (LineageII.PlayerMP() > GetSkillMP(347)) then
            if (UseSkill(347)) then
              G_NextSkillTime[347] = G_Time + 30 * G_PhysicalSkillConstant -- Try every 30 seconds
              G_NextCastTime = G_Time + GetSkillCastTime(347) * G_PhysicalSkillConstant
              --PrintTextToChatWindow("UseSkill('Earthquake')")
              return true
            end
          end
        end
      end
    end
    --Uses a spear to inflict damage on the enemies around you. Available when equipped with spears.   
    if (TargetDistance <= 400+0) then
      if (GetSkill(36) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          if ((G_NextSkillTime[36] == nil) or (G_Time >= G_NextSkillTime[36]))
          and (LineageII.PlayerMP() > GetSkillMP(36)) then
            if (UseSkill(36)) then
              G_NextSkillTime[36] = G_Time + 17 * G_PhysicalSkillConstant -- Try every 17 seconds
              G_NextCastTime = G_Time + 1.067 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Whirlwind')")
              return true
            end
          end
        end
      end
    end
  end
  return false
end


--[=[
]=]--
function SpectralDancerCombatSkill(TargetDistance)
  if (G_AttackingSkillsOn) then
    --
    if (TargetDistance <= 400+50) then
      if (GetSkill(223) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Sword") 
        or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Dagger") 
        or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Double Blades") then
          if ((G_NextSkillTime[223] == nil) or (G_Time >= G_NextSkillTime[223]))
          and (LineageII.PlayerMP() > GetSkillMP(223)) then
            if (UseSkill(223)) then
              G_NextSkillTime[223] = G_Time + 11 * G_PhysicalSkillConstant -- Try every 11 seconds
              G_NextCastTime = G_Time + 1.08 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Sting')")
              return true
            end
          end
        end
      end
    end
    --
    if (TargetDistance <= 1100+50) then
      if (GetSkill(70) ~= nil) then
        if ((G_NextSkillTime[70] == nil) or (G_Time >= G_NextSkillTime[70]))
        and (LineageII.PlayerMP() > GetSkillMP(70)) then
          if (UseSkill(70)) then
            G_NextSkillTime[70] = G_Time + 15/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 15 seconds
            G_NextCastTime = G_Time + 3/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("ChatWnd.UseSkill('Drain Health')")
            return true
          end
        end
      end
    end
    --
    if (TargetDistance <= 1100+50) then
      if (GetSkill(115) ~= nil) then
        if ((G_NextSkillTime[115] == nil) or (G_Time >= G_NextSkillTime[115]))
        and (LineageII.PlayerMP() > GetSkillMP(115)) then
          if (UseSkill(115)) then
            G_NextSkillTime[115] = G_Time + (8*4)/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 8 seconds
            G_NextCastTime = G_Time + 1.2/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("ChatWnd.UseSkill('Power Break')")
            return true
          end
        end
      end
    end
    --
    if (TargetDistance <= 1100+50) then
      if (GetSkill(122) ~= nil) then
        if ((G_NextSkillTime[122] == nil) or (G_Time >= G_NextSkillTime[122]))
        and (LineageII.PlayerMP() > GetSkillMP(122)) then
          if (UseSkill(122)) then
            G_NextSkillTime[122] = G_Time + (6*4)/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 6 seconds
            G_NextCastTime = G_Time + 1.2/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("ChatWnd.UseSkill('Hex')")
            return true
          end
        end
      end
    end
    --
    if (TargetDistance <= 1100+50) then
      if (GetSkill(105) ~= nil) then
        if ((G_NextSkillTime[105] == nil) or (G_Time >= G_NextSkillTime[105]))
        and (LineageII.PlayerMP() > GetSkillMP(105)) then
          if (UseSkill(105)) then
            G_NextSkillTime[105] = G_Time + (8*4)/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 8 seconds
            G_NextCastTime = G_Time + 3/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("ChatWnd.UseSkill('Freezing Strike')")
            return true
          end
        end
      end
    end
    --
    if (TargetDistance <= 1100+50) then
      if (GetSkill(129) ~= nil) then
        if ((G_NextSkillTime[129] == nil) or (G_Time >= G_NextSkillTime[129]))
        and (LineageII.PlayerMP() > GetSkillMP(129)) then
          if (UseSkill(129)) then
            G_NextSkillTime[129] = G_Time + (9*4)/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 9 seconds
            G_NextCastTime = G_Time + 3/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("ChatWnd.UseSkill('Poison')")
            return true
          end
        end
      end
    end
  end
  return false
end


--[=[
]=]--
function DuelistEnergySaved()
  return GetAbnormalLevel(4271)
end


--[=[
]=]--
function DuelistCombatSkill(TargetDistance)
  if (G_AttackingSkillsOn) then
    --
    if (TargetDistance <= 400+50) then
      if (GetSkill(5) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Double Blades") then
        if (DuelistEnergySaved() > 2) then
          if ((G_NextSkillTime[5] == nil) or (G_Time >= G_NextSkillTime[5]))
          and (LineageII.PlayerMP() > GetSkillMP(5)) then
            if (UseSkill(5)) then
              G_NextSkillTime[5] = G_Time + 17 * G_PhysicalSkillConstant -- Try every 17 seconds
              G_NextCastTime = G_Time + 1.733 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Double Sonic Slash')")
              return true
            end
          end
        end
        end
      end
    end
    --
    if (GetSkill(297) ~= nil) then
      if ((G_NextSkillTime[297] == nil) or (G_Time >= G_NextSkillTime[297]))
      and (LineageII.PlayerMP() > GetSkillMP(297)) then
        if (UseSkill(297)) then
          G_NextSkillTime[297] = G_Time + 180 * G_PhysicalSkillConstant -- Try every 180 seconds
          --G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
          G_NextCastTime = G_Time + 58
          --PrintTextToChatWindow("ChatWnd.UseSkill('Duelist Spirit')")
          return true
        end
      end
    end
    --
    if (TargetDistance <= 1100+50) then
      if (GetSkill(6) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt")
        or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Sword") 
        or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Double Blades") then
        if (DuelistEnergySaved() > 1) then
          if ((G_NextSkillTime[6] == nil) or (G_Time >= G_NextSkillTime[6]))
          and (LineageII.PlayerMP() > GetSkillMP(6)) then
            if (UseSkill(6)) then
              G_NextSkillTime[6] = G_Time + 15 * G_PhysicalSkillConstant -- Try every 15 seconds
              G_NextCastTime = G_Time + 1.9 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Sonic Blaster')")
              return true
            end
          end
        end
        end
      end
    end
    -- Multiple
    --if (TargetDistance <= 400+50) then
    --  if (GetSkill(9) ~= nil) then
    --    if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt")
    --    or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Sword") 
    --    or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Double Blades") then
    --    if (DuelistEnergySaved() > 1) then
    --      if ((G_NextSkillTime[9] == nil) or (G_Time >= G_NextSkillTime[9]))
    --      and (LineageII.PlayerMP() > GetSkillMP(9)) then
    --        if (UseSkill(9)) then
    --          G_NextSkillTime[9] = G_Time + 10 * G_PhysicalSkillConstant -- Try every 10 seconds
    --          G_NextCastTime = G_Time + .72 * G_PhysicalSkillConstant
    --          --PrintTextToChatWindow("ChatWnd.UseSkill('Sonic Buster')")
    --          return true
    --        end
    --      end
    --    end
    --    end
    --  end
    --end
    --
    if (TargetDistance <= 1100+50) then
      if (GetSkill(345) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Double Blades") then
          if ((G_NextSkillTime[345] == nil) or (G_Time >= G_NextSkillTime[345]))
          and (LineageII.PlayerMP() > GetSkillMP(345)) then
            if (UseSkill(345)) then
              G_NextSkillTime[345] = G_Time + 1 * G_PhysicalSkillConstant -- Try every 1 seconds
              G_NextCastTime = G_Time + 1 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Sonic Rage')")
              return true
            end
          end
        end
      end
    end
    --
    if (TargetDistance <= 400+50) then
      if (GetSkill(1) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Double Blades") then
          if ((G_NextSkillTime[1] == nil) or (G_Time >= G_NextSkillTime[1]))
          and (LineageII.PlayerMP() > GetSkillMP(1)) then
            if (UseSkill(1)) then
              G_NextSkillTime[1] = G_Time + 13 * G_PhysicalSkillConstant -- Try every 13 seconds
              G_NextCastTime = G_Time + 1.733 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Triple Slash')")
              return true
            end
          end
        end
      end
    end
    --
    if (TargetDistance <= 400+50) then
      if (GetSkill(261) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Double Blades") then
        if (DuelistEnergySaved() > 3) then
          if ((G_NextSkillTime[261] == nil) or (G_Time >= G_NextSkillTime[261]))
          and (LineageII.PlayerMP() > GetSkillMP(261)) then
            if (UseSkill(261)) then
              G_NextSkillTime[261] = G_Time + 30 * G_PhysicalSkillConstant -- Try every 30 seconds
              G_NextCastTime = G_Time + 1.667 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Triple Sonic Slash')")
              return true
            end
          end
        end
        end
      end
    end
    -- Multiple
    --if (TargetDistance <= 1000+50) then
    --  if (GetSkill(7) ~= nil) then
    --    if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt")
    --    or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Sword") 
    --    or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Double Blades") then
    --    if (DuelistEnergySaved() > 1) then
    --      if ((G_NextSkillTime[7] == nil) or (G_Time >= G_NextSkillTime[7]))
    --      and (LineageII.PlayerMP() > GetSkillMP(7)) then
    --        if (UseSkill(7)) then
    --          G_NextSkillTime[7] = G_Time + 20 * G_PhysicalSkillConstant -- Try every 20 seconds
    --          G_NextCastTime = G_Time + 1.9 * G_PhysicalSkillConstant
    --          --PrintTextToChatWindow("ChatWnd.UseSkill('Sonic Storm')")
    --          return true
    --        end
    --      end
    --    end
    --    end
    --  end
    --end
    --
    if (TargetDistance <= 400+50) then
      if (GetSkill(100) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt") then
          if ((G_NextSkillTime[100] == nil) or (G_Time >= G_NextSkillTime[100]))
          and (LineageII.PlayerMP() > GetSkillMP(100)) then
            if (UseSkill(100)) then
              G_NextSkillTime[100] = G_Time + 13 * G_PhysicalSkillConstant -- Try every 13 seconds
              G_NextCastTime = G_Time + 1.08 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Stun Attack')")
              return true
            end
          end
        end
      end
    end
    --
    if (TargetDistance <= 400+50) then
      if (GetSkill(190) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt")
        or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Sword") then
          if ((G_NextSkillTime[190] == nil) or (G_Time >= G_NextSkillTime[190]))
          and (LineageII.PlayerMP() > GetSkillMP(190)) then
            if (UseSkill(190)) then
              G_NextSkillTime[190] = G_Time + 13 * G_PhysicalSkillConstant -- Try every 13 seconds
              G_NextCastTime = G_Time + 1.08 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Fatal Strike')")
              return true
            end
          end
        end
      end
    end
    --
    if (TargetDistance <= 400+50) then
      if (GetSkill(260) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt") then
          if ((G_NextSkillTime[260] == nil) or (G_Time >= G_NextSkillTime[260]))
          and (LineageII.PlayerMP() > GetSkillMP(260)) then
            if (UseSkill(260)) then
              G_NextSkillTime[260] = G_Time + 13 * G_PhysicalSkillConstant -- Try every 13 seconds
              G_NextCastTime = G_Time + 1.08 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Hammer Crush')")
              return true
            end
          end
        end
      end
    end
    --
    if (TargetDistance <= 400+50) then
      if (GetSkill(245) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          if ((G_NextSkillTime[245] == nil) or (G_Time >= G_NextSkillTime[245]))
          and (LineageII.PlayerMP() > GetSkillMP(245)) then
            if (UseSkill(245)) then
              G_NextSkillTime[245] = G_Time + 17 * G_PhysicalSkillConstant -- Try every 17 seconds
              G_NextCastTime = G_Time + 1.08 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Wild Sweep')")
              return true
            end
          end
        end
      end
    end
  end
end

--[=[
]=]--
function DreadnoughtCombatSkill(TargetDistance)
  if (G_AttackingSkillsOn) then
    --PC fully recovers. Can only be used 1/10 of maximum HP.
    if ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) <= .10) then
    if (GetSkill(181) ~= nil) then
      if ((G_NextSkillTime[181] == nil) or (G_Time >= G_NextSkillTime[181]))
      and (LineageII.PlayerMP() > GetSkillMP(181)) then
        if (UseSkill(181)) then
          G_NextSkillTime[181] = G_Time + 10800 * G_PhysicalSkillConstant -- Try every 10800 seconds
          G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
           --PrintTextToChatWindow("ChatWnd.UseSkill('Revival')")
           return true
         end
       end
      end
    end
    --Temporarily increases maximum HP.
    if (GetSkill(121) ~= nil) then
      if ((G_NextSkillTime[121] == nil) or (G_Time >= G_NextSkillTime[121]))
      and (LineageII.PlayerMP() > GetSkillMP(121)) then
        if (UseSkill(121)) then
          G_NextSkillTime[121] = G_Time + 600 * G_PhysicalSkillConstant -- Try every 600 seconds
          G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
          --PrintTextToChatWindow("ChatWnd.UseSkill('Battle Roar')")
          return true
        end
      end
    end
    --Temporarily decreases movement, but increases attack speed.
    if (GetSkill(130) ~= nil) then
      if ((G_NextSkillTime[130] == nil) or (G_Time >= G_NextSkillTime[130]))
      and (LineageII.PlayerMP() > GetSkillMP(130)) then
        if (UseSkill(130)) then
          G_NextSkillTime[130] = G_Time + 20 * G_PhysicalSkillConstant -- Try every 10 seconds
          G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
          --PrintTextToChatWindow("ChatWnd.UseSkill('Thrill Fight')")
          return true
        end
      end
    end
    --Momentarily increases one's attack power.
    if (GetSkill(78) ~= nil) then
      if ((G_NextSkillTime[78] == nil) or (G_Time >= G_NextSkillTime[78]))
      and (LineageII.PlayerMP() > GetSkillMP(78)) then
        if (UseSkill(78)) then
          G_NextSkillTime[78] = G_Time + 180 * G_PhysicalSkillConstant -- Try every 180 seconds
          G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
          --PrintTextToChatWindow("ChatWnd.UseSkill('War Cry')")
          return true
        end
      end
    end
    --Draws in monsters towards oneself from a large surrounding area.
    if (not G_PvP) then
    if (G_AgravateArea) then
    if ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) >= .95) then
    if (GetSkill(286) ~= nil) then
      if ((G_NextSkillTime[286] == nil) or (G_Time >= G_NextSkillTime[286]))
      and (LineageII.PlayerMP() > GetSkillMP(286)) then
        if (UseSkill(286)) then
          G_NextSkillTime[286] = G_Time + 15 * G_PhysicalSkillConstant -- Try every 15 seconds
          G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
          --PrintTextToChatWindow("ChatWnd.UseSkill('Provoke')")
          return true
        end
      end
    end
    end
    end
    end
    if (G_Detect == "Plant") then
      if (GetSkill(104) ~= nil) then
        if ((G_NextSkillTime[104] == nil) or (G_Time >= G_NextSkillTime[104]))
        and (LineageII.PlayerMP() > GetSkillMP(104)) then
          if (UseSkill(104)) then
            G_NextSkillTime[104] = G_Time + 20 * G_PhysicalSkillConstant -- Try every 10 seconds
            G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("ChatWnd.UseSkill('Detect Plant Weakness')")
            return true
          end
        end
      end
    end
    if (G_Detect == "Insect") then
      if (GetSkill(75) ~= nil) then
        if ((G_NextSkillTime[75] == nil) or (G_Time >= G_NextSkillTime[75]))
        and (LineageII.PlayerMP() > GetSkillMP(75)) then
          if (UseSkill(75)) then
            G_NextSkillTime[75] = G_Time + 20 * G_PhysicalSkillConstant -- Try every 10 seconds
            G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("ChatWnd.UseSkill('Detect Insect Weakness')")
            return true
          end
        end
      end
    end
    if (G_Detect == "Monster") then
      if (GetSkill(80) ~= nil) then
        if ((G_NextSkillTime[80] == nil) or (G_Time >= G_NextSkillTime[80]))
        and (LineageII.PlayerMP() > GetSkillMP(80)) then
          if (UseSkill(80)) then
            G_NextSkillTime[80] = G_Time + 20 * G_PhysicalSkillConstant -- Try every 10 seconds
            G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("ChatWnd.UseSkill('Detect Monster Weakness')")
            return true
          end
        end
      end
    end
    if (G_Detect == "Animal") then
      if (GetSkill(87) ~= nil) then
        if ((G_NextSkillTime[87] == nil) or (G_Time >= G_NextSkillTime[87]))
        and (LineageII.PlayerMP() > GetSkillMP(87)) then
          if (UseSkill(87)) then
            G_NextSkillTime[87] = G_Time + 20 * G_PhysicalSkillConstant -- Try every 10 seconds
            G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("ChatWnd.UseSkill('Detect Animal Weakness')")
            return true
          end
        end
      end
    end
    if (G_Detect == "Dragon") then
      if (GetSkill(88) ~= nil) then
        if ((G_NextSkillTime[88] == nil) or (G_Time >= G_NextSkillTime[88]))
        and (LineageII.PlayerMP() > GetSkillMP(88)) then
          if (UseSkill(88)) then
            G_NextSkillTime[88] = G_Time + 20 * G_PhysicalSkillConstant -- Try every 10 seconds
            G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("ChatWnd.UseSkill('Detect Dragon Weakness')")
            return true
          end
        end
      end
    end
    if (G_Detect == "Hunter") then -- Insects/Plants/Animals
      if (GetSkill(359) ~= nil) then
        if ((G_NextSkillTime[359] == nil) or (G_Time >= G_NextSkillTime[359]))
        and (LineageII.PlayerMP() > GetSkillMP(359)) then
          if (UseSkill(359)) then
            G_NextSkillTime[359] = G_Time + 20 * G_PhysicalSkillConstant -- Try every 10 seconds
            G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("ChatWnd.UseSkill('Eye of Hunter')")
            return true
          end
        end
      end
    end
    if (G_Detect == "Slayer") then -- Beasts/Magic Creatures/Giants/Dragons
      if (GetSkill(360) ~= nil) then
        if ((G_NextSkillTime[360] == nil) or (G_Time >= G_NextSkillTime[360]))
        and (LineageII.PlayerMP() > GetSkillMP(360)) then
          if (UseSkill(360)) then
            G_NextSkillTime[360] = G_Time + 20 * G_PhysicalSkillConstant -- Try every 10 seconds
            G_NextCastTime = G_Time + 1.5 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("ChatWnd.UseSkill('Eye of Slayer')")
            return true
          end
        end
      end
    end

    --Sacrifice some HP to strike nearby enemies with a powerful force that cancels their target status. 
    --Critical and over-hit are possible. Shield defense is ignored. 
    --An equipped spear weapon is required to use this skill. 
    --
    if (TargetDistance <= 400+0) then
      if (GetSkill(347) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          if ((G_NextSkillTime[347] == nil) or (G_Time >= G_NextSkillTime[347]))
          and (LineageII.PlayerMP() > GetSkillMP(347)) then
            if (UseSkill(347)) then
              G_NextSkillTime[347] = G_Time + 30 * G_PhysicalSkillConstant -- Try every 30 seconds
              G_NextCastTime = G_Time + 1.8 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Earthquake')")
              return true
            end
          end
        end
      end
    end
    --Puts nearby enemies in a momentary state of shock and cancels their targets with a forceful foot stomp. Can be used while equipped with a spear.
    --Sacrifices HP to release a shock wave at distant enemies that inflicts damage and cancels their target status. 
    --Temporarily throws them into a state of shock which greatly reduces their P. Def. and M. Def.. 
    --Critical attack is possible. Shield defense is ignored. 
    if (TargetDistance <= 500+0) then
      if (GetSkill(361) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          if ((G_NextSkillTime[361] == nil) or (G_Time >= G_NextSkillTime[361]))
          and (LineageII.PlayerMP() > GetSkillMP(361)) then
            if (UseSkill(361)) then
              G_NextSkillTime[361] = G_Time + 30 * G_PhysicalSkillConstant -- Try every 30 seconds
              G_NextCastTime = G_Time + 4 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Shock Blast')")
              return true
            end
          end
        end
      end
    end
    --Inflicts damage to an enemy and puts it into shock. Available when equipped with spears.
    if (TargetDistance <= 400+0) then
      if (GetSkill(48) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          if ((G_NextSkillTime[48] == nil) or (G_Time >= G_NextSkillTime[48]))
          and (LineageII.PlayerMP() > GetSkillMP(48)) then
            if (UseSkill(48)) then
              --For some reasons server seems slower than client
              G_NextSkillTime[48] = G_Time + 30 * G_PhysicalSkillConstant -- Try every 20 seconds
              G_NextCastTime = G_Time + 1.08 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Thunder Storm')")
              return true
            end
          end
        end
      end
    end
    --Uses spear to knock down many enemies. 
    if (TargetDistance <= 400+0) then
      if (GetSkill(245) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          if ((G_NextSkillTime[245] == nil) or (G_Time >= G_NextSkillTime[245]))
          and (LineageII.PlayerMP() > GetSkillMP(245)) then
            if (UseSkill(245)) then
              G_NextSkillTime[245] = G_Time + 17 * G_PhysicalSkillConstant -- Try every 17 seconds
              G_NextCastTime = G_Time + 1.08 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Wild Sweep')")
              return true
            end
          end
        end
      end
    end
    --Uses a spear to inflict damage on the enemies around you. Available when equipped with spears.   
    if (TargetDistance <= 400+0) then
      if (GetSkill(36) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          if ((G_NextSkillTime[36] == nil) or (G_Time >= G_NextSkillTime[36]))
          and (LineageII.PlayerMP() > GetSkillMP(36)) then
            if (UseSkill(36)) then
              G_NextSkillTime[36] = G_Time + 17 * G_PhysicalSkillConstant -- Try every 17 seconds
              G_NextCastTime = G_Time + 1.067 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Whirlwind')")
              return true
            end
          end
        end
      end
    end
    --Decreases the attack power of the enemies around.
    if (TargetDistance <= 400+0) then
      if (GetSkill(116) ~= nil) then
        if ((G_NextSkillTime[116] == nil) or (G_Time >= G_NextSkillTime[116]))
        and (LineageII.PlayerMP() > GetSkillMP(116)) then
          if (UseSkill(116)) then
            G_NextSkillTime[116] = G_Time + (15*2) * G_PhysicalSkillConstant -- Try every 8 seconds
            G_NextCastTime = G_Time + 1.2 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("ChatWnd.UseSkill('Howl')")
            return true
          end
        end
      end
    end
    --Temporarily increases the number of enemies affected by your spear attack. Obviously, an equipped spear is required to use this skill.
    if (MobsWithinRange(PC.SelectedActor, 350) >= 3)  then
    if (TargetDistance <= 400+0) then
      if (GetSkill(421) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          if ((G_NextSkillTime[421] == nil) or (G_Time >= G_NextSkillTime[421]))
          and (LineageII.PlayerMP() > GetSkillMP(421)) then
            if (UseSkill(421)) then
              G_NextSkillTime[421] = G_Time + 120/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 120 seconds
              G_NextCastTime = G_Time + 2/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("ChatWnd.UseSkill('Fell Swoop')")
              return true
            end
          end
        end
      end
    end
    end
    --Attack that sends opponent into shock. May be used when armed with blunts. 
    if (TargetDistance <= 400+0) then
      if (GetSkill(100) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt") then
          if ((G_NextSkillTime[100] == nil) or (G_Time >= G_NextSkillTime[100]))
          and (LineageII.PlayerMP() > GetSkillMP(100)) then
            if (UseSkill(100)) then
              G_NextSkillTime[100] = G_Time + 13 * G_PhysicalSkillConstant -- Try every 13 seconds
              G_NextCastTime = G_Time + 1.08 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Stun Attack')")
              return true
            end
          end
        end
      end
    end
    --
    if (TargetDistance <= 400+0) then
      if (GetSkill(3) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt")
        or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Sword") then
          if ((G_NextSkillTime[3] == nil) or (G_Time >= G_NextSkillTime[3]))
          and (LineageII.PlayerMP() > GetSkillMP(3)) then
            if (UseSkill(3)) then
              G_NextSkillTime[3] = G_Time + 13 * G_PhysicalSkillConstant -- Try every 13 seconds
              G_NextCastTime = G_Time + 1.08 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Power Strike')")
              return true
            end
          end
        end
      end
    end
    --Gathers power to hit hard. Available with swords and blunts only.
    if (TargetDistance <= 400+0) then
      if (GetSkill(255) ~= nil) then
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Sword")
        or (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt") then
          if ((G_NextSkillTime[255] == nil) or (G_Time >= G_NextSkillTime[255]))
          and (LineageII.PlayerMP() > GetSkillMP(255)) then
            if (UseSkill(255)) then
              G_NextSkillTime[255] = G_Time + 13 * G_PhysicalSkillConstant -- Try every 13 seconds
              G_NextCastTime = G_Time + 1.08 * G_PhysicalSkillConstant
              --PrintTextToChatWindow("ChatWnd.UseSkill('Power Smash')")
              return true
            end
          end
        end
      end
    end
  end
end


--[=[
]=]--
function CursedWeaponCombatSkill(TargetDistance)
  if (G_AttackingSkillsOn) then
    --if (TargetDistance <= 40+50) then
    --  if (GetSkill(3630) ~= nil) then
    --    if ((G_NextSkillTime[3630] == nil) or (G_Time >= G_NextSkillTime[3630]))
    --    and (LineageII.PlayerMP() > GetSkillMP(3630)) then
    --      if (UseSkill(3630)) then
    --        G_NextSkillTime[3630] = G_Time + 50 -- Try every 50 seconds
    --        G_NextCastTime = G_Time + 2/(LineageII.PlayerMagicCastingSpeed()/333)
    --        --PrintTextToChatWindow("UseSkill('Void Burst')")
    --        return true
    --      end
    --    end
    --  end
    --end
    if  (TargetDistance <= 700+50)
    and (TargetDistance >= 300) then
      if (GetSkill(3631) ~= nil) then
        if ((G_NextSkillTime[3631] == nil) or (G_Time >= G_NextSkillTime[3631]))
        and (LineageII.PlayerMP() > GetSkillMP(3631)) then
          if (UseSkill(3631)) then
            G_NextSkillTime[3631] = G_Time + 50 -- Try every 50 seconds
            G_NextCastTime = G_Time + 2/(LineageII.PlayerMagicCastingSpeed()/333)
            --PrintTextToChatWindow("UseSkill('Void Flow')")
            return true
          end
        end
      end
    end
  end
end


--[=[
]=]--
function UseCombatSkill()
  DebugPrint('UseCombatSkill')
  if (G_Time < G_NextCastTime) then
    return false
  end

  if (G_Time < (G_NextCombatTime)) then
    return false
  end

  if (G_Stunned) or (G_Petrified) then
     return false
  end

  local TargetDistance = 0.0
  if (PC) 
  and (PC.SelectedActor ~= nil) 
  and (Engine.IsA(PC.SelectedActor, CPawn))
  then
    TargetDistance = math.sqrt((PC.SelectedActor.Location.X-PC.Pawn.Location.X)^2 + (PC.SelectedActor.Location.Y-PC.Pawn.Location.Y)^2 + (PC.SelectedActor.Location.Z-PC.Pawn.Location.Z)^2)
  end

  if  (CUIDATA_TARGET.IsCanBeAttacked() or G_PvP)
  and (PC.SelectedActor)
  and (Engine.IsA(PC.SelectedActor, CPawn))
  and TargetDistance ~= 0.0
  and G_EquipedRHandItem ~= nil
  then
    if (G_EquipedRHandItem.Name == "Demonic Sword Zariche")
    or (G_EquipedRHandItem.Name == "Blood Sword Akamanah")
    then
      if (CursedWeaponCombatSkill(TargetDistance)) then
        return true
      end
      return false
    end

     if (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Spellhowler")
     or (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Storm Screamer")
     and (G_EquipedRHandItem.Name ~= "Demonic Sword Zariche")
     and (G_EquipedRHandItem.Name ~= "Blood Sword Akamanah")
     then

      if  (TargetDistance <= 900) then

		if ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) < .80) then
			
			if ((G_NextSkillTime[1234] == nil) or (G_Time >= G_NextSkillTime[1234]))
			    and (LineageII.PlayerMP() > GetSkillMP(1234)) then
			      UseSkill(1234)
			      G_NextSkillTime[1234] = G_Time + 6 
			      G_NextCastTime = G_Time + 2/(LineageII.PlayerMagicCastingSpeed()/333)
			      PrintTextToChatWindow("ChatWnd.UseSkill('Vampiric Claw')")
			      return true
			end
		
		end

		if ((G_NextSkillTime[1267] == nil) or (G_Time >= G_NextSkillTime[1267]))
			    and (LineageII.PlayerMP() > GetSkillMP(1267)) then
			      UseSkill(1267)
			      G_NextSkillTime[1267] = G_Time + 12 
			      G_NextCastTime = G_Time + 2/(LineageII.PlayerMagicCastingSpeed()/333)
			      PrintTextToChatWindow("ChatWnd.UseSkill('Shadow Flare')")
			      return true
		end

		if ((G_NextSkillTime[1239] == nil) or (G_Time >= G_NextSkillTime[1239]))
			    and (LineageII.PlayerMP() > GetSkillMP(1265)) then
			      UseSkill(1239)
			      G_NextSkillTime[1239] = G_Time + 3 
			      G_NextCastTime = G_Time + 2/(LineageII.PlayerMagicCastingSpeed()/333)
			      PrintTextToChatWindow("ChatWnd.UseSkill('Hurricane')")
			      return true
		end
		if ((G_NextSkillTime[1234] == nil) or (G_Time >= G_NextSkillTime[1234]))
			    and (LineageII.PlayerMP() > GetSkillMP(1234)) then
			      UseSkill(1234)
			      G_NextSkillTime[1234] = G_Time + 6 
			      G_NextCastTime = G_Time + 2/(LineageII.PlayerMagicCastingSpeed()/333)
			      PrintTextToChatWindow("ChatWnd.UseSkill('Vampiric Claw')")
			      return true
		end

	end
      end
  end

  if CUIDATA_TARGET.IsCanBeAttacked()
  and (not G_PvP)
  and (PC.SelectedActor)
  and (Engine.IsA(PC.SelectedActor, CPawn))
  and TargetDistance ~= 0.0 
  and TargetDistance < 500.0
  and (PC.WaitType == 1) -- 1 = Stand 0 = Sit
  and (G_Spoil)
  and ((LineageII.PlayerHP()/LineageII.PlayerMaxHP()) > .70)
  then
    local bSpoil = false
    --for SpoiledNPC in list_iter(G_SpoiledNPCs ) do
      --if (CUIDATA_NPC.GetNPCName(PC.SelectedActor.NpcClassID) == SpoiledNPC) then
        bSpoil = true
      --end
    --end
    if (bSpoil) then
    if (G_AgravateArea)
    then
      if (GetSkill(302) ~= nil) then
        if ((G_NextSkillTime[302] == nil) or (G_Time >= G_NextSkillTime[302]))
         and (LineageII.PlayerMP() > GetSkillMP(302)) then
          if (UseSkill(302)) then
            G_NextSkillTime[302] = G_Time + (10*4) * G_PhysicalSkillConstant -- Try every 10 seconds
            G_NextSkillTime[348] = G_Time + 3.0 -- Spoil Crush
            G_NextSkillTime[254] = G_Time + 3.0 -- Spoil
            G_DelayForPet = G_Time + 3.0
            G_NextCastTime = G_Time + 1.8 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("ChatWnd.UseSkill('Spoil Festival')")
            return true
          end
        end
      end
    end
    if (GetSkill(348) ~= nil) then
      if  (G_EquipedRHandItem ~= nil)
      and (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt")
      and (not SpoilActivated())
      then
        if ((G_NextSkillTime[348] == nil) or (G_Time >= G_NextSkillTime[348]))
        and (LineageII.PlayerMP() > GetSkillMP(348)) then
          UseSkill(348)
          G_NextSkillTime[348] = G_Time + 20.0 * G_PhysicalSkillConstant
          G_NextSkillTime[254] = G_Time + 3.0 -- Spoil
          G_NextSkillTime[302] = G_Time + 3.0 -- Spoil Festival
          G_DelayForPet = G_Time + 3.0
          G_NextCastTime = G_Time + GetSkillCastTime(348) * G_PhysicalSkillConstant
          --PrintTextToChatWindow("UseSkill('Spoil Crush')")
          return true
        end
      end
    end
    if (GetSkill(254) ~= nil) then
      if (not SpoilActivated()) then
        if ((G_NextSkillTime[254] == nil) or (G_Time >= G_NextSkillTime[254]))
        and (LineageII.PlayerMP() > GetSkillMP(254)) then
          UseSkill(254)
          G_NextSkillTime[254] = G_Time + 9.0 * G_PhysicalSkillConstant
          G_NextSkillTime[348] = G_Time + 3.0 -- Spoil Crush
          G_NextSkillTime[302] = G_Time + 3.0 -- Spoil Festival
          G_DelayForPet = G_Time + 3.0
          G_NextCastTime = G_Time + GetSkillCastTime(254) * G_PhysicalSkillConstant
          --PrintTextToChatWindow("UseSkill('Spoil')")
          return true
        end
      end
    end
    end
  end

  if  (CUIDATA_TARGET.IsCanBeAttacked() or G_PvP)
  and (PC.SelectedActor)
  and (Engine.IsA(PC.SelectedActor, CPawn))
  and TargetDistance ~= 0.0 
  then
--[=[
*502-1 Life to Soul Cannibalizes your own life to increase your soul.
*1473-1 Change Weapon Changes a general weapon to a Kamael exclusive weapon. The weapon can be reverted back to a general weapon.
*1475-1 Erase Mark Cures the death mark for up to Effect 3.

*470-1 Detect Trap Detect traps below Level 18. Consumes 1 Soul.
*471-1 Defuse Trap Disarm traps below Level 18. Consumes 1 Soul.
 475-1 Strike Back Reflects damage caused by a melee attack skill back to your enemy. Consumes MP while active. Consumes 1 Soul.
 476-1 Dark Strike Summon soul power for a lethal strike. Consumes 1 Soul. A sword, blunt, or ancient sword weapon must be equipped to use this skill. Over-hit is possible. Power 90.
 477-1 Dark Smash Summon power for a lethal strike. Consumes 1 Soul. An ancient sword weapon has to be equipped to use this skill. Over-hit is possible. Power 615.
t479-1 Hard March Increases own speed. Consumes 1 Soul. MP continually decreases.
t480-1 Dark Blade Grants the ability to do dark damage. Consumes 1 Soul.
t481-1 Dark Armor Increases resistance to dark attacks. Consumes 1 Soul.
 484-1 Rush Charge an enemy.  An ancient sword or short sword must be equipped to use this skill. Consumes 1 Soul.
 485-1 Disarm Disarms a target. Weapons cannot be re-equipped while the effect lasts. Consumes 1 Soul.
*487-1 Penetrate Shot Releases a powerful bolt at a distant enemy. Consumes 1 Soul. Over-hit is possible. An equipped crossbow is required to use this skill. Power 179.
b490-1 Fast Shot Temporarily increases your crossbow attack speed. Consumes 1 Soul. Effect 1.
m492-1 Spread Wing Use your wing to attack hostile enemies behind you. Consumes 1 Soul. Over-hit is possible. Power 722.
 494-1 Shoulder Charge Attack with a powerful charge, ramming an enemy with your shoulder. Instantly puts the enemy into shock. Consumes 1 Soul. An equipped ancient sword weapon is required to use this skill.
 495-1 Blade Rush Charges forward with sword brandished. Causes all enemies in your path to bleed. Consumes 1 Soul.  An equipped ancient sword weapon is required to use this skill. Effect 6.
 497-1 Crushing Pain Deals a powerful attack to the enemy. Consumes 1 Soul. An equipped ancient sword weapon is required to use this skill. Shield defense is ignored. Over-hit is possible. Power 4558.
 498-1 Contagion Exacerbates a bleeding wound with additional attacks. Consumes 1 Soul. An equipped ancient sword weapon is required to use this skill. Shield defense is ignored. Over-hit is possible. Power 5342.
 500-1 True Berserker Increases P. Atk., Atk. Spd., and Accuracy while decreasing P. Def. and Evasion. Consumes 1 Soul. MP continually decreases.
 501-1 Violent Temper Temporarily reduces the enemy's P. Def and casting speed. Consumes 1 Soul.
 503-1 Scorn Provokes enemies in front of you. Consumes 1 Soul. Power 1630.
6s
m505-1 Shining Edge A flashing attack at your enemy's vital organs. Consumes 2 soul. An equipped rapier is required to use this skill. Power 1853. 507-1 Twin Shot Launches 2 bolts in rapid succession. Consumes 1 Soul. Critical hit is possible. An equipped crossbow is required to use this skill. Overhit is possible. Power 984.
m506-1 Checkmate Causes damage to those marked by darkness. Consumes 2 Souls. An equipped rapier is required to use this skill. Shield defense is ignored. Critical Hit is possible. Power 2388. 511-1 Temptation Quietly lures an enemy. Consumes 1 Soul.
 513-1 Create Dark Seed Transform a soul into a seed of darkness. Consumes 1 Soul.
*514-1 Fire Trap Summon a trap that damages a single target. Consumes 2 soul.
 522-1 Real Target Temporarily decreases resistance to bow/crossbow attacks. Consumes 1 Soul. Effect 1.
 524-1 Cure Dark Seed Eliminates the seed of darkness. Consumes 1 Soul.
d627-1 Soul Shock Fires a close-range shot that causes your target to panic. An equipped bow or crossbow is required to use this skill. Overhit available. Consumes 1 Soul. Power 344.
 628-1 Warp Teleports you to the battlefront. Consumes 1 Soul.
*1431-1 Fallen Arrow Release an arrow infused with darkness. Consumes 1 Soul. Power 13.
1432-1 Increase Power Temporarily increase your P Atk. Consumes 1 Soul. Effect 1.
*1433-1 Abyssal Blaze Disperses a materialized soul. Consumes 1 Soul. Power 24.
*1434-1 Dark Explosion Detonates a soul to damage nearby enemies. Consumes 1 Soul. Power 16.
d1435-1 Death Mark Stigmatize target with darkness. Consumes 1 Soul. Effect 1.
*1436-1 Soul of Pain Unleash a soul to attack an enemy. Has a chance to remove the enemy's target. Consumes 1 Soul. Power 50.
d1437-1 Dark Flame Unleash a soul to frighten enemies in front of you. Consumes 3 Souls. Power 42.
*1438-1 Annihilation Circle Flaming hail attack, useful against multiple enemies. Consumes 3 soul. Power 82.
b1442-1 Protection from Darkness Temporarily increase your target's resistance to dark attacks. Consumes 2 Souls. Effect 1.
b1443-1 Dark Weapon Temporarily bestow a dark elemental. Consumes 2 Souls. This can be used on any party member.
b1444-1 Pride of Kamael Enhance Kamael abilities. Increases P. Atk, M. Atk, and Mortal Blow chances when a Kamael-only weapon is used. Consumes 3 Souls. Usable only on Kamael party members.
d1445-1 Surrender to the Unholy Instantly decrease the enemy's resistance to dark attacks and increase their resistance to holy attacks. Consumes 2 Souls. Enchant Time: Skill duration is increased. Effect 3.
d1446-1 Shadow Bind Grab the enemy's shadow. Consumes 1 Soul.
d1447-1 Voice Bind Seal the enemy's voice to keep them from using magic. Consumes 1 Soul.
d1448-1 Blink Teleports you backwards while stunning and damaging nearby enemies. Consumes 3 Souls.
1449-1 Transfer Soul Transfer a soul to the target. Only possible when the target is a Kamael. Consumes 1 Soul.
1487-1 Restoration Continually recover HP. Consumes 1 Soul.
]=]--
      if (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Soul Breaker")
      and (LineageII.PlayerNotTransformed())
      then
        --504-1 Triple Thrust Makes three quick stabs. Consumes 1 Soul. An equipped rapier is required to use this skill.
        if TargetDistance <= 350 then
          if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Rapier") then
            if (GetAbnormalLevel(5446) > 0) then
              if ((G_NextSkillTime[504] == nil) or (G_Time >= G_NextSkillTime[504]))
              and (LineageII.PlayerMP() > GetSkillMP(504)) then
                UseSkill(504)
                G_NextSkillTime[504] = G_Time + 8 -- Try every 8 seconds
                G_NextCastTime = G_Time + 2/(LineageII.PlayerMagicCastingSpeed()/333)
                --PrintTextToChatWindow("UseSkill('Triple Thrust')")
                return true
              end
            end
          end
        end
        --Double Thrust Makes two quick stabs. Consumes 1 Soul. An equipped rapier is required to use this skill.
        if (TargetDistance <= 350) then
          if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Rapier") then
            if (GetAbnormalLevel(5446) > 0) then
              if ((G_NextSkillTime[478] == nil) or (G_Time >= G_NextSkillTime[478]))
              and (LineageII.PlayerMP() > GetSkillMP(478)) then
                UseSkill(478)
                G_NextSkillTime[478] = G_Time + 8 -- Try every 8 seconds
                G_NextCastTime = G_Time + 2/(LineageII.PlayerMagicCastingSpeed()/333)
                --PrintTextToChatWindow("UseSkill('Double Thrust')")
                return true
              end
            end
          end
        end
        --468-1 Fallen Attack Deal a powerful strike to the enemy. An equipped sword, rapier or blunt weapon is required to use this skill. Over-hit is possible.
        if (TargetDistance <= 350) then
          if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Rapier") then
              if ((G_NextSkillTime[468] == nil) or (G_Time >= G_NextSkillTime[468]))
              and (LineageII.PlayerMP() > GetSkillMP(468)) then
                UseSkill(468)
                G_NextSkillTime[468] = G_Time + 8 -- Try every 8 seconds
                G_NextCastTime = G_Time + 2/(LineageII.PlayerMagicCastingSpeed()/333)
                --PrintTextToChatWindow("UseSkill('Double Thrust')")
                return true
              end
          end
        end
      end
      --
      if ((ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Orc Shaman") 
      or  (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Warcryer") 
      or  (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Doomcryer"))
      and (LineageII.PlayerNotTransformed())
      then
        if (LineageII.PlayerLevel() >= 20) then
          if (TargetDistance <= 400+50) then
            if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt") then
              if ((G_NextSkillTime[100] == nil) or (G_Time >= G_NextSkillTime[100]))
              and (LineageII.PlayerMP() > GetSkillMP(100)) then
                UseSkill(100)
                G_NextSkillTime[100] = G_Time + 13 -- Try every 13 seconds
                G_NextCastTime = G_Time + 1.08
                --PrintTextToChatWindow("UseSkill('Stun Attack')")
                return true
              end
            end
          end
        end
        --
        if (LineageII.PlayerLevel() >= 40) then
          if (TargetDistance <= 400+50) then
            if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt") then
              if ((G_NextSkillTime[260] == nil) or (G_Time >= G_NextSkillTime[260]))
              and (LineageII.PlayerMP() > GetSkillMP(260)) then
                UseSkill(260)
                G_NextSkillTime[260] = G_Time + 13 -- Try every 13 seconds
                G_NextCastTime = G_Time + 1.08
                --PrintTextToChatWindow("UseSkill('Hammer Crush')")
                return true
              end
            end
          end
        end
      end
      --
      --if (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Bishop")
      --then
      --  PrintTextToChatWindow("Bishop")
      --  return true
      --end
      if (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Paladin")
      and (LineageII.PlayerNotTransformed())
      then
        if (G_AttackingSkillsOn) 
        then
         -- If shield equipped
            if ((G_NextSkillTime[92] == nil) or (G_Time >= G_NextSkillTime[92]))
            and (LineageII.PlayerMP() > GetSkillMP(92)) then
              UseSkill(92)
              G_NextSkillTime[92] = G_Time + 12
              --PrintTextToChatWindow("UseSkill('Shield Stun')")
              return true
            end
          -- Undead Monsters
            if (G_AttackAtribute == "Holy") then
            if ((G_NextSkillTime[49] == nil) or (G_Time >= G_NextSkillTime[49]))
            and (LineageII.PlayerMP() > GetSkillMP(49)) then
              UseSkill(49)
              G_NextSkillTime[49] = G_Time + 4
              --PrintTextToChatWindow("UseSkill('Holy Strike')")
              return true
            end
            end
        end
        if (G_AttackingSkillsOn) 
        and (LineageII.PlayerHP() < LineageII.PlayerMaxHP()) 
        then
          if (math.random(20) == 1) then
            if ((G_NextSkillTime[70] == nil) or (G_Time >= G_NextSkillTime[70])) then
              UseSkill(70)
              G_NextSkillTime[70] = G_Time + 15
              --PrintTextToChatWindow("UseSkill('Drain Health')")
              return true
            end
          end
          if (math.random(20) == 1) then
            if ((G_NextSkillTime[45] == nil) or (G_Time >= G_NextSkillTime[45]))
            and (LineageII.PlayerMP() > GetSkillMP(45)) then
              UseSkill(45)
              G_NextSkillTime[45] = G_Time + 10
              --PrintTextToChatWindow("UseSkill('Divine Heal')")
              return true
            end
          end
        end
        if TargetDistance < 350.0 then
          if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt")
          --or (G_EquipedRHandItem.Name == "Demonic Sword Zariche")
          then
            if (G_AttackingSkillsOn) 
            --and (CUIDATA_TARGET.GetTargetHP() > 500) 
            then
              if ((G_NextSkillTime[3] == nil) or (G_Time >= G_NextSkillTime[3]))
              and (LineageII.PlayerMP() > GetSkillMP(3)) then
                UseSkill(3)
                G_NextSkillTime[3] = G_Time + 13
                --PrintTextToChatWindow("UseSkill('Power Strike')")
                return true
              end
            end
          end
          if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Sword")
          then
            if (G_AttackingSkillsOn)
            --and (CUIDATA_TARGET.GetTargetHP() > 500)
            --and (G_EquipedRHandItem.Name ~= "Blood Sword Akamanah") 
            then
              if ((G_NextSkillTime[3] == nil) or (G_Time >= G_NextSkillTime[3]))
              and (LineageII.PlayerMP() > GetSkillMP(3)) then
                UseSkill(3)
                G_NextSkillTime[3] = G_Time + 13
                --PrintTextToChatWindow("UseSkill('Power Strike')")
                return true
              end
            end
          end        
          if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Dagger") then
            if ((G_NextSkillTime[16] == nil) or (G_Time >= G_NextSkillTime[16]))
            and (LineageII.PlayerMP() > GetSkillMP(16)) then
              UseSkill(16)
              G_NextSkillTime[16] = G_Time + 11
              --PrintTextToChatWindow("UseSkill('Mortal Blow')")
              return true
            end
          end
        end        
      end
      --
      if ((ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Destroyer")
      or  (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Titan"))
      and (LineageII.PlayerNotTransformed())
      then
        if (G_AttackingSkillsOn) 
        then
          -- Any Weapon
          -- ----------
          if ((G_NextSkillTime[121] == nil) or (G_Time >= G_NextSkillTime[121]))
          and (LineageII.PlayerMP() > GetSkillMP(121))
          --and ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) < .67)  
          --and ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) < .80)  
          then
            UseSkill(121)
            G_NextSkillTime[121] = G_Time + 3
            --PrintTextToChatWindow("UseSkill('Battle Roar')")
            return true
          end
          --if ((G_NextSkillTime[287] == nil) or (G_Time >= G_NextSkillTime[287]))
          --and (LineageII.PlayerMP() > GetSkillMP(287)) then
          --  UseSkill(287)
          --  G_NextSkillTime[287] = G_Time + 900
          --  --PrintTextToChatWindow("UseSkill('Lionheart')")
          --  return true
          --end
          if ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) <= .30) then
            if ((G_NextSkillTime[139] == nil) or (G_Time >= G_NextSkillTime[139]))
            and (LineageII.PlayerMP() > GetSkillMP(139)) then
              UseSkill(139)
              G_NextSkillTime[139] = G_Time + 600
              --PrintTextToChatWindow("UseSkill('Guts')")
              return true
            end
            --if ((G_NextSkillTime[420] == nil) or (G_Time >= G_NextSkillTime[420]))
            --and (LineageII.PlayerMP() > GetSkillMP(420)) then
            --  UseSkill(420)
            --  G_NextSkillTime[420] = G_Time + 600
            --  --PrintTextToChatWindow("UseSkill('Zealot')")
            --  return true
            --end
          end
          --if ((G_NextSkillTime[423] == nil) or (G_Time >= G_NextSkillTime[423]))
          --and (LineageII.PlayerMP() > GetSkillMP(423)) then
          --  UseSkill(423)
          --  G_NextSkillTime[423] = G_Time + 6
          --  --PrintTextToChatWindow("UseSkill('Infernal Form')")
          --  return true
          --end
          --
        end
        if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          if (G_AttackingSkillsOn) 
          then
          if ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) <= .30) then
            if ((G_NextSkillTime[176] == nil) or (G_Time >= G_NextSkillTime[176]))
            and (LineageII.PlayerMP() > GetSkillMP(176)) then
              UseSkill(176)
              G_NextSkillTime[176] = G_Time + 600
              --PrintTextToChatWindow("UseSkill('Frenzy')")
              return true
            end
          end
          if ((G_NextSkillTime[94] == nil) or (G_Time >= G_NextSkillTime[94]))
          and (LineageII.PlayerMP() > GetSkillMP(94)) then
            UseSkill(94)
            G_NextSkillTime[94] = G_Time + 3
            --PrintTextToChatWindow("UseSkill('Rage')")
            return true
          end
          end
        end
        if TargetDistance < 350.0 then
          if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
            if (G_AttackingSkillsOn) 
            then
            if ((G_NextSkillTime[36] == nil) or (G_Time >= G_NextSkillTime[36]))
            and (LineageII.PlayerMP() > GetSkillMP(36)) then
              UseSkill(36)
              G_NextSkillTime[36] = G_Time + 17 -- Try every 17 seconds
              G_NextCastTime = G_Time + 1.067/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Whirlwind')")
              return true
            end
            if ((G_NextSkillTime[245] == nil) or (G_Time >= G_NextSkillTime[245]))
            and (LineageII.PlayerMP() > GetSkillMP(245)) then
              UseSkill(245)
              G_NextSkillTime[245] = G_Time + 17 -- Try every 17 seconds
              G_NextCastTime = G_Time + 1.08/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Wild Sweep')")
              return true
            end
            --if ((G_NextSkillTime[320] == nil) or (G_Time >= G_NextSkillTime[320]))
            --and (LineageII.PlayerMP() > GetSkillMP(320)) then
            --  UseSkill(320)
            --  G_NextSkillTime[320] = G_Time + 120 -- Try every 120 seconds
            --  G_NextCastTime = G_Time + 1.08/(LineageII.PlayerMagicCastingSpeed()/333)
            --  --PrintTextToChatWindow("UseSkill('Wrath')")
            --  return true
            --end
            if ((G_NextSkillTime[347] == nil) or (G_Time >= G_NextSkillTime[347]))
            and (LineageII.PlayerMP() > GetSkillMP(347)) then
              UseSkill(347)
              G_NextSkillTime[347] = G_Time + 30 -- Try every 30 seconds
              G_NextCastTime = G_Time + 1.8/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Earthquake')")
              return true
            end
            end
          end
        end
        if TargetDistance < 350.0 then
          -- G_EquipedRHandItem.SlotBitType == 1638	-- Double handed
          -- G_EquipedRHandItem.SlotBitType == 128	-- Single handed
          if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Sword") 
          --or (G_EquipedRHandItem.WeaponType == 0)
          --or  (G_EquipedRHandItem.Name == "Blood Sword Akamanah")
          then
            if (G_AttackingSkillsOn) 
            then
            if (G_EquipedRHandItem.SlotBitType == 16384) then 	-- Double handed
              if ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) <= .30) then
                if ((G_NextSkillTime[176] == nil) or (G_Time >= G_NextSkillTime[176]))
                and (LineageII.PlayerMP() > GetSkillMP(176)) then
                  UseSkill(176)
                  G_NextSkillTime[176] = G_Time + 600
                  --PrintTextToChatWindow("UseSkill('Frenzy')")
                  return true
                end
              end
              if ((G_NextSkillTime[94] == nil) or (G_Time >= G_NextSkillTime[94]))
              and (LineageII.PlayerMP() > GetSkillMP(94)) then
                UseSkill(94)
                G_NextSkillTime[94] = G_Time + 3
                --PrintTextToChatWindow("UseSkill('Rage')")
                return true
              end
              end
            end
            if (G_AttackingSkillsOn)
            --and (CUIDATA_TARGET.GetTargetHP() > 500)
            --and (G_EquipedRHandItem.Name ~= "Blood Sword Akamanah") 
            then
              if ((G_NextSkillTime[362] == nil) or (G_Time >= G_NextSkillTime[362]))
              and (LineageII.PlayerMP() > GetSkillMP(362)) then
                UseSkill(362)
                G_NextSkillTime[362] = G_Time + 15
                G_NextCastTime = G_Time + 1.08/(LineageII.PlayerMagicCastingSpeed()/333)
                --PrintTextToChatWindow("UseSkill('Armor Crush')")
                return true
              end
              if (G_EquipedRHandItem.SlotBitType == 16384) then 	-- Double handed
                if ((G_NextSkillTime[315] == nil) or (G_Time >= G_NextSkillTime[315]))
                and (LineageII.PlayerMP() > GetSkillMP(315)) then
                  UseSkill(315)
                  G_NextSkillTime[315] = G_Time + 26
                  --PrintTextToChatWindow("UseSkill('Crush of Doom')")
                  return true
                end
              end
              if ((G_NextSkillTime[190] == nil) or (G_Time >= G_NextSkillTime[190]))
              and (LineageII.PlayerMP() > GetSkillMP(190)) then
                UseSkill(190)
                G_NextSkillTime[190] = G_Time + 13
                --PrintTextToChatWindow("UseSkill('Fatal Strike')")
                return true
              end
              if ((G_NextSkillTime[255] == nil) or (G_Time >= G_NextSkillTime[255]))
              and (LineageII.PlayerMP() > GetSkillMP(255)) then
                UseSkill(255)
                G_NextSkillTime[255] = G_Time + 13
                --PrintTextToChatWindow("UseSkill('Power Smash')")
                return true
              end
              if ((G_NextSkillTime[3] == nil) or (G_Time >= G_NextSkillTime[3]))
              and (LineageII.PlayerMP() > GetSkillMP(3)) then
                UseSkill(3)
                G_NextSkillTime[3] = G_Time + 13
                --PrintTextToChatWindow("UseSkill('Power Strike')")
                return true
              end
            end
          end
          if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Blunt")
          --or (G_EquipedRHandItem.Name == "Demonic Sword Zariche")
          then
            if ((LineageII.PlayerHP() / LineageII.PlayerMaxHP()) <= .30) then
              if ((G_NextSkillTime[176] == nil) or (G_Time >= G_NextSkillTime[176]))
              and (LineageII.PlayerMP() > GetSkillMP(176)) then
                UseSkill(176)
                G_NextSkillTime[176] = G_Time + 600
                --PrintTextToChatWindow("UseSkill('Frenzy')")
                return true
              end
            end
            if ((G_NextSkillTime[94] == nil) or (G_Time >= G_NextSkillTime[94]))
            and (LineageII.PlayerMP() > GetSkillMP(94)) then
              UseSkill(94)
              G_NextSkillTime[94] = G_Time + 3
              --PrintTextToChatWindow("UseSkill('Rage')")
              return true
            end
            if (G_AttackingSkillsOn) 
            --and (CUIDATA_TARGET.GetTargetHP() > 500) 
            then
              if ((G_NextSkillTime[362] == nil) or (G_Time >= G_NextSkillTime[362]))
              and (LineageII.PlayerMP() > GetSkillMP(362)) then
                UseSkill(362)
                G_NextSkillTime[362] = G_Time + 15
                G_NextCastTime = G_Time + 1.08/(LineageII.PlayerMagicCastingSpeed()/333)
                --PrintTextToChatWindow("UseSkill('Armor Crush')")
                return true
              end
              if (G_EquipedRHandItem.SlotBitType == 16384) then 	-- Double handed
                if ((G_NextSkillTime[315] == nil) or (G_Time >= G_NextSkillTime[315]))
                and (LineageII.PlayerMP() > GetSkillMP(315)) then
                  UseSkill(315)
                  G_NextSkillTime[315] = G_Time + 26
                  --PrintTextToChatWindow("UseSkill('Crush of Doom')")
                  return true
                end
              end
              if ((G_NextSkillTime[190] == nil) or (G_Time >= G_NextSkillTime[190]))
              and (LineageII.PlayerMP() > GetSkillMP(190)) then
                UseSkill(190)
                G_NextSkillTime[190] = G_Time + 13
                --PrintTextToChatWindow("UseSkill('Fatal Strike')")
                return true
              end
              if ((G_NextSkillTime[255] == nil) or (G_Time >= G_NextSkillTime[255]))
              and (LineageII.PlayerMP() > GetSkillMP(255)) then
                UseSkill(255)
                G_NextSkillTime[255] = G_Time + 13
                --PrintTextToChatWindow("UseSkill('Power Smash')")
                return true
              end
              if ((G_NextSkillTime[3] == nil) or (G_Time >= G_NextSkillTime[3]))
              and (LineageII.PlayerMP() > GetSkillMP(3)) then
                UseSkill(3)
                G_NextSkillTime[3] = G_Time + 13
                --PrintTextToChatWindow("UseSkill('Power Strike')")
                return true
              end
            end
          end
          --if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Dagger") then
          --end
          --if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Pole") then
          --end
          --if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Fist") then
          --end
          --if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Bow") then
          --end
          --if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Etc") then
          --end
          --if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) == "Double Blades") then
          --end
        end
      end

      if (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Necromancer")
      or (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Soultaker")
      then
        if (NecromancerCombatSkill(TargetDistance)) then 
          return true
        end
      end

      if (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Warlord")
      or (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Dreadnought")
      then
        if (DreadnoughtCombatSkill(TargetDistance)) then 
          return true
        end
      end

      if (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Bladedancer")
      or (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Spectral Dancer")
      then
        if (SpectralDancerCombatSkill(TargetDistance)) then 
          return true
        end
      end
 
      if (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Bounty Hunter")
      or (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Fortune Seeker")
      then
        if (BountyHunterCombatSkill(TargetDistance)) then 
          return true
        end
      end

      if (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Gladiator")
      or (ChatWnd.GetClassType(LineageII.PlayerActiveClassType()) == "Duelist")
      then
        if (DuelistCombatSkill(TargetDistance)) then 
          return true
        end
      end
 
  end
--PrintTextToChatWindow("No Combat Skill Available")
  DebugPrint('UseCombatSkill end')
  return false 
end

G_FollowTime = nil
--[=[
]=]--
function SalvationBowHeal()
  if (not PC) or (not PC.Pawn) then
    return false
  end

  if (G_Stunned) or (G_Petrified) then
     return false
  end

  if (G_EquipedRHandItem == nil or G_EquipedRHandItem.Name ~= "Salvation Bow") then
    return false
  end

  if (G_Time < G_NextCastTime) then
    return true
  end

  local TargetDistance = 9999.0
  if (PC.SelectedActor and PC.Pawn) then
    TargetDistance = math.sqrt((PC.SelectedActor.Location.X-PC.Pawn.Location.X)^2 + (PC.SelectedActor.Location.Y-PC.Pawn.Location.Y)^2 + (PC.SelectedActor.Location.Z-PC.Pawn.Location.Z)^2)
  end

  --if  (LineageII.PlayerName() == "Dwarf Name") and (CUIDATA_TARGET.GetTargetName() ~= "Orc Healer Name") and (GetVisiblePlayerPawn("Orc Healer Name") ~= nil) then 
  --  ChatWnd.ExecuteCommand("/target Orc Healer Name")
  --  G_NextRestTime = G_Time + 1.0 
  --end
  --if  (LineageII.PlayerName() == "Orc Healer Name") and (CUIDATA_TARGET.GetTargetName() ~= "Dwarf Name") and (GetVisiblePlayerPawn("Dwarf Name") ~= nil) then 
  --  ChatWnd.ExecuteCommand("/target Dwarf Name")
  --  G_NextRestTime = G_Time + 1.0 
  --end

  if  (LineageII.PlayerName() == "Dwarf Name") and (CUIDATA_TARGET.GetTargetName() ~= "Elf Blade Dancer Name") and (GetVisiblePlayerPawn("Elf Blade Dancer Name") ~= nil) then 
    ChatWnd.ExecuteCommand("/target Elf Blade Dancer Name")
    G_NextRestTime = G_Time + 1.0 
  end
  if  (LineageII.PlayerName() == "Elf Blade Dancer Name") and (CUIDATA_TARGET.GetTargetName() ~= "Dwarf Name") and (GetVisiblePlayerPawn("Dwarf Name") ~= nil) then 
    ChatWnd.ExecuteCommand("/target Dwarf Name")
    G_NextRestTime = G_Time + 1.0 
  end

  if  (LineageII.PlayerName() == "Human Nuker Name") and (CUIDATA_TARGET.GetTargetName() ~= "Bishop Name") and (GetVisiblePlayerPawn("Bishop Name") ~= nil) then 
    ChatWnd.ExecuteCommand("/target Bishop Name")
    G_NextRestTime = G_Time + 1.0 
  end
  if  (LineageII.PlayerName() == "Bishop Name") and (CUIDATA_TARGET.GetTargetName() ~= "Human Nuker Name") and (GetVisiblePlayerPawn("Human Nuker Name") ~= nil) then 
    ChatWnd.ExecuteCommand("/target Human Nuker Name")
    G_NextRestTime = G_Time + 1.0 
  end

  --if  (LineageII.PlayerName() == "Human Nuker Name") and (CUIDATA_TARGET.GetTargetName() ~= "Human Name") and (GetVisiblePlayerPawn("Human Name") ~= nil) then 
  --  ChatWnd.ExecuteCommand("/target Human Name")
  --  G_NextRestTime = G_Time + 1.0 
  --end
  --if  (LineageII.PlayerName() == "Human Name") and (CUIDATA_TARGET.GetTargetName() ~= "Human Nuker Name") and (GetVisiblePlayerPawn("Human Nuker Name") ~= nil) then 
  --  ChatWnd.ExecuteCommand("/target Human Nuker Name")
  --  G_NextRestTime = G_Time + 1.0 
  --end

  if  (LineageII.PlayerName() == "Dwarf Name") and (CUIDATA_TARGET.GetTargetName() ~= "Kamael Name") and (GetVisiblePlayerPawn("Kamael Name") ~= nil) then 
    ChatWnd.ExecuteCommand("/target Kamael Name")
    G_NextRestTime = G_Time + 1.0 
  end
  if  (LineageII.PlayerName() == "Kamael Name") and (CUIDATA_TARGET.GetTargetName() ~= "Dwarf Name") and (GetVisiblePlayerPawn("Dwarf Name") ~= nil) then 
    ChatWnd.ExecuteCommand("/target Dwarf Name")
    G_NextRestTime = G_Time + 1.0 
  end

  --if (PC.WaitType == 0) then -- 1 = Stand 0 = Sit
  --  if ((G_Time >= G_NextRestTime) or (G_NextRestTime == nil)) then
  --    PrintTextToChatWindow("Need to power-up Salvation Bow Heal partner member but sitting.")
  --    if (StandUp()) then
  --      G_NextRestTime = G_Time + 1.0
  --    end
  --    return true
  --  else
  --    return true
  --  end
  --end

  if  ((CUIDATA_TARGET.GetTargetName() == "Dwarf Name") 
  or   (CUIDATA_TARGET.GetTargetName() == "Orc Healer Name")
  or   (CUIDATA_TARGET.GetTargetName() == "Human Nuker Name")
  or   (CUIDATA_TARGET.GetTargetName() == "Human Name")
  or   (CUIDATA_TARGET.GetTargetName() == "Kamael Name")
  or   (CUIDATA_TARGET.GetTargetName() == "Dwarf Name"))
  and (G_EquipedRHandItem.Name == "Salvation Bow") 
  then
    if (GetPartyMemberHPDefecit(CUIDATA_TARGET.GetTargetName()) == nil or GetPartyMemberHPDefecit(CUIDATA_TARGET.GetTargetName()) > 0) then
      if (TargetDistance < 750+30) then
        if ((G_NextSkillTime[3260] == nil) or (G_Time >= G_NextSkillTime[3260]))
        and (LineageII.PlayerMP() > GetSkillMP(3260)) then
          if (UseSkill(3260)) then
            G_NextSkillTime[3260] = G_Time + 15 * G_PhysicalSkillConstant
            G_NextCastTime = G_Time + 4 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("UseSkill('Forgiveness')")
            return true
          end
        end
      end
    end
    --
    if (GetPartyMemberHPDefecit(CUIDATA_TARGET.GetTargetName()) == nil or GetPartyMemberHPDefecit(CUIDATA_TARGET.GetTargetName()) > 0) then
      if (TargetDistance < 750+30) then
        if ((G_NextSkillTime[3262] == nil) or (G_Time >= G_NextSkillTime[3262]))
        and (LineageII.PlayerMP() > GetSkillMP(3262)) then
          if (UseSkill(3262)) then
            G_NextSkillTime[3262] = G_Time + 15 * G_PhysicalSkillConstant
            G_NextCastTime = G_Time + 4 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("UseSkill('Pardon')")
            return true
          end
        end
      end
    end
    --
    if (GetPartyMemberMPDefecit(CUIDATA_TARGET.GetTargetName()) == nil or GetPartyMemberMPDefecit(CUIDATA_TARGET.GetTargetName()) > 0) then
      if (TargetDistance < 750+30) then
        if ((G_NextSkillTime[3261] == nil) or (G_Time >= G_NextSkillTime[3261]))
        and (LineageII.PlayerMP() > GetSkillMP(3261)) then
          if (UseSkill2(3261)) then
            G_NextSkillTime[3261] = G_Time + 15 * G_PhysicalSkillConstant
            G_NextCastTime = G_Time + 4 * G_PhysicalSkillConstant
            --PrintTextToChatWindow("UseSkill('Happiness')")
            return true
          end
        end
      end
    end
  end

  if (CUIDATA_TARGET.GetTargetName() ~= "nil") then
    if ((G_FollowTime == nil) or (G_Time >= G_FollowTime)) then
      local Command = ""
      Command = string.format("/target %s", CUIDATA_TARGET.GetTargetName())
      ChatWnd.ExecuteCommand(Command) 
      PrintTextToChatWindow(Command)
      G_FollowTime = G_Time + 5
    end
  end

  return false
end


--[=[
]=]--
function GetVisiblePlayerPawn(Name)
  if (PC.Pawn ~= nil) then
    Target = Engine.FindFirstAActor(CPawn)
    while (Target) do
      if (#Target ~= #PC.Pawn) then
        if (Target.NpcClassID == 0) then
          if (PC.LineOfSightTo(Target)) then
            Text = CUIDATA_USER.GetUserName(Target.CreatureID)
            if (Text == nil) then
              Text = "None"
            end
            if (Name == Text) then
              return Target
            end
          end
        end
      end
      Target = Engine.FindNextAActor(Target, CPawn)
    end
  end
  return nil
end


--[=[
m_arrID[9]
m_PartyStatus[9]
m_PlayerName[9]
m_ClassIcon[9]
m_LeaderIcon[9]
m_StatusIconBuff[9]
m_StatusIconDeBuff[9]
m_BarCP[9]
m_BarHP[9]
m_BarMP[9]

m_arrPetID[9]
m_arrPetIDOpen[9]
m_petButton[9]
m_petButtonTrash[9]
m_PetPartyStatus[9]
m_PetStatusIconBuff[9]
m_PetStatusIconDeBuff[9]
m_PetClassIcon[9]
m_PetBarHP[9]
m_PetBarMP[9]
]=]--
function GetMaxPartyHPDefecit()
  local i = PARTYWND.m_CurCount
  local MaxValue = 0
  local Value = 0
  local HPDefecit = 0

  while (i >= 0) do
    MaxValue,Value = PARTYWND.m_BarHP[i].GetValue(MaxValue,Value)
    if ((MaxValue - Value) > HPDefecit) then
      HPDefecit = MaxValue - Value
    end
    i = i - 1
  end 

  -- P E T
  i = PARTYWND.m_CurCount
  while (i >= 0) do
    if (PARTYWND.m_arrPetID[i] ~= 0) then
      MaxValue,Value = PARTYWND.m_PetBarHP[i].GetValue(MaxValue,Value)
      if ((MaxValue - Value) > HPDefecit) then
        HPDefecit = MaxValue - Value
      end
    end
    i = i - 1
  end 

  if (PARTYWND.m_CurCount == 0) then
    HPDefecit = 151
  end

  return HPDefecit
end


--[=[
]=]--
function GetPartyMemberMPDefecit(Name)
  local i = PARTYWND.m_CurCount
  local MaxValue = 0
  local Value = 0
  local MPDefecit = nil

  while (i >= 0) do
    MaxValue,Value = PARTYWND.m_BarMP[i].GetValue(MaxValue,Value)
    local PlayerName = ""
    PlayerName = PARTYWND.m_PlayerName[i].GetName(PlayerName)

    if (Name == PlayerName) then
       MPDefecit = MaxValue - Value
    end
    i = i - 1
  end 

  if (PARTYWND.m_CurCount == 0) then
    MPDefecit = 223
  end

  --if (MPDefecit == nil) then
  --  MPDefecit = 0
  --end 
  return MPDefecit
end


--[=[
]=]--
function GetPartyMemberHPDefecit(Name)
  local i = PARTYWND.m_CurCount
  local MaxValue = 0
  local Value = 0
  local HPDefecit = nil

  while (i >= 0) do
    MaxValue,Value = PARTYWND.m_BarHP[i].GetValue(MaxValue,Value)
    local PlayerName = ""
    PlayerName = PARTYWND.m_PlayerName[i].GetName(PlayerName)

    if (Name == PlayerName) then
       HPDefecit = MaxValue - Value
    end
    i = i - 1
  end

  if (PARTYWND.m_CurCount == 0) then
    HPDefecit = 151
  end

  --if (HPDefecit == nil) then
  --  HPDefecit = 0
  --end 
  return HPDefecit
end


--[=[
print(GetPartyMemberHPDefecit('Dwarf Name'))
print(GetMaxPartyHPDefecit())
]=]--
function Heal()
  if (not PC) or (not PC.Pawn) then
    return false
  end
  --
  if (not G_Heal) then
    return false
  end
  if (not G_NormalHeal) and (not G_GroupHeal) and (not G_BattleHeal) then
    return false
  end
  --
  if (not LineageII.PlayerNotTransformed()) then
    return false
  end
  --
  if (G_Time < G_NextCastTime) then
    return true
  end

  local TargetHPDefecit = 0
  local TargetMPDefecit = 0
  local TargetName = CUIDATA_TARGET.GetTargetName()
  if (TargetName ~= nil) then
    if (CUIDATA_TARGET.GetTargetMaxHP() > 0) then
      TargetHPDefecit = CUIDATA_TARGET.GetTargetMaxHP() - CUIDATA_TARGET.GetTargetHP()
      TargetMPDefecit = CUIDATA_TARGET.GetTargetMaxMP() - CUIDATA_TARGET.GetTargetMP()
    else
      TargetHPDefecit = GetPartyMemberHPDefecit(TargetName)
      TargetMPDefecit = GetPartyMemberMPDefecit(TargetName)
    end
  end
  if (TargetHPDefecit == nil) then
    TargetHPDefecit = 0
  end
  if (TargetMPDefecit == nil) then
    TargetMPDefecit = 0
  end

  local MaxPartyHPDefecit = GetMaxPartyHPDefecit()
  if (MaxPartyHPDefecit < (LineageII.PlayerMaxHP() - LineageII.PlayerHP())) then
    MaxPartyHPDefecit = LineageII.PlayerMaxHP() - LineageII.PlayerHP()
  end

  if (TargetHPDefecit == 0) and (TargetMPDefecit == 0) and (MaxPartyHPDefecit == 0) then
    return false
  end

  local TargetDistance = 9999.0
  if (PC.SelectedActor and PC.Pawn) then
    TargetDistance = math.sqrt((PC.SelectedActor.Location.X-PC.Pawn.Location.X)^2 + (PC.SelectedActor.Location.Y-PC.Pawn.Location.Y)^2 + (PC.SelectedActor.Location.Z-PC.Pawn.Location.Z)^2)
  end

  --if (PC.WaitType == 0) then -- 1 = Stand 0 = Sit
  --  if (MaxPartyHPDefecit > 150) then
  --    if ((G_Time >= G_NextRestTime) or (G_NextRestTime == nil)) then
  --      PrintTextToChatWindow("Need to heal party member but sitting.")
  --      if (StandUp()) then
  --        G_NextRestTime = G_Time + 1.0
  --      end
  --      return true
  --    else
  --      return true
  --    end
  --  else
  --    return false
  --  end
  --end

  --if (MobsWithinRange(PC.SelectedActor, 350) > 0) then
  --  return false
  --end

  --if (TargetMPDefecit ~= nil) then
    if (TargetMPDefecit > 84) then
      if (TargetDistance < 400+30) then
        if (GetSkill(1013) ~= nil) then
          if ((G_NextSkillTime[1013] == nil) or (G_Time >= G_NextSkillTime[1013]))
          and (LineageII.PlayerMP() > GetSkillMP(1013)) then
            if (UseSkill(1013)) then
              G_NextSkillTime[1013] = G_Time + 12/(LineageII.PlayerMagicCastingSpeed()/333)
              G_NextCastTime = G_Time + 6/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Recharge')")
              return true
            end
          end
        end
      end
    end
  --end
  --
  if (G_NormalHeal == true) then
    if (TargetHPDefecit > 500) then
      if (TargetDistance <= 1100+50) then
        if (ItemCount(3031) >= 1) then -- 3031 Spirit Ore
        if (GetSkill(1401) ~= nil) then
          if ((G_NextSkillTime[1401] == nil) or (G_Time >= G_NextSkillTime[1401]))
          and (LineageII.PlayerMP() > GetSkillMP(1401)) then
            if (UseSkill(1401)) then
              G_NextSkillTime[1401] = G_Time + 10/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 10 seconds
              G_NextCastTime = G_Time + 5/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Major Heal')")
              return true
            end
          end
        end
        end
      end
    end
    --
    if (TargetHPDefecit > 200) then
      if (TargetDistance <= 1100+50) then
        if (GetSkill(1217) ~= nil) then
          if ((G_NextSkillTime[1217] == nil) or (G_Time >= G_NextSkillTime[1217]))
          and (LineageII.PlayerMP() > GetSkillMP(1217)) then
            if (UseSkill(1217)) then
              G_NextSkillTime[1217] = G_Time + 10/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 10 seconds
              G_NextCastTime = G_Time + 5/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Greater Heal')")
              return true
            end
          end
        end
      end
    end
    --
    if (TargetHPDefecit > 150) then
      if (TargetDistance <= 1100+50) then
        if (GetSkill(1011) ~= nil) then
          if ((G_NextSkillTime[1011] == nil) or (G_Time >= G_NextSkillTime[1011]))
          and (LineageII.PlayerMP() > GetSkillMP(1011)) then
          --and (LineageII.PlayerMP() > GetSkillMP(1013)) then
            if (UseSkill(1011)) then
              G_NextSkillTime[1011] = G_Time + 10/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 10 seconds
              G_NextCastTime = G_Time + 5/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Heal')")
              return true
            end
          end
        end
      end
    end
  end
  --
  if (G_BattleHeal == true) then
    if (TargetHPDefecit > 500) then
      if (TargetDistance <= 1100+50) then
        if (GetSkill(1218) ~= nil) then
          if ((G_NextSkillTime[1218] == nil) or (G_Time >= G_NextSkillTime[1218]))
          and (LineageII.PlayerMP() > GetSkillMP(1218)) then
            if (UseSkill(1218)) then
              G_NextSkillTime[1218] = G_Time + 3/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 3 seconds
              G_NextCastTime = G_Time + 2/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Greater Battle Heal')")
              return true
            end
          end
        end
      end
    end
    --
    if (TargetHPDefecit > 200) then
      if (TargetDistance <= 1100+50) then
        if (GetSkill(1015) ~= nil) then
          if ((G_NextSkillTime[1015] == nil) or (G_Time >= G_NextSkillTime[1015]))
          and (LineageII.PlayerMP() > GetSkillMP(1015)) then
            if (UseSkill(1015)) then
              G_NextSkillTime[1015] = G_Time + 3/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 3 seconds
              G_NextCastTime = G_Time + 2/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Battle Heal')")
              return true
            end
          end
        end
      end
    end
  end
  --
  if (G_GroupHeal == true) then
    if (MaxPartyHPDefecit > 1000) then
      if (TargetDistance <= 2000+50) then
        if (GetSkill(1271) ~= nil) then
        if ((LineageII.PlayerMP()/LineageII.PlayerMaxMP()) < .25) then
          if ((G_NextSkillTime[1271] == nil) or (G_Time >= G_NextSkillTime[1271]))
          and (LineageII.PlayerMP() > GetSkillMP(1271)) then
            if (UseSkill(1271)) then
              G_NextSkillTime[1271] = G_Time + 3600/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 3600 seconds
              G_NextCastTime = G_Time + 7/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Benediction')")
              return true
            end
          end
        end
        end
      end
    end
    --
    if (MaxPartyHPDefecit > 1000) then
      if (TargetDistance <= 1100+50) then
        if (GetSkill(1258) ~= nil) then
          if ((G_NextSkillTime[1258] == nil) or (G_Time >= G_NextSkillTime[1258]))
          and (LineageII.PlayerMP() > GetSkillMP(1258)) then
            if (UseSkill(1258)) then
              G_NextSkillTime[1258] = G_Time + 120/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 120 seconds
              G_NextCastTime = G_Time + 8/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Restore Life')")
              return true
            end
          end
        end
      end
    end
    --
    if (MaxPartyHPDefecit > 1000) then
      if (TargetDistance <= 1000+50) then
        if (GetSkill(1335) ~= nil) then
          if ((G_NextSkillTime[1335] == nil) or (G_Time >= G_NextSkillTime[1335]))
          and (LineageII.PlayerMP() > GetSkillMP(1335)) then
            if (UseSkill(1335)) then
              G_NextSkillTime[1335] = G_Time + 120/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 120 seconds
              G_NextCastTime = G_Time + 5/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Balance Life')")
              return true
            end
          end
        end
      end
    end
    --
    if (MaxPartyHPDefecit > 500) then
      if (TargetDistance <= 1000+50) then
        if (ItemCount(3031) >= 4) then -- 3031 Spirit Ore
        if (GetSkill(1402) ~= nil) then
          if ((G_NextSkillTime[1402] == nil) or (G_Time >= G_NextSkillTime[1402]))
          and (LineageII.PlayerMP() > GetSkillMP(1402)) then
            if (UseSkill(1402)) then
              G_NextSkillTime[1402] = G_Time + 28/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 28 seconds
              G_NextCastTime = G_Time + 7/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Major Group Heal')")
              return true
            end
          end
        end
        end
      end
    end
    --
    if (MaxPartyHPDefecit > 500) then
      if (TargetDistance <= 1000+50) then
        if (GetSkill(1219) ~= nil) then
          if ((G_NextSkillTime[1219] == nil) or (G_Time >= G_NextSkillTime[1219]))
          and (LineageII.PlayerMP() > GetSkillMP(1219)) then
            if (UseSkill(1219)) then
              G_NextSkillTime[1219] = G_Time + 25/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 25 seconds
              G_NextCastTime = G_Time + 7/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Greater Group Heal')")
              return true
            end
          end
        end
      end
    end
    --
    if (MaxPartyHPDefecit > 150) then
      if (TargetDistance <= 1000+50) then
        if (GetSkill(1027) ~= nil) then
          if ((G_NextSkillTime[1027] == nil) or (G_Time >= G_NextSkillTime[1027]))
          and (LineageII.PlayerMP() > GetSkillMP(1027)) then
            if (UseSkill(1027)) then
              G_NextSkillTime[1027] = G_Time + 25/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 25 seconds
              G_NextCastTime = G_Time + 7/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Group Heal')")
              return true
            end
          end
        end
      end
    end
  end
  --
  if (G_NormalHeal == true) then
    if (MaxPartyHPDefecit > 500) then
      if (TargetDistance <= 1000+30) then
        if (GetSkill(1229) ~= nil) then
          if ((G_NextSkillTime[1229] == nil) or (G_Time >= G_NextSkillTime[1229]))
          and (LineageII.PlayerMP() > GetSkillMP(1229)) then
            if (UseSkill(1229)) then
              G_NextSkillTime[1229] = G_Time + 20/(LineageII.PlayerMagicCastingSpeed()/333) -- Try every 20 seconds
              G_NextCastTime = G_Time + 7/(LineageII.PlayerMagicCastingSpeed()/333)
              --PrintTextToChatWindow("UseSkill('Chant of Life')")
              return true
            end
          end
        end
      end
    end
  end
  --
  return false
end


--[=[
0 = Me
print(GetPlayerPartyIndex("Dwarf Name"))
print(GetPlayerPartyIndex("Human Nuker Name"))
print(GetPlayerPartyIndex("?"))
]=]--
function GetPlayerPartyIndex(Name)
  if (LineageII.PlayerName() == Name) then
    return 0
  end
  local i = PARTYWND.m_CurCount
  if (i > 0) then
    while (i >= 0) do
      local PlayerName = ""
      PlayerName = PARTYWND.m_PlayerName[i].GetName(PlayerName)
      if (PlayerName == Name) then
        return i+1
      end
      i = i - 1
    end
  else
    if (Name == "Human Nuker Name") and (LineageII.PlayerName() == "Bishop Name") then
      return 1
    end
  end
  return nil
end

--[=[
print(TargettedBuff())
print(CUIDATA_TARGET.GetTargetName())

set head off
set pagesize 0
set linesize 132
select distinct
  '    -- '||chr(10)
||'    if (GetSkill('||to_char(skl.Skill_ID)||') ~= nil) then'||chr(10)
||'      if ((G_NextSkillTime['||to_char(skl.Skill_ID)||'+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime['||to_char(skl.Skill_ID)||'+10000*TargettedBuffIndex]))'||chr(10)
||'      and (LineageII.PlayerMP() > GetSkillMP('||to_char(skl.Skill_ID)||')) then'||chr(10)
||'        if (UseSkill('||to_char(skl.Skill_ID)||')) then'||chr(10)
||'          G_NextSkillTime['||to_char(skl.Skill_ID)||'+10000*TargettedBuffIndex] = G_Time + '||to_char(ABNORMAL_TIME)||' - 60'||chr(10)
||'          G_NextCastTime = G_Time + GetSkillCastTime('||to_char(skl.Skill_ID)||')/(LineageII.PlayerMagicCastingSpeed()/333)'||chr(10)
||'          --PrintTextToChatWindow("UseSkill('''||skl.SKILL_DESCRIPTIVE_NAME||''')")'||chr(10)
||'          return true'||chr(10)
||'        end'||chr(10)
||'      end'||chr(10)
||'    end'||chr(10)
, SKILL_HIT_TIME , SKILL_COOL_TIME, ABNORMAL_TIME, SKILL_HIT_CANCEL_TIME
,skl.CAST_RANGE,skl.EFFECTIVE_RANGE,skl.AFFECT_RANGE,skl.FAN_RANGE, skl.IS_MAGIC, skt.min_level, skl.operate_type, skl.is_magic
from   lineageII_Skill skl, 
(select skt.skill_id, skt.name, min(min_level) min_level, min(skill_level) skill_level
from   skill_trees skt 
--where  class_id in (15, 16,97)
--where  class_id in (42, 43, 112)
group by skt.skill_id, skt.name
order by min_level) skt 
where skt.skill_id = skl.skill_id
and   (skl.SKILL_DESCRIPTIVE_NAME like '%Prayer')
and ABNORMAL_TIME > 60
and   skl.GAME_LEVEL = skt.skill_level
--and   skl.operate_type in ('A1','A2','A3') -- P T
and   skl.operate_type not in ('P','T')
order by skt.min_level
/
]=]--
function TargettedBuff()
  if (not PC) or (not PC.Pawn) then
    return false
  end

  if (not G_TargettedBuff) then
    return false
  end

  if (G_Time < G_NextCastTime) then
    return false
  end

  if (CUIDATA_TARGET.GetTargetName() == nil) then
    return false
  end

  local TargettedBuffIndex = GetPlayerPartyIndex(CUIDATA_TARGET.GetTargetName())
  if (TargettedBuffIndex == nil) then
    return false
  end

  local TargetDistance = 9999.0
  if (PC.SelectedActor and PC.Pawn) then
    TargetDistance = math.sqrt((PC.SelectedActor.Location.X-PC.Pawn.Location.X)^2 + (PC.SelectedActor.Location.Y-PC.Pawn.Location.Y)^2 + (PC.SelectedActor.Location.Z-PC.Pawn.Location.Z)^2)
  end
  --if (TargetDistance > 400+30) then
  --  return false
  --end

  --{{p_hit;{all};4;diff};
  -- {p_avoid;{all};4;diff};
  -- {p_attack_speed;{all};20;per};
  -- {p_vampiric_attack;5};
  -- {p_critical_rate_position_bonus;back;20;per};
  -- {p_critical_damage_position;back;20;per};
  -- {p_resist_abnormal_by_category;slot_debuff;-10;per}}
    --
    if (GetSkill(1357) ~= nil) then
      if ((G_NextSkillTime[1357+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1357+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1357)) then
        if (UseSkill(1357)) then
          G_NextSkillTime[1357+10000*TargettedBuffIndex] = G_Time + 300 - 20
          G_NextCastTime = G_Time + GetSkillCastTime(1357)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Prophecy of Wind')")
          return true
        end
      end
    end

    --
    if (GetSkill(1311) ~= nil) then
      if ((G_NextSkillTime[1311+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1311+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1311)) then
        if (UseSkill(1311)) then
          G_NextSkillTime[1311+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1311)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Body of Avatar')")
          return true
        end
      end
    end
    --
    if (GetSkill(1307) ~= nil) then
      if ((G_NextSkillTime[1307+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1307+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1307)) then
        if (UseSkill(1307)) then
          G_NextSkillTime[1307+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1307)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Prayer')")
          return true
        end
      end
    end
    --
    if (GetSkill(1044) ~= nil) then
      if ((G_NextSkillTime[1044+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1044+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1044)) then
        if (UseSkill(1044)) then
          G_NextSkillTime[1044+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1044)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Regeneration')")
          return true
        end
      end
    end
    --
    if (GetSkill(1040) ~= nil) then
      if ((G_NextSkillTime[1040+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1040+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1040)) then
        if (UseSkill(1040)) then
          G_NextSkillTime[1040+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1040)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Shield')")
          return true
        end
      end
    end
    --
    if (G_MeleeBuffs) then
    if (GetSkill(1068) ~= nil) then
      if ((G_NextSkillTime[1068+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1068+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1068)) then
        if (UseSkill(1068)) then
          G_NextSkillTime[1068+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1068)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Might')")
          return true
        end
      end
    end
    end
    --
    if (GetSkill(1268) ~= nil) then
      if ((G_NextSkillTime[1268+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1268+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1268)) then
        if (UseSkill(1268)) then
          G_NextSkillTime[1268+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1268)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Vampiric Rage')")
          return true
        end
      end
    end
    --
    if (G_MeleeBuffs) then
    if (GetSkill(1242) ~= nil) then
      if ((G_NextSkillTime[1242+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1242+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1242)) then
        if (UseSkill(1242)) then
          G_NextSkillTime[1242+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1242)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Death Whisper')")
          return true
        end
      end
    end
    end
    --
    if (G_MagicBuffs) then
    if (GetSkill(1059) ~= nil) then
      if ((G_NextSkillTime[1059+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1059+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1059)) then
        if (UseSkill(1059)) then
          G_NextSkillTime[1059+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1059)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Empower')")
          return true
        end
      end
    end
    end
    --
    if (G_MagicBuffs) then
    if (GetSkill(1303) ~= nil) then
      if ((G_NextSkillTime[1303+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1303+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1303)) then
        if (UseSkill(1303)) then
          G_NextSkillTime[1303+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1303)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Wild Magic')")
          return true
        end
      end
    end
    end
    --
    if (GetSkill(1354) ~= nil) then
      if ((G_NextSkillTime[1354+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1354+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1354)) then
        if (UseSkill(1354)) then
          G_NextSkillTime[1354+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1354)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Arcane Protection')")
          return true
        end
      end
    end
    --
    if (G_MeleeBuffs) then
    if (GetSkill(1077) ~= nil) then
      if ((G_NextSkillTime[1077+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1077+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1077)) then
        if (UseSkill(1077)) then
          G_NextSkillTime[1077+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1077)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Focus')")
          return true
        end
      end
    end
    end
    --
    if (GetSkill(1035) ~= nil) then
      if ((G_NextSkillTime[1035+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1035+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1035)) then
        if (UseSkill(1035)) then
          G_NextSkillTime[1035+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1035)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Mental Shield')")
          return true
        end
      end
    end
    --
    if (G_MeleeBuffs) then
    if (GetSkill(1240) ~= nil) then
      if ((G_NextSkillTime[1240+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1240+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1240)) then
        if (UseSkill(1240)) then
          G_NextSkillTime[1240+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1240)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Guidance')")
          return true
        end
      end
    end
    end
    --
    --if (G_MagicBuffs) then
    if (GetSkill(1078) ~= nil) then
      if ((G_NextSkillTime[1078+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1078+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1078)) then
        if (UseSkill(1078)) then
          G_NextSkillTime[1078+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1078)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Concentration')")
          return true
        end
      end
    end
    --end
    --
    if (GetSkill(1204) ~= nil) then
      if ((G_NextSkillTime[1204+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1204+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1204)) then
        if (UseSkill(1204)) then
          G_NextSkillTime[1204+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1204)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Wind Walk')")
          return true
        end
      end
    end
    --
    if (GetSkill(1353) ~= nil) then
      if ((G_NextSkillTime[1353+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1353+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1353)) then
        if (UseSkill(1353)) then
          G_NextSkillTime[1353+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1353)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Divine Protection')")
          return true
        end
      end
    end
    --
    if (G_AttackAtribute == "Holy") then
    if (GetSkill(1043) ~= nil) then
      if ((G_NextSkillTime[1043+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1043+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1043)) then
        if (UseSkill(1043)) then
          G_NextSkillTime[1043+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1043)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Holy Weapon')")
          return true
        end
      end
    end
    end
    --
    if (G_AttackAtribute == "Dark") then
    if (GetSkill(1392) ~= nil) then
      if ((G_NextSkillTime[1392+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1392+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1392)) then
        if (UseSkill(1392)) then
          G_NextSkillTime[1392+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1392)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Holy Resistance')")
          return true
        end
      end
    end
    end
    --
    if (G_AttackAtribute == "Earth") then
    if (GetSkill(1189) ~= nil) then
      if ((G_NextSkillTime[1189+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1189+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1189)) then
        if (UseSkill(1189)) then
          G_NextSkillTime[1189+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(1189)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Resist Wind')")
          return true
        end
      end
    end
    end
    --
    --if (GetSkill(1073) ~= nil) then
    --  if ((G_NextSkillTime[1073+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1073+10000*TargettedBuffIndex]))
    --  and (LineageII.PlayerMP() > GetSkillMP(1073)) then
    --    if (UseSkill(1073)) then
    --      G_NextSkillTime[1073+10000*TargettedBuffIndex] = G_Time + 1200 - 60
    --      G_NextCastTime = G_Time + GetSkillCastTime(1073)/(LineageII.PlayerMagicCastingSpeed()/333)
    --      --PrintTextToChatWindow("UseSkill('Kiss of Eva')")
    --      return true
    --    end
    --  end
    --end

  return false
end

--[=[
]=]--
function SwordMuseBuffs()
  if (not PC) or (not PC.Pawn) then
    return false
  end

  if (not G_TargettedBuff) then
    return false
  end

  if (G_Time < G_NextCastTime) then
    return false
  end

  if (G_Stunned) or (G_Petrified) then
    return false
  end

  local TargettedBuffIndex = 0

    --
    if (G_MeleeBuffs) then
    if (GetSkill(364) ~= nil) then
      if ((G_NextSkillTime[364+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[364+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(364)) then
        if (UseSkill(364)) then
          G_NextSkillTime[364+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(364)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Champion')")
          return true
        end
      end
    end
    end
    --
    if (GetSkill(264) ~= nil) then
      if ((G_NextSkillTime[264+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[264+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(264)) then
        if (UseSkill(264)) then
          G_NextSkillTime[264+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(264)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Earth')")
          return true
        end
      end
    end
    --
    if (G_AttackAtribute == "Water") then
    if (GetSkill(306) ~= nil) then
      if ((G_NextSkillTime[306+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[306+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(306)) then
        if (UseSkill(306)) then
          G_NextSkillTime[306+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(306)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Flame Guard')")
          return true
        end
      end
    end
    end
    --
    if (G_MeleeBuffs) then
    if (GetSkill(269) ~= nil) then
      if ((G_NextSkillTime[269+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[269+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(269)) then
        if (UseSkill(269)) then
          G_NextSkillTime[269+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(269)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Hunter')")
          return true
        end
      end
    end
    end
    --
    if (G_AttackAtribute == "Holy") then
    if (GetSkill(270) ~= nil) then
      if ((G_NextSkillTime[270+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[270+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(270)) then
        if (UseSkill(270)) then
          G_NextSkillTime[270+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(270)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Invocation')")
          return true
        end
      end
    end
    end
    --
    if (GetSkill(265) ~= nil) then
      if ((G_NextSkillTime[265+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[265+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(265)) then
        if (UseSkill(265)) then
          G_NextSkillTime[265+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(265)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Life')")
          return true
        end
      end
    end
    --
    if (GetSkill(363) ~= nil) then
      if ((G_NextSkillTime[363+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[363+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(363)) then
        if (UseSkill(363)) then
          G_NextSkillTime[363+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(363)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Meditation')")
          return true
        end
      end
    end
    --
    if (GetSkill(349) ~= nil) then
      if ((G_NextSkillTime[349+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[349+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(349)) then
        if (UseSkill(349)) then
          G_NextSkillTime[349+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(349)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Renewal')")
          return true
        end
      end
    end
    --
    if (G_AttackAtribute == "Earth") then
    if (GetSkill(308) ~= nil) then
      if ((G_NextSkillTime[308+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[308+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(308)) then
        if (UseSkill(308)) then
          G_NextSkillTime[308+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(308)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Storm Guard')")
          return true
        end
      end
    end
    end
    --
    if (GetSkill(305) ~= nil) then
      if ((G_NextSkillTime[305+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[305+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(305)) then
        if (UseSkill(305)) then
          G_NextSkillTime[305+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(305)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Vengeance')")
          return true
        end
      end
    end
    --
    if (GetSkill(304) ~= nil) then
      if ((G_NextSkillTime[304+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[304+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(304)) then
        if (UseSkill(304)) then
          G_NextSkillTime[304+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(304)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Vitality')")
          return true
        end
      end
    end
    --
    if (GetSkill(267) ~= nil) then
      if ((G_NextSkillTime[267+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[267+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(267)) then
        if (UseSkill(267)) then
          G_NextSkillTime[267+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(267)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Warding')")
          return true
        end
      end
    end
    --
    if (G_MeleeBuffs) then
    if (GetSkill(266) ~= nil) then
      if ((G_NextSkillTime[266+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[266+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(266)) then
        if (UseSkill(266)) then
          G_NextSkillTime[266+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(266)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Water')")
          return true
        end
      end
    end
    end
    --
    if (GetSkill(268) ~= nil) then
      if ((G_NextSkillTime[268+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[268+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(268)) then
        if (UseSkill(268)) then
          G_NextSkillTime[268+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(268)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Song of Wind')")
          return true
        end
      end
    end
end

--[=[
]=]--
function SpectralDancerBuffs()
  if (not PC) or (not PC.Pawn) then
    return false
  end

  if (not G_TargettedBuff) then
    return false
  end

  if (G_Time < G_NextCastTime) then
    return false
  end

  if (InventoryWnd.GetWeaponTypeString(G_EquipedRHandItem.WeaponType) ~= "Double Blades") then
    return false
  end

  if (G_Stunned) or (G_Petrified) then
    return false
  end

  local TargettedBuffIndex = 0

    if (G_MeleeBuffs) then
    if (GetSkill(271) ~= nil) then
      if ((G_NextSkillTime[271+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[271+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(271)) then
        if (UseSkill(271)) then
          G_NextSkillTime[271+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(271)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Dance of Warrior')")
          return true
        end
      end
    end
    end
    --
    if (G_MeleeBuffs) then
    if (GetSkill(272) ~= nil) then
      if ((G_NextSkillTime[272+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[272+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(272)) then
        if (UseSkill(272)) then
          G_NextSkillTime[272+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(272)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Dance of Inspiration')")
          return true
        end
      end
    end
    end
    --
    if (G_MagicBuffs) then
    if (GetSkill(273) ~= nil) then
      if ((G_NextSkillTime[273+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[273+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(273)) then
        if (UseSkill(273)) then
          G_NextSkillTime[273+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(273)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Dance of Mystic')")
          return true
        end
      end
    end
    end
    --
    if (G_MeleeBuffs) then
    if (GetSkill(274) ~= nil) then
      if ((G_NextSkillTime[274+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[274+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(274)) then
        if (UseSkill(274)) then
          G_NextSkillTime[274+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(274)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Fire Dance')")
          return true
        end
      end
    end
    end
    --
    if (GetSkill(275) ~= nil) then
      if ((G_NextSkillTime[275+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[275+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(275)) then
        if (UseSkill(275)) then
          G_NextSkillTime[275+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(275)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Dance of Fury')")
          return true
        end
      end
    end
    --
    if (G_MagicBuffs) then
    if (GetSkill(276) ~= nil) then
      if ((G_NextSkillTime[276+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[276+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(276)) then
        if (UseSkill(276)) then
          G_NextSkillTime[276+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(276)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Dance of Concentration')")
          return true
        end
      end
    end
    end
    if (G_AttackAtribute == "Holy") then
    if (GetSkill(277) ~= nil) then
      if ((G_NextSkillTime[277+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[277+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(277)) then
        if (UseSkill(277)) then
          G_NextSkillTime[277+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(277)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Dance of Light')")
          return true
        end
      end
    end
    end
    if (G_AttackAtribute == "Fire") then
    if (GetSkill(307) ~= nil) then
      if ((G_NextSkillTime[307+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[307+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(307)) then
        if (UseSkill(307)) then
          G_NextSkillTime[307+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(307)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Dance of Aqua Guard')")
          return true
        end
      end
    end
    end
    if (G_AttackAtribute == "Wind") then
    if (GetSkill(309) ~= nil) then
      if ((G_NextSkillTime[309+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[309+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(309)) then
        if (UseSkill(309)) then
          G_NextSkillTime[309+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(309)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Dance of Earth Guard')")
          return true
        end
      end
    end
    end
    --
    if (GetSkill(310) ~= nil) then
      if ((G_NextSkillTime[310+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[310+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(310)) then
        if (UseSkill(310)) then
          G_NextSkillTime[310+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(310)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Dance of Vampire')")
          return true
        end
      end
    end
    --
    --if (GetSkill(311) ~= nil) then
    --  if ((G_NextSkillTime[311+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[311+10000*TargettedBuffIndex]))
    --  and (LineageII.PlayerMP() > GetSkillMP(311)) then
    --    if (UseSkill(311)) then
    --      G_NextSkillTime[311+10000*TargettedBuffIndex] = G_Time + 1200 - 60
    --      G_NextCastTime = G_Time + GetSkillCastTime(311)/(LineageII.PlayerMagicCastingSpeed()/333)
    --      --PrintTextToChatWindow("UseSkill('Dance of Protection')")
    --      return true
    --    end
    --  end
    --end
    --
    if (G_MagicBuffs) then
    if (GetSkill(365) ~= nil) then
      if ((G_NextSkillTime[365+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[365+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(365)) then
        if (UseSkill(365)) then
          G_NextSkillTime[365+10000*TargettedBuffIndex] = G_Time + 1200 - 60
          G_NextCastTime = G_Time + GetSkillCastTime(365)/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Dance of Siren')")
          return true
        end
      end
    end
    end
    --
    --if (GetSkill(366) ~= nil) then
    --  if ((G_NextSkillTime[366+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[366+10000*TargettedBuffIndex]))
    --  and (LineageII.PlayerMP() > GetSkillMP(366)) then
    --    if (UseSkill(366)) then
    --      G_NextSkillTime[366+10000*TargettedBuffIndex] = G_Time + 1200 - 60
    --      G_NextCastTime = G_Time + GetSkillCastTime(366)/(LineageII.PlayerMagicCastingSpeed()/333)
    --      --PrintTextToChatWindow("UseSkill('Shadow Dance')")
    --      return true
    --    end
    --  end
    --end
    --
    --if (GetSkill(367) ~= nil) then
    --  if ((G_NextSkillTime[367+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[367+10000*TargettedBuffIndex]))
    --  and (LineageII.PlayerMP() > GetSkillMP(367)) then
    --    if (UseSkill(367)) then
    --      G_NextSkillTime[367+10000*TargettedBuffIndex] = G_Time + 30 - 60
    --      G_NextCastTime = G_Time + GetSkillCastTime(367)/(LineageII.PlayerMagicCastingSpeed()/333)
    --      --PrintTextToChatWindow("UseSkill('Dance of Medusa')")
    --      return true
    --    end
    --  end
    --end
end


--[=[
]=]--
function PartyBuff()
  if (not PC) or (not PC.Pawn) then
    return false
  end

  if (not G_TargettedBuff) then
    return false
  end

  if (G_Time < G_NextCastTime) then
    return false
  end

  if (G_Stunned) or (G_Petrified) then
    return false
  end

  local TargettedBuffIndex = 0

    --
    --if (G_MagicBuffs) then
    if (GetSkill(1002) ~= nil) then
      if ((G_NextSkillTime[1002+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1002+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1002)) then
        if (UseSkill(1002)) then
          G_NextSkillTime[1002+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Flame Chant')")
          return true
        end
      end
    end
    --end
    if (GetSkill(1006) ~= nil) then
      if ((G_NextSkillTime[1006+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1006+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1006)) then
        if (UseSkill(1006)) then
          G_NextSkillTime[1006+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Fire')")
          return true
        end
      end
    end
    if (GetSkill(1009) ~= nil) then
      if ((G_NextSkillTime[1009+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1009+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1009)) then
        if (UseSkill(1009)) then
          G_NextSkillTime[1009+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Shielding')")
          return true
        end
      end
    end
    if (G_MeleeBuffs) then
    if (GetSkill(1007) ~= nil) then
      if ((G_NextSkillTime[1007+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1007+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1007)) then
        if (UseSkill(1007)) then
          G_NextSkillTime[1007+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Battle')")
          return true
        end
      end
    end
    end
    if (G_MeleeBuffs) then
    if (GetSkill(1252) ~= nil) then
      if ((G_NextSkillTime[1252+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1252+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1252)) then
        if (UseSkill(1252)) then
          G_NextSkillTime[1252+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Evasion')")
          return true
        end
      end
    end
    end
    if (G_MeleeBuffs) then
    if (GetSkill(1253) ~= nil) then
      if ((G_NextSkillTime[1253+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1253+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1253)) then
        if (UseSkill(1253)) then
          G_NextSkillTime[1253+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Rage')")
          return true
        end
      end
    end
    end
    if (G_MeleeBuffs) then
    if (GetSkill(1310) ~= nil) then
      if ((G_NextSkillTime[1310+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1310+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1310)) then
        if (UseSkill(1310)) then
          G_NextSkillTime[1310+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Vampire')")
          return true
        end
      end
    end
    end
    if (G_MeleeBuffs) then
    if (GetSkill(1251) ~= nil) then
      if ((G_NextSkillTime[1251+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1251+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1251)) then
        if (UseSkill(1251)) then
          G_NextSkillTime[1251+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Fury')")
          return true
        end
      end
    end
    end
    if (G_MeleeBuffs) then
    if (GetSkill(1308) ~= nil) then
      if ((G_NextSkillTime[1308+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1308+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1308)) then
        if (UseSkill(1308)) then
          G_NextSkillTime[1308+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Predator')")
          return true
        end
      end
    end
    end
    if (G_MeleeBuffs) then
    if (GetSkill(1309) ~= nil) then
      if ((G_NextSkillTime[1309+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1309+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1309)) then
        if (UseSkill(1309)) then
          G_NextSkillTime[1309+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Eagle')")
          return true
        end
      end
    end
    end
    if (G_MeleeBuffs) then
    if (ItemCount(3031) >= 12) then -- 3031 Spirit Ore
    if (GetSkill(1390) ~= nil) then
      if ((G_NextSkillTime[1390+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1390+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1390)) then
        if (UseSkill(1390)) then
          G_NextSkillTime[1390+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('War Chant')")
          return true
        end
      end
    end
    end
    end
    if (GetSkill(1284) ~= nil) then
      if ((G_NextSkillTime[1284+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1284+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1284)) then
        if (UseSkill(1284)) then
          G_NextSkillTime[1284+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Revenge')")
          return true
        end
      end
    end
    if (GetSkill(1362) ~= nil) then
      if ((G_NextSkillTime[1362+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1362+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1362)) then
        if (UseSkill(1362)) then
          G_NextSkillTime[1362+10000*TargettedBuffIndex] = G_Time + 1200-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Spirit')")
          return true
        end
      end
    end
    if (GetSkill(1461) ~= nil) then
      if ((G_NextSkillTime[1461+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1461+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1461)) then
        if (UseSkill(1461)) then
          G_NextSkillTime[1461+10000*TargettedBuffIndex] = G_Time + 600-60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Protection')")
          return true
        end
      end
    end

  --{{p_max_hp;20;per};
  -- {i_hp_per_max;20};
  -- {p_hit;{all};4;diff};
  -- {p_physical_attack;{all};10;per};
  -- {p_physical_defence;{all};20;per};
  -- {p_attack_speed;{all};20;per};
  -- {p_critical_rate;20;per};
  -- {p_critical_damage;20;per};
  -- {p_magical_defence;{all};20;per};
  -- {p_magical_attack;{all};20;per};
  -- {p_magic_speed;{all};20;per};
  -- {p_speed;{all};-20;per};
  -- {p_resist_abnormal_by_category;slot_debuff;-20;per}}
    if (G_MeleeBuffs) then
    if (ItemCount(3031) >= 40) then -- 3031 Spirit Ore
    if (GetSkill(1363) ~= nil) then
      if ((G_NextSkillTime[1363+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1363+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1363)) then
        if (UseSkill(1363)) then
          --G_NextSkillTime[1363+10000*TargettedBuffIndex] = G_Time + 1200/(LineageII.PlayerMagicCastingSpeed()/333)
          G_NextSkillTime[1363+10000*TargettedBuffIndex] = G_Time + 12.5*60
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Chant of Victory')")
          return true
        end
      end
    end
    end
    end
    if (G_MagicBuffs) then
    if (ItemCount(3031) >= 40) then -- 3031 Spirit Ore
    if (GetSkill(1413) ~= nil) then
      if ((G_NextSkillTime[1413+10000*TargettedBuffIndex] == nil) or (G_Time >= G_NextSkillTime[1413+10000*TargettedBuffIndex]))
      and (LineageII.PlayerMP() > GetSkillMP(1413)) then
        if (UseSkill(1413)) then
          --G_NextSkillTime[1413+10000*TargettedBuffIndex] = G_Time + 1200/(LineageII.PlayerMagicCastingSpeed()/333)
          G_NextSkillTime[1413+10000*TargettedBuffIndex] = G_Time + 1200
          G_NextCastTime = G_Time + 2.5/(LineageII.PlayerMagicCastingSpeed()/333)
          --PrintTextToChatWindow("UseSkill('Magnus'' Chant')")
          return true
        end
      end
    end
    end
    end

  return false
end


--[=[
print((G_NextSkillTime[1363] - G_Time)/60)
print((1200/(LineageII.PlayerMagicCastingSpeed()/333))/60)
print((1200)/60)
]=]--


--[=[
]=]--
function MobsWithinRange(TargetPawn, Range)
  local Count = 0
  if (TargetPawn ~= nil) then
    local Target = Engine.FindFirstAActor(CPawn)
    while Target do
      if #Target ~= #TargetPawn and #Target ~= #PC.Pawn then
        if  (Engine.FNames[Target.Class.Name] ~= 'Mimic') 
        and (Engine.FNames[Target.Class.Name] ~= 'Gatekeeper Ziggurat') 
        and (Engine.FNames[Target.Class.Name] ~= 'Dimensional Gate Keeper') 
        then
          if (Target.NpcClassID ~= 0)
          and (Target.NpcClassID ~= 31121)
          and (Target.NpcClassID ~= 31497)
          and (Target.NpcClassID ~= 31115)
          and (Target.NpcClassID ~= 30511)
          and (Target.NpcClassID ~= 30104)
          and (Target.NpcClassID ~= 30103)
          and (Target.NpcClassID ~= 31807)
          and (Target.NpcClassID ~= 31805)
          then
            local Distance = math.sqrt((Target.Location.X-TargetPawn.Location.X)^2 + (Target.Location.Y-TargetPawn.Location.Y)^2 + (Target.Location.Z-TargetPawn.Location.Z)^2)
            if (Distance <= Range) then
              Count = Count + 1
            end
          end
        end
      end
      Target = Engine.FindNextAActor(Target, CPawn)
    end
  end
  return Count
end


--[=[
]=]--
function DragonBomber()
  if (not PC) or (not PC.Pawn) then
    return false
  end

  if (G_Time < G_NextCastTime) then
    return false
  end

  if (not GetAbnormal(583) and (G_NextSkillTime[583] ~= nil)) then
    if (G_Time > (G_NextSkillTime[583] - 90 + 3)) then
      G_NextSkillTime[583] = nil
    end
  end

  --583-1 Assimilation Blend in with enemies to avoid their notice.
  if (GetSkill(583) ~= nil) then
    if ((G_NextSkillTime[583] == nil) or (G_Time >= G_NextSkillTime[583]))
    and (LineageII.PlayerMP() > GetSkillMP(583)) then
      UseSkill(583)
      G_NextSkillTime[583] = G_Time + 90 -- Try every 60 seconds
      G_NextCastTime = G_Time + 1.8/(LineageII.PlayerMagicCastingSpeed()/333)
      --PrintTextToChatWindow("UseSkill('Assimilation')")
    end
  end
end