-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13093792, "Destiny HERO - Diamond Dude", function(c)
  c:ignition{ range = { "monster" }, description = "send it to the GY, otherwise place it on the bottom of your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
