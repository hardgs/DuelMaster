-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25166510, "Salamangreat Beat Bison", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
  c:ignition{ range = { "monster" }, description = "return them to the Extra Deck, then", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", faceUp = true, attribute = "FIRE", isLink = true } }) end, operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "you can negate the effects of face-up cards your opponent controls until the end of this turn, up to the number of cards you returned.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
