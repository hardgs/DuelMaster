-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52702748, "D.D. Guide", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned, give control of it to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "event", n = { min = 1, max = 99, all = true } }, who = "opponent" })
    end,
  }
end)
