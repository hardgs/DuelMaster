-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80776622, "DoSolfachord Coolia", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by Tributing 2 Pendulum Monsters.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "negate its effects until the end of your opponent's turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "any", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
  c:ignition{ range = { "monster" }, description = "You can destroy that monster.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
