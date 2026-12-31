-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67287533, "Spirit Message \"N\"", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can only be placed on the field by the effect of \"Destiny Board\".",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
