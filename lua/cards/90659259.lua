-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90659259, "Morphtronic Converter", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 Machine monster you control; apply the following effect depending on its battle position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Machine", kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Attack Position: Special Summon 1 \"Morphtronic\" monster from your Deck with a di", "Defense Position: Change that targeted monster to Attack Position, and if you do" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "morphtronic" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
      end
      if opt == 2 then
        kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Machine", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
