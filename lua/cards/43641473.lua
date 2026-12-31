-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43641473, "Tailor of the Fickle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Switch 1 Equip Card equipped to a monster to another correct target.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
