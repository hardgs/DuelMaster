-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1689516, "The Big March of Animals", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "The Big March of Animals",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Until the end of this turn, all face-up Beast-Type monsters on your side of the field gain 200 ATK for each Beast-Type monster on your side of the field.",
    stat = { atk = 200 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Beast", kind = "monster", faceUp = true }, t, g) end,
  }
end)
