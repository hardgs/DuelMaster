-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6890729, "Bonding - DHO", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Shuffle 1 \"Duoterion\", 1 \"Hydrogeddon\", and 1 \"Oxygeddon\" from your hand and/or GY into the Deck; Special Summon 1 \"Water Dragon Cluster\" from your hand or GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "water dragon cluster" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your GY; add 1 \"Water Dragon\" or \"Water Dragon Cluster\" from your Deck or GY to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "water dragon", "water dragon cluster" }, race = "Dragon" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
