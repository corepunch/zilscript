local Walk = require("tests.story_walk")

local locales = {
	books = {
		dirs = { n = "north", e = "east", s = "south", w = "west", u = "up", d = "down" },
		takeLamp = "take the handlamp", switchOn = "turn on the handlamp",
		noCell = "compartment is empty", takeSpanner = "take the spanner",
		takeCell = "take the battery", load = "put the battery in the handlamp",
		takeCard = "take the signal card", readCard = "read the signal card",
		warning = "Three tones mean stop", wave = "wave the handlamp",
		listen = "listen to the receiver", lightReply = "Saw your light.",
		openGrille = "open the grille with the spanner", jammed = "bolts bind",
		takeOilcan = "take the oilcan", oilGrille = "oil the grille with the oilcan",
		oilAntenna = "oil the antenna with the oilcan", hinge = "oil frees the hinge",
		unbolted = "turns both bolts", useCard = "show the signal card to Mina",
		turnout = "circles the gravel turnout", takeHeadset = "take the headset",
		wear = "wear the headset", monitor = "listen to the headset",
		needPower = "needs transmit power", unwear = "take off the headset",
		takeWedge = "take the wedge", prop = "put the wedge under the grille",
		wedged = "jams beneath the spring latch",
	},
	["books-de"] = {
		dirs = { n = "norden", e = "osten", s = "süden", w = "westen", u = "hinauf", d = "hinunter" },
		takeLamp = "nimm die Handlampe", switchOn = "schalte die Handlampe ein",
		noCell = "Batteriefach ist leer", takeSpanner = "nimm den Schlüssel",
		takeCell = "nimm die Batterie", load = "steck die Batterie in die Handlampe",
		takeCard = "nimm die Signalkarte", readCard = "lies die Signalkarte",
		warning = "Drei Töne heißen", wave = "schwenke die Handlampe",
		listen = "höre den Empfänger", lightReply = "Ich habe dein Licht gesehen.",
		openGrille = "öffne das Gitter mit dem Schlüssel", jammed = "Bolzen klemmen",
		takeOilcan = "nimm die Ölkanne", oilGrille = "öle das Gitter mit der Ölkanne",
		oilAntenna = "öle die Antenne mit der Ölkanne", hinge = "macht das Scharnier leichtgängig",
		unbolted = "beide Bolzen los", useCard = "zeige Mina die Signalkarte",
		turnout = "kreist die Schotterbucht", takeHeadset = "nimm den Kopfhörer",
		wear = "trage den Kopfhörer", monitor = "höre den Kopfhörer",
		needPower = "braucht Sendestrom", unwear = "nimm den Kopfhörer ab",
		takeWedge = "nimm den Keil", prop = "steck den Keil unter das Gitter",
		wedged = "klemmt unter dem Federriegel",
	},
}

return function(branch)
	local p = locales[branch]
	local d = p.dirs
	local entrance = branch .. ".night-signal.night-signal"
	local walk = Walk.new(entrance)
	local env = walk.env

	walk:play({
		d.w, p.takeLamp, { p.switchOn, expect = p.noCell },
		d.e, d.e, d.n, p.takeSpanner, d.e, p.takeCell, p.load, p.switchOn,
	})
	assert(env.INQ(env.LAMP_CELL, env.SIGNAL_LAMP))
	assert(env.FSETQ(env.SIGNAL_LAMP, env.ONBIT))

	walk:play({
		d.w, d.s, d.w, d.n, p.takeCard, { p.readCard, expect = p.warning },
		d.n, p.wave, { p.listen, expect = p.lightReply },
		d.s, d.s, d.e, d.e, d.d, { p.openGrille, expect = p.jammed },
	})
	assert(env.HERE == env.LANDING and not env.FSETQ(env.GRILLE, env.OPENBIT))

	walk:play({ d.w, p.takeOilcan, d.e, p.oilGrille, { p.openGrille, expect = p.unbolted }, d.d })
	assert(env.HERE == env.SLUICE and not env.VAULT_DRAINED)
	walk:command(d.u)
	assert(env.HERE == env.LANDING)

	walk:play({
		d.w, d.u, d.e, d.n, { p.useCard, expect = p.turnout }, d.s, d.e, p.takeHeadset,
		p.wear, { p.monitor, expect = p.needPower }, p.unwear, d.n,
		{ p.oilAntenna, expect = p.hinge },
	})
	assert(env.TURNOUT_MARKED and env.IVO_SAW_LIGHT and env.AERIAL_OILED)
	assert(not env.HEADSET_WORN and not env.AERIAL_RAISED)

	local bypass = Walk.new(entrance)
	bypass:play({ d.w, d.n, p.takeWedge, d.s, d.e, d.e, d.e, d.d, d.s, d.w })
	assert(bypass.env.HERE == bypass.env.SLUICE)
	bypass:play({ { p.prop, expect = p.wedged }, d.u })
	assert(bypass.env.HERE == bypass.env.LANDING and not bypass.env.GRILLE_OILED)
	print(branch .. ": added item chains and both ladder routes verified")
end
