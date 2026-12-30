-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41933425, "Contact Gate", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 2 \"Neo-Spacian\" monsters with different names from your hand, Deck, and/or GY, also, for the rest of this turn you cannot Special Summon monsters from the Extra Deck, except Fusion Monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "neo-spacian" }, exclude = "fusion monsters", isFusion = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
