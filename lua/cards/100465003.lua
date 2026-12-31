-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100465003, "Domain of the Dark Ruler", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters, you can activate this card the turn it was Set. When your opponent activates a Spell/Trap Card and you have a Level 7 or higher DARK monster with 2500 DEF in your field or GY: Negate the activation, and if you do, destroy that card, then if this card was activated during ",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Neither player can activate Spell/Trap Cards for the rest of this turn." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
      end
    end,
  }
end)
