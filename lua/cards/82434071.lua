-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82434071, "Infernity Pawn", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "During your Draw Phase, if you have no cards in your hand, instead of conducting your normal draw: You can banish this card from your GY, then activate 1 of these effects; \u{25cf} Place 1 \"Infernity\" card from your Deck on top of your Deck.",
    condition = function(g) return #g:hand(g.player) == 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Set 1 \"Void\" Spell/Trap directly from your Deck." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "void" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
