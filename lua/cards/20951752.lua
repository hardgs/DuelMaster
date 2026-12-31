-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20951752, "Voltanis the Adjudicator", function(c)
  c:ignition{
    range = { "monster" },
    description = "After 1 of your Counter Trap Cards has been activated and has resolved, you can Tribute all monsters you control to Special Summon this card.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned in this way, you can destroy cards your opponent controls up to the number of Fairy-Type monsters you Tributed.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { race = "Fairy", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
