-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36745317, "Vernusylph of the Awakening Forests", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 EARTH monster from your GY with a different name from that monster, also you cannot activate non-EARTH monster effects for the rest of this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", attribute = "EARTH" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
