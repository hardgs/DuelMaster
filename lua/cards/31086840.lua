-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31086840, "Number 69: Heraldry Crest - Shatter Stream", function(c)
  c:ignition{ range = { "monster" }, description = "destroy that opponent's monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
