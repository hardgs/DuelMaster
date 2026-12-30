-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90728287, "Ars Magna \"Philosophorum\"", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "banish them, then until the end of this turn", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 3 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "ars magna" } } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
  c:activate{ description = "you can negate the effects of up to that many other face-up cards on the field.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:activate{ description = "You can banish this card from your GY;", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
