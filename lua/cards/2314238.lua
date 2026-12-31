-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2314238, "Dark Magic Attack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control \"Dark Magician\": Destroy all Spells and Traps your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
