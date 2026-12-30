-- GENERATED from src/game/scripts/gen/27204311.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(27204311, "Nibiru, the Primal Being", function(c)
  c:quick{
    range = { "hand" },
    description = "If the opponent Normal/Special Summoned 5+ monsters this turn (approximated: they control 5+ face-up monsters): Tribute all face-up monsters, Special Summon this card to their field and inflict 100 damage per Tribute.",
    condition = function(g) return ((#g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end) >= 5) and (g:freeMonsterZones(g:opponentOf(g.player)) > 0)) end,
    cost = function(g)
    end,
    operation = function(g)
      local all = g:monsters("both").filter(function(h) return (not truthy(h.raw.faceDown) and (h.uid ~= g.card.uid)) end)
      local cnt = #all
      for _, m in ipairs(all) do
        g:sendToGrave(m, { reason = "tribute" })
      end
      if (g:freeMonsterZones(g:opponentOf(g.player)) > 0) then
        g:specialSummon(g.card, { player = g:opponentOf(g.player), position = "attack" })
      end
      if truthy(cnt) then
        g:damage(g:opponentOf(g.player), (cnt * 100))
      end
    end,
  }
end)
