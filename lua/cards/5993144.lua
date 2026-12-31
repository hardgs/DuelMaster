-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5993144, "Swallow's Cowrie", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 Winged Beast monster in your hand or face-up field; add 1 Winged Beast monster from your Deck to your hand with the same Level that the Tributed monster had.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Winged Beast", kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Winged Beast", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
