-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10000040, "Holactie the Creator of Light", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Normal Summoned/Set. Must be Special Summoned (from your hand) by Tributing 3 monsters whose original names are \"Slifer the Sky Dragon\", \"Obelisk the Tormentor\", and \"The Winged Dragon of Ra\". This card's Special Summon cannot be negated. The player that Special Summons this card wins the ",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
