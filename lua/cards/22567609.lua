-- GENERATED from src/game/scripts/gen/22567609.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(22567609, "Nimble Momonga", function(c)
  c:trigger{
    event = "battle_destroyed",
    range = { "grave" },
    description = "When destroyed by battle: gain 1000 LP, then Special Summon up to 2 copies from your Deck.",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    operation = function(g)
      g:heal(g.player, 1000)
      local copies = g:deck(g.player).filter(function(h) return (h.id == 22567609) end).slice(0, math.min(2, g:freeMonsterZones(g.player)))
      for _, cp in ipairs(copies) do
        g:specialSummon(cp, { position = "defense" })
      end
    end,
  }
end)
