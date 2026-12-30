-- GENERATED from src/game/scripts/gen/53839837.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(53839837, "Vampire Lord", function(c)
  c:trigger{
    event = "damage_dealt",
    description = "If this card inflicts battle damage to your opponent: apply its bonus.",
    condition = function(g) return (truthy(((g.event.by == g.card.uid) or (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))))) and ((g.event.by == g.card.uid) or (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) or ((truthy((truthy(g.attack) and (g.attack.attacker))) and ((g.attack.attacker.uid == g.card.uid))))) end,
    operation = function(g)
      local hand = g:hand(g:opponentOf(g.player))
      if truthy(#hand) then
        g:discard(hand[(g:random(#hand)) + 1], { reason = "effect" })
      end
    end,
  }
end)
