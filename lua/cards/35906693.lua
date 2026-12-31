-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35906693, "Shining Draw", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase 1 that same turn: You can target 1 \"Utopia\" Xyz Monster you control, then activate 1 of these effects; \u{25cf} Equip any number of \"ZW -\" monsters with different names from your Deck/Extra Deck to it.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "utopia" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon from your Extra Deck, 1 \"Utopia\" Xyz Monster with a different nam" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
