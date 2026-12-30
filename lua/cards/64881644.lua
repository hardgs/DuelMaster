-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64881644, "Refrain the Melodious Songstress", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Melodious\" monster from your Deck to your hand, except \"Refrain the Melodious Songstress\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "melodious" }, exclude = "refrain the melodious songstress" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "You can place this card in your Pendulum Zone.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "pendulumSet", sel = { t = "self" } }) end }
end)
