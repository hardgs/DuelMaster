-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18158393, "Mannadium Reframing", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation, then if you have \"Visas Starfrost\", or a monster with 1500 ATK/2100 DEF, on your field or in your GY", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:activate{ description = "You can banish this card from your GY", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 3 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "mannadium" } } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
