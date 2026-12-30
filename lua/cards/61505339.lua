-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61505339, "The Creator", function(c)
  c:ignition{ range = { "monster" }, description = "send 1 card from your hand to the Graveyard, and if you do, Special Summon that target.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
