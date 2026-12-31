-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49702428, "Dark Burning Attack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control a \"Dark Magician Girl\" monster: Destroy all face-up monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
