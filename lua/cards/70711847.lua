-- GENERATED from src/game/scripts/gen/70711847.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(70711847, "Danger! Nessie!", function(c)
  c:ignition{
    range = { "hand" },
    description = "Reveal this card: your opponent randomly picks 1 card from your hand to discard. If it was not this archetype, Special Summon this card.",
    condition = function(g) return (g:freeMonsterZones(g.player) > 0) end,
    limit = { count = 1 },
    operation = function(g)
      local hand = g:hand(g.player).filter(function(h) return (h.uid ~= g.card.uid) end)
      if truthy(#hand) then
        local pick = hand[(g:random(#hand)) + 1]
        g:discard(pick, { reason = "effect" })
        g:specialSummon(g.card)
      else
        g:specialSummon(g.card)
      end
    end,
  }
end)
