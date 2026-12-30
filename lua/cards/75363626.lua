-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75363626, "Madolche Chouxvalier", function(c)
  c:trigger{ range = { "grave" }, description = "Shuffle this card into your Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "self" }, pos = "shuffle" }) end }
  c:continuous{ props = { "cannot_be_attack_target" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true, names = { "madolche" }, exclude = "madolche chouxvalier" } } }) end, description = "Your opponent cannot target face-up \"Madolche\" monsters for attacks, except \"Madolche Chouxvalier\"." }
end)
