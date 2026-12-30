-- GENERATED from src/game/scripts/gen/71413901.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(71413901, "Breaker the Magical Warrior", function(c)
  c:ignition{
    description = "Remove 1 Spell Counter (placed when Normal Summoned): destroy 1 Spell/Trap your opponent controls.",
    condition = function(g) return (truthy((truthy(g.card) and (g.card.onField))) and ((#g:spellTraps(g:opponentOf(g.player)) > 0))) end,
    limit = { count = 1, per = "duel" },
    operation = function(g)
      local st = g:spellTraps(g:opponentOf(g.player))
      if truthy(#st) then
        g:destroy(st[#st])
      end
    end,
  }
end)
