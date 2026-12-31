-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56746202, "Scrap Chimera", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned, you can select 1 \"Scrap\" Tuner monster in your Graveyard and Special Summon it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
