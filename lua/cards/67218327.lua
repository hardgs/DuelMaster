-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67218327, "SIMM Tablir", function(c)
  c:ignition{ range = { "monster" }, description = "You can reveal this card in your hand", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "revealSelf" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Cyberse", level = 4 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
