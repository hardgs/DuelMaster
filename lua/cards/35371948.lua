-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35371948, "Trickstar Light Stage", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is activated: You can add 1 \"Trickstar\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "trickstar" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 Set card in your opponent's Spell & Trap Zone; while this card is in the Field Zone, that Set card cannot be activated until the End Phase, and your opponent must activate it during the End Phase or else send it to the GY. Each time a \"Trickstar\" monster you control i",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap", faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
