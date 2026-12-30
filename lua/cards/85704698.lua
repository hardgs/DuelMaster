-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85704698, "Re-dyce-cle", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon it, but its effects are negated, also roll a six-sided die, and its Level becomes the result until the end of this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "speedroid" }, typeInc = "Tuner" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
