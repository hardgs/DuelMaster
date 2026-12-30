-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29357956, "Gladiator Beast Nerokius", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "your opponent cannot activate cards or effects until the end of the Damage Step." }
  c:trigger{ range = { "monster" }, description = "Special Summon 2 \"Gladiator Beast\" monsters from your Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "battle", who = "me" }) end, event = "phase_start", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gladiator beast" } }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
