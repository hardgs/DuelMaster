-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63031396, "Cybernetic Horizon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Cyberdark\" card.)\nSend 2 Dragon and/or Machine \"Cyber\" monsters with different Attributes to the GY, 1 each from your hand and Deck; add 1 Dragon or Machine \"Cyber\" monster from your Deck to your hand, and if you do, send 1 Machine \"Cyber\" Fusion Monster from your ",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "cyber" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { names = { "cyber" }, race = "Machine", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
