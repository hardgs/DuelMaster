-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19355597, "Gem-Knight Lady Brilliant Diamond", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 face-up \"Gem-Knight\" monster you control to the Graveyard, and if you do, Special Summon 1 \"Gem-Knight\" Fusion Monster from your Extra Deck, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "gem-knight" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "gem-knight" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
