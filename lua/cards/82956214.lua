-- GENERATED from src/game/scripts/gen/82956214.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(82956214, "Dogmatika Punishment", function(c)
  c:activate{
    speed = 2,
    description = "Special Summon 1 matching monster from your extra.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and not (not truthy(g:extraDeck(g.player, function(h) return h.isMonster() end)[1]))) end,
    operation = function(g)
      local pool = g:cards({ player = g.player, location = "extra", filter = function(h) return h.isMonster() end })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 monster" })
      if truthy(#ts) then
        g:specialSummon(ts[1], { position = "attack" })
      end
    end,
  }
end)
