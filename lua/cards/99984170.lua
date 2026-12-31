-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99984170, "RESCUE!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Rescue-ACE\" card.)\nTarget 1 \"Rescue-ACE\" monster in your GY, or if you control \"Rescue-ACE Hydrant\", you can target 1 monster in your opponent's GY instead; Special Summon it to your field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { names = { "rescue-ace", "rescue-ace hydrant" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
