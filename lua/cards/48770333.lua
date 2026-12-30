-- GENERATED from src/game/scripts/gen/48770333.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(48770333, "Thunder King, the Lightningstrike Kaiju", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) to your opponent's side of the field in Attack Position, by Tributing 1 monster they control. If your opponent controls a \"Kaiju\" monster, you can Special Summon this card (from your hand) in Attack Position. You can only control 1 \"Kaiju\" monster. Once per turn: You can remove 3 Kaiju Counters from anywhere on the field; your opponent's cards and effects cannot be activated for the rest of this turn, also this card can make up to 3 attacks on monsters during each Battle Phase this turn.",
    condition = function(g) return ((g:freeMonsterZones(g:opponentOf(g.player)) > 0) and (#g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end) >= 1)) end,
    cost = function(g)
      local pool = g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end)
      if (#pool < 1) then
        return false
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Tribute 1 monster(s)" })
      if (#ts < 1) then
        return false
      end
      for _, t in ipairs(ts) do
        g:sendToGrave(t, { reason = "tribute" })
      end
    end,
    operation = function(g)
      g:specialSummon(g.card, { player = g:opponentOf(g.player), position = "attack" })
    end,
  }
end)
