-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51717541, "Infernity Break", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you have no cards in your hand: Target 1 \"Infernity\" card in your Graveyard and 1 card your opponent controls; banish the first target, and if you do, destroy the second target.",
    condition = function(g) return #g:hand(g.player) == 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { names = { "infernity" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
