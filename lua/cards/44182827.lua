-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44182827, "Samsara", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Monster Cards Tributed for a Ritual Summon are returned to the owner's Deck instead of being sent to the Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
