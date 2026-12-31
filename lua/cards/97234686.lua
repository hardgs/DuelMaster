-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97234686, "Gladiator Lash", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when you Special Summon a \"Gladiator Beast\" monster. Your opponent discards 1 card of their choice.",
    operation = function(g)
      kit.op(g, { op = "discardRandom", who = "opponent", n = 1 })
    end,
  }
end)
