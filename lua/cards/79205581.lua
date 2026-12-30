-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79205581, "Scrubbed Raid", function(c)
  c:ignition{ range = { "monster" }, description = "you can send 1 card you control to the Graveyard, except this card, to end the Battle Phase.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "battle", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "battle", who = "me" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
