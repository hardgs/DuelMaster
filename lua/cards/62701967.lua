-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62701967, "Jurrac Tyrannus", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 Dinosaur monster; this card gains 500 ATK.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Dinosaur", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle and sends it to the GY: This card gains 300 ATK.",
    stat = { atk = 300 },
  }
end)
