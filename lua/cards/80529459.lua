-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80529459, "Scrap Raptor", function(c)
  c:ignition{ range = { "monster" }, description = "destroy it, also, during your Main Phase this turn", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Scrap Factory\" or 1 non-Tuner \"Scrap\" monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "scrap factory" }, nonTuner = true, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
