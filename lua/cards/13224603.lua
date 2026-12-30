-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13224603, "Gizmek Yata, the Gleaming Vanguard", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by Tributing 1 Normal Summoned monster.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:trigger{ range = { "monster" }, description = "Gain 2050 LP.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" }, reason = "tribute" }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "heal", n = 2050, who = "me" }) end }
end)
