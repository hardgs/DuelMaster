-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66947414, "Boss Rush", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During the End Phase of the turn that a \"B.E.S.\" monster or a \"Big Core\" is destroyed and sent to the Graveyard, you can Special Summon 1 \"B.E.S.\" monster or 1 \"Big Core\" from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
