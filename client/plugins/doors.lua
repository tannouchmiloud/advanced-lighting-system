local doors = {
    [0] = false,
    [1] = false,
    [2] = false,
    [3] = false,
    [4] = false,
    [5] = false
}

CreateThread(function()
    local sleep = 1000

    while true do
        Wait(sleep)

        if not cache.vehicle then
            sleep = 1000
            goto continue
        end

        local profile = getVehicleProfile(GetEntityModel(cache.vehicle))
        if not profile or not profile.doorConfig or not profile.doorConfig.useDoorExtras then
            sleep = 1000
            goto continue
        end

        sleep = 250

        for k, v in pairs(doors) do
            if GetVehicleDoorAngleRatio(cache.vehicle, k) > 0.0 then
                if not v then
                    doors[k] = true
                    if k == 0 and profile.doorConfig.driverSide then
                        for i = 1, #profile.doorConfig.driverSide.enable do
                            SetVehicleExtra(cache.vehicle, profile.doorConfig.driverSide.enable[i], false)
                        end
                        for i = 1, #profile.doorConfig.driverSide.disable do
                            SetVehicleExtra(cache.vehicle, profile.doorConfig.driverSide.disable[i], true)
                        end
                    elseif k == 1 and profile.doorConfig.passSide then
                        for i = 1, #profile.doorConfig.passSide.enable do
                            SetVehicleExtra(cache.vehicle, profile.doorConfig.passSide.enable[i], false)
                        end
                        for i = 1, #profile.doorConfig.passSide.disable do
                            SetVehicleExtra(cache.vehicle, profile.doorConfig.passSide.disable[i], true)
                        end
                    elseif k == 5 and profile.doorConfig.trunk then
                        for i = 1, #profile.doorConfig.trunk.enable do
                            SetVehicleExtra(cache.vehicle, profile.doorConfig.trunk.enable[i], false)
                        end
                        for i = 1, #profile.doorConfig.trunk.disable do
                            SetVehicleExtra(cache.vehicle, profile.doorConfig.trunk.disable[i], true)
                        end
                    end
                end
            else
                if v then
                    doors[k] = false
                    if k == 0 and profile.doorConfig.driverSide then
                        for i = 1, #profile.doorConfig.driverSide.enable do
                            SetVehicleExtra(cache.vehicle, profile.doorConfig.driverSide.enable[i], true)
                        end
                        for i = 1, #profile.doorConfig.driverSide.disable do
                            SetVehicleExtra(cache.vehicle, profile.doorConfig.driverSide.disable[i], true)
                        end
                    elseif k == 1 and profile.doorConfig.passSide then
                        for i = 1, #profile.doorConfig.passSide.enable do
                            SetVehicleExtra(cache.vehicle, profile.doorConfig.passSide.enable[i], true)
                        end
                        for i = 1, #profile.doorConfig.passSide.disable do
                            SetVehicleExtra(cache.vehicle, profile.doorConfig.passSide.disable[i], true)
                        end
                    elseif k == 5 and profile.doorConfig.trunk then
                        for i = 1, #profile.doorConfig.trunk.enable do
                            SetVehicleExtra(cache.vehicle, profile.doorConfig.trunk.enable[i], true)
                        end
                        for i = 1, #profile.doorConfig.trunk.disable do
                            SetVehicleExtra(cache.vehicle, profile.doorConfig.trunk.disable[i], true)
                        end
                    end
                end
            end
        end

        ::continue::
    end
end)