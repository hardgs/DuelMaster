-- GENERATED from src/game/scripts/gen/63995093.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(63995093, "Machine Duplication", function(c)
  c:activate{
    speed = 1,
    description = "Special Summon 1 matching monster from your deck with 500 or less ATK.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and not (not truthy(g:deck(g.player, function(h) return (h.isMonster() and (tonumber(((h.baseAtk ~= nil and h.baseAtk or h.atk) ~= nil and (h.baseAtk ~= nil and h.baseAtk or h.atk) or 0)) <= 500)) end)[1]))) end,
    operation = function(g)
      local pool = g:cards({ player = g.player, location = "deck", filter = function(h) return (h.isMonster() and (tonumber(((h.baseAtk ~= nil and h.baseAtk or h.atk) ~= nil and (h.baseAtk ~= nil and h.baseAtk or h.atk) or 0)) <= 500)) end })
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
