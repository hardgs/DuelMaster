-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36894320, "Infinite Machine", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "During the Main Phase: Special Summon 1 \"Timelord\" monster from your hand.", "You can target 1 \"Timelord\" monster in your GY; shuffle it into the Deck, then, " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "timelord" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
        kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = { names = { "infinite light" } }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
