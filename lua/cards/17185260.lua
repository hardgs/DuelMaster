-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17185260, "Inferno Hammer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card destroys your opponent's monster and sends it to the Graveyard as a result of battle, you can select 1 face-up monster on your opponent's side of the field and flip it into face-down Defense Position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
