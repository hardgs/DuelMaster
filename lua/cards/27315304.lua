-- GENERATED from src/game/scripts/gen/27315304.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(27315304, "Mist Wurm", function(c)
  c:trigger{
    event = "summoned",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    description = "When this card is Summoned: return up to 3 cards your opponent controls to the hand.",
    operation = function(g)
      local pool = g:cards({ player = g:opponentOf(g.player), location = { "monster", "spell", "field" } })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 3, title = "Return up to 3 cards to the hand" })
      if truthy(#ts) then
        g:toHand(ts)
      end
    end,
  }
end)
