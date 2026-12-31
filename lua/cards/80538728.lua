-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80538728, "Wind-Up Knight", function(c)
  c:ignition{
    range = { "monster" },
    description = "When a face-up \"Wind-Up\" monster you control is targeted for an attack: You can negate the attack.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
