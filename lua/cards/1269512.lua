-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1269512, "Full Armored Utopic Ray Lancer", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate the effects of all Attack Position monsters your opponent currently controls.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card;", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "attack_twice", dur = "end_turn" }) end }
end)
