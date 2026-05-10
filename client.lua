CreateThread(function()
    while true do
        Wait(1000)

        -- =====================================
        -- BLOQUEO GLOBAL DE AUDIO
        -- =====================================
        StartAudioScene("FBI_HEIST_H5_MUTE_AMBIENCE_SCENE")
        StartAudioScene("CHARACTER_CHANGE_IN_SKY_SCENE")
        StartAudioScene("MP_HEIST_A_FINALE")

        SetAudioFlag("PoliceScannerDisabled", true)
        SetAudioFlag("DisableFlightMusic", true)
        SetAudioFlag("WantedMusicDisabled", true)
        SetAudioFlag("AllowRadioDuringSwitch", false)

        DistantCopCarSirens(false)
        CancelCurrentPoliceReport()

        -- =====================================
        -- 🔥 BLOQUEO FUERTE DE INTERIORES
        -- (ESTO ES LO QUE QUITA MUSICA DE TIENDAS)
        -- =====================================
        local interiorScenes = {
            "V_CARSHOWROOM",
            "V_CARSHOWROOM_PS",
            "V_OFFICE_LI",
            "V_OFFICE_1",
            "V_OFFICE_2",
            "V_OFFICE_3",
            "V_Michael",
            "V_Franklin",
            "V_Trevor",
            "V_TREVOR_TRAILER",
            "V_MICHAEL_LIVING_ROOM",
            "V_MICHAEL_OFFICE",
            "V_FRANKLIN_HOUSE",
            "MP_HEIST_PLANNING_ROOM",
            "MP_GARAGE_LUXURY",
            "MP_OFFICE_INTERIOR",
            "V_RETAIL_STORE",
            "V_SHOP_GENERAL",
            "V_AMMUNATION"
        }

        for i = 1, #interiorScenes do
            StopAudioScene(interiorScenes[i])
        end

        -- =====================================
        -- ZONAS AMBIENTALES
        -- =====================================
        SetAmbientZoneState("", false, false)
        SetAmbientZoneListState("", false, false)

        -- =====================================
        -- NPCS (solo voz)
        -- =====================================
        local peds = GetGamePool("CPed")

        for i = 1, #peds do
            local ped = peds[i]

            if DoesEntityExist(ped) and not IsPedAPlayer(ped) then
                StopCurrentPlayingAmbientSpeech(ped)
                StopPedSpeaking(ped, true)
                DisablePedPainAudio(ped, true)
            end
        end

        -- =====================================
        -- VEHICULOS NPC
        -- =====================================
        local vehicles = GetGamePool("CVehicle")

        for i = 1, #vehicles do
            local veh = vehicles[i]

            if DoesEntityExist(veh) then
                local driver = GetPedInVehicleSeat(veh, -1)

                if driver ~= 0 and not IsPedAPlayer(driver) then
                    SetVehRadioStation(veh, "OFF")
                    SetVehicleHasMutedSirens(veh, true)
                end
            end
        end
    end
end)