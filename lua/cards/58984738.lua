-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58984738, "Dinomight Knight, the True Dracofighter", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a card or effect while you control this Tribute Summoned monster (Quick Effect): You can take 1 \"True Draco\" or \"True King\" Continuous Trap from your Deck, and either activate it or add it to your hand.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "true draco", "true king" }, kind = "trap", isContinuous = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
