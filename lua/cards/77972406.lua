-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77972406, "Ambush Fangs", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a face-up \"Venom\" monster you control is declared as an attack target. Negate the attack and end the Battle Phase. Then place 1 Venom Counter on the monster that attacked.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "counter", mode = "add", kind = "Venom", n = 1, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
