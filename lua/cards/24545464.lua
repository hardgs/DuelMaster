-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24545464, "Synchro Deflector", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a face-up Synchro Monster you control is selected as an attack target. Negate the attack and destroy 1 monster your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
