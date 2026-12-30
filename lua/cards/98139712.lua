-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98139712, "Skull Invitation", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "inflict 300 damage to its owner for each card sent.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
