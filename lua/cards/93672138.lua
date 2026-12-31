-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93672138, "Evil\u{2605}Twin's Trouble Sunny", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card; Special Summon up to 1 \"Ki-sikil\" monster and up to 1 \"Lil-la\" monster from your GY.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "ki-sikil", "lil-la" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY and send 1 \"Evil\u{2605}Twin\" monster from your hand, Deck, or face-up field to the GY; send 1 card on the field to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
