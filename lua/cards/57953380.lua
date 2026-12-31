-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57953380, "Card of Safe Return", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    description = "When a monster is Special Summoned from your Graveyard, you can draw 1 card.",
    condition = function(g) return true end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
