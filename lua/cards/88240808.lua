-- GENERATED from src/game/scripts/gen/88240808.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(88240808, "Kycoo the Ghost Destroyer", function(c)
  c:trigger{
    event = "damage_dealt",
    description = "If this card inflicts battle damage to your opponent: apply its bonus.",
    condition = function(g) return (truthy(((g.event.by == g.card.uid) or (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid))))) and ((g.event.by == g.card.uid) or (truthy(g.eventCard) and ((g.eventCard.uid == g.card.uid)))) or ((truthy((truthy(g.attack) and (g.attack.attacker))) and ((g.attack.attacker.uid == g.card.uid))))) end,
    operation = function(g)
      local gs = g:grave(g:opponentOf(g.player)).filter(function(h) return h.isMonster() end).slice(0, 2)
      if truthy(#gs) then
        g:banish(gs)
      end
    end,
  }
end)
