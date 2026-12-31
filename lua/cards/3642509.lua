-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3642509, "Elemental HERO Great Tornado", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    mandatory = true,
    description = "If this card is Fusion Summoned: Halve the ATK and DEF of all face-up monsters your opponent currently controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, factor = 0.5, dur = "permanent" })
    end,
  }
end)
