-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81560239, "Mitsurugi Ritual", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "This card can be used to Ritual Summon any Reptile Ritual Monster. Activate 1 of these effects (but you can only use each effect of \"Mitsurugi Ritual\" once per turn); \u{25cf} Ritual Summon 1 Reptile Ritual Monster from your Deck, by Tributing Reptile monsters from your hand or field whose total Levels equ",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Ritual Summon 1 Reptile Ritual Monster from your hand, by Tributing up to 2 Rept" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { race = "Reptile", kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "hand", "monster" }, filter = { race = "Reptile", kind = "monster" }, n = { min = 1, max = 2 } } })
      end
    end,
  }
end)
