-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19394153, "Feather Shot", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 face-up \"Elemental HERO Avian\" you control; during this turn, that target can attack a number of times equal to the number of monsters you control when this card resolves, but cannot attack directly, and other monsters you control cannot attack this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "elemental hero avian" }, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
