-- GENERATED from src/game/scripts/gen/65681983.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(65681983, "Crossout Designator", function(c)
  c:activate{
    speed = 3,
    description = "Declare 1 card name; banish 1 of that declared card from your Main Deck, and if you do, negate its effects, as well as the activated effects and effects on the field of cards with the same original name, until the end of this turn. You can only activate 1 \"Crossout Designator\" per turn.",
    condition = function(g) return (not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
