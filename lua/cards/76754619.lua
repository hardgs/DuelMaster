-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76754619, "Pyramid Energy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "You can select and activate 1 of the following effects: \u{25cf} Increase the ATK of all face-up monsters on your side of the field by 200 points until the End Phase of the turn this card is activated.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
