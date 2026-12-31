-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89719143, "Final Fusion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During either player's Battle Step, when a Fusion Monster you control battles an opponent's Fusion Monster: Target both those Fusion Monsters; negate the attack, and if you do, each player takes damage equal to the combined ATK of both those Fusion Monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
