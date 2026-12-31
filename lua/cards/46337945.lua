-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46337945, "Aquamirror Meditation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Reveal 1 Ritual Spell Card in your hand to target 2 \"Gishki\" monsters in your Graveyard; return them to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gishki" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
