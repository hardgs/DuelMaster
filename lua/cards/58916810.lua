-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58916810, "Crackle Blitzclique", function(c)
  c:quick{ range = { "monster" }, description = "You can reveal this card in your hand;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "revealSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
