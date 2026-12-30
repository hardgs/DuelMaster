-- GENERATED from src/game/scripts/gen/17548456.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(17548456, "Jurrac Meteor", function(c)
  c:trigger{
    event = "summoned",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    description = "When this card is Summoned: Special Summon 1 matching monster from your grave.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and not (not truthy(g:grave(g.player, function(h) return ((tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "tuner") and h.isMonster()) end)[1]))) end,
    operation = function(g)
      local pool = g:cards({ player = g.player, location = "grave", filter = function(h) return ((tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "tuner") and h.isMonster()) end })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 monster from your grave" })
      if truthy(#ts) then
        g:specialSummon(ts[1], { position = "attack" })
      end
    end,
  }
end)
