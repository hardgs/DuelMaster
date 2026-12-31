-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46502013, "Pixie Ring", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "While you control 2 or more face-up Attack Position monsters, your opponent cannot target your monster(s) with the lowest ATK for an attack.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
