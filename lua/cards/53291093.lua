-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53291093, "Mysterious Triangle", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy 1 monster on the field with an A-Counter.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
  c:activate{ range = { "hand" }, description = "you can Special Summon 1 Level 4 \"Alien\" monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "alien" }, level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
