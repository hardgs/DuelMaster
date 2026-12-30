-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12235475, "Fabled Ashenveil", function(c)
  c:ignition{ range = { "monster" }, description = "You can send 1 card from your hand to the GY;", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 600, def = 0, dur = "permanent" }) end }
end)
