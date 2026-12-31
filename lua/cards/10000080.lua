-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10000080, "The Winged Dragon of Ra - Sphere Mode", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card for attacks or by card effects.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "hand" },
    description = "You can Tribute this card; Special Summon 1 \"The Winged Dragon of Ra\" from your hand or Deck, ignoring its Summoning conditions, and if you do, its ATK/DEF become 4000.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "the winged dragon of ra" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "def", value = 4000 })
    end,
  }
end)
