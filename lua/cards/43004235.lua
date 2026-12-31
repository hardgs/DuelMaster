-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43004235, "Plunder Patroll Parrrty", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Plunder Patroll\" monster: Draw cards equal to the number of Equip Cards you control +1, then shuffle cards from your hand into the Deck equal to the number of Equip Cards you control. If you Special Summon a \"Plunder Patroll\" monster(s) from the Extra Deck, while this card is in yo",
    operation = function(g)
      local opt = g:selectOption(g.player, { "The equipped monster gains 500 ATK." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      end
    end,
  }
end)
