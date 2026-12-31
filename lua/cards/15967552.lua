-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15967552, "Small Scuffle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Choose 2 unused Main Monster Zones in the same column; Special Summon 1 Level 2 or lower monster from your hand or Deck in face-up Attack Position or face-down Defense Position in your chosen Main Monster Zone, then your opponent can do the same from their hand or Deck to theirs.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { kind = "monster", levelMax = 2 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
