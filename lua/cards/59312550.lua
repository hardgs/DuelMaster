-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59312550, "Jurrac Velo", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up Attack Position card attacks or is attacked, and it is destroyed by battle and sent to the Graveyard, you can Special Summon 1 \"Jurrac\" monster with 1700 or less ATK from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "jurrac" }, kind = "monster", atkMax = 1700 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
