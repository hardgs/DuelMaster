-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31980955, "Quiet Life", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate this card at the start of your Main Phase 1, if you control no monsters. If any player Normal Summons/Sets a monster, that player cannot Special Summon that turn. If any player Special Summons a monster, that player cannot Normal Summon/Set that turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
