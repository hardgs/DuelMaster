-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43841694, "Spellbook of Miracles", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 Spellcaster-Type Xyz Monster in your Graveyard and up to 2 of your banished \"Spellbook\" Spell Cards; Special Summon that monster, and if you do, attach the targeted \"Spellbook\" Spell Card(s) to it as Xyz Material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = { "grave", "banished" }, who = "me", filter = { names = { "spellbook" }, race = "Spellcaster", kind = "spell", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
