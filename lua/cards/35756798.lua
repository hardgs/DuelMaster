-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35756798, "Final Cross", function(c)
  c:quick{ range = { "monster" }, description = "it can make a second attack during each Battle Phase this turn, also, if you activated this card by targeting a Synchro Monster with \"Warrior\", \"Synchron\", or \"Stardust\" in its original name", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", isSynchro = true } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "attack_twice", dur = "end_turn" }) end }
end)
