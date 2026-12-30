-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4661345, "Cubic Defense", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate that attack", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:activate{ description = "you can Special Summon up to 2 \"Cubic\" monsters from your hand and/or Deck, ignoring their Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "cubic" } }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
