-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95735217, "Ancient Gear Golem - Ultimate Pound", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props = { "piercing" },
  }
  c:ignition{
    range = { "monster" },
    description = "Up to twice per turn, when this attacking card destroys a monster by battle: You can discard 1 Machine monster; this card can attack again in a row.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { race = "Machine", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card on the field is destroyed by battle or card effect: You can add 1 \"Polymerization\" from your Deck to your hand, and if you do, add 1 other \"Ancient Gear\" monster from your GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "ancient gear" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
