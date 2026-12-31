-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11677278, "Mimighoul Armor", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "FLIP: If it is the Main Phase: Apply these effects in sequence.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "This turn, \"Mimighoul\" monsters cannot be destroyed by battle.", "Give control of this card to your opponent." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "mimighoul" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "control", sel = { t = "self", n = { min = 1, max = 99, all = true } }, who = "opponent" })
      end
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Special Summon this card from your hand to your opponent's field in face-down Defense Position, or if your opponent controls a monster, you can Special Summon this card face-up on your field.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
