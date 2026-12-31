-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44459942, "Two-for-One Repair Job", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Banish 1 DARK Machine monster from your GY; Special Summon 1 monster from your hand, Deck, or GY that mentions \"Engine Token\". If a face-up DARK Machine monster(s) you control is sent to the GY, except by battle, while this card is in your GY (except during the Damage Step): You can banish this card",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Machine", attribute = "DARK", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "monster from your hand, Deck, or GY that mentions \"Engine", atk = 0, def = 0, level = 1, attribute = "DARK" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "token", count = 1, name = "Engine", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
