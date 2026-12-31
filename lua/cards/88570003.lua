-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88570003, "Dark Magician, the Pharaoh's Servant", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this card is in your hand: You can reveal 1 Spell in your hand; Special Summon this card, then you can Set 1 Spell/Trap that mentions \"Dark Magician\" from your Deck.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dark magician" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can discard 1 Spell; destroy all Spells/Traps your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
