-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62104532, "The Phantom Knights' Rank-Up-Magic Requiem", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"The Phantom Knights\" or \"Xyz Dragon\" monster in your GY or banishment; Special Summon it, but negate its effects, then apply the following effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "the phantom knights", "xyz dragon" }, race = "Dragon", kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Choose 1 DARK Xyz Monster you control, and Special Summon from your Extra Deck, " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
