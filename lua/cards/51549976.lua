-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51549976, "Final Inzektion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 5 face-up \"Inzektor\" cards you control to the Graveyard; destroy all cards your opponent controls, also, during the Battle Phase of this turn, your opponent cannot activate monster effects that activate in the hand or Graveyard.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 5, filter = { names = { "inzektor" }, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "lock", who = "opponent", kind = "monster", dur = "end_turn" })
    end,
  }
end)
