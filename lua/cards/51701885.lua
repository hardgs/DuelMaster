-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51701885, "D.D. Telepon", function(c)
  c:trigger{ range = { "banished" }, description = "Special Summon that monster banished by this effect.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "banished" } }) end, event = "banished", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
