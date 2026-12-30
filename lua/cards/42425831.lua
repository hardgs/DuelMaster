-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42425831, "Sealing Ceremony of Raiton", function(c)
  c:ignition{ range = { "monster" }, description = "banish those targets.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
