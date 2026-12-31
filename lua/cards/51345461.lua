-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51345461, "Sword Hunter", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "At the end of the Battle Phase, if this card destroyed a monster(s) by battle and sent it to the Graveyard this Battle Phase: Equip all those monsters from the Graveyard to this card as an Equip Spell Card(s) with this effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "The equipped monster gains 200 ATK." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
      end
    end,
  }
end)
