-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89362180, "Skelesaurus", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon that monster to your field in Defense Position, and if you do, it becomes Zombie-Type.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
