-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46710683, "Blackwing - Mistral the Silver Shield", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "If this card on the field is destroyed and sent to the Graveyard: Reduce the next battle damage you would take this turn to 0.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
