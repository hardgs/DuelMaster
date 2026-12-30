-- GENERATED from src/game/scripts/gen/7572887.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(7572887, "D.D. Warrior Lady", function(c)
  c:trigger{
    event = "battle_end",
    description = "After damage calculation, when this card battles an opponent monster: banish both.",
    condition = function(g) return (truthy((truthy(g.attack) and (g.attack.attacker))) and (((g.attack.attacker.uid == g.card.uid) or (g.attack.target.uid == g.card.uid)))) end,
    operation = function(g)
      if not truthy(g.attack) then
        return
      end
      local other
      if (g.attack.attacker.uid == g.card.uid) then
        other = g.attack.target
      else
        other = g.attack.attacker
      end
      if truthy(other) then
        g:banish(other)
      end
      if truthy(g.card) then
        g:banish(g.card)
      end
    end,
  }
end)
