-- GENERATED from src/game/scripts/gen/19665973.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(19665973, "Battle Fader", function(c)
  c:trigger{
    event = "attack_declared",
    range = { "hand" },
    speed = 2,
    description = "When an opponent monster declares a direct attack: Special Summon this card from your hand, then stop further attacks.",
    condition = function(g) return ((not truthy(g.attack) or not truthy(g.attack.target)) and (g:freeMonsterZones(g.player) > 0)) end,
    operation = function(g)
      g:specialSummon(g.card)
      for _, m in ipairs(g:monsters(g:opponentOf(g.player))) do
        g:addProp(m, "cannot_attack", { duration = "end_turn" })
      end
      g:log("Battle Phase ended (approximation).")
    end,
  }
end)
