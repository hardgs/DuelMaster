-- GENERATED from src/game/scripts/gen/18144507.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(18144507, "Harpie's Feather Duster", function(c)
  c:activate{
    description = "Destroy all Spells/Traps your opponent controls.",
    operation = function(g)
      g:destroy(g:spellTraps(g:opponentOf(g.player)))
    end,
  }
end)
