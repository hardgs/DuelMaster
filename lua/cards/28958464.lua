-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28958464, "Spell Card \"Monster Reborn\"", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it to your field, but for the rest of this turn, it cannot attack and neither player can activate its effects.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
