--[[
    Copyright (C) 2024 Lucas Anderson. All rights reserved.

    This source code is licensed under the GNU General Public License, version 3 (GPLv3),
    as published by the Free Software Foundation, or (at your option) any later version.

    A copy of the license can be found in the LICENSE file provided with this script.
]]

local Config = require 'Config'

if not Config.automaticParkModePlugin then return end

local vehsImSyncedWith = {}
local dayPark = false
local nightPark = false

local function doChecks()
    local areDoorsOpen = false
    local vehicle = cache.vehicle or GetPlayersLastVehicle()
    local vehHealth = GetVehicleBodyHealth(vehicle)

    if Config.checkDoors then
        local numberOfDoors = GetNumberOfVehicleDoors(vehicle)
        for i = 0, numberOfDoors - 1 do
            if i ~= 5 and GetVehicleDoorAngleRatio(vehicle, i) > 0.0 then
                areDoorsOpen = true
                break
            end
        end
    end

    return vehHealth > Config.healthRepairThreshold and not areDoorsOpen and GetIsVehicleEngineRunning(vehicle) or not cache.vehicle
end

local function vehicleDrive(forced)
    if not cache.vehicle then return end
    local state = Entity(cache.vehicle).state
    if not state.stateEnsured or not doChecks() then return end

    local profile = getVehicleProfile(GetEntityModel(cache.vehicle))
    if not profile or not profile.parkConfig or not profile.parkConfig.useParkMode then return end

    if state.lightsOn or forced then
        if profile.parkConfig.useTimeBasedParkModes then
            for i = 1, #profile.parkConfig.nightParkModeExtras do
                SetVehicleExtra(cache.vehicle, profile.parkConfig.nightParkModeExtras[i], true)
            end

            for i = 1, #profile.parkConfig.dayParkModeExtras do
                SetVehicleExtra(cache.vehicle, profile.parkConfig.dayParkModeExtras[i], true)
            end
        else
            for i = 1, #profile.parkConfig.parkModeExtras do
                SetVehicleExtra(cache.vehicle, profile.parkConfig.parkModeExtras[i], true)
            end
        end

        for i = 1, #profile.stage3Extras do
            SetVehicleExtra(cache.vehicle, profile.stage3Extras[i], false)
        end
    end

    SendNUIMessage({ _type = 'hud', item = 'park', state = false })

    vehsImSyncedWith = {}
    state:set('park', false, true)
    dayPark = false
    nightPark = false
end

local function parkMode()
    local vehicle = cache.vehicle or GetPlayersLastVehicle()
    if not vehicle then return end
    local state = Entity(vehicle).state
    if not state.stateEnsured or not doChecks() then return end

    local profile = getVehicleProfile(GetEntityModel(vehicle))
    if not profile or not profile.parkConfig or not profile.parkConfig.useParkMode then return end

    if state.lightsOn and state.stage == 3 or forced then
        SendNUIMessage({ _type = 'hud', item = 'park', state = true })

        local driveModeExtras = profile.parkConfig.driveModeExtras
        for i = 1, #driveModeExtras do
            SetVehicleExtra(vehicle, driveModeExtras[i], true)
        end


        if profile.parkConfig.useTimeBasedParkModes then
            local _, lightsOn, highbeams = GetVehicleLightsState(vehicle)

            -- Build lookups so shared extras (in both lists) are never disabled
            local dayExtrasLookup = {}
            for _, e in ipairs(profile.parkConfig.dayParkModeExtras) do
                dayExtrasLookup[e] = true
            end
            local nightExtrasLookup = {}
            for _, e in ipairs(profile.parkConfig.nightParkModeExtras) do
                nightExtrasLookup[e] = true
            end

            if lightsOn or highbeams then
                -- Night: enable night extras, disable day-only extras (not shared with night)
                for i = 1, #profile.parkConfig.nightParkModeExtras do
                    SetVehicleExtra(vehicle, profile.parkConfig.nightParkModeExtras[i], false)
                end
                for i = 1, #profile.parkConfig.dayParkModeExtras do
                    if not nightExtrasLookup[profile.parkConfig.dayParkModeExtras[i]] then
                        SetVehicleExtra(vehicle, profile.parkConfig.dayParkModeExtras[i], true)
                    end
                end
                nightPark = true
            else
                -- Day: enable day extras, disable night-only extras (not shared with day)
                for i = 1, #profile.parkConfig.dayParkModeExtras do
                    SetVehicleExtra(vehicle, profile.parkConfig.dayParkModeExtras[i], false)
                end
                for i = 1, #profile.parkConfig.nightParkModeExtras do
                    if not dayExtrasLookup[profile.parkConfig.nightParkModeExtras[i]] then
                        SetVehicleExtra(vehicle, profile.parkConfig.nightParkModeExtras[i], true)
                    end
                end
                dayPark = true
            end
        else
            for i = 1, #profile.parkConfig.parkModeExtras do
                SetVehicleExtra(vehicle, profile.parkConfig.parkModeExtras[i], false)
            end
        end

        if profile.parkConfig.carsToSyncWith and #profile.parkConfig.carsToSyncWith > 0 then
            local vehPool = GetGamePool('CVehicle')
            local vehsToSyncWith = {}
            vehsImSyncedWith = {}


            for _, v in pairs(vehPool) do
                if v ~= vehicle then
                    local dist = #(GetEntityCoords(v) - GetEntityCoords(vehicle))

                    if dist < 30 and GetVehicleClass(v) == 18 then
                        for i = 1, #profile.parkConfig.carsToSyncWith do
                            if GetEntityModel(v) == profile.parkConfig.carsToSyncWith[i] then
                                print(('Vehicle \'%s\' is in range, checking if it is eligible'):format(v))

                                if IsVehicleStopped(v) and IsVehicleSirenOn(v) then
                                    print(('Vehicle \'%s\' is not moving, adding to eligible sync vehicles'):format(v))
                                    table.insert(vehsToSyncWith, v)
                                end
                            end
                        end
                    end
                end
            end

            if #vehsToSyncWith > 0 then
                print('Syncing my vehicle')
                SetVehicleSiren(vehicle, false)
                SetVehicleSiren(vehicle, true)
                SetVehicleHasMutedSirens(vehicle, true)

                for i = 1, #vehsToSyncWith do
                    if IsVehicleSirenOn(vehsToSyncWith[i]) then
                        table.insert(vehsImSyncedWith, VehToNet(vehsToSyncWith[i]))
                        print(('Syncing vehicle \'%s\' on my client'):format(vehsToSyncWith[i]))
                        SetVehicleSiren(vehsToSyncWith[i], false)
                        SetVehicleSiren(vehsToSyncWith[i], true)
                        SetVehicleHasMutedSirens(vehsToSyncWith[i], true)
                    end
                end
            end
        end

        state:set('park', true, true)
    end
end

local function checkParkState()
    CreateThread(function()
        local vehicle = cache.vehicle or GetPlayersLastVehicle()
        local state = Entity(vehicle).state

        if not IsVehicleStopped(vehicle) and state.park then
            vehicleDrive()
        end

        if state.park and state.stateEnsured and not state.lightsOn then
            vehicleDrive(true)
        end

        if state.park then
            local _, lightsOn, highbeams = GetVehicleLightsState(vehicle)

            if (dayPark and (lightsOn or highbeams)) or (nightPark and not (lightsOn or highbeams)) then
                parkMode()
            end
        end

        if IsVehicleStopped(vehicle) and not state.park then
            Wait(1000)
            if not state.park then
                parkMode()
            end
        end
    end)
end

CreateThread(function()
    while true do
        if cache.vehicle or (GetPlayersLastVehicle() > 0 and GetPedInVehicleSeat(GetPlayersLastVehicle(), -1) == 0) then
            checkParkState()
            Wait(Config.parkModeDelay)
        else
            Wait(1500)
        end
    end
end)

stateBagWrapper('park', function(veh, value)
    if vehsImSyncedWith[VehToNet(veh)] then return end

    if NetworkGetEntityOwner(veh) == cache.playerId then return end

    if value then
        SetVehicleSiren(veh, false)
        SetVehicleSiren(veh, true)
        SetVehicleHasMutedSirens(veh, true)
    else
        SetVehicleSiren(veh, false)
        SetVehicleHasMutedSirens(veh, true)
    end
end)