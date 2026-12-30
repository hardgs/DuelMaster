-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9484285, "Squeeze, the Full Moon of Raise Moon - JACKPOT!", function(c)
  c:ignition{ range = { "monster" }, description = "Your opponent's monsters cannot target monsters for attacks, except this one.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" }) end }
end)
