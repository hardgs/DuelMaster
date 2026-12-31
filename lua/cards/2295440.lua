-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2295440, "One for One", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 1 monster from your hand to the GY; Special Summon 1 Level 1 monster from your hand or Deck.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { kind = "monster", level = 1 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
