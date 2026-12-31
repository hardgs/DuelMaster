-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70676581, "Dark General Freed", function(c)
  c:ignition{
    range = { "monster" },
    description = "Negate any Spell effects that target a face-up DARK monster(s) you control, and if you do, destroy that Spell Card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "During your Draw Phase, instead of conducting your normal draw: You can add 1 Level 4 DARK monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "DARK", kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
