-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77036039, "Assault Mercenary", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can return 1 \"Assault Mode Activate\" from your hand or Graveyard to the Deck to destroy 1 Spell or Trap Card your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "grave", filter = { names = { "assault mode activate" } }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
