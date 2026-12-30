-- GENERATED from src/game/scripts/gen/56506740.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(56506740, "Primite Lordly Lode", function(c)
  c:activate{
    description = "Add 1 primite card from your Deck to your hand.",
    condition = function(g) return not (not truthy(g:deck(g.player, function(h) return ({ { "primite" } }).some(function(nm) return h.name.toLowerCase().includes(nm) end) end)[1])) end,
    operation = function(g)
      local pool = g:cards({ player = g.player, location = "deck", filter = function(h) return ({ { "primite" } }).some(function(nm) return h.name.toLowerCase().includes(nm) end) end })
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
