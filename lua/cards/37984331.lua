-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37984331, "True Exodia", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If the only monsters on the field are this card you control and 4 \"Forbidden One\" Normal Monsters with different names, your opponent wins the Duel.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
