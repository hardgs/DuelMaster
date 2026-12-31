-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10182251, "Lyrilusc - Beryl Canary", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand: You can target 1 \"Lyrilusc\" monster in your GY; Special Summon both this card and that monster, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Xyz Monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "lyrilusc" }, kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "This card gains 200 ATK, also its control cannot switch." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
      end
    end,
  }
end)
