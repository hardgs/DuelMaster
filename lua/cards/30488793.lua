-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30488793, "Counterforce", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a monster's attack is negated that targeted a face-up Attack Position monster: Inflict damage to your opponent equal to the difference in ATK between the 2 monsters.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
