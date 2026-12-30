-- GENERATED from src/game/scripts/gen/60800381.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(60800381, "Junk Warrior", function(c)
  c:trigger{
    event = "special_summoned",
    description = "If this card is Special Summoned: it gains ATK equal to the total ATK of all matching monsters you control.",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))) end,
    operation = function(g)
      local total = g:monsters(g.player).filter(function(h) return ((h.uid ~= g.card.uid) and (tonumber((truthy(h.level) and h.level or (0))) <= 2)) end).reduce(function(s, h) return (s + tonumber((truthy(h.atk) and h.atk or (0)))) end, 0)
      if truthy(total) then
        g:modifyStat(g.card, { atk = total }, { duration = "permanent" })
      end
    end,
  }
end)
