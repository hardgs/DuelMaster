-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37955049, "Gaap the Divine Soldier", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "All monsters are changed to Attack Position, also their battle positions cannot be changed. (Flip Effects are not activated.) Once per turn: You can reveal any number of Fiend monsters in your hand; this card gains 300 ATK for each, until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
