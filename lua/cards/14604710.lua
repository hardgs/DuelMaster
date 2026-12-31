-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14604710, "World Legacy Monstrosity", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 Level 9 monster from your hand.", "Target 1 Level 9 monster you control; Special Summon from your Deck, 2 Level 9 m" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", level = 9 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "destroy", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "monster", who = "me", filter = { kind = "monster", level = 9 } } })
      end
    end,
  }
end)
