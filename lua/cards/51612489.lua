-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51612489, "Riot's Reason", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "return it to the hand, then the player whose card was added to their hand can Special Summon 1 monster from their hand in face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = false, pos = "defense" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
