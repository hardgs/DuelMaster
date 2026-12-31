-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84117021, "Spell Wall", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate 1 of these effects. Your opponent takes no further damage this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "During this turn, no Summon of a Spellcaster-Type monster can be negated, and wh", "Target 1 Spellcaster-Type monster you control; if it attacks this turn, your opp" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      end
    end,
  }
end)
