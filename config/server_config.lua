Config_Server = {}


Config_Server.license = "CFZ_PGg@TVt$SfZpnqkY1731157838586"

------------------------------XP Setting----------------------------------
Config_Server.ActiveFeedBack = true                  -- if True set XPFeedBack if flase set XpAfterClose
Config_Server.XPFeedBack = { 0, 10, 20, 30, 40, 50 } -- only 6 number
Config_Server.XpAfterClose = 0

------------------------------Base Setting----------------------------------
Config_Server.TriggerRevive = 'esx_ambulancejob:revive'
Config_Server.TriggerSpect = 'CFZ_AdminAndLogSystem:Specte:main'
Config_Server.NamePermInDB = 'permission_level'
Config_Server.PlayerNameInDB = 'playerName'
Config_Server.afterRestartCleanAllReport = true -- recommend -> true
------------------------------Alert Setting----------------------------------
Config_Server.alertToNewMessage = "chat"        -- chat , notif , CFZ_notif or ""
Config_Server.alertToNewReport = "chat"         -- chat , notif , CFZ_notif or ""
------------------------------Command----------------------------------
Config_Server.CommandNameAddXP = 'addxp'
Config_Server.CommandNameDelXP = 'delxp'
Config_Server.CommandNameCleanXP = 'cleanxp'
Config_Server.CommandNameShowXP = 'showxp'
