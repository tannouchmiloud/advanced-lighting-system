local Config = require 'Config'

if not Config.brakeExtraPlugin then return end

local function handleBrakeExtras()
    local vehicle = cache.vehicle
    if not vehicle then return end

    local profile = getVehicleProfile(GetEntityModel(vehicle))
    if not profile or not profile.brakeConfig then return end

    if GetVehicleCurrentGear(vehicle) == 0 then return end

    if IsControlPressed(0, 76) or IsControlPressed(0, 72) then
        for i = 1, #profile.brakeConfig.brakeExtras do
            SetVehicleExtra(vehicle, profile.brakeConfig.brakeExtras.enable[i], false)
        end

        for i = 1, #profile.brakeConfig.brakeExtras do
            SetVehicleExtra(vehicle, profile.brakeConfig.brakeExtras.disable[i], true)
        end
    else
        for i = 1, #profile.brakeConfig.brakeExtras do
            SetVehicleExtra(vehicle, profile.brakeConfig.brakeExtras.enable[i], true)
        end

        for i = 1, #profile.brakeConfig.brakeExtras do
            SetVehicleExtra(vehicle, profile.brakeConfig.brakeExtras.disable[i], true)
        end
    end
end

CreateThread(function()
    while true do
        if cache.vehicle then
            handleBrakeExtras()
            Wait(100)
        else
            Wait(1000)
        end
    end
end)