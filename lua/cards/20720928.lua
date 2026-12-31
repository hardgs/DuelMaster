-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20720928, "Metaphys Factor", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each turn, 1 Level 5 or higher \"Metaphys\" monster you Normal Summon can be Summoned without Tributing, but banish it during the End Phase of the next turn. Your opponent cannot activate cards or effects in response to your \"Metaphys\" monsters' effect activations.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
end)
