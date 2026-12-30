-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(811734, "D/D/D Contract Change", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Add 1 Level 4 or lower \"D/D\" Pendulum Monster from your Deck to your hand.", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "d/d" }, levelMax = 4, typeInc = "Pendulum", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
