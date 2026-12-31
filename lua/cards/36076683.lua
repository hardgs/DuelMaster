-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36076683, "Number 73: Abyss Splash", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 Xyz Material from this card; double this card's ATK until the end of your opponent's turn, also, any battle damage it inflicts to your opponent this turn is halved.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "end_turn" })
    end,
  }
end)
