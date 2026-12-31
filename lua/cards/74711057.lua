-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74711057, "Elemental HERO Terra Firma", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 face-up \"Elemental HERO\" monster; this card gains ATK equal to the Tributed monster's ATK, until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "elemental hero" }, kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
