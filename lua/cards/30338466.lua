-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30338466, "Bujin Regalia - The Sword", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 \"Bujin\" monster in your Graveyard; add that target to your hand.", "Target 1 of your banished \"Bujin\" monsters; send that target to the Graveyard." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "grave", who = "me", filter = { names = { "bujin" }, kind = "monster" } } })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "banished", who = "me", filter = { names = { "bujin" }, kind = "monster" } } })
      end
    end,
  }
end)
