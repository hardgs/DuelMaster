-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37955049, "Gaap the Divine Soldier", function(c)
  c:ignition{ range = { "monster" }, description = "this card gains 300 ATK for each, until the end of this turn.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 300, def = 0, dur = "permanent" }) end }
end)
