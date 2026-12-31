-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12755462, "Goblin Pothole Squad", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned, Trap Cards cannot be activated.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Also, \"Trap Hole\" Trap Cards cannot be activated when a monster is Summoned, except \"Dark Trap Hole\".",
    props = { "negate_traps" },
  }
end)
