-- GENERATED from src/game/scripts/gen/83531441.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(83531441, "Dante, Traveler of the Burning Abyss", function(c)
  c:trigger{
    event = "battle_end",
    description = "After attacking: this card is changed to Defense Position and cannot change its battle position (approximation).",
    condition = function(g) return (truthy((truthy((truthy((truthy(g.attack) and (g.attack.attacker))) and ((g.attack.attacker.uid == g.card.uid)))) and (g.card))) and (g.card.onField)) end,
    operation = function(g)
      g:changePosition(g.card, "defense")
      g:addProp(g.card, "cannot_change_position", { duration = "end_turn" })
    end,
  }
end)
