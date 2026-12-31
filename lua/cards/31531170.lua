-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31531170, "Harmonic Oscillation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If your opponent has 2 cards in their Pendulum Zones: Target those 2 cards; while both targets are in their Pendulum Zones, you can Pendulum Summon using their Pendulum Scales this turn, but only from the Extra Deck.",
    condition = function(g) return (g:spellTraps(g.player, function(x) return x:typeIncludes("Pendulum") end)[1] ~= nil and g:spellTraps(g.player, function(x) return x:typeIncludes("Pendulum") end)[2] ~= nil) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "pendulumSummon" })
    end,
  }
end)
