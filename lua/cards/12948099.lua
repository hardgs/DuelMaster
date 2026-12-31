-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12948099, "Old Entity Cthugua", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "If this card is Synchro Summoned: You can return all Rank 4 Xyz Monsters on the field to the Extra Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isXyz = true }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If you Fusion Summon using this card as Fusion Material: Draw 1 card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "If it is Xyz Summoned: Draw 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
