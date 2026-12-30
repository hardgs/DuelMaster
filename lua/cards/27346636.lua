-- GENERATED from src/game/scripts/gen/27346636.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(27346636, "Gladiator Beast Heraklinos", function(c)
  c:quick{
    description = "When a Spell/Trap Card is activated: discard 1 card; negate the activation and destroy it.",
    condition = function(g) return (((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and (g.chainLink.card.isSpell() or g.chainLink.card.isTrap())) and (#g:hand(g.player) > 0)) end,
    cost = function(g)
      local hs = g:selectCards({ from = g:hand(g.player), min = 1, max = 1, title = "Discard 1 card" })
      if not truthy(#hs) then
        return false
      end
      g:discard(hs[1], { reason = "cost" })
    end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = true })
    end,
  }
end)
