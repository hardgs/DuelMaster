-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65563871, "Sunvine Healer", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy this card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can gain 600 LP.", operation = function(g) kit.op(g, { op = "heal", n = 600, who = "me" }) end }
end)
