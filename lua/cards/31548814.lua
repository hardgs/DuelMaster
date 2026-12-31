-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31548814, "Void Feast", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Send 1 \"Void\" Spell/Trap Card from your hand or face-up from your field to the Graveyard; Special Summon up to 3 \"Infernoid\" monsters from your Deck, whose total Levels exactly equal 8, ignoring their Summoning conditions.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "void" }, kind = "spelltrap", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "infernoid" }, kind = "monster" }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
