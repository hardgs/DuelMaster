-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48605591, "Terminal World NEXT", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate this card if your opponent controls 3 or fewer monsters and 3 or fewer Spell/Trap Cards, while you control no other cards. Cards cannot be placed on the field if it would give any player more than 3 monsters or more than 3 Spell/Trap Cards on their field.",
    condition = function(g) return ((#g:monsters(g.player) + #g:spellTraps(g.player)) == 1) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
