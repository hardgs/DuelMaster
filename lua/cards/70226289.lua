-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70226289, "Witchcrafter Unveiling", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Witchcrafter\" monster from your hand", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "witchcrafter" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
  c:activate{ range = { "hand" }, description = "You can add this card to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
