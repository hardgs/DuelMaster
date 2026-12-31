-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21546416, "Armed Dragon Thunder LV5", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send 1 monster from your hand to the GY; send this card from the field to the GY, and if you do, Special Summon 1 Level 7 or lower \"Armed Dragon\" monster from your hand or Deck.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "armed dragon" }, race = "Dragon", kind = "monster", levelMax = 7 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY to activate a Dragon monster's effect: You can add 1 Level 5 or higher WIND Dragon monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", attribute = "WIND", kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
