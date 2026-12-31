-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41158734, "Apocatequil", function(c)
  c:ignition{
    range = { "grave" },
    description = "When this card on the field is destroyed and sent to the Graveyard, you can select and Special Summon 1 \"Oracle of the Sun\" from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "oracle of the sun" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
