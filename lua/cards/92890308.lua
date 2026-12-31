-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92890308, "Morphtransition", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a face-up \"Morphtronic\" monster you control is selected as an attack target. Negate the attack, and change the battle position of the selected \"Morphtronic\" monster.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
