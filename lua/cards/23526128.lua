-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23526128, "Blitzclique Return Stroke", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "\"Blitzclique\" monsters you control cannot be destroyed by your opponent's card effects. When your opponent activates a Spell Card or effect: You can return 1 \"Blitzclique\" monster you control to the hand; negate that effect, and if you do, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your GY, then target 1 \"Blitzclique\" monster in your field or GY; return it to the hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "blitzclique" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
