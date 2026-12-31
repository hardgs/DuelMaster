-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8778267, "Penetration Fusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) was destroyed by battle this turn: Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters from your hand or field, and if you do, it gains this effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "(Quick Effect): You can Tribute this card, then target 1 face-up monster you con" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      end
    end,
  }
end)
