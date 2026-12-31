-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2099841, "Smile World", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Smile World",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All face-up monsters currently on the field gain 100 ATK for each monster currently on the field, until the end of this turn.",
    stat = { atk = 100 },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", faceUp = true }, t, g) end,
  }
end)
