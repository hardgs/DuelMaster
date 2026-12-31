-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57594700, "Schuberta the Melodious Maestra", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can target up to 3 cards in any Graveyard(s); banish them, and if you do, this card gains 200 ATK for each.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "grave", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
