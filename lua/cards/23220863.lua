-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23220863, "Magical Cavalry of Cxulub", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by monsters' activated effects, except Pendulum Monsters'.",
    props = { "indestructible_effect" },
  }
end)
