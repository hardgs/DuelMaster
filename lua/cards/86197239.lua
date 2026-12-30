-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86197239, "Infernity Mirage", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon those monsters.", condition = function(g) return kit.check_cond(g, { t = "hand", who = "me", op = "=", n = 0 }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
