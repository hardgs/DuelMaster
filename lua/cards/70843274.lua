-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70843274, "Psychic Processor", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish this card you control;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "field" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Cyberse" }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
