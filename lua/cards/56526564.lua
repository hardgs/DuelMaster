-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56526564, "Break Off Trap Hole", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a Link Monster is Link Summoned: Destroy all monsters on the field that are not linked.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
