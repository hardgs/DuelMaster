-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24184846, "Battlin' Boxer Rib Gardna", function(c)
  c:quick{
    range = { "hand", "grave" },
    speed = 2,
    description = "You can banish this card from your hand or Graveyard, then target 1 \"Battlin' Boxer\" monster you control; banish it until your next Standby Phase.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "battlin' boxer" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
