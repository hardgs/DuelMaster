-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60876124, "Rare Value", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control 2 or more \"Crystal Beast\" cards in your Spell & Trap Zone: Your opponent chooses 1 \"Crystal Beast\" card in your Spell & Trap Zone, you send it to the GY, and if you do, you draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
