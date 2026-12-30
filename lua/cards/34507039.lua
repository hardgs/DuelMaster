-- GENERATED from src/game/scripts/gen/34507039.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(34507039, "Wiretap", function(c)
  c:activate{
    speed = 3,
    description = "When a Trap Card is activated: Negate the activation, and if you do, shuffle that card into the Deck.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isTrap()) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
      if truthy(g.chainLink.card) then
        g:toDeck(g.chainLink.card, { position = "shuffle" })
      end
    end,
  }
end)
