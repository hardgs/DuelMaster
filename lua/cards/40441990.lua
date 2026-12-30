-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40441990, "World Legacy - \"World Key\"", function(c)
  c:ignition{ range = { "monster" }, description = "You can return that monster to the Extra Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) end }
end)
