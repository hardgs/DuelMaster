-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59057953, "Abyss Actors Back Stage", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have 2 \"Abyss Actor\" cards in your Pendulum Zones: Add 2 \"Abyss Actor\" Pendulum Monsters with different names from your Deck to your Extra Deck face-up.",
    condition = function(g) return (g:spellTraps(g.player, function(x) return x:typeIncludes("Pendulum") end)[1] ~= nil and g:spellTraps(g.player, function(x) return x:typeIncludes("Pendulum") end)[2] ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "addExtraDeck", sel = { t = "search", who = "me", where = "deck", filter = { names = { "abyss actor" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
