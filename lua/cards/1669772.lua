-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1669772, "Spell Purification", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Discard 1 card from your hand. Destroy all face-up Continuous Spell Cards.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spell", isContinuous = true, faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
