-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53389254, "Assault Blackwing - Sohaya the Rain Storm", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned using a \"Blackwing\" monster as Material, it is treated as a Tuner while face-up on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "When this card is Synchro Summoned: You can target 1 \"Assault Blackwing\" monster", "During your Main Phase, if this card is in the Graveyard because it was sent the" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "assault blackwing - sohaya the rain storm" }, excludeSelf = true }, n = { min = 1, max = 1 } } })
        if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      end
    end,
  }
end)
