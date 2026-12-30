-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69230391, "Thestalos the Mega Monarch", function(c)
  c:ignition{ range = { "hand" }, description = "You can Tribute Summon this card by Tributing 1 Tribute Summoned monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:trigger{ range = { "monster" }, description = "Look at your opponent's hand and discard 1 card from their hand, then, if it was a Monster Card", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, mandatory = true, event = "normal_summoned", operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
