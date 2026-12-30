-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33652635, "Gladiator Beast Domitianus", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate the activation", operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:trigger{ range = { "monster" }, description = "Special Summon 1 \"Gladiator Beast\" monster from your Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "battle", who = "me" }) end, event = "phase_start", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gladiator beast" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
