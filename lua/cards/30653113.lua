-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30653113, "Blessings of the Nile", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time card(s) are discarded from your hand to the Graveyard by the effect of a card controlled by your opponent, increase your Life Points by 1000 points.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
