-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70946699, "Five Brothers Explosion", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Gain 500 LP for each Continuous Spell/Trap Card you control.", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
  c:trigger{ range = { "spell" }, description = "Inflict 500 damage to your opponent for each Continuous Spell/Trap Card in your Graveyard.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "sent_to_grave", who = "opponent" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
