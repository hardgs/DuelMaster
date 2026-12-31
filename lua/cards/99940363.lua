-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99940363, "Frost Blast of the Monarchs", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control a monster with 2400 or more ATK and 1000 DEF: Target 1 Set card on the field; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can banish this card and 1 \"Monarch\" Spell/Trap Card from your Graveyard, then target 1 Set card on the field; destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
