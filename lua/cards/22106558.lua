-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22106558, "Mechanical Mechanic", function(c)
  c:ignition{
    range = { "monster" },
    description = "When an attack is declared involving your other Machine monster: You can increase or decrease the Level of that other monster you control by 1.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, delta = 1, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "If a card is in the Field Zone: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can target 1 face-up Spell/Trap you control; destroy it, and if you do, add 1 WIND Machine monster with 0 ATK from your Deck to your hand, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Machine monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { kind = "spelltrap", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Machine", attribute = "WIND", kind = "monster", atk = 0 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
