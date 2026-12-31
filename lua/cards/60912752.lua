-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60912752, "D.D. Borderline", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "phase_start",
    description = "When there are no Spell Cards in your Graveyard, neither player can conduct their Battle Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
