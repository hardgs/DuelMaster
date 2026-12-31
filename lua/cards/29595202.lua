-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29595202, "Runick Allure", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a Quick-Play Spell Card activates: Banish the top card of your opponent's Deck. You can only control 1 \"Runick Allure\".",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
