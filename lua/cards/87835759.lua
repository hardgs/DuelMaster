-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87835759, "Dragon Knight of Creation", function(c)
  c:ignition{ range = { "monster" }, description = "You can send 1 card from your hand to the GY", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "send this card to the GY, and if you do, Special Summon that monster.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Dragon", level = 7 } }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
