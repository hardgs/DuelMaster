-- GENERATED from src/game/scripts/gen/59537380.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(59537380, "Guardragon Agarpain", function(c)
  c:ignition{
    description = "Special Summon 1 Dragon monster from your Extra Deck (approximation).",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and not (not truthy(g:extraDeck(g.player, function(h) return ((tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "dragon") and h.isMonster()) end)[1]))) end,
    limit = { count = 1 },
    operation = function(g)
      local pool = g:cards({ player = g.player, location = "extra", filter = function(h) return (h.isMonster() and (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "dragon")) end })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 Dragon" })
      if truthy(#ts) then
        g:specialSummon(ts[1], { position = "defense" })
      end
    end,
  }
end)
