-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75884822, "Ojama Pajama", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If an \"Armed Dragon\" monster(s) and/or a LIGHT Machine Fusion Monster(s) you control would be destroyed by battle or card effect, you can banish 1 \"Ojama\" card from your hand, face-up field, or GY instead.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "During the Main Phase: You can add 1 \"Ojama\" card from your Deck to your hand, t", "If this card is sent to the GY: You can Special Summon as many of your banished " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ojama" } }, n = { min = 1, max = 1 } }, reveal = true })
        kit.op(g, { op = "discard", n = 1, filter = {} })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { names = { "ojama" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
