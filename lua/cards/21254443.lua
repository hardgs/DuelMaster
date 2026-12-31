-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21254443, "World Legacy Landmark", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Banish 1 \"World Legacy\" monster from your hand or face-up from your field, then target 2 monsters in your GY; Special Summon them, but they cannot attack this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
