-- GENERATED from src/game/scripts/gen/56120475.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(56120475, "Sakuretsu Armor", function(c)
  c:trigger{
    event = "attack_declared",
    speed = 2,
    description = "When an opponent monster declares an attack: target the attacking monster; destroy it.",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.controller ~= g.player))) end,
    operation = function(g)
      if truthy(g.eventCard) then
        g:destroy(g.eventCard)
      end
    end,
  }
end)
