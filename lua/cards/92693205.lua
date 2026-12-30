-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92693205, "Geargianchor", function(c)
  c:ignition{ range = { "monster" }, description = "You can change this card to face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "facedown" }) end }
  c:ignition{ range = { "monster" }, description = "You can destroy monsters on the field, up to the number of other \"Geargia\" monsters you currently control.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster", names = { "geargia" } }, n = { min = 1, max = 1 } } }) end }
end)
