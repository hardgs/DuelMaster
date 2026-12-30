-- GENERATED from src/game/scripts/gen/56713174.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(56713174, "Thunder Dragondark", function(c)
  c:ignition{
    range = { "hand" },
    description = "Discard this card: add up to 1 \"thunder dragondark\" from your Deck to your hand.",
    condition = function(g) return g:deck(g.player).some(function(h) return (h.name.toLowerCase().includes("thunder dragondark") and (h.uid ~= g.card.uid)) end) end,
    cost = function(g)
      g:discard(g.card, { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return h.name.toLowerCase().includes("thunder dragondark") end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add up to 1 \"thunder dragondark\" to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
        g:shuffle(g.player)
      end
    end,
  }
end)
