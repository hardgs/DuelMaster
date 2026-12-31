-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55461064, "Destiny HERO - Blade Master", function(c)
  c:ignition{
    range = { "hand" },
    description = "During your opponent's Battle Phase: You can discard this card; all face-up \"Destiny HERO\" monsters you control gain 800 ATK until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "destiny hero" }, kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
