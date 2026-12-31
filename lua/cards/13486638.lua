-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13486638, "Raidraptor's Phantom Knights Claw", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster effect is activated: Detach 1 material from your DARK Xyz Monster; negate the activation, and if you do, destroy that card, then if the detached material was a \"The Phantom Knights\", \"Raidraptor\", or \"Xyz Dragon\" card, 1 \"Raidraptor\" Xyz Monster you control gains ATK equal to that des",
    condition = function(g) return (g.chainLink ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
