-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75190122, "Dark Burning Magic", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control monsters whose original names are \"Dark Magician\" and \"Dark Magician Girl\": Destroy all cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
