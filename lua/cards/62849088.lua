-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62849088, "The Iris Swordsoul", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase, if a monster, whose effects are negated, is on the field (Quick Effect): You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field", "hand" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent Special Summons a monster(s) (except during the Damage Step): You can activate 1 of these effects based on where it was Special Summoned from; \u{25cf} Hand: Special Summon 1 monster from your hand.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Deck: Draw 2 cards.", "Extra Deck: Destroy 1 of those monsters Special Summoned from the Extra Deck." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 2, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
