-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77384395, "Pazuzule", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 card in your other Pendulum Zone; this card's Pendulum Scale becomes the Level of that Pendulum Monster Card until the end of this turn, also you cannot Special Summon for the rest of this turn, except by Pendulum Summon.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "pendulumSummon" })
    end,
  }
end)
