-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88069166, "Odin's Eye", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "negate its effects until the end of this turn", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "aesir" } } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) kit.op(g, { op = "revealHand", who = "opponent" }) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
end)
