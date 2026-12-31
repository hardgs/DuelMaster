-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70156997, "Spiritual Earth Art - Kurogane", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 EARTH monster. Special Summon 1 Level 4 or lower EARTH monster from your Graveyard, except the Tributed monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { attribute = "EARTH", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
