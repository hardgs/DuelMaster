-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37436476, "Molten Whirlwind Wall", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Molten Whirlwind Wall",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All face-up \"Laval\" monsters you control gain 100 ATK for each \"Laval\" monster in your Graveyard.",
    stat = { atk = 100 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "laval" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
