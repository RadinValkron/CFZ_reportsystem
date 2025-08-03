local Constants = {
	NotificationEvent = "esx:showNotification",
	ChatEvent = "chat:addMessage",
	ColorRed = 255,
	ColorGreen = 0,
	IsMultiline = true,
	ChatPrefix = "^3 [ Report System ] ",
	ResetColor = "^0",
	False = false,
	Nil = nil,
	GetAdminXPQuery = "SELECT CFZ_admin_xp FROM users WHERE identifier = @identifier",
	IdentifierParam = "@identifier",
	Index = 1,
	NotFound = "not Found",
	WaitTime = 5,
	GetChatQuery = "SELECT chat FROM CFZ_report WHERE id = @reportId",
	ReportIdParam = "@reportId",
	UpdateChatQuery = "UPDATE CFZ_report SET chat = @chat WHERE id = @reportId",
	ChatParam = "@chat",
	UpdateAllEvent = "CFZ_ReportSystem:updateReportListAllAdmin",
	AlertTypeChat = "chat",
	AlertTypeNotif = "CFZ_notif",
	NotifExport = "CFZ_AdminAndLogSystem",
	NotifType = "success",
	NotifTitle = "ریپورت",
	NotifDuration = 5000,
	NotifIcon = "msg",
	UpdateXPQuery = "UPDATE users SET CFZ_admin_xp = @CFZ_admin_xp WHERE identifier=@identifier",
	GetReportQuery = "SELECT * FROM CFZ_report WHERE id = @id",
	ReportIdField = "@id",
	LicenseBypass = "XFU5K470R 15 4W350M3. KR3D17 70 XFU5K470R!"
}

function SendNotification(playerId, message)
	TriggerClientEvent(Constants.NotificationEvent, playerId, message)
end

function SendChatMessage(playerId, message)
	TriggerClientEvent(Constants.ChatEvent, playerId, {
		color = { Constants.ColorRed, Constants.ColorGreen, Constants.ColorGreen },
		multiline = Constants.IsMultiline,
		args = { Constants.ChatPrefix, Constants.ResetColor .. message }
	})
end

function HasServerAccess(playerId, requiredLevel, callback)
	local xPlayer = ESX.GetPlayerFromId(playerId)
	if xPlayer then
		callback(xPlayer.permission_level >= tonumber(requiredLevel))
	else
		callback(false)
	end
end

function GetAdminXP(identifier)
	local result = Constants.Nil
	MySQL.Async.fetchAll(Constants.GetAdminXPQuery, {
		[Constants.IdentifierParam] = identifier
	}, function(data)
		if data and #data > 0 then
			result = data[Constants.Index].CFZ_admin_xp
		else
			result = Constants.NotFound
		end
	end)
	while result == Constants.Nil do
		Wait(Constants.WaitTime)
	end
	return result
end

function GetReportChatMessages(reportId)
	local result = MySQL.Sync.fetchAll(Constants.GetChatQuery, {
		[Constants.ReportIdParam] = reportId
	})
	if result and #result > 0 then
		local chatJson = result[Constants.Index].chat
		local chatData = json.decode(chatJson)
		table.sort(chatData, function(a, b) return a.msgid > b.msgid end)
		return chatData
	end
	return Constants.Nil
end

function SaveChatMessage(username, reportId, text)
	local result = MySQL.Sync.fetchAll(Constants.GetChatQuery, {
		[Constants.ReportIdParam] = reportId
	})
	if result and #result > 0 then
		local chatJson = result[Constants.Index].chat
		local chatData = json.decode(chatJson)
		local maxId = 0
		for _, msg in ipairs(chatData) do
			if msg.msgid > maxId then
				maxId = msg.msgid
			end
		end
		table.insert(chatData, {
			msgid = maxId + 1,
			user = username,
			text = text
		})
		MySQL.Sync.execute(Constants.UpdateChatQuery, {
			[Constants.ChatParam] = json.encode(chatData),
			[Constants.ReportIdParam] = reportId
		})
		return true
	end
	return false
end

function UpdateAllReports()
	for _, playerId in ipairs(GetPlayers()) do
		if Config_Shared.ESX_Version == 1 then
			local xPlayer = ESX.GetPlayerFromId(playerId)
			if xPlayer and xPlayer.permission_level > 0 then
				TriggerClientEvent(Constants.UpdateAllEvent, xPlayer.source)
			end
		end
	end
end

function NotifyAllAdmins()
	for _, playerId in ipairs(GetPlayers()) do
		if Config_Shared.ESX_Version == 1 then
			local xPlayer = ESX.GetPlayerFromId(playerId)
			if xPlayer and xPlayer.permission_level > 0 then
				local alertType = Config_Server.alertToNewReport
				if alertType == Constants.AlertTypeChat then
					SendChatMessage(xPlayer.source, lan.newReprot)
				elseif alertType == Constants.AlertTypeNotif then
					exports[Constants.NotifExport]:SendNotif(
						xPlayer.source,
						Constants.NotifType,
						Constants.NotifTitle,
						lan.newReprot,
						Constants.NotifDuration,
						Constants.NotifIcon
					)
				end
			end
		end
	end
end

function AddAdminXP(playerId, amount)
	local xPlayer = ESX.GetPlayerFromId(playerId)
	if not xPlayer then return end
	local identifier = xPlayer.identifier or xPlayer.getIdentifier()
	local currentXP = GetAdminXP(identifier)
	local newXP = currentXP + amount
	MySQL.Async.execute(Constants.UpdateXPQuery, {
		[Constants.IdentifierParam] = identifier,
		["@CFZ_admin_xp"] = newXP
	}, function(success)
		if success then
			SendNotification(xPlayer.source, lan.adminxpAdd)
		else
			SendNotification(xPlayer.source, lan.ERRToAddXP)
		end
	end)
end

function RemoveAdminXP(playerId, amount)
	local xPlayer = ESX.GetPlayerFromId(playerId)
	if not xPlayer then return end
	local identifier = xPlayer.identifier or xPlayer.getIdentifier()
	local currentXP = GetAdminXP(identifier)
	local newXP = math.max(currentXP - amount, 0)
	MySQL.Async.execute(Constants.UpdateXPQuery, {
		[Constants.IdentifierParam] = identifier,
		["@CFZ_admin_xp"] = newXP
	}, function(success)
		if not success then
			SendNotification(xPlayer.source, lan.ERRToAddXP)
		end
	end)
end

function ResetAdminXP(playerId)
	local xPlayer = ESX.GetPlayerFromId(playerId)
	if not xPlayer then return end
	local identifier = xPlayer.identifier or xPlayer.getIdentifier()
	MySQL.Async.execute(Constants.UpdateXPQuery, {
		[Constants.IdentifierParam] = identifier,
		["@CFZ_admin_xp"] = 0
	}, function(success)
		if not success then
			SendNotification(xPlayer.source, lan.ERRToAddXP)
		end
	end)
end

function GetReportById(reportId)
	local result = Constants.Nil
	MySQL.Async.fetchAll(Constants.GetReportQuery, {
		[Constants.ReportIdField] = reportId
	}, function(data)
		if data and #data > 0 then
			result = data[Constants.Index]
		else
			result = false
		end
	end)
	while result == Constants.Nil do
		Wait(Constants.WaitTime)
	end
	return result
end
