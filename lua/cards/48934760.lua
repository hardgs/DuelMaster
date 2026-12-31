-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48934760, "Demise of the Land", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only when your opponent Special Summons a monster. Select 1 Field Spell Card from your Deck and activate it.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
