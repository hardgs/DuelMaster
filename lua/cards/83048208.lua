-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83048208, "Digital Bug LEDybug", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 3 Insect monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Insect", level = 3, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:trigger{ range = { "grave" }, description = "draw 1 card.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
