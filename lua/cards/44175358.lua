-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44175358, "Splitting Planarian", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish this card you control;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "field" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Insect", level = 3 }, n = { min = 2, max = 2 } }, pos = "attack" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
