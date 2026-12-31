-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72520073, "Dark Artist", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is being attacked by a LIGHT monster, its DEF is halved during damage calculation only.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
