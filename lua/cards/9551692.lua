-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9551692, "Master of Ham", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Flip monster from your hand or Deck in face-down Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = false, pos = "defense" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "grave" }, description = "Special Summon this card in face-down Defense Position, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
