-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57473560, "Wightprince", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon 1 \"King of the Skull Servants\" from your Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "king of the skull servants" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
