-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44901281, "Saber Hole", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the Summon of a monster, and destroy it.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) end }
end)
