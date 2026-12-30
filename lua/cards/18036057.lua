-- GENERATED from src/game/scripts/gen/18036057.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(18036057, "Airknight Parshath", function(c)
  c:continuous{
    props = { "piercing" },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
  }
  c:trigger{
    event = "damage_dealt",
    description = "If this card inflicts battle damage to your opponent: apply its bonus.",
    condition = function(g) return (truthy(((g.event.by == g.card.uid) or (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))))) and ((g.event.by == g.card.uid) or (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) or ((truthy((truthy(g.attack) and (g.attack.attacker))) and ((g.attack.attacker.uid == g.card.uid))))) end,
    operation = function(g)
      g:draw(g.player, 1)
    end,
  }
end)
