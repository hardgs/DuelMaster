-- GENERATED from src/game/scripts/gen/33508719.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(33508719, "Morphing Jar", function(c)
  c:trigger{
    event = "flipped",
    description = "FLIP: Both players discard their entire hands, then draw 5 cards.",
    operation = function(g)
      for _, p in ipairs({ g.player, g:opponentOf(g.player) }) do
        local hand = g:hand(p)
        if truthy(#hand) then
          g:discard(hand, { reason = "effect" })
        end
        g:draw(p, 5)
      end
    end,
  }
end)
