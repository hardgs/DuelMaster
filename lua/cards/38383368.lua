-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38383368, "Extraceratops", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card, in Defense Position, to the field of that destroyed monster's owner.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:trigger{ range = { "grave" }, description = "Draw 1 card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
