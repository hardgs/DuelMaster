-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76798740, "Vendread Charge", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 Zombie monster from your hand or face-up from your field to the GY; Special Summon 1 \"Vendread\" monster from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { race = "Zombie", kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vendread" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
