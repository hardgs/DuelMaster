-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42682609, "Chrysalis Dolphin", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "By Tributing this card while \"Neo Space\" is on the field, Special Summon 1 \"Neo-Spacian Aqua Dolphin\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "neo-spacian aqua dolphin" }, race = "Aqua", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
