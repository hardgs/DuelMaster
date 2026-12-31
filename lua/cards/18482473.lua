-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18482473, "H.E.R.O. Flash!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} If your \"Elemental HERO\" monster attacks a Defense Position monster this turn, inflict piercing battle damage to your opponent.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target cards your opponent controls, up to the number of \"Elemental HERO\" monste", "Add to your hand or Special Summon 1 \"Elemental HERO\" monster from your GY.", "\"Elemental HERO\" monsters can attack directly this turn. Flash!\" per turn." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "monster", who = "opponent", filter = { names = { "elemental hero" }, kind = "monster" } } })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "elemental hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
