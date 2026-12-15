---@diagnostic disable: param-type-mismatch
local Config = require 'Config'

local sirenVehicles = {}
local hornVehicles = {}

-- Debounce guards to prevent stuck sounds from button spamming
local sirenDebounce = false
local hornDebounce = false
local rumblerDebounce = false
local DEBOUNCE_MS = 150

local indicatorL, indicatorR
local indicatorTimerActive
local indicatorTimerCount = 0
local indicatorTimerDelay = 180

currentSiren = 'Whelen Cencom Sapphire'
local hudTempHidden
local backlightEnabled = false

currentSirenboxUi = 'smart-controller-siren-box'
local sirenboxDisplayed

function notify(msg)
    SetNotificationTextEntry('STRING')
    AddTextComponentString(msg)
    DrawNotification(false, false)
end

local function matchesWildcard(profile, gameName)
    if type(profile) ~= 'string' then
        return false
    end

    profile = profile:gsub('([%^%$%(%)%%%.%[%]%*%+%-%?])', '%%%1')
    profile = profile:gsub('#', '%%d+')

    return gameName:match(('^%s$'):format(profile)) ~= nil
end

-- Precompute the joaat hash of every literal (non-wildcard) EquipmentSetups
-- key once, instead of re-hashing on every getVehicleProfile() call. This is
-- what actually lets pack vehicles be matched: GetDisplayNameFromVehicleModel
-- often returns a generic label (e.g. "POLICE") for addon/pack vehicles
-- instead of their real spawn name, so we hash each config key ourselves
-- and compare it directly against the vehicle's model hash.
local equipmentSetupsByHash = {}
for profile, setup in pairs(Config.EquipmentSetups) do
    if type(profile) == 'string' and not profile:find('#', 1, true) then
        equipmentSetupsByHash[GetHashKey(profile)] = setup
    end
end

-- Noclip perf 2026-11-16: the answer per model is remembered. Before, every call ran GetDisplayNameFromVehicleModel
-- + 2 gsub + a pattern match for EVERY profile of the config, for every car around you, twice a second.
local profileCache = {}
local findVehicleProfile
function getVehicleProfile(gameName)
    if gameName == nil then return false end
    local p = profileCache[gameName]
    if p == nil then
        p = findVehicleProfile(gameName) or false
        profileCache[gameName] = p
    end
    return p
end

findVehicleProfile = function(gameName)
    local modelName = GetDisplayNameFromVehicleModel(gameName)
    local modelNameLower = type(modelName) == 'string' and modelName:lower() or ''

    -- Direct lookup by display name or raw hash
    if Config.EquipmentSetups[modelName] or Config.EquipmentSetups[gameName] then
        return Config.EquipmentSetups[modelName] or Config.EquipmentSetups[gameName]
    end

    -- Direct lookup by the vehicle's actual model hash.
    -- This is the pack-vehicle fallback: it works no matter what
    -- GetDisplayNameFromVehicleModel reports.
    if equipmentSetupsByHash[gameName] then
        return equipmentSetupsByHash[gameName]
    end

    for profile, setup in pairs(Config.EquipmentSetups) do
        if type(profile) == 'string' then
            -- Wildcard match against display name (existing behaviour)
            if matchesWildcard(profile, modelName) then
                return setup
            end
            -- Case-insensitive fallback against display name
            if profile:lower() == modelNameLower then
                return setup
            end
        end
    end

    return false
end

local function mergeExtras(t1, t2)
    local result = {table.unpack(t1)}
    for _, v in ipairs(t2) do
        result[#result + 1] = v
    end
    return result
end

local function releaseSound(veh, soundId, forced)
    if forced and (DoesEntityExist(veh) and not IsEntityDead(veh)) then
        return false
    end

    StopSound(soundId)
    ReleaseSoundId(soundId)

    return true
end

function isVehAllowed(indicators)
    if indicators then
        return (cache.seat == -1 or cache.seat == 0) and not IsPedInAnyHeli(cache.ped) and not IsPedInAnyPlane(cache.ped)
    end

    return (cache.seat == -1 or cache.seat == 0) and GetVehicleClass(cache.vehicle) == 18
        and not IsPedInAnyHeli(cache.vehicle)
        and not IsPedInAnyPlane(cache.vehicle)
        and getVehicleProfile(GetEntityModel(cache.vehicle))
end

CreateThread(function()
    for i = 1, #Config.SirenAudioBanks do
        RequestScriptAudioBank(Config.SirenAudioBanks[i], false)
    end

    while true do
        for veh, soundId in pairs(sirenVehicles) do
            if releaseSound(veh, soundId, true) then
                lib.print.verbose('releasing sirenVehicle: ', veh)
                sirenVehicles[veh] = nil
            end
        end

        for veh, soundId in pairs(hornVehicles) do
            if releaseSound(veh, soundId, true) then
                lib.print.verbose('releasing hornVehicle: ', veh)
                hornVehicles[veh] = nil
            end
        end

        Wait(1000)
    end
end)

CreateThread(function()
    -- Noclip perf 2026-11-16 (b): each car is checked ONCE (remembered in `seen`), not every car of the
    -- pool twice a second. The list is cleared every 15 s (game re-uses vehicle handles). The 'lightsOn'
    -- state bag handler below still mutes a car the moment its lights go on.
    local seen = {}
    local nextReset = 0
    while true do
        DistantCopCarSirens(false)

        local now = GetGameTimer()
        if now > nextReset then
            seen = {}
            nextReset = now + 15000
        end

        local vehiclePool = GetGamePool('CVehicle')

        for i = 1, #vehiclePool do
            local veh = vehiclePool[i]
            if not seen[veh] then
                seen[veh] = true
                -- Noclip 2026-11-16: only mute the cars this script plays the siren for (police 'leg*' cars).
                if getVehicleProfile(GetEntityModel(veh)) then
                    SetVehicleHasMutedSirens(veh, true)
                end
            end
        end

        Wait(cache.vehicle and 500 or 1000)
    end
end)

local HUD_ENABLED = 2
local HUD_DEFAULT = 0

local function updateSirenboxHud(standby, state)
    SendNUIMessage({
        _type = 'hud',
        item = 'sirenbox',
        standby = standby,
        state = state
    })
end

CreateThread(function()
    while true do
        if isVehAllowed(false) then
            local hudHidden = IsPauseMenuActive() or IsWarningMessageActive()
            local sirenboxEnabled = GetResourceKvpInt(('%s_%s_hud_enabled'):format(Config.storageSavePrefix, currentSirenboxUi))

            if (sirenboxEnabled == HUD_ENABLED or sirenboxEnabled == HUD_DEFAULT) then
                if hudHidden ~= hudTempHidden then
                    hudTempHidden = hudHidden
                    updateSirenboxHud(GetIsVehicleEngineRunning(cache.vehicle), not hudHidden)
                end
            end

            if not hudHidden and (sirenboxEnabled == HUD_ENABLED or sirenboxEnabled == HUD_DEFAULT) then
                if currentSirenboxUi == 'smart-controller-siren-box' or currentSirenboxUi == 'whelen-handheld-siren-box' then
                    local engineRunning = GetIsVehicleEngineRunning(cache.vehicle)
                    if backlightEnabled ~= engineRunning then
                        backlightEnabled = engineRunning
                        updateSirenboxHud(backlightEnabled, true)
                    end
                end
            end
        end
        Wait(500)
    end
end)

local function resetIndicator(vehicle, side)
    PlaySoundFrontend(-1, 'NAV_UP_DOWN', 'HUD_FRONTEND_DEFAULT_SOUNDSET', true)
    SetVehicleIndicatorLights(vehicle, side, false)
    Entity(vehicle).state:set(side == 1 and 'indicatorL' or 'indicatorR', false, true)
end

local INDICATOR_SPEED_THRESHOLD = 6 -- mph
local INDICATOR_SIDE_LEFT = 1
local INDICATOR_SIDE_RIGHT = 0

CreateThread(function()
    while true do
        if indicatorTimerActive then
            local vehicle = cache.vehicle
            if vehicle then
                local speed = GetEntitySpeed(vehicle) * 2.236936 -- m/s to mph
                if speed < INDICATOR_SPEED_THRESHOLD then
                    indicatorTimerCount = 0
                else
                    if indicatorTimerCount > indicatorTimerDelay then
                        indicatorTimerCount = 0
                        indicatorTimerActive = false
                        if indicatorL then
                            indicatorL = false
                            resetIndicator(vehicle, INDICATOR_SIDE_LEFT)
                        end
                        if indicatorR then
                            indicatorR = false
                            resetIndicator(vehicle, INDICATOR_SIDE_RIGHT)
                        end
                    else
                        indicatorTimerCount += 1
                    end
                end
            else
                indicatorTimerActive = false
                indicatorTimerCount = 0
            end
        end
        Wait(indicatorTimerActive and 0 or 250) -- PERF: idle when no indicator timer is running
    end
end)

lib.onCache('seat', function(seat)
    if seat ~= -1 and seat ~= 0 then
        if cache.seat == -1 or cache.seat == 0 then
            SendNUIMessage({
                _type = 'hud',
                item = 'sirenbox',
                state = false
            })

            sirenboxDisplayed = false
            currentSirenboxUi = nil
        end

        return
    end

    if not Entity(cache.vehicle).state.stateEnsured then
        TriggerServerEvent('siren_controller:server:SyncState', VehToNet(cache.vehicle))
    end

    SetTimeout(0, function()
        local profile = getVehicleProfile(GetEntityModel(cache.vehicle))
        if not profile then goto skip end

        currentSiren = profile.siren

        currentSirenboxUi = Config.Sirens[currentSiren].textureDict

        SendNUIMessage({
            _type = 'hud',
            item = 'currentSirenbox',
            texture = currentSirenboxUi
        })

        SetVehRadioStation(cache.vehicle, 'OFF')
        SetVehicleRadioEnabled(cache.vehicle, false)

        if not sirenboxDisplayed and GetResourceKvpInt(('%s_%s_hud_enabled'):format(Config.storageSavePrefix, currentSirenboxUi)) == 0 or GetResourceKvpInt(('%s_%s_hud_enabled'):format(Config.storageSavePrefix, currentSirenboxUi)) == 2 then
            SendNUIMessage({
                _type = 'hud',
                item = 'sirenbox',
                standby = GetIsVehicleEngineRunning(cache.vehicle),
                state = true
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'airhorn',
                state = false
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'manual',
                state = false
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'slide',
                stage = Entity(cache.vehicle).state.stage
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'cruise',
                state = Entity(cache.vehicle).state.cruise
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'park',
                state = Entity(cache.vehicle).state.park
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'rumbler',
                state = Entity(cache.vehicle).state.rumbler
            })

            sirenboxDisplayed = true
        end

        ::skip::

        while (cache.seat == -1 or cache.seat == 0) and isVehAllowed(false) do
            DisableControlAction(0, 80, true) -- R
            DisableControlAction(0, 81, true) -- .
            DisableControlAction(0, 82, true) -- ,
            DisableControlAction(0, 83, true) -- =
            DisableControlAction(0, 84, true) -- -
            DisableControlAction(0, 85, true) -- Q
            DisableControlAction(0, 86, true) -- E
            DisableControlAction(0, 172, true) -- Up arrow
            Wait(0)
        end
    end)
end)

lib.onCache('vehicle', function(value)
    if cache.seat ~= -1 and cache.seat ~= 0 then return end

    if value then
        SetTimeout(0, function()
            local profile = getVehicleProfile(GetEntityModel(cache.vehicle))

            if not profile then
                SendNUIMessage({
                    _type = 'hud',
                    item = 'sirenbox',
                    state = false
                })
                goto skip
            end

            currentSiren = profile.siren

            currentSirenboxUi = Config.Sirens[currentSiren].textureDict

            SendNUIMessage({
                _type = 'hud',
                item = 'currentSirenbox',
                texture = currentSirenboxUi
            })

            SetVehRadioStation(cache.vehicle, 'OFF')
            SetVehicleRadioEnabled(cache.vehicle, false)

            SendNUIMessage({
                _type = 'hud',
                item = 'sirenbox',
                standby = false,
                state = false
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'sirenbox',
                standby = GetIsVehicleEngineRunning(cache.vehicle),
                state = true
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'airhorn',
                state = false
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'wail',
                state = false
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'yelp',
                state = false
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'priority',
                state = false
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'manual',
                state = false
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'slide',
                stage = 0
            })


            SendNUIMessage({
                _type = 'hud',
                item = 'cruise',
                state = false
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'park',
                state = false
            })

            SendNUIMessage({
                _type = 'hud',
                item = 'rumbler',
                state = false
            })

            ::skip::

            if not Entity(cache.vehicle).state.stateEnsured then
                TriggerServerEvent('siren_controller:server:SyncState', VehToNet(cache.vehicle))
            end

            while (cache.seat == -1 or cache.seat == 0) and isVehAllowed(false) do
                DisableControlAction(0, 80, true) -- R
                DisableControlAction(0, 81, true) -- .
                DisableControlAction(0, 82, true) -- ,
                DisableControlAction(0, 83, true) -- =
                DisableControlAction(0, 84, true) -- -
                DisableControlAction(0, 85, true) -- Q
                DisableControlAction(0, 86, true) -- E
                DisableControlAction(0, 172, true) -- Up arrow
                Wait(0)
            end
        end)

        return
    end

    local state = Entity(cache.vehicle).state

    if not state.stateEnsured then return end

    if Config.sirenParkKill and state.sirenMode ~= 0 then
        SendNUIMessage({
            _type = 'hud',
            item = 'wail',
            state = false
        })

        SendNUIMessage({
            _type = 'hud',
            item = 'yelp',
            state = false
        })

        SendNUIMessage({
            _type = 'hud',
            item = 'priority',
            state = false
        })

        SendNUIMessage({
            _type = 'hud',
            item = 'manual',
            state = false
        })

        SendNUIMessage({
            _type = 'hud',
            item = 'standby',
            state = false
        })

        state:set('sirenMode', 0, true)
    end

    SendNUIMessage({
        _type = 'hud',
        item = 'cruise',
        state = false
    })

    SendNUIMessage({
        _type = 'hud',
        item = 'park',
        state = false
    })

    SendNUIMessage({
        _type = 'hud',
        item = 'rumbler',
        state = false
    })

    SendNUIMessage({
        _type = 'hud',
        item = 'horn',
        state = false
    })
    state:set('horn', false, true)
end)

function stateBagWrapper(keyFilter, cb)
    return AddStateBagChangeHandler(keyFilter, '', function(bagName, _, value, _, replicated)
        local netId = tonumber(bagName:gsub('entity:', ''), 10)
        if not netId then return end

        local loaded = lib.waitFor(function()
            return NetworkDoesEntityExistWithNetworkId(netId)
        end, 'Timeout while waiting for entity to exist', 5000)

        if loaded then
            local entity = NetToVeh(netId)
            local amOwner = NetworkGetEntityOwner(entity) == cache.playerId

            if amOwner == replicated then
                cb(entity, value)
            end
        end
    end)
end

stateBagWrapper('indicatorL', function(veh, value)
    SetVehicleIndicatorLights(veh, 1, value)
end)

stateBagWrapper('indicatorR', function(veh, value)
    SetVehicleIndicatorLights(veh, 0, value)
end)

stateBagWrapper('hazards', function(veh, value)
    SetVehicleIndicatorLights(veh, 0, value)
    SetVehicleIndicatorLights(veh, 1, value)
end)

stateBagWrapper('lightsOn', function(veh, value)
    SetVehicleHasMutedSirens(veh, true)
    SetVehicleSiren(veh, value)
end)

local restoreSiren = 0

local specialKeyCodes = {
    ['b_100'] = 'LMB',
    ['b_101'] = 'RMB',
    ['b_102'] = 'MMB',
    ['b_103'] = 'Mouse.ExtraBtn1',
    ['b_104'] = 'Mouse.ExtraBtn2',
    ['b_105'] = 'Mouse.ExtraBtn3',
    ['b_106'] = 'Mouse.ExtraBtn4',
    ['b_107'] = 'Mouse.ExtraBtn5',
    ['b_108'] = 'Mouse.ExtraBtn6',
    ['b_109'] = 'Mouse.ExtraBtn7',
    ['b_110'] = 'Mouse.ExtraBtn8',
    ['b_115'] = 'MouseWheel.Up',
    ['b_116'] = 'MouseWheel.Down',
    ['b_130'] = 'NumSubstract',
    ['b_131'] = 'NumAdd',
    ['b_134'] = 'Num Multiplication',
    ['b_135'] = 'Num Enter',
    ['b_137'] = 'Num1',
    ['b_138'] = 'Num2',
    ['b_139'] = 'Num3',
    ['b_140'] = 'Num4',
    ['b_141'] = 'Num5',
    ['b_142'] = 'Num6',
    ['b_143'] = 'Num7',
    ['b_144'] = 'Num8',
    ['b_145'] = 'Num9',
    ['b_170'] = 'F1',
    ['b_171'] = 'F2',
    ['b_172'] = 'F3',
    ['b_173'] = 'F4',
    ['b_174'] = 'F5',
    ['b_175'] = 'F6',
    ['b_176'] = 'F7',
    ['b_177'] = 'F8',
    ['b_178'] = 'F9',
    ['b_179'] = 'F10',
    ['b_180'] = 'F11',
    ['b_181'] = 'F12',
    ['b_182'] = 'F13',
    ['b_183'] = 'F14',
    ['b_184'] = 'F15',
    ['b_185'] = 'F16',
    ['b_186'] = 'F17',
    ['b_187'] = 'F18',
    ['b_188'] = 'F19',
    ['b_189'] = 'F20',
    ['b_190'] = 'F21',
    ['b_191'] = 'F22',
    ['b_192'] = 'F23',
    ['b_193'] = 'F24',
    ['b_194'] = 'Arrow Up',
    ['b_195'] = 'Arrow Down',
    ['b_196'] = 'Arrow Left',
    ['b_197'] = 'Arrow Right',
    ['b_198'] = 'Delete',
    ['b_199'] = 'Escape',
    ['b_200'] = 'Insert',
    ['b_201'] = 'End',
    ['b_210'] = 'Delete',
    ['b_211'] = 'Insert',
    ['b_212'] = 'End',
    ['b_1000'] = 'Shift',
    ['b_1002'] = 'Tab',
    ['b_1003'] = 'Enter',
    ['b_1004'] = 'Backspace',
    ['b_1009'] = 'PageUp',
    ['b_1008'] = 'Home',
    ['b_1010'] = 'PageDown',
    ['b_1012'] = 'CapsLock',
    ['b_1013'] = 'Control',
    ['b_1014'] = 'Right Control',
    ['b_1015'] = 'Alt',
    ['b_1055'] = 'Home',
    ['b_1056'] = 'PageUp',
    ['b_2000'] = 'Space'
}

function getKeyLabel(commandHash)
    local key = GetControlInstructionalButton(0, commandHash ~ 0x80000000, true)

    if key:find('t_') then
        return key:gsub('t_', '')
    end

    return specialKeyCodes[key] or 'unknown'
end

-- Utility functions to reduce repetition
local function sendHud(item, state)
    SendNUIMessage({ _type = 'hud', item = item, state = state })
end

local function sendAudio(file, volume)
    SendNUIMessage({ _type = 'audio', file = file, volume = volume })
end

local function checkVehicleState(requireIndicators)
    if not isVehAllowed(requireIndicators) then return false end
    local state = Entity(cache.vehicle).state
    if not state.stateEnsured then return false end
    if state.keyLock then
        sendAudio('Locked_Press', 0.2)
        notify(('~o~Reminder~s~: Sirenbox is locked. Press %s to unlock.'):format(getKeyLabel(`+keyLock`)))
        return false
    end
    return state
end

lib.addKeybind({
    name = 'airhorn',
    description = 'Airhorn',
    defaultKey = Config.Controls.airhorn,
    onPressed = function()
        if hornDebounce then return end
        local profile = getVehicleProfile(GetEntityModel(cache.vehicle))
        if not profile then return end

        local state = Entity(cache.vehicle).state

        if not state.stateEnsured then return end

        if state.keyLock then
            sendAudio('Locked_Press', 0.2)
            notify(('~o~Reminder~s~: Sirenbox is locked. Press %s to unlock.'):format(getKeyLabel(`+keyLock`)))

            return
        end

        hornDebounce = true

        if state.sirenMode > 0 then
            restoreSiren = state.sirenMode
            state:set('sirenMode', 0, true)
        end

        sendAudio(Config.Sirens[currentSiren].pressSound, 0.7)
        sendHud('airhorn', true)

        state:set('horn', true, true)
    end,
    onReleased = function()
        hornDebounce = false
        if not isVehAllowed(false) then
            -- force kill horn even if vehicle check fails, prevents stuck horn
            local veh = cache.vehicle or GetPlayersLastVehicle()
            if veh and veh > 0 then
                Entity(veh).state:set('horn', false, true)
            end
            sendHud('airhorn', false)
            return
        end

        local state = Entity(cache.vehicle).state

        SetTimeout(0, function()
            state:set('horn', false, true)

            if restoreSiren > 0 then
                state:set('sirenMode', restoreSiren, true)
                restoreSiren = 0
            end
        end)

        sendHud('airhorn', false)
    end
})

stateBagWrapper('horn', function(veh, value)
    local relHornId = hornVehicles[veh]

    if not value then
        if relHornId then
            releaseSound(veh, relHornId)
            hornVehicles[veh] = nil
        else
            for soundId = 0, 100 do -- 100 is a bit ambiguous, but 100 seems to be the soundId limit, so this should clear any lignering sound
                StopSound(soundId)
                ReleaseSoundId(soundId)
            end
        end
    end

    if not value then return end

    local soundId = GetSoundId()
    hornVehicles[veh] = soundId

    local profile = getVehicleProfile(GetEntityModel(veh))
    if not profile then return end

    if Entity(veh).state.rumbler then
        PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].rumblerAirhorn, veh, Config.Sirens[profile.siren].secondarySoundset, false, 0)
        return
    end

    local soundName = Config.Sirens[profile.siren].airhorn
    local soundset = Config.Sirens[profile.siren].soundset

    PlaySoundFromEntity(soundId, soundName, veh, soundset, false, 0)
end)

stateBagWrapper('sirenMode', function(veh, soundMode)
    local usedSound = sirenVehicles[veh]

    if usedSound then
        if releaseSound(veh, usedSound) then
            sirenVehicles[veh] = nil
        end
    end

    if soundMode == 0 or not soundMode then return end

    local soundId = GetSoundId()
    sirenVehicles[veh] = soundId

    local profile = getVehicleProfile(GetEntityModel(veh))
    if not profile then return end
    local soundset = Config.Sirens[profile.siren].soundset

    if soundMode == 1 then
        if usedSound and Config.Sirens[profile.siren].wail2 then
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].wail2, veh, Config.Sirens[profile.siren].soundset, false, 0)
            return
        end

        if Entity(veh).state.rumbler then
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].rumblerWail, veh, Config.Sirens[profile.siren].secondarySoundset, false, 0)
        else
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].wail, veh, soundset, false, 0)
        end
    elseif soundMode == 2 then
        if Entity(veh).state.rumbler then
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].rumblerYelp, veh, Config.Sirens[profile.siren].secondarySoundset, false, 0)
        else
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].yelp, veh, soundset, false, 0)
        end
    elseif soundMode == 3 then
        if Entity(veh).state.rumbler then
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].rumblerPriority, veh, Config.Sirens[profile.siren].secondarySoundset, false, 0)
        else
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].priority, veh, soundset, false, 0)
        end
    elseif soundMode == 4 then
        if Entity(veh).state.rumbler then
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].rumblerWail, veh, Config.Sirens[profile.siren].secondarySoundset, false, 0)
        else
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].manual, veh, soundset, false, 0)
        end
    elseif soundMode == 5 then
        if Entity(veh).state.rumbler then
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].rumblerFourth, veh, Config.Sirens[profile.siren].secondarySoundset, false, 0)
        else
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].fourthTone, veh, soundset, false, 0)
        end
    elseif soundMode == 6 then
        if Entity(veh).state.rumbler then
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].rumblerSixth, veh, Config.Sirens[profile.siren].secondarySoundset, false, 0)
        else
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].sixthTone, veh, soundset, false, 0)
        end
    elseif soundMode == 7 then
        if Entity(veh).state.rumbler then
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].rumblerSeventh, veh, Config.Sirens[profile.siren].secondarySoundset, false, 0)
        else
            PlaySoundFromEntity(soundId, Config.Sirens[profile.siren].seventhTone, veh, soundset, false, 0)
        end
    end
end)

lib.addKeybind({
    name = 'leftIndicator',
    description = 'Left indicator',
    defaultKey = Config.Controls.leftIndicator,
    onPressed = function()
        if not isVehAllowed(true) then return end

        local state = Entity(cache.vehicle).state

        if not state.stateEnsured then return end

        if state.hazards then
            state:set('hazards', false, true)
        end

        PlaySoundFrontend(-1, 'NAV_UP_DOWN', 'HUD_FRONTEND_DEFAULT_SOUNDSET', true)

        if indicatorR then
            indicatorR = false
            state:set('indicatorR', indicatorR, true)
        end

        indicatorL = not indicatorL
        SetVehicleIndicatorLights(cache.vehicle, 1, indicatorL)
        state:set('indicatorL', indicatorL, true)

        indicatorTimerActive = true
        indicatorTimerCount = 0
    end
})

lib.addKeybind({
    name = 'rightIndicator',
    description = 'Right indicator',
    defaultKey = Config.Controls.rightIndicator,
    onPressed = function()
        if not isVehAllowed(true) then return end

        local state = Entity(cache.vehicle).state

        if not state.stateEnsured then return end

        if state.hazards then
            state:set('hazards', false, true)
        end

        PlaySoundFrontend(-1, 'NAV_UP_DOWN', 'HUD_FRONTEND_DEFAULT_SOUNDSET', true)

        if state.indicatorL then
            indicatorL = false
            state:set('indicatorL', indicatorL, true)
        end

        indicatorR = not indicatorR
        SetVehicleIndicatorLights(cache.vehicle, 0, indicatorR)
        state:set('indicatorR', indicatorR, true)

        indicatorTimerActive = true
        indicatorTimerCount = 0
    end
})

local previousSirenMode = 0

lib.addKeybind({
    name = 'sirenWail',
    description = 'Wail siren',
    defaultKey = Config.Controls.sirenWail,
    onPressed = function()
        if sirenDebounce then return end
        if not isVehAllowed(false) then return end

        local state = Entity(cache.vehicle).state

        if not state.stateEnsured then return end

        if state.keyLock then
            sendAudio('Locked_Press', 0.2)
            notify(('~o~Reminder~s~: Sirenbox is locked. Press %s to unlock.'):format(getKeyLabel(`+keyLock`)))

            return
        end

        sirenDebounce = true
        SetTimeout(DEBOUNCE_MS, function() sirenDebounce = false end)

        local newSirenMode = state.sirenMode == 1 and 0 or 1

        sendHud('wail', newSirenMode == 1)

        if currentSirenboxUi == 'smart-controller-siren-box' and GetIsVehicleEngineRunning(cache.vehicle) then
            sendHud('standby', newSirenMode == 1)
        end

        sendAudio(Config.Sirens[currentSiren].upgradeSound, 0.5)

        state:set('sirenMode', newSirenMode, true)
    end
})

lib.addKeybind({
    name = 'sirenYelp',
    description = 'Yelp siren',
    defaultKey = Config.Controls.sirenYelp,
    onPressed = function()
        if sirenDebounce then return end
        if not isVehAllowed(false) then return end

        local state = Entity(cache.vehicle).state

        if not state.stateEnsured then return end

        if state.keyLock then
            sendAudio('Locked_Press', 0.2)
            notify(('~o~Reminder~s~: Sirenbox is locked. Press %s to unlock.'):format(getKeyLabel(`+keyLock`)))

            return
        end

        sirenDebounce = true
        SetTimeout(DEBOUNCE_MS, function() sirenDebounce = false end)

        local newSirenMode = state.sirenMode == 2 and 0 or 2

        sendHud('yelp', newSirenMode == 2)

        if currentSirenboxUi == 'smart-controller-siren-box' and GetIsVehicleEngineRunning(cache.vehicle) then
            sendHud('standby', newSirenMode == 2)
        end

        sendAudio(Config.Sirens[currentSiren].upgradeSound, 0.5)

        state:set('sirenMode', newSirenMode, true)
    end
})

if Config.useTertiaryTone then
    lib.addKeybind({
        name = 'sirenPriority',
        description = 'Priority siren',
        defaultKey = Config.Controls.sirenPriority,
        onPressed = function()
            if not isVehAllowed(false) then return end

            local state = Entity(cache.vehicle).state

            if not state.stateEnsured then return end

            if state.keyLock then
                sendAudio('Locked_Press', 0.2)
                notify(('~o~Reminder~s~: Sirenbox is locked. Press %s to unlock.'):format(getKeyLabel(`+keyLock`)))

                return
            end

            local newSirenMode = state.sirenMode == 3 and 0 or 3

            sendHud('priority', newSirenMode == 3)

            if currentSirenboxUi == 'smart-controller-siren-box' and GetIsVehicleEngineRunning(cache.vehicle) then
                sendHud('standby', newSirenMode == 3)
            end

            sendAudio(Config.Sirens[currentSiren].upgradeSound, 0.5)

            state:set('sirenMode', newSirenMode, true)
        end
    })
end

lib.addKeybind({
    name = 'hazards',
    description = 'Hazards',
    defaultKey = Config.Controls.hazards,
    onPressed = function()
        if not isVehAllowed(true) then return end

        local state = Entity(cache.vehicle).state

        if not state.stateEnsured then return end

        SetTimeout(750, function()
            if not IsControlPressed(0, 202) then return end

            if not state.hazards then
                indicatorL = false
                indicatorR = false
                state:set('indicatorL', false, true)
                state:set('indicatorR', false, true)
            end

            state:set('hazards', not state.hazards, true)

            sendAudio(('Hazards_%s'):format(state.hazards and 'On' or 'Off'), 0.09)
        end)
    end
})

lib.addKeybind({
    name = 'keyLock',
    description = 'Sirenbox lock',
    defaultKey = Config.Controls.keyLock,
    onPressed = function()
        if not isVehAllowed(false) then return end

        local state = Entity(cache.vehicle).state

        if not state.stateEnsured then return end

        state:set('keyLock', not state.keyLock, true)
        sendAudio('Key_Lock', 0.25)

        sendHud('keyLock', state.keyLock)

        notify(state.keyLock and 'Sirenbox locked.' or 'Sirenbox unlocked.')
    end
})

local function applyStageExtras(vehicle, extrasToDisable, extrasToEnable)
    if extrasToDisable and extrasToEnable then
        -- Build a lookup of park extras so we don't overwrite them while park mode is active
        local parkExtrasLookup = {}
        local state = Entity(vehicle).state
        if state.park then
            local profile = getVehicleProfile(GetEntityModel(vehicle))
            if profile and profile.parkConfig then
                local parkExtras = profile.parkConfig.useTimeBasedParkModes
                    and mergeExtras(profile.parkConfig.dayParkModeExtras or {}, profile.parkConfig.nightParkModeExtras or {})
                    or (profile.parkConfig.parkModeExtras or {})
                for _, e in ipairs(parkExtras) do
                    parkExtrasLookup[e] = true
                end
            end
        end

        for _, extra in ipairs(extrasToDisable) do
            if not parkExtrasLookup[extra] then
                SetVehicleExtra(vehicle, extra, 1)
            end
        end
        for _, extra in ipairs(extrasToEnable) do
            if not parkExtrasLookup[extra] then
                SetVehicleExtra(vehicle, extra, 0)
            end
        end
    end
end

local function handleStageChange(newStage)
    local state = Entity(cache.vehicle).state
    local vehicleModel = GetEntityModel(cache.vehicle)
    local extrasToEnable = {}
    local extrasToDisable = {}

    local profile = getVehicleProfile(vehicleModel)
    if not profile then return end

    if newStage == 1 then
        extrasToEnable = profile.stage1Extras or {}
        extrasToDisable = mergeExtras(
            profile.stage2Extras or {},
            profile.stage3Extras or {}
        )
    elseif newStage == 2 then
        extrasToEnable = profile.stage2Extras or {}
        extrasToDisable = mergeExtras(
            profile.stage3Extras or {},
            profile.stage1Extras or {}
        )
    elseif newStage == 3 then
        extrasToEnable = profile.stage3Extras or {}
        extrasToDisable = mergeExtras(
            profile.stage2Extras or {},
            profile.stage1Extras or {}
        )
    end

    if newStage == 0 then
        state:set('lightsOn', false, true)
    elseif state.stage == 0 then
        state:set('lightsOn', true, true)
    end

    lib.print.verbose('New Stage: ', newStage)
    lib.print.verbose('Extras to enable: ', table.concat(extrasToEnable, ', '))
    lib.print.verbose('Extras to disable: ', table.concat(extrasToDisable, ', '))

    applyStageExtras(cache.vehicle, extrasToDisable, extrasToEnable)

    SendNUIMessage({ _type = 'hud', item = 'slide', stage = newStage })

    state:set('stage', newStage, true)
end

cycleStage = lib.addKeybind({
    name = 'cycleStage',
    description = 'Cycle Stage',
    defaultKey = Config.Controls.cycleStage,
    onPressed = function()
        if not isVehAllowed(false) then return end
        local state = Entity(cache.vehicle).state
        if not state.stateEnsured then return end
        if state.keyLock then
            sendAudio('Locked_Press', 0.2)
            notify(('~o~Reminder~s~: Sirenbox is locked. Press %s to unlock.'):format(getKeyLabel(`+keyLock`)))

            return
        end

        local previousStage = state.stage
        local newStage = previousStage == 3 and 0 or previousStage + 1
        handleStageChange(newStage)

        local file = Config.Sirens[currentSiren].onSound
        local volume = 0.4

        if newStage == 0 then
            file = Config.Sirens[currentSiren].offSound

            if currentSirenboxUi == 'smart-controller-siren-box' then
                file = Config.Sirens[currentSiren].stage3OffSound
                volume = 0.15
            elseif currentSirenboxUi == 'code3-z3-siren-box' then
                file = Config.Sirens[currentSiren].stage3OffSound
                volume = 0.15
            end
        end

        sendAudio(file, volume)
    end
})

lib.addKeybind({
    name = 'manualSiren',
    description = 'Manual Siren',
    defaultKey = Config.Controls.sirenManual,
    onPressed = function()
        if not isVehAllowed(false) then return end

        local state = Entity(cache.vehicle).state
        if not state.stateEnsured then return end
        if state.keyLock then
            sendAudio('Locked_Press', 0.2)
            notify(('~o~Reminder~s~: Sirenbox is locked. Press %s to unlock.'):format(getKeyLabel(`+keyLock`)))
            return
        end

        previousSirenMode = state.sirenMode
        state:set('sirenMode', 4, true)

        sendAudio(Config.Sirens[currentSiren].pressSound, 0.7)
        sendHud('manual', true)
    end,
    onReleased = function()
        if not isVehAllowed(false) then return end

        local state = Entity(cache.vehicle).state
        if previousSirenMode ~= 4 then
            state:set('sirenMode', previousSirenMode, true)
        end

        sendHud('manual', false)
    end
})

lib.addKeybind({
    name = 'rumblerActivate',
    description = 'Activate Rumbler',
    defaultKey = Config.Controls.rumblerActivate,
    onPressed = function()
        if rumblerDebounce then return end
        local profile = getVehicleProfile(GetEntityModel(cache.vehicle))
        if not profile then return end

        local state = Entity(cache.vehicle).state

        if not state.stateEnsured then return end

        if not profile.useLowFreqTones then return end

        if state.keyLock then
            sendAudio('Locked_Press', 0.2)
            notify(('~o~Reminder~s~: Sirenbox is locked. Press %s to unlock.'):format(getKeyLabel(`+keyLock`)))

            return
        end

        rumblerDebounce = true
        SetTimeout(DEBOUNCE_MS, function() rumblerDebounce = false end)

        sendAudio(Config.Sirens[currentSiren].pressSound, 0.7)
        sendHud('rumbler', not state.rumbler)

        local currentMode = state.sirenMode
        local currentHorn = state.horn
        state:set('rumbler', not state.rumbler, true)

        if currentMode > 0 then
            state:set('sirenMode', 0, true)
            Wait(50)
            state:set('sirenMode', currentMode, true)
        end

        if currentHorn then
            state:set('horn', false, true)
            Wait(50)
            state:set('horn', true, true)
        end
    end
})

lib.addKeybind({
    name = 'fourthTone',
    description = 'Fourth tone',
    defaultKey = Config.Controls.fourthTone,
    onPressed = function()
        if not isVehAllowed(false) then return end

        local state = Entity(cache.vehicle).state

        if not state.stateEnsured then return end

        if state.keyLock then
            sendAudio('Locked_Press', 0.2)
            notify(('~o~Reminder~s~: Sirenbox is locked. Press %s to unlock.'):format(getKeyLabel(`+keyLock`)))

            return
        end

        local newSirenMode = state.sirenMode == 5 and 0 or 5

        sendHud('fourth', newSirenMode == 5)

        if currentSirenboxUi == 'smart-controller-siren-box' and GetIsVehicleEngineRunning(cache.vehicle) then
            sendHud('standby', newSirenMode == 5)
        end

        sendAudio(Config.Sirens[currentSiren].upgradeSound, 0.5)

        state:set('sirenMode', newSirenMode, true)
    end
})

lib.addKeybind({
    name = 'fifthTone',
    description = 'Fifth tone',
    defaultKey = Config.Controls.fifthTone,
    onPressed = function()
        local state = checkVehicleState(false)
        if not state then return end
        local newSirenMode = state.sirenMode == 6 and 0 or 6
        sendHud('fifth', newSirenMode == 6)
        if currentSirenboxUi == 'smart-controller-siren-box' and GetIsVehicleEngineRunning(cache.vehicle) then
            sendHud('standby', newSirenMode == 6)
        end
        sendAudio(Config.Sirens[currentSiren].upgradeSound, 0.5)
        state:set('sirenMode', newSirenMode, true)
    end
})

lib.addKeybind({
    name = 'sixthTone',
    description = 'Sixth tone',
    defaultKey = Config.Controls.sixthTone,
    onPressed = function()
        local state = checkVehicleState(false)
        if not state then return end
        local newSirenMode = state.sirenMode == 7 and 0 or 7
        sendHud('sixth', newSirenMode == 7)
        if currentSirenboxUi == 'smart-controller-siren-box' and GetIsVehicleEngineRunning(cache.vehicle) then
            sendHud('standby', newSirenMode == 7)
        end
        sendAudio(Config.Sirens[currentSiren].upgradeSound, 0.5)
        state:set('sirenMode', newSirenMode, true)
    end
})

local function isController()
    return not IsUsingKeyboard(0)
end

local CONTROLLER = {
    DPAD_LEFT = 174,   -- D-Pad Left
    DPAD_DOWN = 173,   -- D-Pad Down
    B = 194,           -- B button
    LSTICK = 196,      -- Left Stick Press
}

local function addControllerBind(_, control, action)
    CreateThread(function()
        while true do
            if isController() and IsControlJustPressed(0, control) and isVehAllowed(false) then
                action()
            end
            Wait((cache.vehicle and isController()) and 0 or 500) -- PERF: only poll the pad in a vehicle WITH a controller
        end
    end)
end

-- Stage lights: D-Pad Left
addControllerBind('controller_stage_lights', CONTROLLER.DPAD_LEFT, function()
    local state = Entity(cache.vehicle).state
    if not state.stateEnsured or state.keyLock then return end
    local previousStage = state.stage
    local newStage = previousStage == 3 and 0 or previousStage + 1
    handleStageChange(newStage)
    local file = Config.Sirens[currentSiren].onSound
    local volume = 0.4
    if newStage == 0 then
        file = Config.Sirens[currentSiren].offSound
        if currentSirenboxUi == 'smart-controller-siren-box' or currentSirenboxUi == 'code3-z3-siren-box' then
            file = Config.Sirens[currentSiren].stage3OffSound
            volume = 0.15
        end
    end
    sendAudio(file, volume)
end)

-- Wail: D-Pad Down (only way to turn siren on/off)
addControllerBind('controller_wail', CONTROLLER.DPAD_DOWN, function()
    local state = Entity(cache.vehicle).state
    if not state.stateEnsured or state.keyLock then return end
    if state.sirenMode == 0 then
        -- Siren is off, turn on wail
        sendHud('wail', true)
        if currentSirenboxUi == 'smart-controller-siren-box' and GetIsVehicleEngineRunning(cache.vehicle) then
            sendHud('standby', true)
        end
        sendAudio(Config.Sirens[currentSiren].upgradeSound, 0.5)
        state:set('sirenMode', 1, true)
    else
        -- Siren is on, turn off
        sendHud('wail', false)
        sendHud('yelp', false)
        sendHud('priority', false)
        sendHud('manual', false)
        sendHud('standby', false)
        sendAudio(Config.Sirens[currentSiren].downgradeSound or Config.Sirens[currentSiren].offSound, 0.5)
        state:set('sirenMode', 0, true)
    end
end)

-- Siren Cycle: B
CreateThread(function()
    local holdStart = 0
    local manualActive = false
    local tapThreshold = 200 -- ms
    while true do
        if isController() and isVehAllowed(false) then
            if IsControlJustPressed(0, CONTROLLER.B) then
                holdStart = GetGameTimer()
                manualActive = false
            end
            if IsControlPressed(0, CONTROLLER.B) then
                if not manualActive and (GetGameTimer() - holdStart) >= tapThreshold then
                    -- Hold: manual siren
                    local state = Entity(cache.vehicle).state
                    if not state.stateEnsured or state.keyLock then goto skip end
                    previousSirenMode = state.sirenMode
                    state:set('sirenMode', 4, true)
                    sendAudio(Config.Sirens[currentSiren].pressSound, 0.7)
                    sendHud('manual', true)
                    manualActive = true
                end
            else
                if holdStart > 0 then
                    local elapsed = GetGameTimer() - holdStart
                    if elapsed < tapThreshold then
                        -- Tap: cycle siren modes (only if siren is on)
                        local state = Entity(cache.vehicle).state
                        if not state.stateEnsured or state.keyLock or state.sirenMode == 0 then goto skip end
                        local nextMode = 1
                        if state.sirenMode == 1 then
                            nextMode = 2
                        elseif state.sirenMode == 2 then
                            nextMode = Config.useTertiaryTone and 3 or 1
                        elseif state.sirenMode == 3 then
                            nextMode = 1
                        elseif state.sirenMode == 4 then
                            nextMode = 1
                        else
                            nextMode = 1
                        end
                        sendHud('wail', nextMode == 1)
                        sendHud('yelp', nextMode == 2)
                        if Config.useTertiaryTone then
                            sendHud('priority', nextMode == 3)
                        end
                        if currentSirenboxUi == 'smart-controller-siren-box' and GetIsVehicleEngineRunning(cache.vehicle) then
                            sendHud('standby', nextMode == 1 or nextMode == 2 or nextMode == 3)
                        end
                        sendAudio(Config.Sirens[currentSiren].upgradeSound, 0.5)
                        state:set('sirenMode', nextMode, true)
                    elseif manualActive then
                        -- Release after hold: stop manual siren
                        local state = Entity(cache.vehicle).state
                        sendHud('manual', false)
                        if previousSirenMode ~= 4 then
                            state:set('sirenMode', previousSirenMode, true)
                        end
                        manualActive = false
                    end
                    holdStart = 0
                end
            end
        else
            holdStart = 0
            manualActive = false
        end
        ::skip::
        Wait((cache.vehicle and isController()) and 0 or 500) -- PERF: only poll in a vehicle WITH a controller
    end
end)

-- AIRHORN
CreateThread(function()
    local airhornActive = false
    while true do
        if isController() and isVehAllowed(false) then
            if IsDisabledControlPressed(0, 86) then
                if not airhornActive then
                    local profile = getVehicleProfile(GetEntityModel(cache.vehicle))
                    if profile then
                        local state = Entity(cache.vehicle).state
                        if state.stateEnsured and not state.keyLock then
                            if state.sirenMode > 0 then
                                restoreSiren = state.sirenMode
                                state:set('sirenMode', 0, true)
                            end
                            sendAudio(Config.Sirens[currentSiren].pressSound, 0.7)
                            sendHud('airhorn', true)
                            state:set('horn', true, true)
                            airhornActive = true
                        end
                    end
                end
            else
                if airhornActive then
                    local state = Entity(cache.vehicle).state
                    state:set('horn', false, true)
                    if restoreSiren > 0 then
                        state:set('sirenMode', restoreSiren, true)
                        restoreSiren = 0
                    end
                    sendHud('airhorn', false)
                    airhornActive = false
                end
            end
        else
            airhornActive = false
        end
        Wait((cache.vehicle and isController()) and 0 or 500) -- PERF: only poll in a vehicle WITH a controller
    end
end)

AddEventHandler('onResourceStop', function(resourceName)
    if cache.resource ~= resourceName then return end

    for i = 1, #Config.SirenAudioBanks do
        lib.print.verbose('Removing siren audio bank: ', Config.SirenAudioBanks[i])
        ReleaseNamedScriptAudioBank(Config.SirenAudioBanks[i])
    end
end)