-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43355214, "The Undying Legion", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Main Phase (Quick Effect): You can detach 2 materials from this card (or just 1 material if all this card's materials are Xyz Monsters), then target 1 Attack Position monster your opponent controls or 1 monster in their GY; attach it to this card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
