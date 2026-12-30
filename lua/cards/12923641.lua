-- GENERATED from src/game/scripts/gen/12923641.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(12923641, "Swords of Concealing Light", function(c)
  c:activate{
    stays = true,
    description = "Change all monsters your opponent controls to face-down Defense Position. Destroy this card during your 2nd Standby Phase after activation.",
    operation = function(g)
      for _, m in ipairs(g:monsters(g:opponentOf(g.player)).filter(function(h) return not truthy(h.raw.faceDown) end)) do
        g:changePosition(m, "facedown")
      end
      g:setFlag(g.card, "concealTurn", g.turn)
    end,
  }
  c:trigger{
    event = "phase_start",
    range = { "field" },
    mandatory = true,
    description = "2nd Standby Phase: destroy this card.",
    condition = function(g) return (truthy((((g.event.phase == "standby") and (g.event.player == g.player)) and g:flag(g.card, "concealTurn"))) and ((g.turn >= (g:flag(g.card, "concealTurn") + 2)))) end,
    operation = function(g)
      g:destroy(g.card)
    end,
  }
end)
