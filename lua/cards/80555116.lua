-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80555116, "Naturia Guardian", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When your opponent Normal Summons a monster, this card gains 300 ATK until the End Phase.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
