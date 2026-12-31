-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2196767, "Gambler of Legend", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can toss a coin 3 times and apply the appropriate effect: \u{25cf} 3 Heads: Destroy all monsters your opponent controls.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "2 Heads: Discard 1 random card from your opponent's hand.", "1 Head: Destroy 1 card you control.", "3 Tails: Discard your entire hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "discard", n = 1, filter = {} })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
