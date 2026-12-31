-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25247218, "Big Piece Golem", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If your opponent controls a monster and you control no monsters, you can Normal Summon this card without Tributes.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
