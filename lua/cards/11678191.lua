-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11678191, "Protective Soul Ailin", function(c)
  c:ignition{ range = { "monster" }, description = "destroy this card instead.)", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
