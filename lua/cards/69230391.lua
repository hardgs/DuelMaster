-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69230391, "Thestalos the Mega Monarch", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card by Tributing 1 Tribute Summoned monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    mandatory = true,
    description = "If this card is Tribute Summoned: Look at your opponent's hand and discard 1 card from their hand, then, if it was a Monster Card, inflict damage to your opponent equal to its original Level x 200.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Also, inflict 1000 damage to your opponent after that." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damage", n = 1000, who = "opponent" })
      end
    end,
  }
end)
