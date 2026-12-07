local HttpService = game:GetService("HttpService")
local URL  = "https://parallax-gate.kjiji4038.workers.dev/load"

local req = request or http_request or (http and http.request)
local hwid = gethwid()

if type(req) ~= "function" then
    return warn("No HTTP function")
end
if not hwid or hwid == "" then
    return warn("No HWID")
end

local res = req({
    Url = URL,
    Method = "POST",
    Headers = { ["Content-Type"] = "application/json" },
    Body = HttpService:JSONEncode({ key = getgenv().KEY, hwid = hwid })
})

print("status:", res.StatusCode)
print("hwid:", tostring(hwid):sub(1, 20) .. "...")

if res.StatusCode ~= 200 then
    return warn("Denied: " .. tostring(res.Body))
end

local fn = loadstring or (getgenv and getgenv().loadstring)
if type(fn) ~= "function" then
    return warn("No loadstring")
end

local chunk, err = fn(res.Body)
if not chunk then
    return warn("Compile error: " .. tostring(err))
end
chunk()
