-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65844845, "Inzektor Giga-Cricket", function(c)
  c:ignition{
    range = { "grave" },
    description = "If this card is in your Graveyard: You can banish 1 Insect-Type monster from your Graveyard to target 1 face-up \"Inzektor\" monster you control; equip this card from the Graveyard to that target.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Insect", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "inzektor" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While this card is equipped to a monster, that monster's original ATK becomes 2000, and if it attacks a Defense Position monster, inflict piercing Battle Damage to your opponent.",
    props = { "piercing" },
  }
end)
