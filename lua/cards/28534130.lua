-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28534130, "Salamangreat Burning Shell", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Salamangreat\" monster from your hand, but negate its effects, then, immediately after this effect resolves, Link Summon 1 \"Salamangreat\" Link Monster using materials you control, including the Summoned monster. This turn, that Link Summoned monster cannot attack or activate its eff",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "salamangreat" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can banish this card from your GY, then target 1 \"Salamangreat\" Link Monster in your GY; return it to the Extra Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "salamangreat" }, kind = "monster", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
