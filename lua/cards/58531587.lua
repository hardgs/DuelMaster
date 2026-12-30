-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58531587, "Bubble Bringer", function(c)
  c:quick{ range = { "monster" }, description = "Special Summon those targets.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
