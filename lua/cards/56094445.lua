-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56094445, "Ancient Gear Soldier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks, your opponent cannot activate any Spell/Trap Cards until the end of the Damage Step.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
