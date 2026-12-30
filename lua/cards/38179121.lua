-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38179121, "Double Evolution Pill", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Level 7 or higher Dinosaur monster from your hand or Deck, ignoring its Summoning conditions.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Dinosaur", levelMin = 7 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
