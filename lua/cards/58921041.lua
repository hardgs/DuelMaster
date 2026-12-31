-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58921041, "Anti-Spell Fragrance", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Both players must Set Spell Cards before activating them, and cannot activate them until their next turn after Setting them.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
