-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(126218, "Skull Dice", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Roll a six-sided die. All monsters your opponent currently controls lose ATK/DEF equal to the result x 100, until the end of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
