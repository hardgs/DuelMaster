-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2106266, "Galloping Gaia", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot activate cards or effects during the Battle Phase while \"Gaia the Dragon Champion\" is in your Monster Zone. You can activate 1 of the following effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "You can reveal 1 \"Gaia The Fierce Knight\" monster in your hand; add 1 Level 5 Dr", "You can reveal 1 Level 5 Dragon monster in your hand; add 1 \"Gaia The Fierce Kni" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", kind = "monster", level = 5 }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gaia the fierce knight" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
