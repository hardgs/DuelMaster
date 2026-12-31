-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80549379, "Dragunity Javelin", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "If this face-up card is destroyed while in the Monster Card Zone, you can equip it to 1 face-up Winged Beast-Type \"Dragunity\" monster you control, instead of sending it to the Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
