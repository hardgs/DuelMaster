-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36920182, "Realm Resonance", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 monster with 1500 ATK/2100 DEF from your GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", atk = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
