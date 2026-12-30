-- GENERATED from src/game/scripts/gen/57103969.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(57103969, "Fire Formation - Tenki", function(c)
  c:activate{
    description = "Add 1 fire formation - tenki card from your Deck to your hand.",
    condition = function(g) return not (not truthy(g:deck(g.player, function(h) return ((({ { "fire formation - tenki" } }).some(function(nm) return h.name.toLowerCase().includes(nm) end) and h.isMonster()) and (tonumber((truthy(h.level) and h.level or (0))) <= 4)) end)[1])) end,
    operation = function(g)
      local pool = g:cards({ player = g.player, location = "deck", filter = function(h) return ((({ { "fire formation - tenki" } }).some(function(nm) return h.name.toLowerCase().includes(nm) end) and h.isMonster()) and (tonumber((truthy(h.level) and h.level or (0))) <= 4)) end })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add 1 card to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
        if true then
          g:shuffle(g.player)
        end
      end
    end,
  }
end)
