-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86690572, "Burgeoning Whirlflame", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "negate the activation and destroy it.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "trap" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:activate{ description = "add this card to your hand.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
