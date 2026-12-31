-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94425169, "Spring of Rebirth", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Increase your Life Points by 500 points every time monsters return from the field to the owner's hand.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
