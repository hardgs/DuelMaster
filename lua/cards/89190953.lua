-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89190953, "Dimension Fusion Destruction", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You take no battle damage from attacks involving the monster Special Summoned by this effect.", operation = function(g) kit.op(g, { op = "noBattleDamage", who = "me" }) end }
  c:activate{ range = { "hand" }, description = "your opponent cannot activate cards or effects in response to this card's activation.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", names = { "uria, lord of searing flames" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
end)
