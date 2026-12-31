-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95376428, "Extra Net", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If a monster(s) is Special Summoned from the Extra Deck: The opponent of the player that conducted the Special Summon can apply this effect.",
    condition = function(g) return true end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Draw 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
