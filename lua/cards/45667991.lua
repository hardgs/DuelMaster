-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45667991, "Dragoncaller Magician", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 face-up monster on the field; it becomes Dragon-Type until the end of your opponent's turn (even if this card leaves the field).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If this card battles a Dragon-Type monster, this card's ATK becomes double its o" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "scaleStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "permanent" })
      end
    end,
  }
end)
