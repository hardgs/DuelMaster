-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26842483, "Justice Bringer", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a Special Summoned monster your opponent controls activates its effect, you can negate the activation.",
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
