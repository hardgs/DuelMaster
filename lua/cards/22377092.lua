-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22377092, "Trap Holic", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 Spell/Trap you control; destroy it, and if you do, Set 1 Normal Trap from your Deck, except \"Trap Holic\". It can be activated this turn, while you have 3 or more Traps in your GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
