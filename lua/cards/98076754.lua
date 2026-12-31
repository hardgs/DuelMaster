-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98076754, "Chosen of Zefra", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "This card gains these effects depending on the number of face-up \"Zefra\" monsters with different names in your Extra Deck.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "3 or more: Monsters you control gain 100 ATK for each face-up card in any Extra ", "5 or more: Monsters you control cannot be destroyed by an opponent's card effect", "8 or more: Monsters you control cannot be targeted by an opponent's card effects", "10: You can send this card to the Graveyard; shuffle all cards from your opponen" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 3, max = 3 } }, atk = 100, dur = "end_turn" })
      end
      if opt == 4 then
        kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
