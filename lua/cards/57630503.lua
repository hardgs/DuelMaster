-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57630503, "Fabled Marcosia", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand: You can discard up to 2 monsters, except \"Fabled Marcosia\", but including another \"Fabled\" monster, and if you do, Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is discarded to the GY: Add 1 \"Fabled\" Spell/Trap from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fabled" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
