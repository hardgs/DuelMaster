-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(100463005, "Time Chain", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy this card during your opponent's 2nd Standby Phase after activation.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
  c:activate{ description = "You can add 1 monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
