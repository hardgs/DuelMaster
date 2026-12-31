-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78765160, "Shiranui Style Samsara", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish 1 face-up Zombie-Type monster you control; you take no damage this turn (", "Target 2 of your banished Zombie-Type monsters with 0 DEF; shuffle them both int" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Zombie", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "banished", who = "me", filter = { race = "Zombie", kind = "monster", def = 0 } }, pos = "shuffle" })
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
