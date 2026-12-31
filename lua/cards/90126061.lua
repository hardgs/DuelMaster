-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90126061, "Number 5: Doom Chimera Dragon", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "At the end of the Battle Phase, if this card battled: You can activate one of the following effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 monster in your GY; attach it to this card as material.", "Target 1 card in your opponent's GY; place it on top of their Deck." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "grave", who = "opponent", filter = {} }, pos = "top" })
      end
    end,
  }
end)
