-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2924048, "Karakuri Cash Shed", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only if you control a \"Karakuri\" monster in face-up Defense Position. Negate the activation of an opponent's Spell/Trap Card and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
