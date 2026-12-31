-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52155219, "Salamangreat Circle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Salamangreat\" monster from your Deck to your hand.", "Target 1 \"Salamangreat\" Link Monster you control that was Link Summoned using a " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "salamangreat" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
