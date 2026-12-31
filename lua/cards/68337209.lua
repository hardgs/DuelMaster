-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68337209, "Maliss in Underground", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can banish 1 \"Maliss\" card from your hand, Deck, or GY. While 3 or more of your \"Maliss\" Traps with different names are banished, \"Maliss\" Link Monsters you control gain 3000 ATK. While you control a \"Maliss\" Link Monster, your opponent's monsters can only target \"Ma",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "maliss" } }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "maliss" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, atk = 3000, dur = "end_turn" })
    end,
  }
end)
