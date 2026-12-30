-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84550369, "Mikanko Shinbu - Noble Twins", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Mikanko\" Ritual Monster from your hand or Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "mikanko" }, isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
