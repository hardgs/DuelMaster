-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93379652, "Gem-Knight Prismaura", function(c)
  c:ignition{ range = { "monster" }, description = "destroy that target.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
