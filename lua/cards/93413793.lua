-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93413793, "Ukanomitsune-no-Tamayura", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Level 4 or lower LIGHT Beast, Plant, or Fairy monster: You can Special Summon this card from your hand.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { race = "Beast", kind = "monster", levelMax = 4 } }, g) > 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "A monster that was Synchro Summoned using this card as material gains these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Gains 500 DEF.", "Your opponent cannot target this Defense Position card with card effects." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 500 })
      end
    end,
  }
end)
