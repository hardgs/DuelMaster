-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18739764, "Destruct Potion", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy it, and gain Life Points equal to its ATK.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
