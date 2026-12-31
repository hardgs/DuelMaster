-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71422989, "Absorb Fusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Gem-Knight\" card from your Deck to your hand, then you can apply this effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Fusion Summon 1 \"Gem-Knight\" Fusion Monster from your Extra Deck, by banishing F" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "gem-knight" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { isFusion = true, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
