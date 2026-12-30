-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25845518, "Dragunity Glow", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can banish this card from your GY", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { where = "spelltrap", who = "me", kind = "spelltrap", names = { "dragunity" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
end)
