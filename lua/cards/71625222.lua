-- GENERATED from src/game/scripts/gen/71625222.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(71625222, "Time Wizard", function(c)
  c:ignition{
    description = "Once per turn: toss a coin and call it. Right: destroy all opponent monsters. Wrong: this card is destroyed and you take 5000 damage (approximation).",
    limit = { count = 1 },
    operation = function(g)
      if (g:random(2) == 0) then
        g:log("Coin call is right!")
        g:destroy(g:monsters(g:opponentOf(g.player)))
      else
        g:log("Coin call is wrong!")
        g:destroy(g.card)
        g:damage(g.player, 5000)
      end
    end,
  }
end)
