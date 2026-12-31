-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19508728, "Moon Mirror Shield", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "If the equipped monster battles your opponent's monster, during damage calculation: The equipped monster's ATK/DEF become equal to the ATK or DEF (whichever is higher) of the opponent's battling monster +100, during damage calculation only. If this face-up card is sent from the field to the GY: Pay ",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
