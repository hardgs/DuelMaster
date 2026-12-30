-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4145915, "Gimmick Puppet Fiendish Knight", function(c)
  c:ignition{ range = { "hand" }, description = "Special Summon it to its owner's field in Defense Position, but its effects are negated, then Special Summon this card.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "gimmick puppet" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add it to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
