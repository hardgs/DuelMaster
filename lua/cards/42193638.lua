-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42193638, "Vaalmonica Versare", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Apply 1 of these effects. Unless you have a \"Vaalmonica\" card in your Pendulum Zone, your opponent chooses the effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Gain 500 LP, then you can excavate cards from the top of your Deck until you exc", "Take 500 damage, then you can send 1 \"Vaalmonica\" card from your Deck to the GY," }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "vaalmonica" } }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
