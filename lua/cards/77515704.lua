-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77515704, "Dragonmaid Downtime", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Dragonmaid\" monster you control, then activate 1 of these effects; \u{25cf} Return it to the hand, and if you do, add 1 \"Dragonmaid\" card from your Deck to your hand, except \"Dragonmaid Downtime\".",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "dragonmaid" }, kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Return it to the hand, and if you do, return 1 Spell/Trap your opponent controls" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
