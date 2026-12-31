-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18282103, "The Fabled Ganashia", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "left_field",
    description = "If this card is discarded to the GY: Special Summon it. If Summoned this way, it gains 200 ATK, but banish it when it leaves the field.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
