-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98494543, "Magical Stone Excavation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 2 cards, then target 1 Spell in your GY; add it to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 2, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "spell" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
