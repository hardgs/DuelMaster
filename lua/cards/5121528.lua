-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5121528, "B.E.S. Derringer Core", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal 1 other \"B.E.S.\" monster in your hand; Special Summon this card from your hand, then place 3 counters on this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 3, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can remove 1 counter from this card and activate 1 of these effects; \u{25cf} Add 1 \"Boss Rush\" or 1 Spell/Trap that mentions it, from your Deck to your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 Level 9 or lower \"B.E.S.\" monster from your GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMax = 9 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
