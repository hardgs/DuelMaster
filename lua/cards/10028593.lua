-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10028593, "Reborn Tengu", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon 1 \"Reborn Tengu\" from your Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "reborn tengu" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
