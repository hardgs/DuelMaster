-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67249508, "Yang Zing Brutality", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a \"Yang Zing\" monster you control battles an opponent's monster, during damage calculation: Your battling monster's ATK and DEF each become double its original ATK and DEF during that damage calculation only, but it is destroyed at the end of this Damage Step.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, factor = 2, dur = "permanent" })
    end,
  }
end)
