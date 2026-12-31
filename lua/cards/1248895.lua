-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1248895, "Chain Destruction", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a monster(s) with 2000 or less ATK is Summoned: Target 1 of them; destroy all cards with that name in its controller's hand and Main Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
