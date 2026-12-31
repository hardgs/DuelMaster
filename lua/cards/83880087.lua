-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83880087, "Light Wing Shield", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "When a monster's attack is negated: Activate 1 of these effects; \u{25cf} It becomes the End Phase of this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 \"Utopia\" Xyz Monster you control; its ATK becomes double its original A" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "end_turn" })
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
