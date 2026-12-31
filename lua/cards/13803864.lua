-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13803864, "Mokey Mokey King", function(c)
  c:ignition{
    range = { "grave" },
    description = "When this card is removed from the field, you can Special Summon as many \"Mokey Mokey\" as possible from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "mokey mokey" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
