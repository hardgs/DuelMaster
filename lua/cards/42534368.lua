-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42534368, "Silent Doom", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Normal Monster in your Graveyard; Special Summon it in face-up Defense Position, but it cannot attack.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", isNormal = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
