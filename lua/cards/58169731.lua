-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58169731, "Wall of Disruption", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When an opponent's monster declares an attack: All Attack Position monsters your opponent controls lose 800 ATK for each monster they control.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -800, dur = "end_turn" })
    end,
  }
end)
