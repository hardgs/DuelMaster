-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17000165, "Reptilianne Recoil", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy that monster on the field, and if you do, Special Summon that other monster from the GY.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Reptile", attribute = "DARK", atk = 0 } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
