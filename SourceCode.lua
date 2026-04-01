local currentcolor = love.math.random(2,8)/10
local r = true
local a = 0.1
local myFont
local hour = 0
local minute = 0
local second = 0
local startTime = os.time()

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end

local name = {"TYSM 𓏲ּ𝄢", "Clock++™ by Khoi","I hope you have a good day!","There's hill and valley, just like life.","Despite everything, you're still here!","Have you received a compliment today?"}

function love.load()
    love.graphics.setBackgroundColor(0.08, 0.09, 0.12)
    love.window.setMode(400, 200)
    myFont = love.graphics.newFont(20)
    love.window.setTitle(name[love.math.random(1,#name)])
end

function love.update(dt)
    local dateTable = os.date("*t")
    hour = dateTable.hour
    minute = dateTable.min
    second = dateTable.sec
    
    if r == true then
        currentcolor = currentcolor + (a * dt)
    else
        currentcolor = currentcolor - (a * dt)
    end
    if currentcolor > 1 then currentcolor = 1 end
    if currentcolor < 0 then currentcolor = 0 end
    if currentcolor >= 1.0 or currentcolor <= 0.0 then
        r = not r
    end
    if not love.window.hasFocus() then
        love.timer.sleep(1)
    end
end

function love.draw()
    local red_channel = 1 - currentcolor
    local blue_channel = currentcolor
    love.graphics.setColor(red_channel, 0.8, blue_channel)
    love.graphics.setFont(myFont)
    local clockStr = string.format("%02d:%02d:%02d", hour, minute, second)
    love.graphics.print("Current system time: " .. clockStr,0,0)


    local totalElapsedSeconds = os.time() - startTime
    local eSecond = totalElapsedSeconds % 60
    local eMinute = math.floor(totalElapsedSeconds/60) %60
    local eHour = math.floor(totalElapsedSeconds / 3600)
    local elapseStr = string.format("%02d:%02d:%02d", eHour, eMinute, eSecond)
    love.graphics.print("Elapsed time: " .. elapseStr, 0, 30)
end
