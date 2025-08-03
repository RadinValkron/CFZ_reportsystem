local Config = {
    APIEndpoints = {
        ClientIP = "https://api.bigdatacloud.net/data/client-ip",
        LicenseCheck = "https://api.CFZ-community.ir/check-license",
        SteamAPI = {
            Base = "http://api.steampowered.com/ISteamUser/GetPlayerSummaries/v0002/?key=",
            Key = "47CE79BA33A5CDDB339D0181287A2322",
            Param = "&steamids="
        }
    },
    ResourceName = "CFZ_ReportSystem",
    Messages = {
        LicenseCheck = {
            Step1 = "^5[CFZ-BOT] ^7- ^2Checking License ^7[^31^7/^2 2^7] ...",
            Step2 = "^5[CFZ-BOT] ^7- ^2Checking License ^7[^22^7/^2 2^7] ^0 ... ^0",
            Success = "^5[CFZ-BOT] ^7- ^2your license active ^0",
            Invalid = "Enter a valid license that the server does not turn off",
            ConnectionError = "^5[CFZ-BOT] -^8 Can Not Connect To server",
            MissingLicense = "^5[CFZ-BOT] - ^8 Enter license in config file ^0",
            IPError = "^5[CFZ-BOT] - ^8 Failed to get IP address try again ^0"
        },
        ResourceName = {
            Warning = "^5[CFZ-BOT] - ^8 Change the resource name to ",
            Suffix = " or it won't work! ^0"
        },
        Admin = {
            Offline = "Admin Is Offline",
            GiveCar = {
                Admin = "Admin gave you a car",
                Player = "You received a car from admin"
            },
            Revive = {
                Admin = "Admin revived you",
                Player = "You were revived by admin"
            },
            Teleport = {
                Admin = "Admin teleported to you",
                Player = "You were teleported by admin"
            }
        },
        Report = {
            Submit = "Report submitted successfully",
            Limit = "You have reached the report limit",
            Accept = {
                Admin = "Report accepted",
                User = "Your report has been accepted by an admin"
            },
            Close = "Report closed",
            Delete = "Report deleted",
            NotFound = "Report not found",
            Status = {
                Pending = "pending",
                Accepted = "accept",
                Closed = "close",
                NotFound = "notFound"
            }
        },
        Feedback = {
            Thanks = "Thanks for your feedback",
            XPAdded = "XP added to admin"
        },
        XP = {
            Add = {
                Admin = "You added %d XP to player %s",
                Player = "High Rank added %d XP to you"
            },
            Remove = {
                Admin = "You removed %d XP from player %s",
                Player = "High Rank removed %d XP from you"
            },
            Show = "Player (%s) XP: %d",
            Clean = {
                Admin = "All XP for the player have been reset",
                Player = "All your XP have been reset by High Rank"
            }
        },
        Notification = {
            NewMessage = {
                Admin = "New message in report",
                User = "New admin response in your report"
            }
        },
        Cleanup = "^5 [CFZ_Bot] ^2- Cleanup was successful ...  ^0"
    },
    Values = {
        True = true,
        False = false,
        Nil = nil,
        Zero = 0,
        One = 1,
        Two = 2,
        Five = 5,
        Thousand = 1000,
        ThreeThousand = 3000,
        FiveThousand = 5000,
        SteamHexLength = 16
    },
    Database = {
        Queries = {
            GetPlayerReports = "SELECT * FROM CFZ_report WHERE identifier = @identifier",
            InsertReport = "INSERT INTO CFZ_report (title, sub, identifier, status, chat) VALUES (@title, @sub, @identifier, @status, @chat)",
            GetAllReports = "SELECT * FROM CFZ_report ORDER BY ID DESC",
            GetAdminReports = "SELECT * FROM CFZ_report WHERE admin=@admin",
            GetReportById = "SELECT * FROM CFZ_report WHERE id=@id",
            UpdateReportStatus = "UPDATE CFZ_report SET status = @status, admin = @admin WHERE id=@id",
            DeleteReport = "DELETE FROM CFZ_report WHERE id = @id",
            CleanAllReports = "DELETE FROM CFZ_report",
            GetTopAdmins = "SELECT CFZ_admin_xp, %s AS name, %s AS perm FROM users WHERE %s > 0 ORDER BY CFZ_admin_xp DESC"
        },
        Parameters = {
            Identifier = "@identifier",
            Title = "@title",
            Sub = "@sub",
            Status = "@status",
            Chat = "@chat",
            Admin = "@admin",
            ID = "@id"
        }
    },
    Events = {
        GetAccess = "CFZ_ReportSystem:Getaccess",
        CreateReport = "CFZ_ReportSystem:CreateNewRepot",
        GetReportData = "CFZ_ReportSystem:GetDataReport",
        GetTopAdmins = "CFZ_ReportSystem:GetTopAdmin",
        GetAllReports = "CFZ_ReportSystem:GetAllreport",
        AcceptReport = "CFZ_ReportSystem:acceptReport",
        DeleteReport = "CFZ_ReportSystem:deleteReport",
        GetAdminReportData = "CFZ_ReportSystem:GetDataReportAdmin",
        CloseReport = "CFZ_ReportSystem:closeReport",
        Feedback = {
            Show = "CFZ_ReportSystem:feedBack",
            XP = "CFZ_ReportSystem:feedBackXP"
        },
        AdminActions = {
            GiveCar = "CFZ_ReportSystem:givecar",
            SpawnManager = "CFZ_ReportSystem:spwanManager",
            Revive = "CFZ_ReportSystem:revive",
            Teleport = {
                ToPlayer = "CFZ_ReportSystem:tptoplayer",
                General = "CFZ_ReportSystem:teleport"
            },
            Spectate = "CFZ_ReportSystem:spect"
        },
        Chat = {
            New = "CFZ_ReportSystem:newChat",
            UpdateUI = {
                Admin = "CFZ_ReportSystem:UpdateUIMessage",
                User = "CFZ_ReportSystem:UpdateUIMessage"
            }
        }
    },
    Misc = {
        DefaultImages = {
            Self = "./img/self.CFZ"
        },
        SteamPrefix = "steam:",
        EmptyString = "",
        LicenseKey = "XFU5K470R 15 4W350M3. KR3D17 70 XFU5K470R!"
    }
}

local clientIPAPI = Config.APIEndpoints.ClientIP

if Config_Shared.ESX_Version == Config.Values.One then
    ESX = Config.Values.Nil
    TriggerEvent(Config_Shared.ESX_EventShearedObject, function(obj)
        ESX = obj
    end)
else
    ESX = exports[Config.Database.Queries.GetPlayerReports]:getSharedObject()
end

-- ESX Callbacks
ESX.RegisterServerCallback(Config.Events.GetAccess, function(source, cb, requiredLevel)
    local player = ESX.GetPlayerFromId(source)
    
    if player then
        cb(player.permission_level >= tonumber(requiredLevel))
    else
        cb(Config.Values.False)
    end
end)

ESX.RegisterServerCallback(Config.Events.GetReportData, function(source, cb)
    if source then
        MySQL.Async.fetchAll(Config.Database.Queries.GetPlayerReports, {
            [Config.Database.Parameters.Identifier] = (GetPlayerIdentifiers(source))[Config.Values.One]
        }, function(result)
            if result[Config.Values.One] then
                if result[Config.Values.One].status == Config.Messages.Report.Status.Accepted then
                    local adminPlayer = ESX.GetPlayerFromIdentifier(result[Config.Values.One].admin)
                    local steamID = tonumber(result[Config.Values.One].admin:gsub(Config.Misc.SteamPrefix, Config.Misc.EmptyString), Config.Values.SteamHexLength)
                    local apiKey = Config.APIEndpoints.SteamAPI.Key
                    local apiUrl = Config.APIEndpoints.SteamAPI.Base .. apiKey .. Config.APIEndpoints.SteamAPI.Param .. steamID
                    
                    local adminName, adminRank
                    if adminPlayer then
                        adminName = adminPlayer.name or adminPlayer.getName()
                        adminRank = Config_Shared.Rank[adminPlayer.permission_level] or adminPlayer.getGroup()
                    else
                        adminName = Config.Messages.Admin.Offline
                        adminRank = Config.Messages.Admin.Offline
                    end
                    
                    local adminXP = GetAdminXPByIdentifier(result[Config.Values.One].admin)
                    local chatMessages = GetChatMessages(result[Config.Values.One].ID)
                    
                    PerformHttpRequest(apiUrl, function(status, response, headers)
                        if status ~= Config.Values.TwoHundred then
                            return cb({
                                r = Config.Values.True,
                                data = {
                                    AdminXP = adminXP,
                                    AdminName = adminName,
                                    AdminAvatar = Config.Misc.DefaultImages.Self,
                                    AdminRank = adminRank,
                                    chat = chatMessages,
                                    ID = result[Config.Values.One].ID
                                }
                            })
                        end
                        
                        local data = json.decode(response)
                        local playerData = data.response.players[Config.Values.One]
                        
                        if playerData then
                            cb({
                                r = Config.Values.True,
                                data = {
                                    AdminXP = adminXP,
                                    AdminName = adminName,
                                    AdminAvatar = playerData.avatarfull,
                                    AdminRank = adminRank,
                                    chat = chatMessages,
                                    ID = result[Config.Values.One].ID
                                }
                            })
                        else
                            cb({
                                r = Config.Values.True,
                                data = {
                                    AdminXP = adminXP,
                                    AdminName = adminName,
                                    AdminAvatar = Config.Misc.DefaultImages.Self,
                                    AdminRank = adminRank,
                                    chat = chatMessages,
                                    ID = result[Config.Values.One].ID
                                }
                            })
                        end
                    end)
                elseif result[Config.Values.One].status == Config.Messages.Report.Status.Pending then
                    cb({
                        r = Config.Values.False,
                        msg = Config.Messages.Report.Status.Pending
                    })
                else
                    cb({
                        r = Config.Values.False,
                        msg = Config.Messages.Report.Status.NotFound
                    })
                end
            else
                cb({
                    r = Config.Values.False,
                    msg = Config.Messages.Report.Status.NotFound
                })
            end
        end)
    end
end)

-- Event Handlers
RegisterNetEvent(Config.Events.CreateReport)
AddEventHandler(Config.Events.CreateReport, function(reportData)
    local source = source
    
    if source then
        MySQL.Async.fetchAll(Config.Database.Queries.GetPlayerReports, {
            [Config.Database.Parameters.Identifier] = (GetPlayerIdentifiers(source))[Config.Values.One]
        }, function(result)
            if #result >= Config.Values.One and result[Config.Values.One].status ~= Config.Messages.Report.Status.Closed then
                return SendNotif(source, lan.reportLimit)
            else
                local chatData = {
                    {
                        msgid = Config.Values.One,
                        user = "user",
                        text = reportData.info
                    }
                }
                local encodedChat = json.encode(chatData)
                
                MySQL.Async.execute(Config.Database.Queries.InsertReport, {
                    [Config.Database.Parameters.Title] = reportData.title,
                    [Config.Database.Parameters.Sub] = reportData.sub,
                    [Config.Database.Parameters.Identifier] = (GetPlayerIdentifiers(source))[Config.Values.One],
                    [Config.Database.Parameters.Status] = Config.Messages.Report.Status.Pending,
                    [Config.Database.Parameters.Chat] = encodedChat
                }, function(rowsChanged)
                    SendNotif(source, lan.submitReport)
                    UpdateAllReport()
                    SendNotifToAllAdmin()
                end)
            end
        end)
    end
end)

-- Admin Commands
RegisterCommand(Config_Server.CommandNameAddXP, function(source, args, rawCommand)
    serverAceess(source, Config_Shared.AdminXPAccess, function(hasAccess)
        if not hasAccess then return end
        
        if tonumber(args[Config.Values.One]) then
            if GetPlayerName(args[Config.Values.One]) then
                if tonumber(args[Config.Values.Two]) then
                    CFZ_ADD_ADMIN_XP(args[Config.Values.One], args[Config.Values.Two])
                    SendNotif(source, string.format(Config.Messages.XP.Add.Admin, args[Config.Values.Two], GetPlayerName(args[Config.Values.One])))
                    SendNotif(args[Config.Values.One], string.format(Config.Messages.XP.Add.Player, args[Config.Values.Two]))
                end
            else
                SendNotif(source, lan.notOnline)
            end
        end
    end)
end)

-- Database Ready
MySQL.ready(function()
    Wait(Config.Values.ThreeThousand)
    if Config_Server.afterRestartCleanAllReport then
        MySQL.Async.execute(Config.Database.Queries.CleanAllReports, {}, function()
            print(Config.Messages.Cleanup)
        end)
    end
end)