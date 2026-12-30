-- GENERATED from src/game/scripts/gen/78868119.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(78868119, "Deep Sea Diva", function(c)
  c:trigger{
    event = "summoned",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    description = "When this card is Summoned: Special Summon 1 matching monster from your deck.",
    condition = function(g) return ((g:freeMonsterZones(g.player) > 0) and not (not truthy(g:deck(g.player, function(h) return (h.isMonster() and (tonumber((truthy(h.level) and h.level or (0))) <= 3)) end)[1]))) end,
    operation = function(g)
      local pool = g:cards({ player = g.player, location = "deck", filter = function(h) return (h.isMonster() and (tonumber((truthy(h.level) and h.level or (0))) <= 3)) end })
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Special Summon 1 monster from your deck" })
      if truthy(#ts) then
        g:specialSummon(ts[1], { position = "attack" })
      end
    end,
  }
end)
