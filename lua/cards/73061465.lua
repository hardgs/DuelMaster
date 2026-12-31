-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73061465, "Spellbreaker of the Ice Barrier", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can send 1 \"Ice Barrier\" monster from your hand to the Graveyard. If you do, Spell Cards cannot be activated until the End Phase of your next turn, as long as this card remains face-up on the field.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "ice barrier" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
