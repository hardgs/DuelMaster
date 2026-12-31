-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14442329, "JJ \"Kewl Tune\"", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Normal Summon 1 Tuner during your Main Phase each turn, in addition to your Normal Summon/Set (you can only gain this effect once per turn). Each \"Kewl Tune Loudness War\" you control gains 3300 ATK while your opponent has a Tuner in their field or GY. You can Tribute 1 Tuner; add to your han",
    condition = function(g) return (g.isMyTurn and g.isMainPhase) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
