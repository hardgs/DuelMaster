-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43476205, "Rank-Up-Magic Revolution Force", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "\u{25cf} During your turn: Target 1 \"Raidraptor\" Xyz Monster you control; Special Summon from your Extra Deck, 1 \"Raidraptor\" monster that is 1 Rank higher than that target, by using that target as the Xyz Material.\n\u{25cf} During your opponent's turn: Target 1 Xyz Monster your opponent controls with no Xyz Mate",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "control", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, who = "me" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
