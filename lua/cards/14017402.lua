-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14017402, "Dragon Knight Draco-Equiste", function(c)
  c:ignition{ range = { "monster" }, description = "banish that target, and if you do, until the End Phase, this card's name becomes that monster's, and replace this effect with that monster's original effects.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster", race = "Dragon", isSynchro = true } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
