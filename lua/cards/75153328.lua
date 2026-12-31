-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75153328, "Packet Swap", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 face-up non-Link Monster you control and 1 Link Monster your opponent controls; switch control of those monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", notLink = true, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
