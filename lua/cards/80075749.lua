-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80075749, "Bubble Illusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "You can only activate this card while there is a face-up \"Elemental Hero Bubbleman\" on your side of the field. During this turn, you can activate 1 Trap Card from your hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
