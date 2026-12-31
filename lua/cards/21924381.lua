-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21924381, "Heroic Advance", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a face-up \"Heroic\" monster you control is targeted for an attack: Target another face-up Level 4 or lower \"Heroic\" monster you control; double its ATK during this Battle Phase, then switch the attack target to it and conduct damage calculation, but monsters cannot be destroyed by this battle.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "heroic" }, kind = "monster", levelMax = 4, faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "permanent" })
    end,
  }
end)
