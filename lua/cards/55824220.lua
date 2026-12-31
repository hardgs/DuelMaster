-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55824220, "Pyroxene Fusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Send, from your hand or your side of the field to the Graveyard, the Fusion Material Monsters that are listed on a \"Gem-Knight\" Fusion Monster Card, then Special Summon that Fusion Monster from your Extra Deck. (This Special Summon is treated as a Fusion Summon.)",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
