-- GENERATED from src/game/scripts/gen/55256016.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(55256016, "Judgment of Anubis", function(c)
  c:activate{
    speed = 3,
    description = "When your opponent activates a Spell Card that would destroy a Spell/Trap Card(s) on the field: Discard 1 card; negate the activation, and if you do, destroy it, then you can destroy 1 face-up monster your opponent controls, and if you do that, inflict damage to your opponent equal to the destroyed monster's ATK on the field.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isTrap()) end,
    cost = function(g)
      local pool = g:hand(g.player)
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
