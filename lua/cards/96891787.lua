-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96891787, "Dogmatika Theo, the Iron Punch", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with a monster Special Summoned from the Extra Deck.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster", "spell", "field", "hand" },
    speed = 1,
    event = "special_summoned",
    description = "If a monster Special Summoned from the Extra Deck is on the field: You can Special Summon this card from your hand.",
    condition = function(g) return true and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can target 1 face-up monster on the field that was Special Summoned from the Extra Deck; until the end of this turn, this card gains 600 ATK, and if it does, the targeted monster loses 600 ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "extra", "deck" }, who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 600, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -600, dur = "end_turn" })
    end,
  }
end)
