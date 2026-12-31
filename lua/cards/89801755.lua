-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89801755, "Abyssal Designator", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 1000 Life Points. Declare a Type and an Attribute. Your opponent must send 1 monster with both the declared Type and Attribute from their hand or Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = { "deck", "hand" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
