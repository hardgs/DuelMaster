-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44612603, "Survival's End", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can banish this card from your Graveyard", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Dinosaur" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
