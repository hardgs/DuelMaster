-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47128571, "Hidden Fangs of Revenge", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, negate that attack, then, if any Monster Cards were destroyed by this effect and sent to the GY, choose 1 and destroy as many monsters your opponent controls as possible with ATK less than or equal to that monster's DEF, then it becomes the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "attack" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
