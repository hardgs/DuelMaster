-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31817415, "Armed Neos", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can choose 1 Dragon monster in your GY and destroy all monsters your opponent controls with an equal or lower Level than it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card destroys a monster by battle: You can make this card gain the following effect.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "During the Main Phase (Quick Effect): You can Tribute this card; Special Summon " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "elemental hero" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
