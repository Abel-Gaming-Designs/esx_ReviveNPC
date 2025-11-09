ESX = nil

-- ESX BASE --
Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Citizen.Wait(250)
	end
end)

-- SUGGESTIONS --
Citizen.CreateThread(function()
	while true do
		Citizen.Wait(0)
		TriggerEvent('chat:addSuggestion', Config.Command, 'Revive Ped (NPC)')
	end
end)

-- COMMANDS --
RegisterCommand(Config.Command, function(source, args)
	-- Get the ped --
	local nearestPed = ESX.Game.GetClosestPed()

	-- Check the distance --
	if #(GetEntityCoords(PlayerPedId()) - GetEntityCoords(nearestPed)) <= 3.0 then
		-- Trigger the event --
		TriggerServerEvent('esx_ReviveNPC:RevivePedServer', nearestPed)
	else
		ESX.ShowNotification("No ped nearby!", "error", 3000)
	end
end, false)

-- EVENTS --
RegisterNetEvent('esx_ReviveNPC:RevivePedClient')
AddEventHandler('esx_ReviveNPC:RevivePedClient', function(ped)
	-- Clear task
	ClearPedTasksImmediately(ped)

	-- Revive Ped
	ResurrectPed(ped)
	
	-- Get max health
	local maxHealth = GetEntityMaxHealth(ped)

	-- Set health
	SetEntityHealth(ped, maxHealth)

	-- Clear Task Again
	ClearPedTasks(ped)
	ClearPedSecondaryTask(ped)
	ClearPedTasksImmediately(ped)

	-- Clear any blood damage
	ClearPedBloodDamage(ped)
end)