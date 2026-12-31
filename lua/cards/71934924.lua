-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71934924, "Swift Samurai Storm!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Swift Samurai Storm!",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Each turn, after the first time a \"Six Samurai\" monster you control battles, all \"Six Samurai\" monsters you control gain 300 ATK until the end of this turn.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "six samurai" }, kind = "monster" }, t, g) end,
  }
end)
