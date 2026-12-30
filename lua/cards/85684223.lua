-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85684223, "Reaper on the Nightmare", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy this card when it is targeted by the effect of a Spell, Trap, or Effect Monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
