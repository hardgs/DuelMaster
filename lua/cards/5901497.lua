-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5901497, "Queen's Double", function(c)
  c:continuous{
    range = { "monster" },
    description = "This monster may attack your opponent's Life Points directly.",
  }
end)
