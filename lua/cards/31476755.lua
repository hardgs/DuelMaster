-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31476755, "Dust Barrier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Face-up Normal Monsters on the field are unaffected by your opponent's Spell Cards. This card is destroyed during your second Standby Phase after activation.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
