-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81325903, "Amazoness Spellcaster", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 \"Amazoness\" monster you control and 1 face-up monster your opponent controls; switch the original ATK of those targets until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "amazoness" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
