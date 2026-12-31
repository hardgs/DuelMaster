-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4998619, "Buster Gundil the Cubic Behemoth", function(c)
  c:ignition{
    range = { "grave" },
    description = "If this card in your possession is sent to your Graveyard by your opponent's card (by battle or card effect): You can target up to 3 \"Cubic\" monsters in your Graveyard; Special Summon them, then you can add 1 \"Cubic\" card from your Deck or Graveyard to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "grave", who = "me", filter = { names = { "cubic" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "cubic" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
