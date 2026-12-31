-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71089030, "Earthbound Prison", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is activated: You can target 1 Effect Monster your opponent controls; this card gains this effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "While this card is in the Field Zone, negate the effects of that face-up Effect " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isEffect = true, faceUp = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
      end
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase, you can Normal Summon 1 \"Earthbound\" monster in addition to your Normal Summon/Set. (You can only gain this effect once per turn.) If this card in your possession is destroyed by an opponent's card effect, and you have an \"Earthbound\" monster in your field or GY: Halve your o",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "field", filter = { faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
