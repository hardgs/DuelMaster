-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83994646, "4-Starred Ladybug of Doom", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Destroy all Level 4 monsters your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", level = 4 }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
