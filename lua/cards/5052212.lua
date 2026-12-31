-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5052212, "Battle Tuned", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Remove from play 1 Tuner monster from your Graveyard. Target face-up monster you control gains ATK equal to the removed monster's ATK.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
