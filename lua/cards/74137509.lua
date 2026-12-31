-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74137509, "Graceful Dice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Roll a six-sided die. All monsters you currently control gain ATK/DEF equal to the result x 100, until the end of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
