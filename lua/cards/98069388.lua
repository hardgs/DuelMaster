-- GENERATED from src/game/scripts/gen/98069388.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(98069388, "Horn of Heaven", function(c)
  c:trigger{
    event = "summoned",
    speed = 3,
    description = "When a monster(s) would be Summoned: Tribute 1 monster; negate the Summon, and if you do, destroy that monster(s).",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.controller ~= g.player))) end,
    operation = function(g)
      if truthy(g.eventCard) then
        g:destroy(g.eventCard)
      end
    end,
  }
end)
