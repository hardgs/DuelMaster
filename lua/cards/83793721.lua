-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83793721, "Flowering Etoile the Melodious Magnificat", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish (until the End Phase) any number of \"Melodious\" monsters you control, then you can return up to that many face-up cards your opponent controls to the hand.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "melodious" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this face-up Fusion Summoned card in its owner's control leaves the field because of an opponent's card: You can Special Summon 1 \"Melodious\" monster from your Deck or Extra Deck, except \"Flowering Etoile the Melodious Magnificat\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "melodious" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
