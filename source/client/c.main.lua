Stamina = {}
Stamina.__index = Stamina

function Stamina:new(player)
    local self = setmetatable({}, Stamina)
    self.player = player
    self.maxStamina = 100
    self.stamina = self.maxStamina
    self.regenRate = 10
    self.decreaseRate = 20
    self.isRunningKey = false
    self.exhausted = false
    return self
end

function Stamina:getSpeed()
    local vx, vy, vz = getElementVelocity(self.player)
    return math.sqrt(vx*vx + vy*vy + vz*vz) * 1000
end

function Stamina:update(delta)
    if not isElement(self.player) then return end

    if self.exhausted then
        self.isRunningKey = false
    end

    local speed = self:getSpeed()
    local running = speed > 5 and isPedOnGround(self.player) and self.isRunningKey

    if running then
        self.stamina = self.stamina - self.decreaseRate * delta
    else
        self.stamina = self.stamina + self.regenRate * delta
    end

    if self.stamina > self.maxStamina then self.stamina = self.maxStamina end
    if self.stamina < 0 then
        self.stamina = 0
        if not self.exhausted then
            self:exhaust()
        end
    end

    if self.exhausted and self.stamina >= self.maxStamina * 0.5 then
        self:recover()
    end
end

function Stamina:exhaust()
    self.exhausted = true
    toggleAllControls(false, true, false)
    setPedAnimation(self.player, 'FOOD', 'EAT_Vomit_P', -1, true, false, false, false)
end

function Stamina:recover()
    self.exhausted = false
    toggleAllControls(true, true, false)
    setPedAnimation(self.player, false)
end

function Stamina:draw()
    local screenW, screenH = guiGetScreenSize()
    local x, y, w, h = screenW/2 - 100, screenH - 50, 200, 20

    --[[local color = tocolor(0, 255, 0, 200)
    if self.stamina <= self.maxStamina * 0.25 then
        color = tocolor(255, 0, 0, 200)
    elseif self.stamina <= self.maxStamina * 0.5 then
        color = tocolor(255, 255, 0, 200)
    end

    dxDrawRectangle(x, y, w, h, tocolor(0, 0, 0, 150))
    dxDrawRectangle(x, y, w * (self.stamina/self.maxStamina), h, color)--]]
    dxDrawText('Stamina: '..math.floor(self.stamina)..'%', x, y, x+w, y+h, tocolor(255,255,255,255), 1, 'sans', 'center', 'center')
end

PStamina = Stamina:new(localPlayer)

bindKey('space', 'both', function(key, state)
    PStamina.isRunningKey = state == 'down'
end)

local lastTick = getTickCount()
addEventHandler('onClientRender', root, function()
    local now = getTickCount()
    local delta = (now - lastTick) / 1000
    lastTick = now

    PStamina:update(delta)
    PStamina:draw()
end)
