-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75425043, "PSY-Framegear Alpha", function(c)
  c:ignition{
    range = { "hand" },
    description = "When your opponent Normal or Special Summons a monster(s) while you control no monsters (except during the Damage Step): You can Special Summon both this card from your hand and 1 \"PSY-Frame Driver\" from your hand, Deck, or Graveyard, and if you do, add 1 \"PSY-Frame\" card from your Deck to your hand",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "psy-frame" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "During the End Phase, banish the face-up monsters Special Summoned by this effect.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
