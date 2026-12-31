-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2525268, "Defender, the Magical Knight", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "If this card is Normal Summoned: Place 1 Spell Counter on it (max. 1).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
