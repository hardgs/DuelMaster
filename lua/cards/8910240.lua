-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8910240, "Rose Papillon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, you can Tribute Summon 1 Level 7 or higher monster in Attack Position in addition to your Normal Summon/Set.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", levelMin = 7 }, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "(You can only gain this effect once per turn.) While you control another Insect monster, this card can attack directly.",
    props = { "direct_attack" },
  }
end)
