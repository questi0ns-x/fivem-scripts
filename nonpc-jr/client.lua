CreateThread(function()
    while true do
        Wait(0)

        -- Eliminar densidad de NPCs (peatones)
        SetPedDensityMultiplierThisFrame(0.0)
        SetScenarioPedDensityMultiplierThisFrame(0.0, 0.0)

        -- Eliminar tráfico de vehículos
        SetVehicleDensityMultiplierThisFrame(0.0)
        SetRandomVehicleDensityMultiplierThisFrame(0.0)
        SetParkedVehicleDensityMultiplierThisFrame(0.0)

        -- Evitar spawns aleatorios
        SetGarbageTrucks(false)
        SetRandomBoats(false)

        -- Quitar eventos aleatorios
        SetRandomEventFlag(false)

        -- Quitar vehículos lejanos
        SetFarDrawVehicles(false)

        -- Evitar que la policía/NPCs reaccionen
        SetCreateRandomCops(false)
        SetCreateRandomCopsNotOnScenarios(false)
        SetCreateRandomCopsOnScenarios(false)

        -- Desactivar dispatch (policía, ambulancias, etc.)
        for i = 1, 15 do
            EnableDispatchService(i, false)
        end
    end
end)