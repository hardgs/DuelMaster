-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80565021, "Angelechy Opening to e4", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If your opponent goes first, you can also activate this card from your hand during the Standby Phase of their first turn. Place 1 \"Angelechy\" Field Spell from your hand, Deck, or GY, face-up on your field, and if you do, Special Summon 1 Level 2 or 7 \"Angelechy\" monster from your Extra Deck to the E",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "angelechy" }, kind = "monster", level = 2 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
