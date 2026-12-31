-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65589010, "Dogmatika Nation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Neither player can target \"Dogmatika\" monsters you control with effects of monsters that were Special Summoned from the Extra Deck. You can only use each of the following effects of \"Dogmatika Nation\" once per turn.\n\u{25cf} After damage calculation, if your \"Dogmatika\" monster battled an opponent's monste",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
