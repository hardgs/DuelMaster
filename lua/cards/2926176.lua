-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2926176, "Curse of Royal", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Negate the activation and the effect of a Spell or Trap Card that includes the effect of destroying 1 Spell or Trap Card and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
