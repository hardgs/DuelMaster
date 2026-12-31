-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74519184, "Hand Destruction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Each player sends 2 cards from their hand to the GY, then draws 2 cards.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
