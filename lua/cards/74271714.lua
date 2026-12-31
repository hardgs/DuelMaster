-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74271714, "Fish and Bids", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    description = "At the start of your Main Phase 1: Banish 1 card from your hand; your opponent can banish 2 cards from their hand, if they do not, you apply this effect.",
    condition = function(g) return (g.phase == "main1" or ("main1" == "main1" and g.phase == "main2")) and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Take 2 Fish monsters from your Deck and either banish both or send both to the G" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
