-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72272462, "Despian Quaeritis", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "left_field",
    description = "During the Main Phase (Quick Effect): You can change the ATK of all monsters currently on the field to 0 until the end of this turn, except Level 8 or higher Fusion Monsters. If this face-up card in its owner's control leaves the field because of an opponent's card effect: You can add to your hand, ",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
