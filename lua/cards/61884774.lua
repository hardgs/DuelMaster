-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61884774, "Yosenju Oroshi Channeling", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control no monsters: Activate 1 of the following effects; also for the rest of this turn after this card resolves, you cannot Special Summon monsters, except \"Yosenju\" monsters.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 Level 5 or higher \"Yosenju\" monster from your Deck to your hand.", "Place 1 \"Yosenju Shinchu L\" and 1 \"Yosenju Shinchu R\" from your Deck in your Pen" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "yosenju" }, kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
