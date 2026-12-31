-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25795273, "Al-Lumi'raj", function(c)
  c:continuous{
    range = { "monster" },
    description = "All monsters on the field lose ATK and DEF equal to their own Level/Rank x 300.",
    stat = { atk = function(g, t) return -300 * (t.level or 0) end, def = function(g, t) return -300 * (t.level or 0) end },
    appliesTo = function(g, t) return t:isMonster() end,
  }
end)
