-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59575539, "Krebons", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is targeted for an attack: You can pay 800 LP; negate the attack.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
