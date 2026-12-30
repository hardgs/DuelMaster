-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94256039, "Tower of Babel", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Destroy this card, and if you do, the player who activated the Spell Card at that time takes 3000 damage.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
