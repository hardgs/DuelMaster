-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28325165, "Aqua Story - Urashima", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you have an \"Aquaactress\" monster in your Graveyard: Target 1 monster on the field; until the end of this turn, its effects are negated, its ATK and DEF become 100, also it is unaffected by your opponent's card effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "def", value = 100 })
    end,
  }
end)
