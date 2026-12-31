-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90965652, "Dimer Synthesis", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} Add 1 \"Catalyst Field\" from your Deck to your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Burnout\", and 1 \"Chemicritter\" monster, from your Deck to your hand. You " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "burnout", "chemicritter" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
