-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38798785, "Echelon of the Fire Kings", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 3 FIRE monsters (1 Beast, 1 Beast-Warrior, 1 Winged Beast), 1 each from your hand, Deck, and GY, but their effects are negated", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "FIRE" }, n = { min = 3, max = 3 } }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "your opponent cannot activate cards or effects when you Normal or Special Summon a \"Fire King\" monster(s).", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
end)
