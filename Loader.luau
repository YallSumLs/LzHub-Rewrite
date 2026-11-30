local HttpService = game:GetService("HttpService")
local placeId = game.PlaceId

local games = {
    [5286116071] = "https://raw.githubusercontent.com/YallSumLs/LzHub-Rewrite/main/Script/5286116071.luau",
}

local url = games[placeId]

if url then
    local success, err = pcall(function()
        loadstring(game:HttpGet(url))()
    end)

    if not success then
        warn("[Loader] Failed to execute script: " .. tostring(err))
    end
else
    warn("[Loader] No script found for PlaceId: " .. tostring(placeId))
end
