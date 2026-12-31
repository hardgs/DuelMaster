-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69873498, "Break the Seal", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects; \u{25cf} Place 1 \"Break the Seal\" from your Deck or GY, face-up on your field.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send 2 face-up \"Break the Seal\" you control to the GY, including this card; add " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = { names = { "break the seal" }, faceUp = true }, n = { min = 2, max = 2 } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "forbidden one" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card on the field is destroyed: You can reveal up to 5 \"Forbidden One\" monsters in your hand; return that many cards your opponent controls to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
