-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92362073, "Galaxy Satellite Dragon", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Battle Phase (Quick Effect): You can banish this card from your field or GY, then target 1 \"Number\" Xyz Monster you control whose original Attribute/Type are LIGHT/Dragon; until the end of the Battle Phase, its ATK becomes equal to the value of the \"Number\" in its name x 100, also any bat",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "number" }, race = "Dragon", attribute = "LIGHT", kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's End Phase: You can choose 1 card from your Deck and place it on top of your Deck.",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
