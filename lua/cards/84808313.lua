-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84808313, "Big Evolution Pill", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "After this card's activation, it remains on the field, but destroy it during your opponent's 3rd End Phase. Tribute 1 Dinosaur-Type monster to activate this card; while this card is face-up on the field, you can Normal Summon Level 5 or higher Dinosaur-Type monsters without Tributing.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Dinosaur", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
