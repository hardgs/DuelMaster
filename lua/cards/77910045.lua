-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77910045, "Fatal Abacus", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time 1 monster is sent from the field to the Graveyard, inflict 500 points of damage per card to the respective card owner's Life Points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
