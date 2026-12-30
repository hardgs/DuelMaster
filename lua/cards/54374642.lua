-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54374642, "A.I.'s Show", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon from your Extra Deck any number of non-Link Cyberse monster(s) with 2300 ATK, whose combined ATK is less than or equal to the attacking monster's ATK, then end the Battle Phase.", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", names = { "@ignister" } }, n = { min = 3, max = 3 } }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
