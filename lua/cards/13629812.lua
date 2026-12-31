-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13629812, "Ninjitsu Art of Shadow Sealing", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 \"Ninja\" monster to target 1 monster your opponent controls; banish that target. While that card is banished, its Monster Card Zone cannot be used.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "ninja" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
