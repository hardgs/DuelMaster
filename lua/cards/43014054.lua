-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43014054, "Vice Berserker", function(c)
  c:trigger{ range = { "grave" }, description = "inflict 2000 damage to the player that Synchro Summoned, and the Synchro Monster that used this card as a Synchro Material Monster gains 2000 ATK until the End Phase.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "damage", n = 2000, who = "opponent" }) end }
end)
