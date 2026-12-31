-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36262024, "Black Dragon's Chick", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can send this face-up card you control to the Graveyard; Special Summon 1 \"Red-Eyes B.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
