return {
    Controls = {
        -- Valid keys: https://docs.fivem.net/docs/game-references/input-mapper-parameter-ids/keyboard/

        -- Lighting/siren equipment controls
        airhorn         = 'E',  -- (Default: E)
        sirenWail       = '6',  -- (Default: 1)
        sirenYelp       = '7',  -- (Default: 2)
        sirenPriority   = '8',  -- (Default: 3)
        sirenManual     = 'R',  -- (Default: R)
        cycleStage      = 'Q',  -- (Default: Q)
        cruise          = 'F5',   -- (Default: F5)
        keyLock         = 'F9',  -- (Default: F9)
        rumblerActivate = '9',  -- (Default: 4)
        fourthTone      = '5',  -- (Default: 5)
        fifthTone       = '6',  -- (Default: 6)
        sixthTone       = '7',  -- (Default: 7)

        -- General vehicle controls
        leftIndicator   = 'MINUS',  -- (Default: MINUS)
        rightIndicator  = 'EQUALS', -- (Default: EQUALS)
        hazards         = 'BACK',  -- (Default: BACK)
    },

    storageSavePrefix = 'siren_controller_storage', -- Example: community_name_siren_controller (THIS MUST BE UNIQUE!!)
    sirenParkKill = true, -- If true, disables sirens when the vehicle is parked (Default: true)
    useTertiaryTone = true, -- If true, will allow the use of a priority/third tone. (Default: true)
    cruiseLightsPlugin = true, -- If true, loads the cruise lights plugin (Default: true)
    automaticParkModePlugin = true, -- If true, loads the automatic park mode plugin (Default: true)
    doorsPlugin = false, -- If true, loads the doors plugin (Default: false)
    brakeExtraPlugin = false, -- If true, loads the brake extras plugin (Default: false)
    reverseExtraPlugin = false, -- If true, loads the reverse extras plugin (Default: false)
    parkModeDelay = 500, -- Time (in ms) before the vehicle will automatically toggle to park mode. I don't reccomend anything lower than 500.(Default: 500)
    healthRepairThreshold = 970, -- The health at which the vehicle will NOT enter park mode, Min: 0, Max: 1000 (Default: 970)
    checkDoors = true, -- If true, will check if any of the vehicle's doors aren't latched before entering park mode. (Default: true)

    SirenPositions = { -- Default HUD positions
        ['smart-controller-siren-box'] = { position = { right = 0, top = 60 }, scale = 0.4 },
        ['code3-z3-siren-box'] = { position = { right = 0, top = 60 }, scale = 0.4 },
        ['whelen-handheld-siren-box'] = { position = { right = -5.9, top = 42 }, scale = 0.1 }
    },

    Sirens = {
        ['Whelen Cencom Sapphire'] = {
            soundset       = 'POLICE3_SOUNDSET', -- Example: 'AWCNAME_SOUNDSET'
            secondarySoundset = 'POLICE4_SOUNDSET', -- Used for low freq tones
            wail           = 'SIREN_SAPPHIRE_WAIL',
            yelp           = 'SIREN_SAPPHIRE_YELP',
            airhorn        = 'SIREN_SAPPHIRE_HORN',
            manual         = 'SIREN_SAPPHIRE_WAIL',
            priority       = 'SIREN_SAPPHIRE_PRIORITY',
            fourthTone     = 'SIREN_SAPPHIRE_FOURTH',
            fifthTone      = 'SIREN_SAPPHIRE_FIFTH',
            sixthTone      = 'SIREN_SAPPHIRE_SIXTH',
            rumblerWail    = 'SIREN_SAPPHIRE_RMBLRWAIL',
            rumblerYelp    = 'SIREN_SAPPHIRE_RMBLRYELP',
            rumblerAirhorn = 'SIREN_SAPPHIRE_RMBLRHORN',
            rumblerPriority = 'SIREN_SAPPHIRE_RMBLRPRIORITY',
            rumblerFourth  = 'SIREN_SAPPHIRE_RMBLRFOURTH',
            rumblerFifth   = 'SIREN_SAPPHIRE_RMBLRFIFTH',
            rumblerSixth   = 'SIREN_SAPPHIRE_RMBLRSIXTH',
            downgradeSound = 'Cencom/Press',
            upgradeSound   = 'Cencom/Press',
            onSound        = 'Cencom/Press',
            offSound       = 'Cencom/Press',
            pressSound     = 'Cencom/Press',
            stage3OffSound = 'Cencom/Press',
            textureDict    = 'whelen-handheld-siren-box'
        },

        ['Federal Signal SSP3000B'] = {
            soundset       = 'POLICE5_SOUNDSET', -- Example: 'AWCNAME_SOUNDSET'
            secondarySoundset = 'POLICE6_SOUNDSET', -- Used for low freq tones
            wail           = 'SIREN_SSP3000_WAIL',
            yelp           = 'SIREN_SSP3000_YELP',
            airhorn        = 'SIREN_SSP3000_HORN',
            priority       = 'SIREN_SSP3000_PRIORITY',
            manual         = 'SIREN_SSP3000_MANUAL',
            fourthTone     = 'SIREN_SSP3000_FOURTH',
            fifthTone      = 'SIREN_SSP3000_FIFTH',
            sixthTone      = 'SIREN_SSP3000_SIXTH',
            rumblerWail    = 'SIREN_SSP3000_RMBLRWAIL',
            rumblerYelp    = 'SIREN_SSP3000_RMBLRYELP',
            rumblerAirhorn = 'SIREN_SSP3000_RMBLRHORN',
            rumblerPriority = 'SIREN_SSP3000_RMBLRPRIORITY',
            rumblerFourth  = 'SIREN_SSP3000_RMBLRFOURTH',
            rumblerFifth   = 'SIREN_SSP3000_RMBLRFIFTH',
            rumblerSixth   = 'SIREN_SSP3000_RMBLRSIXTH',
            downgradeSound = 'SSP3000B/Downgrade',
            upgradeSound   = 'SSP3000B/Upgrade',
            onSound        = 'SSP3000B/On',
            offSound       = 'SSP3000B/Off',
            stage3OffSound = 'SSP3000B/Stage3Off',
            pressSound     = 'SSP3000B/Press',
            textureDict    = 'smart-controller-siren-box'
        },

        ['Code 3 Z3'] = {
            soundset       = 'POLICE1_SOUNDSET', -- Example: 'AWCNAME_SOUNDSET'
            secondarySoundset = 'POLICE2_SOUNDSET', -- Used for low freq tones
            wail           = 'SIREN_Z3_WAIL',
            yelp           = 'SIREN_Z3_YELP',
            priority       = 'SIREN_Z3_PRIORITY',
            airhorn        = 'SIREN_Z3_HORN',
            manual         = 'SIREN_Z3_WAIL',
            fourthTone     = 'SIREN_Z3_FOURTH',
            fifthTone      = 'SIREN_Z3_FIFTH',
            sixthTone      = 'SIREN_Z3_SIXTH',
            rumblerWail    = 'SIREN_Z3_RMBLRWAIL',
            rumblerYelp    = 'SIREN_Z3_RMBLRYELP',
            rumblerAirhorn = 'SIREN_Z3_RMBLRHORN',
            rumblerPriority = 'SIREN_Z3_RMBLRPRIORITY',
            rumblerFourth  = 'SIREN_Z3_RMBLRFOURTH',
            rumblerFifth   = 'SIREN_Z3_RMBLRFIFTH',
            rumblerSixth   = 'SIREN_Z3_RMBLRSIXTH',
            downgradeSound = 'Code3Z3/Downgrade',
            upgradeSound   = 'Code3Z3/Upgrade',
            onSound        = 'Code3Z3/On',
            offSound       = 'Code3Z3/Off',
            pressSound     = 'Code3Z3/Press',
            stage3OffSound = 'Code3Z3/Stage3Off',
            textureDict    = 'code3-z3-siren-box'
        },
    },

    SirenAudioBanks = { -- All AWCs that should be loaded. THERE IS A HARDCAPPED LIMIT OF 7 LOADED AWCS!!! THIS IS A GAME LIMITATION
        'DLC_SIREN_CONTROLLER_SIRENS\\POLICE1',
        'DLC_SIREN_CONTROLLER_SIRENS\\POLICE2',
        'DLC_SIREN_CONTROLLER_SIRENS\\POLICE3',
        'DLC_SIREN_CONTROLLER_SIRENS\\POLICE4',
        'DLC_SIREN_CONTROLLER_SIRENS\\POLICE5',
        'DLC_SIREN_CONTROLLER_SIRENS\\POLICE6'
    },

    EquipmentSetups = { -- Equipment setups for each vehicle
    ['leg11cvpi'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg11cvpist'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg11cvpist'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg14chargerst'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg18durango'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg18durangost'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg18f150'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg18f150st'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg18fpis'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg18fpisst'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg18tahoe'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg18tahoest'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg19fpiu'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg19fpiust'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg20F250'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg20F250st'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg20fpiu'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg20fpiust'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg23charger'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg23chargerst'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg25durango'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg25durangost'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg25F150'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg25F150st'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg25fpiu'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg25fpiust'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {},
        stage2Extras = {},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {2},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 9},
            nightParkModeExtras = {10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg25silverado'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg25silveradost'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg25tahoe'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leg25tahoest'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['leggator'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },

    ['legTrailer'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },
    -- legacy k9
    ['leg18tahoek9'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },
    ['leg18tahoek9st'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },
    ['leg20F250k9'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },
    ['leg20F250k9st'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },
    ['leg23chargerk9'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },
    ['leg23chargerk9st'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },
    ['leg25durangok9'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },
    ['leg25durangok9st'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },
    ['leg25fpiuk9'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },
    ['leg25fpiuk9st'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },
    ['leg25tahoek9'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },
    ['leg25tahoek9st'] = {
        siren = 'Whelen Cencom Sapphire',
        stage1Extras = {4},
        stage2Extras = {3},
        stage3Extras = {3, 4},
        extrasToBeEnabledOnSpawn = {11, 12},
        useLowFreqTones = true,
        parkConfig = {
            useParkMode = true,
            useTimeBasedParkModes = true,
            parkModeExtras = {1, 10},
            driveModeExtras = {3, 4},
            dayParkModeExtras = {1, 2},
            nightParkModeExtras = {1, 10},
            carsToSyncWith = {``}
        },
        cruiseConfig = {
            useCruiseLights = true,
            cruiseLightExtras = {5}
        },
        doorConfig = {
            useDoorExtras = false,
            driverSide = { enable = {}, disable = {} },
            passSide = { enable = {}, disable = {} },
            trunk = { enable = {}, disable = {} }
        },
        brakeConfig = {
            useBrakeExtras = false,
            brakeExtras = { enable = {}, disable = {} }
        },
        reverseConfig = {
            useReverseExtras = false,
            reverseExtras = { enable = {}, disable = {} }
        }
    },


        -- =============================================
        -- 26 Legacy Pack vehicles
        -- Replace the spawn names below with the exact
        -- model names from the pack's vehicles.meta
        -- =============================================
        ['nkscout'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkaleutian'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkbuffalo2'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkbuffalo4'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkdoradoac'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkfugitive'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkgauntlet4'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkgranger2'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkgtx'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nksadler'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkvigero2'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkstanier'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkscout2013'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkbuffalost'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkbf400'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkblazer2'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkshinobi'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkverus'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkscout2020um'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nkscout2020'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['nktorrence'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
        ['lspdr1200'] = {
            siren = 'Federal Signal SSP3000B',
            stage1Extras = {},
            stage2Extras = {},
            stage3Extras = {},
            extrasToBeEnabledOnSpawn = {},
            useLowFreqTones = true,
            parkConfig = {
                useParkMode = true,
                useTimeBasedParkModes = true,
                parkModeExtras = {},
                driveModeExtras = {},
                dayParkModeExtras = {},
                nightParkModeExtras = {},
                carsToSyncWith = {``}
            },
            cruiseConfig = {
                useCruiseLights = true,
                cruiseLightExtras = {}
            },
            doorConfig = {
                useDoorExtras = false,
                driverSide = { enable = {}, disable = {} },
                passSide = { enable = {}, disable = {} },
                trunk = { enable = {}, disable = {} }
            },
            brakeConfig = {
                useBrakeExtras = false,
                brakeExtras = { enable = {}, disable = {} }
            },
            reverseConfig = {
                useReverseExtras = false,
                reverseExtras = { enable = {}, disable = {} }
            }
        },
    },

}