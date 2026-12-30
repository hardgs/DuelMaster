-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44256816, "1st Movement Solo", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Level 4 or lower \"Melodious\" monster from your hand or Deck.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "melodious" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
