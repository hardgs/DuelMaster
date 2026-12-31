-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57769391, "Altergeist Pixiel", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card; excavate the top 3 cards of your Deck, add 1 excavated \"Altergeist\" card to your hand, also send the rest to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
