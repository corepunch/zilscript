-- Meridian test session helper.
local Walk = require("tests.story_walk")
local City = require("books.blackout-at-meridian.test.city_walk")

local Hero = {}
Hero.module = "books.blackout-at-meridian.blackout-at-meridian"

local Session = {}
Session.__index = Session

function Hero.new(seed)
	local w = Walk.new(Hero.module, seed)
	return setmetatable({ w = w, env = w.env, reports = {} }, Session)
end

function Session:force()
end

local function truthy(v) return v ~= nil and v ~= false and v ~= 0 end

function Session:state()
	local e = self.env
	return { rescued = truthy(e.RESCUED), disabled = truthy(e.DISABLED), boosted = truthy(e.BOOSTED) }
end

function Session:running() return self.w:running() end

function Session:finishCity(crew)
	City.finish(self.w, crew, function(_, command) return self:send(command) end)
end

function Session:send(command)
	assert(self:running(), "story already ended before " .. command)
	local out = self.w.game:resume(command)
	assert(type(out) == "string" and out:match("%S"), command .. " printed nothing")
	assert(not out:find("%f[%a]nil%f[%A]"), command .. " printed nil:\n" .. out)
	self.reports = {}
	self.output = out
	return out
end

function Session:expect(command, text)
	local out = self:send(command)
	assert(out:find(text, 1, true), string.format("%q should print %q but printed:\n%s", command, text, out))
	return out
end

function Session:start()
	assert(self.env.HERE == self.env.BRIDGE)
	return self
end

Hero.truthy = truthy
return Hero
