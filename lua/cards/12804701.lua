-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12804701, "Aroma Healing", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Gain 1000 LP for each \"Aroma\" monster you control with a different name.", operation = function(g) kit.op(g, { op = "heal", n = 1000, who = "me" }) end }
  c:activate{ description = "You can banish this card from your GY", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "aroma" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)
