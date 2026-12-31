-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59778096, "World Legacy Bestowal", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of the following effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send 1 Link Monster your opponent controls to the GY.", "Banish 7 \"World Legacy\" cards from your GY; add 1 Cyberse monster from your Deck" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", isLink = true }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "world legacy" } }, n = { min = 7, max = 7 } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Cyberse", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
