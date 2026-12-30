-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70488851, "Vidolium the Unstable Power Patron of Unity", function(c)
  c:ignition{ range = { "spell" }, description = "Destroy this card, and if you do, Special Summon 1 \"Power Patron\" monster from your hand or GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Power Patron\" card from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "power patron" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
