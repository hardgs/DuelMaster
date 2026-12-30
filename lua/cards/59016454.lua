-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59016454, "Dark Magic Mirror Force", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "inflict 500 damage to your opponent for each monster destroyed, also for the rest of this turn after this card resolves, the first time each monster you control that mentions \"Shining Sarcophagus\" would be destroyed by battle or card effect, it is not destroyed.", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
