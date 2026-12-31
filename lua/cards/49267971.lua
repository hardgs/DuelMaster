-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49267971, "Blind Spot Strike", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Select 1 face-up Defense Position monster your opponent controls and 1 face-up Attack Position monster you control. The monster you control gains ATK equal to the opponent's monster's DEF, until the End Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
