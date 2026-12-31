-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76614340, "Gem-Knight Ruby", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 face-up \"Gem-\" monster; this card gains ATK equal to the Tributed monster's ATK on the field, until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "gem-" }, kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing Battle Damage to your opponent.",
    props = { "piercing" },
  }
end)
