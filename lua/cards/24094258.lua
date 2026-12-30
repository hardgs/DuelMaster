-- GENERATED from src/game/scripts/gen/24094258.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(24094258, "Heavymetalfoes Electrumite", function(c)
  c:trigger{
    event = "summoned",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    description = "When this card is Summoned: add 1 pendulum card from your Deck to your hand.",
    condition = function(g) return g:deck(g.player).some(function(h) return ({ { "pendulum" } }).some(function(nm) return h.name.toLowerCase().includes(nm) end) end) end,
    operation = function(g)
      local pool = g:deck(g.player).filter(function(h) return ({ { "pendulum" } }).some(function(nm) return h.name.toLowerCase().includes(nm) end) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Add 1 pendulum card to your hand" })
      if truthy(#ts) then
        g:toHand(ts)
        g:shuffle(g.player)
      end
    end,
  }
end)
