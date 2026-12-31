-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1278431, "Ancient Gear Frame", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 card; add 1 \"Ancient Gear Golem\", or 1 Spell/Trap that specifically lists the card \"Ancient Gear Golem\" in its text, from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ancient gear golem" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this face-up card in its owner's control leaves the field because of an opponent's card effect: You can Special Summon up to 3 \"Ancient Gear Golem\" and/or \"Ancient Gear Golem - Ultimate Pound\" from your hand, ignoring their Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "ancient gear golem", "ancient gear golem - ultimate pound" }, kind = "monster" }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
