-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94145683, "Swallow's Nest", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Tribute 1 face-up Winged Beast-Type monster; Special Summon 1 Winged Beast-Type monster from your Deck with the same Level the Tributed monster had on the field.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Winged Beast", kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Winged Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
