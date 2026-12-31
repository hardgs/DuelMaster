-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63875853, "Trading Places", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If your LP is higher than your opponent's, switch your LP with your opponent.",
    condition = function(g) return g:lp(g.player) > g:lp(g.opponent) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
