-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3701074, "Dark Cure", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "summoned",
    mandatory = true,
    description = "When your opponent Summons a monster(s), they gain Life Points equal to half the ATK of 1 of the Summoned monsters of your choice.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
