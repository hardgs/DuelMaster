-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5605529, "Vaalmonica Scelta", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Apply 1 of these effects. Unless you have a \"Vaalmonica\" card in your Pendulum Zone, your opponent chooses the effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Gain 500 LP, then you can place 1 card from your hand on the bottom of the Deck,", "Take 500 damage, then you can add 1 \"Vaalmonica\" Spell/Trap from your Deck to yo" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
        kit.op(g, { op = "draw", n = 2, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vaalmonica" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
