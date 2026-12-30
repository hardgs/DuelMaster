-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96606246, "Performapal Friendonkey", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower \"Performapal\" monster from your hand or Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "performapal" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
