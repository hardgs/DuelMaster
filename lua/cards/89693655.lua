-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89693655, "Subspace Battle", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "also destroy the monster with the lower ATK and inflict 500 damage to the player that revealed it.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
