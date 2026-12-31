-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86346643, "Rainbow Neos", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send 1 monster you control to the Graveyard; shuffle all monsters your opponent ", "Send 1 Spell/Trap Card you control to the Graveyard; shuffle all Spell and Trap ", "Send 1 card from the top of your Deck to the Graveyard; shuffle all cards in you" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      end
      if opt == 3 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "grave", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      end
    end,
  }
end)
