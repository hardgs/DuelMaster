-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44883830, "Des Croaking", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate only while you control 3 face-up \"Des Frogs\". Destroy all cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
