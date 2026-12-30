-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48086335, "Artifact Failnaught", function(c)
  c:quick{ range = { "monster" }, description = "Special Summon it.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
