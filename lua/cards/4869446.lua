-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4869446, "Judgment of the Desert", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "The Battle Positions of face-up monsters that are flipped face-up after activation of this card cannot be changed, except with a card effect.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
