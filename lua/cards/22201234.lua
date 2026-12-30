-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22201234, "Lightsworn Barrier", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can send the top 2 cards of your Deck to the Graveyard", operation = function(g) kit.op(g, { op = "mill", n = 2, who = "me" }) end }
  c:activate{ description = "negate the attack.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
