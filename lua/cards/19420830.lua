-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19420830, "Cataclysmic Cryonic Coldo", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up WIND monster(s) you control is destroyed by battle or an opponent's card effect: You can Special Summon this card from your hand, then, you can place 1 Spell/Trap from the field on top of the Deck.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
