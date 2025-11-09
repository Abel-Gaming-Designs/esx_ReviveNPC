--- ESX RELATED ---
ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

----- EVENTS -----
RegisterServerEvent('esx_ReviveNPC:RevivePedServer')
AddEventHandler('esx_ReviveNPC:RevivePedServer', function(ped)
    TriggerClientEvent('esx_ReviveNPC:RevivePedClient', -1, ped)
end)