-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2903036, "Tribute Doll", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Tribute 1 monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", level = 7 }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_attack", dur = "end_turn" }) end }
end)
