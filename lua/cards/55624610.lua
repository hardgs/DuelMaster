-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55624610, "Scrap Hunter", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy it and send 1 Tuner monster from your Deck to the Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
