-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84673574, "QQ Enneagon", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand or GY: You can reveal 1 Level 9 monster in your hand, except \"QQ Enneagon\"; Special Summon both this card and the revealed monster in Defense Position, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Rank 9 or higher Xyz Monsters.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "This card gains 900 ATK/DEF." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 900, dur = "end_turn" })
      end
    end,
  }
end)
