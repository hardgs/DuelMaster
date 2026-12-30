-- GENERATED from src/game/scripts/gen/62279055.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(62279055, "Magic Cylinder", function(c)
  c:trigger{
    event = "attack_declared",
    speed = 2,
    description = "When an opponent monster declares an attack: negate the attack, and inflict damage to your opponent equal to its ATK.",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.controller ~= g.player))) end,
    operation = function(g)
      local atk
      if truthy(g.eventCard) then
        atk = tonumber((truthy(g.eventCard.atk) and g.eventCard.atk or (0)))
      else
        atk = 0
      end
      g:negateAttack()
      if true then
        g:damage(g:opponentOf(g.player), atk)
      else
        g:heal(g.player, atk)
      end
    end,
  }
end)
