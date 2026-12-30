-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99274184, "Crystron Impact", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon it, and if you do, if your opponent controls any face-up monsters", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", names = { "crystron" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, description = "You can banish this card from your Graveyard;", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)
