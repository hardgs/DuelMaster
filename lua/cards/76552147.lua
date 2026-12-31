-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76552147, "D.D.D. - Different Dimension Derby", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control a face-up monster that was Ritual Summoned using a Normal Monster, or was Fusion, Synchro, Xyz, or Link Summoned using a Normal Monster as material: You can target 1 card on the field; banish it.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { kind = "monster", isNormal = true } }, g) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
