-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72896720, "Infernity Doom Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy that monster and inflict damage to your opponent equal to half its ATK.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
end)
