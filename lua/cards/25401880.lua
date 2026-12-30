-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25401880, "Psychic Path", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Pay 800 Life Points and select up to 2 of your removed from play Psychic-Type monsters.", cost = function(g) if kit.pay(g, { op = "payLp", n = 800 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
