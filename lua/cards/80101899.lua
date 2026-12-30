-- GENERATED from src/game/scripts/gen/80101899.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(80101899, "Trap Trick", function(c)
  c:activate{
    speed = 2,
    description = "Banish 1 Normal Trap from your Deck, then add a copy of it from your Deck to your hand (Set-from-Deck approximated).",
    condition = function(g) return g:deck(g.player).some(function(h) return h.isTrap() end) end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return (h.isTrap() and (h.name.toLowerCase() ~= "trap trick")) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Banish 1 Normal Trap from your Deck" })
      if not truthy(#ts) then
        return
      end
      g:banish(ts[1])
      local copy = g:deck(g.player).find(function(h) return (h.id == ts[1].id) end)
      if truthy(copy) then
        g:toHand(copy)
        g:shuffle(g.player)
      end
    end,
  }
end)
