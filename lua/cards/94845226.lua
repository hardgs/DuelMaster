-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94845226, "The Fabled Rubyruda", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up card you control is selected as an attack target, you can discard 1 \"Fabled\" monster to negate the attack.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
