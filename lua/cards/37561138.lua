-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37561138, "Necrovalley Throne", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Gravekeeper's\" monster from your Deck to your hand.", "Immediately after this effect resolves, Normal Summon 1 \"Gravekeeper's\" monster." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gravekeeper's" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
