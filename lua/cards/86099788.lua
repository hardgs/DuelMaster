-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86099788, "The Last Warrior from Another Planet", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If this card is Special Summoned: Destroy all other monsters you control.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
