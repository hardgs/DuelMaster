-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7917970, "Dragunity Divine Wind", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can apply 1 of these effects, or if \"Dragon Ravine\" is in your GY, you can apply both, in sequence.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 Dragon or Winged Beast monster from your GY to your hand.", "Special Summon 1 \"Dragunity\" monster from your hand, then you can equip 1 Dragon" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { race = "Winged Beast", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "dragunity" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
