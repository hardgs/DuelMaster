-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1340142, "Varar, Vaalmonican Concord", function(c)
  c:ignition{ range = { "monster" }, description = "and if you do, destroy that monster(s), then remove 3 Resonance Counters from your field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
