-- GENERATED from src/game/scripts/gen/40640057.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(40640057, "Kuriboh", function(c)
  c:trigger{
    event = "attack_declared",
    range = { "hand" },
    speed = 2,
    description = "During damage calculation, if your opponent's monster attacks (Quick Effect): You can discard this card; you take no battle damage from that battle.",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.controller ~= g.player))) end,
    operation = function(g)
      g:noBattleDamage(g.player)
    end,
  }
end)
