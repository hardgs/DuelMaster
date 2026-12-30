-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89113320, "Performapal Bit Bite Turtle", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy the monster that destroyed it.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
