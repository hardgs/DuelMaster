-- GENERATED from src/game/scripts/gen/57728570.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(57728570, "Crush Card Virus", function(c)
  c:activate{
    speed = 2,
    description = "Tribute 1 DARK monster with 1000 or less ATK; your opponent takes no damage until the end of the next turn after this card resolves, also, you look at your opponent's hand and all monsters they control, and if you do, destroy the monsters among them with 1500 or more ATK, then your opponent can destroy up to 3 monsters with 1500 or more ATK in their Deck.",
    operation = function(g)
      g:noBattleDamage(g.player)
    end,
  }
end)
