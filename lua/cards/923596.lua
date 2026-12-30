-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(923596, "Geargiarmor", function(c)
  c:ignition{ range = { "monster" }, description = "You can change this card to face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "facedown" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Geargia\" monster from your Deck to your hand, except \"Geargiarmor\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "geargia" }, exclude = "geargiarmor" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
