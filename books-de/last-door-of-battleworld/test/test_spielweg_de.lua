local Walk = require("tests.story_walk")

for route = 1, 2 do
    local game = Walk.new("books-de.last-door-of-battleworld.last-door-of-battleworld", 97)
    local env = game.env
    game:play({
        { "hilfe", expect = "Netzen" },
        "wähle iron man",
        { "tipp", expect = "Deckung" },
        { "heb die Kupferspule auf", expect = "Stecker" },
        "geh nach Norden",
        { "norden", expect = "Schüsse" },
        { "benutze die Kupferspule mit dem Schildrelais", expect = "Weg nach Norden" },
        "norden",
        "norden",
        { "norden", expect = "Boot versperrt" },
    })
    assert(env.RPG_PRESET_INDEX == 3 and env.HERE == env.SPAN and not env.EVACUATED)
    game:play({ route == 1 and "rette die Passagiere" or "dreh die Handwinde", "norden" })
    assert(env.EVACUATED and env.HERE == env.MARKET)
    if route == 1 then
        game:play({
            { "untersuche Marktwaage", expect = "bleibt neben der Waage liegen" },
            { "untersuche Waage", expect = "Messing-Klöppel" },
            "nimm Messing-Klöppel", "norden", "norden", "norden",
            { "ziehe Hebel", expect = "Lest zuerst Dooms Pläne" },
            { "lies Dooms Pläne", expect = "zum Planeten zurück" },
            "ziehe Hebel", "süden", "süden", "süden",
        })
        assert(env.LOC(env.CLAPPER) == env.WINNER and env.BW_PLAN_READ and not env.BW_WON)
    end
    if route == 1 then
        game:play({ { "dreh den Spiegel", expect = "Markierungen" } })
        assert(not env.BW_ALIGNED)
        game:play({ "untersuche den Spiegel", { "dreh den Spiegel", expect = "Lichtstrahl" } })
    else
        game:play({ "öffne die Kiste", "nimm die Zelle", "osten",
            "steck die Zelle in die Steckdose", "westen" })
        assert(env.BW_CHARGED)
    end
    game:play({ "osten", "norden", "benutze die Fahrgasttafel" })
    local passengerScore = env.SCORE
    game:play({ { "lies die Fahrgasttafel", expect = "Ruderbootpassagiere" } })
    assert(env.BW_PASSENGERS_READ and env.SCORE == passengerScore)
    game:play({ "süden", "westen", "süden", "süden",
        { "untersuche Treppe", expect = "bemalte Hebel" },
        { route == 1 and "oben" or "klettere Treppe", expect = "KAMM" },
        route == 1 and "zieh den Kammhebel" or "zieh den Kanalhebel",
        "unten", "norden", "norden", "westen", "norden",
        { "tipp", expect = "Haushalte sind noch ungeklärt" },
        "benutze die Familientafel" })
    local familyScore = env.SCORE
    game:play({ { "lies die Familientafel", expect = "Musterungsrolle" } })
    assert(env.BW_FAMILIES_MATCHED and env.SCORE == familyScore)
    game:play({
        { "tipp", expect = "noch keine Säcke" },
        "norden", "zieh die Getreideschaufel",
        { "tipp", expect = "Säcke sind gefüllt" },
        "norden", "öffne die Rationentruhe",
        { "tipp", expect = "Signal am Torhaus" },
        "norden", "lies die Musterungsrolle",
        { "tipp", expect = "auf der richtigen Route erfasst" },
        "osten", "öffne das Empfangstor", "unten", "norden",
        { "nimm das Angebot an", expect = "Bedingungen noch nicht gelesen" },
        { "lies das Angebot", expect = "Doom wartet auf eure Antwort" },
        { "lehne das Angebot ab", expect = "Dann findet euren eigenen Weg" },
        "benutze den Webstuhl" })
    assert(env.BW_EVAC_ROUTE == route and env.BW_WON == route and game.finishes == 1, game.output)
end

local bargain = Walk.new("books-de.last-door-of-battleworld.last-door-of-battleworld", 97)
bargain:play({
    "wähle iron man", "nimm die Kupferspule", "norden", "benutze die Kupferspule mit dem Schildrelais",
    "norden", "norden", "rette die Passagiere", "norden", "norden", "lies das Angebot",
    { "nimm das Angebot an", expect = "DAS ENDE: DOOMS HANDEL" },
})
assert(bargain.env.BW_WON == 4 and bargain.finishes == 1)

print("ok - beide deutschen Evakuierungswege und Dooms Handel erreicht")
