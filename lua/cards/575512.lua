-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(575512, "PSY-Frame Circuit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If a \"PSY-Frame\" monster(s) is Special Summoned to your side of the field (except during the Damage Step), you can: Immediately after this effect resolves, Synchro Summon 1 Synchro Monster, using only \"PSY-Frame\" monsters you control. At the start of the Damage Step, if a \"PSY-Frame\" monster you con",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "psy-frame" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
