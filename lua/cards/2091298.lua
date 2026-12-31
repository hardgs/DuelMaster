-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2091298, "Constellar Praesepe", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "damage_step",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Damage Step of either player's turn, when a \"Constellar\" monster you control is attacking or being attacked: You can detach 1 Xyz Material from this card; that monster gains 1000 ATK, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
