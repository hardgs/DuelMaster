-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15609017, "Shock Surprise", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Banish up to 2 \"Speedroid\" monsters from your Graveyard, then target that many cards on the field; destroy them.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "speedroid" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
