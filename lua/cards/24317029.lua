-- GENERATED from src/game/scripts/gen/24317029.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(24317029, "Gravekeeper's Spy", function(c)
  c:trigger{
    event = "flipped",
    description = "FLIP: Special Summon 1 matching monster from your Deck.",
    condition = function(g) return (g:freeMonsterZones(g.player) > 0) end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return ((h.isMonster() and h.name.toLowerCase().includes("gravekeeper's")) and (tonumber((truthy(h.baseAtk) and h.baseAtk or (0))) <= 1500)) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 monster from your Deck" })
      if truthy(#ts) then
        g:specialSummon(ts[1])
      end
    end,
  }
end)
