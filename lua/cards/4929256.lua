-- GENERATED from src/game/scripts/gen/4929256.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(4929256, "Mobius the Frost Monarch", function(c)
  c:trigger{
    event = "summoned",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    description = "When this card is Summoned: destroy up to 2 Spells/Traps on the field.",
    operation = function(g)
      local pool = g:cards({ player = "both", location = { "spell", "field" } })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 2, title = "Destroy up to 2 Spells/Traps" })
      if truthy(#ts) then
        g:destroy(ts)
      end
    end,
  }
end)
