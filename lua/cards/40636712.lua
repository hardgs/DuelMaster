-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40636712, "Frightfur Kraken", function(c)
  c:ignition{ range = { "monster" }, description = "send it to the Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "attack_twice", dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "You can change this card to Defense Position.", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "defense" }) end }
end)
