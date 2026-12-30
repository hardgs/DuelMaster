-- GENERATED from src/game/scripts/gen/47126872.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(47126872, "Space-Time Police", function(c)
  c:trigger{
    event = "special_summoned",
    description = "When this card is Special Summoned: banish 1 face-up card your opponent controls.",
    condition = function(g) return (truthy((truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) and ((#g:cards({ player = g:opponentOf(g.player), location = { "monster", "spell", "field" }, faceUp = true }) > 0))) end,
    operation = function(g)
      local pool = g:cards({ player = g:opponentOf(g.player), location = { "monster", "spell", "field" }, faceUp = true })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Banish 1 face-up card" })
      if truthy(#ts) then
        g:banish(ts[1])
      end
    end,
  }
end)
