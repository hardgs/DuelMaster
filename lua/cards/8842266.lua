-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8842266, "Poison of the Old Man", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate 1 of these effects; \u{25cf} Gain 1200 LP.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Inflict 800 damage to your opponent." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damage", n = 800, who = "opponent" })
      end
    end,
  }
end)
