-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45037489, "Chevalier de Fleur", function(c)
  c:ignition{
    range = { "monster" },
    description = "Once during each of your turns, when your opponent activates a Spell/Trap Card, you can negate the activation and destroy that card.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
