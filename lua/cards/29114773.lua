-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29114773, "Speedroid Scratch", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 \"Speedroid\" card from your hand to the GY; add 1 \"Speedroid\" monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "speedroid" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "speedroid" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
