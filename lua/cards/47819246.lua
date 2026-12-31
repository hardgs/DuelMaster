-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47819246, "Super Quantal Mech Sword - Magnaslayer", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Super Quant\" Xyz Monster you control; equip this card to it. It gains ATK equal to its Rank x 100, also if it attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "super quant" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
