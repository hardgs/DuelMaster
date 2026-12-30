-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16310544, "Mikanko Kagura", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, inflict 1000 damage to your opponent for each card destroyed.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
