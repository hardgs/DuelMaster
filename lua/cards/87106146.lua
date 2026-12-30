-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87106146, "Damage Gate", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon that target.", condition = function(g) return kit.check_cond(g, { t = "event", event = "damage_dealt", who = "me" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
