-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80802524, "Ghostrick Break", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon them in face-down Defense Position.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed", who = "opponent" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "ghostrick" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
