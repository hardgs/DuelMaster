-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15475415, "Alien Dog", function(c)
  c:ignition{
    range = { "hand" },
    description = "When you Normal Summon an \"Alien\" monster, you can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When you do, place 2 A-Counters on face-up monster(s) your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "A", n = 2, sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
