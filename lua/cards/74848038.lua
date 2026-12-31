-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74848038, "Monster Reincarnation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 card, then target 1 monster in your GY; add it to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
