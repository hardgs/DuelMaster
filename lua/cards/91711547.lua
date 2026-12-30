-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91711547, "Flamvell Fiend", function(c)
  c:trigger{ range = { "monster" }, description = "inflict 200 damage to your opponent for each Pyro-Type monster in your Graveyard.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "opponent" }) end, mandatory = true, event = "damage_dealt", operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)
