-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52496105, "Gladiator Beast's Battle Manica", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It cannot be destroyed by battle (Damage calculation is applied normally).", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_battle", dur = "end_turn", both = false }) end }
  c:trigger{ range = { "spell" }, description = "return this card to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
