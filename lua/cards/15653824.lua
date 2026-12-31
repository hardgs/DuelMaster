-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15653824, "Skull Knight #2", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If you Tribute Summon a Fiend-Type monster by Tributing this monster, Special Summon 1 \"Skull Knight #2\" from your Deck. Then shuffle your Deck.",
    operation = function(g)
      kit.op(g, { op = "tributeSummon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Fiend", kind = "monster" }, n = { min = 1, max = 1 } }, tributes = { t = "cards", who = "me", where = "monster", filter = { names = { "skull knight #2" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
