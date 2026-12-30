-- GENERATED from src/game/scripts/gen/44656491.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(44656491, "Messenger of Peace", function(c)
  c:continuous{
    range = { "spell" },
    props = { "cannot_attack" },
    appliesTo = function(g, t) return (t.atk >= 1500) end,
    description = "Monsters with 1500 or more ATK cannot declare an attack.",
  }
  c:trigger{
    event = "phase_start",
    range = { "spell" },
    mandatory = true,
    description = "Once per turn, during your Standby Phase: pay 100 LP or destroy this card.",
    condition = function(g) return ((g.event.phase == "standby") and (g.event.player == g.player)) end,
    operation = function(g)
      if (g:lp(g.player) >= 100) then
        g:damage(g.player, 100, { reason = "cost" })
      else
        g:destroy(g.card)
      end
    end,
  }
end)
