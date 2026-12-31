-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83102080, "Parallel Twister", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 1 other Spell/Trap Card you control to the Graveyard, then target 1 card on the field; destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { kind = "spelltrap" } }) == false then return false end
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
