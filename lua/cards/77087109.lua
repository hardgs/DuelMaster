-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77087109, "Clock Resonator", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, this face-up Defense Position card cannot be destroyed by battle or by card effects.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
