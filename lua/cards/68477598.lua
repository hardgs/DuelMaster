-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68477598, "Pendulum Hole", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a monster(s) would be Pendulum Summoned: Negate the Pendulum Summon, and if you do, shuffle that monster(s) into the Deck.",
    operation = function(g)
      kit.op(g, { op = "pendulumSummon" })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
