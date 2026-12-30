-- GENERATED from src/game/scripts/gen/77538567.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(77538567, "Dark Bribe", function(c)
  c:activate{
    speed = 3,
    description = "When your opponent activates a Spell/Trap Card: Your opponent draws 1 card, also negate the Spell/Trap activation, and if you do, destroy it.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isTrap()) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = true })
      g:draw(g:opponentOf(g.player), 1)
    end,
  }
end)
