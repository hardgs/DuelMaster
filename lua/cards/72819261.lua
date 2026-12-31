-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72819261, "Elementsaber Malo", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 \"Elementsaber\" monster from your hand to the GY; send 1 \"Elementsaber\" or \"Elemental Lord\" monster from your Deck to the GY, except \"Elementsaber Malo\".",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "elementsaber" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "elementsaber", "elemental lord" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
