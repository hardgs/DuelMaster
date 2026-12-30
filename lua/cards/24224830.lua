-- GENERATED from src/game/scripts/gen/24224830.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(24224830, "Called by the Grave", function(c)
  c:activate{
    speed = 3,
    description = "Target 1 monster in your opponent's GY; banish it, and if you do, until the end of the next turn, its effects are negated, as well as the activated effects and effects on the field of monsters with the same original name.",
    condition = function(g) return (not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
