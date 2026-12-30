-- GENERATED from src/game/scripts/gen/96729612.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(96729612, "Preparation of Rites", function(c)
  c:activate{
    description = "Add 1 lower ritual card from your GY to your hand.",
    condition = function(g) return not (not truthy(g:grave(g.player, function(h) return ((({ { "lower", "ritual" } }).some(function(nm) return h.name.toLowerCase().includes(nm) end) and h.isMonster()) and (tonumber((truthy(h.level) and h.level or (0))) <= 7)) end)[1])) end,
    operation = function(g)
      local pool = g:cards({ player = g.player, location = "grave", filter = function(h) return ((({ { "lower", "ritual" } }).some(function(nm) return h.name.toLowerCase().includes(nm) end) and h.isMonster()) and (tonumber((truthy(h.level) and h.level or (0))) <= 7)) end })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add 1 card to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
        if false then
          g:shuffle(g.player)
        end
      end
    end,
  }
end)
