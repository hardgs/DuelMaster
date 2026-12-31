-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62777823, "CONTAIN!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "(This card is always treated as a \"Rescue-ACE\" card.)\nIf you control a \"Rescue-ACE\" monster: Target 1 Effect Monster your opponent controls; this turn, that Effect Monster cannot attack, also its effects are negated. If you control \"Rescue-ACE Hydrant\" at resolution of this effect, that monster also",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
