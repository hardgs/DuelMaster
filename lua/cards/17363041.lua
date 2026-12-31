-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17363041, "Chrysalis Chicky", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Tribute this card while \"Neo Space\" is on the field to Special Summon 1 \"Neo-Spacian Air Hummingbird\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "neo-spacian air hummingbird" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
