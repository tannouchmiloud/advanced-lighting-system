local Config = require 'Config'

if not Config.cruiseLightsPlugin then return end

lib.addKeybind({
    name = 'cruise',
    description = 'Cruise lights',
    defaultKey = Config.Controls.cruise,
    onPressed = function()
        if not cache.vehicle then return end

        local state = Entity(cache.vehicle).state
        if not state.stateEnsured then return end
        local profile = getVehicleProfile(GetEntityModel(cache.vehicle))
        if not profile or not profile.cruiseConfig or not profile.cruiseConfig.useCruiseLights then return end

        if state.keyLock then
            SendNUIMessage({
                _type = 'audio',
                file = 'Locked_Press',
                volume = 0.2
            })
            notify(('~o~Reminder~s~: Sirenbox is locked. Press %s to unlock.'):format(getKeyLabel(`+keyLock`)))

            return
        end

        for i = 1, #profile.cruiseConfig.cruiseLightExtras do
            SetVehicleExtra(cache.vehicle, profile.cruiseConfig.cruiseLightExtras[i], state.cruise)
        end

        for i = 1, #profile.stage1Extras do
            SetVehicleExtra(cache.vehicle, profile.stage1Extras[i], true)
        end

        for i = 1, #profile.stage2Extras do
            SetVehicleExtra(cache.vehicle, profile.stage2Extras[i], true)
        end

        for i = 1, #profile.stage3Extras do
            SetVehicleExtra(cache.vehicle, profile.stage3Extras[i], true)
        end

        for i = 1, #profile.parkConfig.parkModeExtras do
            SetVehicleExtra(cache.vehicle, profile.parkModeExtras[i], true)
        end

        for i = 1, #profile.parkConfig.dayParkModeExtras do
            SetVehicleExtra(cache.vehicle, profile.parkConfig.dayParkModeExtras[i], true)
        end

        for i = 1, #profile.parkConfig.nightParkModeExtras do
            SetVehicleExtra(cache.vehicle, profile.parkConfig.nightParkModeExtras[i], true)
        end

        if state.stage > 0 and state.cruise then
            local currentStage = ('stage%sExtras'):format(state.stage)
            local stageExtras = profile[currentStage]

            if not stageExtras then return end

            for i = 1, #stageExtras do
                ---@diagnostic disable-next-line: param-type-mismatch
                SetVehicleExtra(cache.vehicle, stageExtras[i], false)
            end
        else
            state:set('lightsOn', not state.cruise, true)
        end

        state:set('cruise', not state.cruise, true)

        SendNUIMessage({
            _type  = 'audio',
            file   = Config.Sirens[currentSiren].pressSound,
            volume = 0.7
        })

        SendNUIMessage({
            _type = 'hud',
            item = 'cruise',
            state = state.cruise
        })
    end
})