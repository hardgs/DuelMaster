-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32787239, "Performapal Trumpanda", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your Pendulum Monster is targeted for an attack: You can negate the attack.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
