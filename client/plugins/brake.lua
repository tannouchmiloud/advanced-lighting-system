local Config = require 'Config'

if not Config.brakeExtraPlugin then return end

local function handleBrakeExtras()
    local vehicle = cache.vehicle
    if not vehicle then return end

    local profile = getVehicleProfile(GetEntityModel(vehicle))
    if not profile or not profile.brakeConfig then return end

    if GetVehicleCurrentGear(vehicle) == 0 then
        goto skip
    end

    if IsControlPressed(0, 76) or IsControlPressed(0, 72) then
        for i = 1, #profile.brakeConfig.brakeExtras.enable do
            SetVehicleExtra(vehicle, profile.brakeConfig.brakeExtras.enable[i], false)
        end

        for i = 1, #profile.brakeConfig.brakeExtras.disable do
            SetVehicleExtra(vehicle, profile.brakeConfig.brakeExtras.disable[i], true)
        end

        goto continue
    end

    :: skip ::
    for i = 1, #profile.brakeConfig.brakeExtras.enable do
        SetVehicleExtra(vehicle, profile.brakeConfig.brakeExtras.enable[i], true)
    end

    for i = 1, #profile.brakeConfig.brakeExtras.disable do
        SetVehicleExtra(vehicle, profile.brakeConfig.brakeExtras.disable[i], true)
    end

    :: continue ::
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