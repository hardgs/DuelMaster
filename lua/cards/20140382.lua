-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20140382, "Overwhelm", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only while you control a face-up Level 7 or higher monster that was Tribute Summoned. Negate the activation of a Trap Card or Effect Monster's effect and destroy that card.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
