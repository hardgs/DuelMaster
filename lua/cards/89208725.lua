-- GENERATED from src/game/scripts/gen/89208725.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(89208725, "Metaverse", function(c)
  c:activate{
    description = "Take 1 Field Spell from your Deck and add it to your hand (activate-later approximation).",
    condition = function(g) return g:deck(g.player).some(function(h) return h.isFieldSpell() end) end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return h.isFieldSpell() end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Take 1 Field Spell" })
      if truthy(#ts) then
        g:toHand(ts)
        g:shuffle(g.player)
      end
    end,
  }
end)
