-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29185231, "Parthian Shot", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 3,
    event = "battle_end",
    mandatory = true,
    description = "At the end of the Battle Phase: It becomes the End Phase of this turn.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
