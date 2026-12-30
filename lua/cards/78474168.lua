-- GENERATED from src/game/scripts/gen/78474168.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(78474168, "Breakthrough Skill", function(c)
  c:activate{
    speed = 3,
    description = "Target 1 face-up Effect Monster your opponent controls; that face-up monster your opponent controls has its effects negated until the end of this turn. During your turn, except the turn this card was sent to the Graveyard: You can banish this card from your Graveyard, then target 1 face-up Effect Monster your opponent controls; that target has its effects negated until the end of this turn.",
    condition = function(g) return (not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
