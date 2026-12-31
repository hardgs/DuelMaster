-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59380081, "Big-Tusked Mammoth", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls cannot attack the turn they are Summoned.",
    props = { "cannot_attack" },
    appliesTo = function(g, t) return t.controller == g.opponent and t:isMonster() end,
  }
end)
