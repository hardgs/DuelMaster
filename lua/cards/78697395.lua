-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78697395, "The Third Sarcophagus", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can only be placed on the field by the effect of \"The First Sarcophagus\".",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
