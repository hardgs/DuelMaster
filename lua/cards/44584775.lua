-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44584775, "Damage = Reptile", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "you can Special Summon 1 Reptile-Type monster from your Deck with ATK less than or equal to the Battle Damage you took.", condition = function(g) return kit.check_cond(g, { t = "event", event = "damage_dealt", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Reptile" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
