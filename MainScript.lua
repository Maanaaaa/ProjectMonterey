if identifyexecutor then
    if identifyexecutor() == 'Solara' or identifyexecutor() == 'Xeno' or identifyexecutor() == 'JJSploit' or identifyexecutor() == 'Delta' or identifyexecutor() == 'Codex' or identifyexecutor() == 'Matcha' or identifyexecutor() == 'VegaX' then
        game:GetService('Players').LocalPlayer:Kick('Unsupported executor, switch to real or something. Shitsploits are never getting support. For more info join https://discord.gg/KQ4tkxDhFW.')
    end
end

local placeIds = {'286090429', '101277003916102', '136552669312905', '9872472334'}

if table.find(placeIds, tostring(game.PlaceId)) then
    local suc, res = pcall(function()
        return game:HttpGet('https://raw.soteria.rip/066c7b72723d64d59335d7b9320a8efa')
    end)

    if suc and res and res ~= '404: Not Found' then
        return loadstring(res)()
    end
end

return loadstring(game:HttpGet('https://raw.soteria.rip/052d09b7d034f8cd03cafb57dc24ef29'))()