-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59843383, "Shiranui Sunsaga", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can return any number of your Zombie Synchro Monsters, that are banished or are in your GY, to the Extra Deck, then you can destroy cards your opponent controls, equal to the number of cards returned.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If a Zombie monster(s) you control would be destroyed by battle or card effect, you can banish 1 \"Shiranui\" monster from your GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "shiranui" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
