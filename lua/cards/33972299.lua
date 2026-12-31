-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33972299, "Geo Genex", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "Once per turn, if you control a face-up Level 4 or lower \"Genex\" monster(s), you can switch the original ATK and DEF of this card until the End Phase, for as long as you control a face-up Level 4 or lower \"Genex\" monster(s).",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
