-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32465539, "Digital Bug Cocoondenser", function(c)
  c:ignition{ range = { "monster" }, description = "change this card to Defense Position, and if you do, Special Summon that monster in Defense Position.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Insect", level = 3 } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "defense" }) end }
end)
