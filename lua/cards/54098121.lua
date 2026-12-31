-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54098121, "Mysterious Puppeteer", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Each time you or your opponent Normal Summons or Flip Summons a monster, increase your Life Points by 500 points.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
