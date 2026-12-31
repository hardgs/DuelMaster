-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28903523, "Eternal Sunshine", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Monsters you control gain 500 DEF for each \"Ancient Fairy Dragon\", and monsters that mention it, that you control. Once per Chain: You can target 1 face-up monster your opponent controls; until the end of this turn, its ATK/DEF become halved, also its effects are negated. You can use this effect of ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "def", factor = 2, dur = "end_turn" })
    end,
  }
end)
