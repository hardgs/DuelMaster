-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81218874, "Infestation Ripples", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Pay 500 Life Points to target 1 Level 4 or lower \"Steelswarm\" monster in your Graveyard;", cost = function(g) if kit.pay(g, { op = "payLp", n = 500 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
