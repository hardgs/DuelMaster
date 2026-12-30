-- GENERATED from src/game/scripts/gen/7811875.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(7811875, "Gravity Collapse", function(c)
  c:trigger{
    event = "summoned",
    speed = 3,
    description = "Activate by sending 1 face-up Synchro Monster you control to the Graveyard when your opponent Summons a monster. Negate the Summon and destroy that card. Your opponent cannot Summon a monster until the End Phase of this turn.",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.controller ~= g.player))) end,
    operation = function(g)
      if truthy(g.eventCard) then
        g:destroy(g.eventCard)
      end
    end,
  }
end)
