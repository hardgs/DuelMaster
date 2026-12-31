-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40529384, "Exploder Dragonwing", function(c)
  c:ignition{
    range = { "monster" },
    description = "At the start of the Damage Step, if this card battles a monster: You can destroy that monster, and if you do, inflict damage to your opponent equal to the ATK the destroyed monster had on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
