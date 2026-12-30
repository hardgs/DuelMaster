-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15462014, "Hollow Giants", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Negate the effects of face-up monsters Special Summoned from the Extra Deck.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:trigger{ range = { "spell" }, description = "Send this card to the GY, also the player(s) who controlled the destroyed monster(s) takes 1000 damage.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "destroyed" }) end, mandatory = true, event = "destroyed", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
