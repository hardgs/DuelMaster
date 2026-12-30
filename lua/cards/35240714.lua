-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35240714, "Saber Combination", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 \"X-Saber\" monster from your hand or Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "x-saber" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 \"X-Saber\" monster from your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "x-saber" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
