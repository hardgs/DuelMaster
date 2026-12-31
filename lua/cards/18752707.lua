-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18752707, "Magical Star Illusion", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "If your opponent controls a monster(s) and you control as many or fewer monsters: Monsters currently on the field gain ATK equal to the combined Levels of all monsters their controller currently controls x 100, until the end of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
