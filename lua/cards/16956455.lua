-- GENERATED from src/game/scripts/gen/16956455.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(16956455, "Chiron the Mage", function(c)
  c:ignition{
    description = "Discard 1 Spell: destroy 1 Spell/Trap your opponent controls.",
    condition = function(g) return (g:hand(g.player).some(function(h) return h.isSpell() end) and (#g:spellTraps(g:opponentOf(g.player)) > 0)) end,
    limit = { count = 1 },
    cost = function(g)
      local pool = g:hand(g.player).filter(function(h) return h.isSpell() end)
      if not truthy(#pool) then
        return false
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Discard 1 Spell Card" })
      if not truthy(#ts) then
        return false
      end
      g:discard(ts[1], { reason = "cost" })
    end,
    operation = function(g)
      local st = g:spellTraps(g:opponentOf(g.player))
      if truthy(#st) then
        g:destroy(st[#st])
      end
    end,
  }
end)
