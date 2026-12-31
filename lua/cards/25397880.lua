-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25397880, "Chronicler of Nephthys", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Nephthys\" card in your GY, except \"Chronicler of Nephthys\"; destroy 1 card in your hand, and if you do, add that target to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "nephthys", "chronicler of nephthys" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your next Standby Phase after this card was destroyed by card effect and sent to the GY: You can add 1 \"Nephthys\" card from your GY to your hand, except \"Chronicler of Nephthys\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "nephthys" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
