-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57844634, "Nimble Musasabi", function(c)
  c:trigger{ range = { "grave" }, description = "inflict 500 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can also Special Summon up to 2 \"Nimble Musasabi\" from your Deck to your opponent's side of the field in face-up Attack Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = true, pos = "attack", names = { "nimble musasabi" } }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
