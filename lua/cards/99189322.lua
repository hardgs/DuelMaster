-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99189322, "Arcana Call", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 \"Arcana Force\" monster you control. Remove from play 1 \"Arcana Force\" monster from either player's Graveyard. Until the End Phase, the selected monster's effect becomes the removed monster's effect for the same coin toss result.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
