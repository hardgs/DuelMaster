-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62476197, "Achacha Chanbara", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "when a card or effect is activated that will inflict damage when it resolves: You can Special Summon this card from your hand, and if you do, inflict 400 damage to your opponent.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
    end,
  }
end)
