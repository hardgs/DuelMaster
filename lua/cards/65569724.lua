-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65569724, "Ice Doll Mirror", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 monster from your hand or Deck with the same name as 1 WATER monster you control, also you cannot Special Summon for the rest of this turn after this card resolves, except WATER monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "WATER", exclude = "water monsters" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
