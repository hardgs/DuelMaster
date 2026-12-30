-- GENERATED from src/game/scripts/gen/23516703.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(23516703, "Summon Limit", function(c)
  c:activate{
    speed = 3,
    description = "Neither player can Summon more than two times per turn. (Negated Summons count toward this limit. Negated cards/effects that would Summon do not count.)",
    condition = function(g) return (not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
