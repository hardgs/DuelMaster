-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30757127, "Destiny HERO - Dangerous", function(c)
  c:quick{
    range = { "hand", "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 card; send 1 \"Destiny HERO\" monster from your hand or Deck to the GY, and if you do, \"Destiny HERO\" monsters you control gain 200 ATK for each \"Destiny HERO\" monster in your GY until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "deck", "hand" }, filter = { names = { "destiny hero" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "destiny hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
