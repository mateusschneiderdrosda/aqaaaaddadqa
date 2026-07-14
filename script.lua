-- ============================================================
-- KRYON STYLE MANAGER v3.0 (AUTOMÁTICO)
-- ============================================================

local player = game.Players.LocalPlayer

-- ========== LISTA DE ESTILOS (em ordem de prioridade) ==========
local estilos = {
    "Dark Step",
    "Electric",
    "Water Kung Fu",
    "Dragon Claw",
    "Superhuman",
    "Death Step",
    "Sharkman Karate",
    "Electric Claw",
    "Dragon Talon",
    "God Human"
}

-- ========== FUNÇÃO PARA COMPRAR ESTILO ==========
local function comprarEstilo(nomeEstilo)
    local player = game.Players.LocalPlayer
    local leaderstats = player:FindFirstChild("leaderstats")
    
    if not leaderstats then
        print("❌ Não encontrou leaderstats")
        return false
    end

    -- Verifica se já tem o estilo
    local fightingStyle = player:FindFirstChild("FightingStyle")
    if fightingStyle and fightingStyle:FindFirstChild(nomeEstilo) then
        return true -- já tem, não precisa comprar
    end

    -- Procura o NPC que vende o estilo
    for _, npc in pairs(workspace:GetChildren()) do
        if npc:FindFirstChild("Humanoid") and npc:FindFirstChild("NameTag") then
            if npc.NameTag.Text:match(nomeEstilo) then
                -- Tenta comprar
                local args = { "Buy", nomeEstilo }
                game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Combat"):WaitForChild("BuyStyle"):InvokeServer(unpack(args))
                print("🛒 Comprando " .. nomeEstilo .. "...")
                wait(1)
                return true
            end
        end
    end

    print("⚠️ NPC para " .. nomeEstilo .. " não encontrado (talvez você já tenha comprado)")
    return false
end

-- ========== FUNÇÃO PARA EQUIPAR ESTILO ==========
local function equiparEstilo(nomeEstilo)
    local fightingStyle = player:FindFirstChild("FightingStyle")
    if not fightingStyle then
        print("❌ Não encontrou a pasta FightingStyle")
        return false
    end

    for _, v in pairs(fightingStyle:GetChildren()) do
        if v.Name == nomeEstilo then
            game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Combat"):WaitForChild("EquipStyle"):InvokeServer(v)
            print("✅ Estilo " .. nomeEstilo .. " equipado com sucesso!")
            return true
        end
    end

    return false
end

-- ========== FUNÇÃO PRINCIPAL: COMPRA E EQUIPA TUDO ==========
local function comprarEEquiparTodos()
    print("🔍 Iniciando verificação de estilos...")
    
    local estilosComprados = 0
    local estilosEquipados = 0
    
    for _, estilo in ipairs(estilos) do
        -- Verifica se já tem o estilo
        local fightingStyle = player:FindFirstChild("FightingStyle")
        local jaTem = fightingStyle and fightingStyle:FindFirstChild(estilo)
        
        if jaTem then
            print("✅ Você já possui " .. estilo)
            -- Tenta equipar (se for o melhor que você tem)
            local equipou = equiparEstilo(estilo)
            if equipou then
                estilosEquipados = estilosEquipados + 1
            end
        else
            -- Tenta comprar
            print("🛒 Tentando comprar " .. estilo .. "...")
            local comprou = comprarEstilo(estilo)
            if comprou then
                estilosComprados = estilosComprados + 1
                wait(1) -- delay pra não sobrecarregar
                -- Tenta equipar depois de comprar
                local equipou = equiparEstilo(estilo)
                if equipou then
                    estilosEquipados = estilosEquipados + 1
                end
            end
        end
    end
    
    print("✅ Processo concluído!")
    print("📊 Estilos comprados: " .. estilosComprados)
    print("📊 Estilos equipados: " .. estilosEquipados)
end

-- ========== EXECUTA ==========
comprarEEquiparTodos()
