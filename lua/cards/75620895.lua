-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75620895, "One-Eyed Skill Gainer", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 Xyz Material from this card to target 1 face-up Xyz Monster your opponent controls; this card's name and original effect become the same as that monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
