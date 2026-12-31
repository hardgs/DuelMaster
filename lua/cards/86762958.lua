-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86762958, "Assist\u{2605}Yummy!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase or your opponent's Battle Phase: You can send 2 face-up \"Yummy\" cards you control to the GY, including this card; return 1 card on the field or either GY to the hand.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 2, filter = { names = { "yummy" }, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your GY; send 1 \"Yummy\" card from your Deck to the GY, except \"Assist\u{2605}Yummy!\".",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "yummy" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
