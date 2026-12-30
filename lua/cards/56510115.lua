-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56510115, "Solfachord Symphony", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy 1 card your opponent controls, then if you have an odd Pendulum Scale in your Pendulum Zone", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "field", filter = { where = "field", who = "me", kind = "any" }, n = { min = 1, max = 1 } } }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"GranSolfachord\" monster from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "gransolfachord" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
