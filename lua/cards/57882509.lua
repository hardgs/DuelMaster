-- GENERATED from src/game/scripts/gen/57882509.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(57882509, "Mask of Weakness", function(c)
  c:trigger{
    event = "attack_declared",
    speed = 2,
    description = "When an opponent monster declares an attack: target it; it loses 700 ATK until the end of this turn.",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.controller ~= g.player))) end,
    operation = function(g)
      if truthy(g.eventCard) then
        g:modifyStat(g.eventCard, { atk = (-700) }, { duration = "end_turn" })
      end
    end,
  }
end)
