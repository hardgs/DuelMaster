-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25231813, "Silver Wing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a Level 8 or higher Dragon-Type Synchro Monster. Twice per turn, it cannot be destroyed by battle. If it would be destroyed by a card effect, you can destroy this card instead.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Dragon", kind = "monster", levelMin = 8, isSynchro = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
