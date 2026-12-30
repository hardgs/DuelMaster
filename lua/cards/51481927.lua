-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51481927, "Spell Absorption", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "gain 500 LP immediately after it resolves.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)
