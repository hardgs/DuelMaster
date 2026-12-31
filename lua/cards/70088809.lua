-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70088809, "Fydraulis Harmonia", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster your opponent controls activates its effect (Quick Effect): You can reveal this card in your hand and up to 5 Synchro Monsters in your Extra Deck; apply all of these effects in sequence, based on the number revealed, also you cannot activate the effects of monsters Special Summoned fr",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "2+: Special Summon this card.", "4+: Send 1 revealed Synchro Monster to the GY.", "6: Destroy 1 monster your opponent controls." }, "Choose an effect")
      if opt == 1 then
        if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } } })
      end
      if opt == 3 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
