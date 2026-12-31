-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7166709, "Steel-Stringed Sacrifice", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand or GY: You can reveal 1 Level 5 or higher monster in your hand, then activate 1 of these effects (but you can only use each effect of \"Steel-Stringed Sacrifice\" once per turn); during the End Phase of this turn, lose 1000 LP if you did not Normal Summon the revealed mons",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon this card from your hand.", "Add this card from your GY to your hand.", "Banish this card from your GY, and if you do, add 1 Level 5 or higher monster fr" }, "Choose an effect")
      if opt == 1 then
        if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
