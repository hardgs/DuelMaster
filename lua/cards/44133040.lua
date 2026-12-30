-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44133040, "Evil Eye of Selene", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It cannot be destroyed by battle or your opponent's card effects", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_effect", dur = "end_turn", both = false }) end }
  c:activate{ range = { "hand" }, description = "You can pay 1000 LP", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "noop" }) end }
end)
