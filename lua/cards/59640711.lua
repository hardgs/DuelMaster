-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59640711, "Speedroid Den-Den Daiko Duke", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish this card from your Graveyard;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "speedroid" }, exclude = "speedroid den-den daiko duke", typeInc = "Tuner" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
