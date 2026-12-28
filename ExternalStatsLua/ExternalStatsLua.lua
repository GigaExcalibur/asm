--local turn = emu.memory.wram:read16(0x2bcf0 + 0x10)
--print(turn)

local Game = {
	new = function (self, game)
		self.__index = self
		setmetatable(game, self)
		return game
	end
}

local state = {}

function setupPanel(w, h, x, y)
	local panel = {}
	panel.layer = canvas:newLayer(w, h)
	panel.layer:setPosition(x, y)
	panel.painter = image.newPainter(panel.layer.image)
	panel.painter:setFill(true)
	panel.painter:setFillColor(0xFFFFFFFF)
	panel.painter:setBlend(false)
	return panel
end

function state.update()
	local battleActor = 0x0203A4EC
	local maxHp = emu:read8(battleActor + 0x12)
	local currentHp = emu:read8(battleActor + 0x13)
	local res = emu:read8(battleActor + 0x18)
	local atk = emu:read16(battleActor + 0x5A)
	local def = emu:read16(battleActor + 0x5C)
	local as = emu:read16(battleActor + 0x5E)
	local hit = emu:read16(battleActor + 0x60)
	local avo = emu:read16(battleActor + 0x62)
	local crit = emu:read16(battleActor + 0x66)
	local ddg = emu:read16(battleActor + 0x68)

	state.area.painter:setFillColor(0xFF000000)
	state.area.painter:drawRectangle(0, 0, 240, 160)
	state.area.painter:setFillColor(0xFFFFFFFF)
	
	state.area.painter:drawText("HP", 1, 17, C.ALIGN.TOP | C.ALIGN.LEFT)
	state.area.painter:drawText("Atk", 1, 31, C.ALIGN.TOP | C.ALIGN.LEFT)
	state.area.painter:drawText("AS", 1, 45, C.ALIGN.TOP | C.ALIGN.LEFT)
	state.area.painter:drawText("Def", 1, 59, C.ALIGN.TOP | C.ALIGN.LEFT)
	state.area.painter:drawText("Res", 1, 73, C.ALIGN.TOP | C.ALIGN.LEFT)
	state.area.painter:drawText("Hit", 1, 87, C.ALIGN.TOP | C.ALIGN.LEFT)
	state.area.painter:drawText("Avo", 1, 101, C.ALIGN.TOP | C.ALIGN.LEFT)
	state.area.painter:drawText("Crit", 1, 115, C.ALIGN.TOP | C.ALIGN.LEFT)
	state.area.painter:drawText("Ddg", 1, 129, C.ALIGN.TOP | C.ALIGN.LEFT)
	
	state.area.painter:drawText("/", 41, 17, C.ALIGN.TOP | C.ALIGN.RIGHT)
	if(maxHp > 80) then
		state.area.painter:drawText("--", 55, 17, C.ALIGN.TOP | C.ALIGN.RIGHT)
	else
		state.area.painter:drawText(tostring(maxHp), 55, 17, C.ALIGN.TOP | C.ALIGN.RIGHT)
	end
	
	if(currentHp > 80) then
		state.area.painter:drawText("--", 33, 17, C.ALIGN.TOP | C.ALIGN.RIGHT)
	else
		state.area.painter:drawText(tostring(currentHp), 33, 17, C.ALIGN.TOP | C.ALIGN.RIGHT)
	end

	state.area.painter:drawText(tostring(atk), 55, 31, C.ALIGN.TOP | C.ALIGN.RIGHT)
	state.area.painter:drawText(tostring(as), 55, 45, C.ALIGN.TOP | C.ALIGN.RIGHT)
	state.area.painter:drawText(tostring(def), 55, 59, C.ALIGN.TOP | C.ALIGN.RIGHT)
	state.area.painter:drawText(tostring(res), 55, 73, C.ALIGN.TOP | C.ALIGN.RIGHT)
	state.area.painter:drawText(tostring(hit), 55, 87, C.ALIGN.TOP | C.ALIGN.RIGHT)
	state.area.painter:drawText(tostring(avo), 55, 101, C.ALIGN.TOP | C.ALIGN.RIGHT)
	state.area.painter:drawText(tostring(crit), 55, 115, C.ALIGN.TOP | C.ALIGN.RIGHT)
	state.area.painter:drawText(tostring(ddg), 55, 129, C.ALIGN.TOP | C.ALIGN.RIGHT)
	state.area.layer:update()
end

	state.area = setupPanel(56, canvas:screenHeight(), -56, 0)
	state.area.painter:loadFont(script.dir .. "/gbafe-dialogue.otf")
	state.area.painter:setFontSize(9)
	state.area.painter:setStrokeColor(0xA0000000)
	state.area.painter:setBlend(true)
	state.area.painter:setStrokeWidth(1)

callbacks:add("frame", state.update)
