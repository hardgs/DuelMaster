-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23681456, "Madolchepalooza", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Special Summon any number of \"Madolche\" monsters from your hand, but shuffle them into the Deck during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "madolche" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
