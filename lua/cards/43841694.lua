-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43841694, "Spellbook of Miracles", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon that monster, and if you do, attach the targeted \"Spellbook\" Spell Card(s) to it as Xyz Material.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Spellcaster", names = { "spellbook" }, isXyz = true } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
