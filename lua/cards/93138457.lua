-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93138457, "Sonic Stun", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the attack", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:activate{ description = "you can Special Summon 1 \"T.G.\" monster, or 1 Level 4 or lower Tuner, from your hand or Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "t.g." }, levelMax = 4, typeInc = "Tuner" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
