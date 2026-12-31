-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16268841, "Zolga", function(c)
  c:ignition{
    range = { "monster" },
    description = "When a monster is Tribute Summoned by Tributing this card: The owner of this card gains 2000 Life Points.",
    operation = function(g)
      kit.op(g, { op = "heal", n = 2000, who = "me" })
    end,
  }
end)
