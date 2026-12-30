-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95602345, "Kairyu-Shin's Dark Reef", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon up to 2 monsters with different names from your hand and/or Deck, that mention \"Umi\" or are WATER Normal Monsters, in Defense Position, then if your opponent controls a monster", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", attribute = "WATER", names = { "umi" }, isNormal = true }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
