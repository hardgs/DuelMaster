-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42239546, "Chrysalis Mole", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Tribute this card while \"Neo Space\" is on the field to Special Summon 1 \"Neo-Spacian Grand Mole\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "neo-spacian grand mole" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
