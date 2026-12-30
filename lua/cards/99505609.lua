-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99505609, "Bingo!", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can banish this card from your GY", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) kit.op(g, { op = "draw", n = 2, who = "opponent" }) end }
end)
