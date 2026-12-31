-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72497366, "Sinister Yorishiro", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each turn, 1 Level 5 or higher Fiend monster you Normal Summon can be Summoned without Tributing. If exactly 1 Normal Summoned/Set Level 5 or higher Fiend monster (and no other cards) would be destroyed, you can send this card to the GY instead.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
