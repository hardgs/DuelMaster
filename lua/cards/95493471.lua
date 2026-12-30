-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95493471, "Neo Super Quantal Mech King Blaster Magna", function(c)
  c:trigger{ range = { "monster" }, description = "Draw 1 card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Super Quant\" monster from your Deck with the same original Attribute as 1 of those destroyed Xyz Monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "super quant" }, isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
