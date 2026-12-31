-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3096468, "Tatsunecro", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "If this Normal Summoned/Set monster would be used as Synchro Material, 1 monster in your hand can be used as 1 of the other materials. If you do this, all materials for that Summon are banished instead of being sent to the GY. You cannot Special Summon monsters, except Zombie monsters.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
