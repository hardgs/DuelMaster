-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80321197, "Crimson Blader", function(c)
  c:trigger{ range = { "grave" }, description = "Your opponent cannot Normal or Special Summon Level 5 or higher monsters during their next turn.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "summon", dur = "end_turn" }) end }
end)
