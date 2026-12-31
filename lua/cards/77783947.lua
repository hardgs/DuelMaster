-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77783947, "Yang Zing Unleashed", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "All monsters your opponent controls must attack, if able. During either player's Main Phase or Battle Phase: You can send this face-up card from your Spell & Trap Zone to the Graveyard; immediately after this effect resolves, Synchro Summon 1 Synchro Monster, using 1 or more \"Yang Zing\" monsters you",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "synchro", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { names = { "yang zing" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
