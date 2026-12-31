-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79972330, "Swallowtail Butterspy", function(c)
  c:ignition{
    range = { "monster" },
    description = "When another monster you control inflicts battle damage to your opponent: Target 1 face-up monster your opponent controls; it loses ATK equal to the battle damage inflicted.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
