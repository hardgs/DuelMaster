-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44179224, "Abyss Actor - Curtain Raiser", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters: You can Special Summon this card from your Pendulum Zone.",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 \"Abyss Script\" Spell from your Deck to the GY; add 1 face-up \"Abyss Actor\" Pendulum Monster from your Extra Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "abyss script" }, kind = "spell" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { names = { "abyss actor" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
