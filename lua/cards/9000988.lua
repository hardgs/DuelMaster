-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9000988, "Performapal Coin Dragon", function(c)
  c:ignition{ range = { "spell" }, description = "banish that opponent's monster after damage calculation (even if this card leaves the field).", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "extra", who = "me", filter = { where = "extra", who = "me", kind = "monster", race = "Dragon" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
