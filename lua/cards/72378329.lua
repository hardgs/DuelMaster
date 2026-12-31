-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72378329, "Beast-Eyes Pendulum Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card destroys a monster by battle: Inflict damage to your opponent equal to the original ATK of the Beast-Type Fusion Material used for this card's Summon.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
