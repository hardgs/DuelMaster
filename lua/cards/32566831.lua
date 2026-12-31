-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32566831, "Cards of the Red Stone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 Level 7 \"Red-Eyes\" monster from your hand to the Graveyard; draw 2 cards, then you can send 1 Level 7 \"Red-Eyes\" monster from your Deck to the Graveyard.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "red-eyes" }, kind = "monster", level = 7 } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "red-eyes" }, kind = "monster", level = 7 }, n = { min = 1, max = 1 } } })
    end,
  }
end)
