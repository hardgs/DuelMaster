-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66436257, "Volcanic Counter", function(c)
  c:trigger{ range = { "monster" }, description = "Banish it from your Graveyard, then if there is a FIRE monster other than \"Volcanic Counter\" in your Graveyard", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "me" }) end, mandatory = true, event = "damage_dealt", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
