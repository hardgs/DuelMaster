-- GENERATED from src/game/scripts/gen/72270339.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(72270339, "Diabellstar the Black Witch", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by sending 1 card from your hand or field to the GY. You can only Special Summon \"Diabellstar the Black Witch\" once per turn this way. You can only use each of the following effects of \"Diabellstar the Black Witch\" once per turn. If this card is Normal or Special Summoned: You can Set 1 \"Sinful Spoils\" Spell/Trap directly from your Deck. During your opponent's turn, if this card is sent from its owner's hand or field to the GY: You can send 1 card from your hand or field to the GY, and if you do, Special Summon this card.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and ((#g:hand(g.player) + #g:cards({ player = g.player, location = { "monster", "spell" } })) > 0)) end,
    cost = function(g)
      local pool = aconcat(g:hand(g.player), g:cards({ player = g.player, location = { "monster", "spell" } }))
      if not truthy(#pool) then
        return false
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Send 1 card from your hand or field to the GY" })
      if not truthy(#ts) then
        return false
      end
      g:sendToGrave(ts[1], { reason = "cost" })
    end,
    operation = function(g)
      g:specialSummon(g.card)
    end,
  }
end)
