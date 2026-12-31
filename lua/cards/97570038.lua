-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97570038, "Kaminote Blow", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate only if there is at least 1 face-up \"Chu-Ske the Mouse Fighter\", \"Monk Fighter\", or \"Master Monk\" on your side of the field. Destroy the monster(s) that battle with these monsters on your side of the field this turn, at the end of each Damage Step.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
