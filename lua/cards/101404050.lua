-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(101404050, "Neo Chaos Form", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Neo Chaos Form\" once per turn); \u{25cf} Fusion Summon 1 \"Blue-Eyes\" Fusion Monster from your Extra Deck, by shuffling its materials from your hand, GY, and/or banishment into the Deck.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Ritual Summon 1 \"Chaos\" or \"Black Luster Soldier\" Ritual Monster from your hand " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = { "banished", "hand" }, filter = { names = { "chaos", "black luster soldier" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "field" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
