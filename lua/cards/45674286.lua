-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45674286, "Machina Unclaspare", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon it, also you cannot Special Summon for the rest of this turn, except Machine monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
