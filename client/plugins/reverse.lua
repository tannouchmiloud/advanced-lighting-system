local Config = require 'Config'

if not Config.reverseExtraPlugin then return end

local function handleReverseExtras()
    local vehicle = cache.vehicle
    if not vehicle then return end

    local profile = getVehicleProfile(GetEntityModel(vehicle))
    if not profile or not profile.reverseConfig then return end

    if GetVehicleCurrentGear(vehicle) == 0 then
        for i = 1, #profile.reverseConfig.reverseExtras.enable do
            SetVehicleExtra(vehicle, profile.reverseConfig.reverseExtras.enable[i], false)
        end

        for i = 1, #profile.reverseConfig.reverseExtras.disable do
            SetVehicleExtra(vehicle, profile.reverseConfig.reverseExtras.disable[i], true)
        end
    else
        for i = 1, #profile.reverseConfig.reverseExtras.enable do
            SetVehicleExtra(vehicle, profile.reverseConfig.reverseExtras.enable[i], true)
        end

        for i = 1, #profile.reverseConfig.reverseExtras.disable do
            SetVehicleExtra(vehicle, profile.reverseConfig.reverseExtras.disable[i], true)
        end
    end
end

CreateThread(function()
    while true do
        if cache.vehicle then
            handleReverseExtras()
            Wait(100)
        else
            Wait(1000)
        end
    end
end)