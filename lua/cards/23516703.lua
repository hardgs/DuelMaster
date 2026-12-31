-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23516703, "Summon Limit", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Neither player can Summon more than two times per turn. (Negated Summons count toward this limit. Negated cards/effects that would Summon do not count.)",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
