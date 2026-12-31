-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7337976, "Void Apocalypse", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can discard 1 card; send 1 Fiend monster from your Deck to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Fiend", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can send this face-up card from your Spell & Trap Zone to the GY; send \"Infernoid\" monsters with different names from your hand and/or Deck to the GY, up to the number of monsters your opponent controls that were Special Summoned from the Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "deck", "hand" }, filter = { names = { "infernoid" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
