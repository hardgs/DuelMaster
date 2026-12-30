-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91819979, "Magical Blast", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Inflict 200 damage to your opponent for each Spellcaster monster you control.", operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
  c:trigger{ description = "and if you do, add this card to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "draw", who = "me" }) end, event = "phase_start", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
