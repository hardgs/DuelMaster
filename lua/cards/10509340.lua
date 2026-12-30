-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10509340, "Ancient Gear Beast", function(c)
  c:trigger{ range = { "monster" }, description = "Negate the effects of an opponent's monster destroyed by battle with this card (including in the Graveyard).", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
