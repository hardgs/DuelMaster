-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3461403, "The Immortal Bushi Mourns the Mortal Body", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase: You can destroy all monsters you control.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
