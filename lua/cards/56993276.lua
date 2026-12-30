-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56993276, "Wattcancel", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "negate the Summon and destroy it.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "event" } }) end }
end)
