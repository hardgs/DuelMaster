-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25573054, "Transcendent Wings", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Send 1 face-up or face-down \"Winged Kuriboh\" you control and 2 cards from your hand to the GY; Special Summon 1 \"Winged Kuriboh LV10\" from your hand or Deck.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "winged kuriboh" }, faceUp = false } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "winged kuriboh lv10" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
