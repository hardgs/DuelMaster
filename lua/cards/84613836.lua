-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84613836, "Swiftstrike Armor", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During your Draw Phase, each time you draw a \"Six Samurai\" Monster Card(s): You can reveal it; Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
