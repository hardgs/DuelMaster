-- GENERATED from src/game/scripts/gen/59344077.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(59344077, "Magic Drain", function(c)
  c:activate{
    speed = 3,
    description = "When your opponent activates a Spell Card: They can discard 1 Spell Card to negate this card's effect, otherwise negate the activation of their Spell Card, and if you do, destroy it.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isSpell()) end,
    cost = function(g)
      local pool = g:hand(g.player).filter(function(h) return h.isSpell() end)
      if not truthy(#pool) then
        return false
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Discard 1 card" })
      if not truthy(#ts) then
        return false
      end
      g:discard(ts[1], { reason = "cost" })
    end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = true })
    end,
  }
end)
