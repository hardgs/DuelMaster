-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44644529, "Dual Avatar Ascendance", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Dual Avatar\" monster you control; destroy it, and if you do, Special Summon 1 \"Dual Avatar\" monster from your Deck or Extra Deck, whose original Level is 1 higher or 1 lower than that monster had on the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "dual avatar" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "dual avatar" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, except the turn this card was sent to the GY: You can banish this card from your GY, then target 1 \"Dual Avatar\" monster in your GY; add it to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "dual avatar" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
