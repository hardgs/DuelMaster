-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46500985, "Metamorformation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Metamorformation",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Metalfoes\" monsters you control gain 300 ATK and DEF. While a \"Metalfoes\" card is in your Pendulum Zone, \"Metalfoes\" monsters you control, except Effect Monsters, are unaffected by your opponent's card effects.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "metalfoes" }, kind = "monster" }, t, g) end,
  }
end)
