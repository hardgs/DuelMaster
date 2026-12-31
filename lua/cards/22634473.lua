-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22634473, "Destined Rivals", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control \"Blue-Eyes White Dragon\" or \"Dark Magician\": Negate the effects of all face-up monsters your opponent currently controls, until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
