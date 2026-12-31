-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11429811, "Warning Point", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "summoned",
    mandatory = true,
    description = "When a monster(s) is Summoned: This turn, that face-up monster(s) cannot attack, its effects are negated, also it cannot be used as material for a Fusion, Synchro, Xyz, or Link Summon.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
