-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47158777, "Protector Whelp of the Destruction Swordsman", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can send 1 \"Destruction Sword\" card from your Deck to the GY, then, you can Special Summon 1 \"Buster Blader\" monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "destruction sword" } }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "buster blader" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the end of your Battle Phase, if your opponent controls no monsters: You can target 1 \"Buster Blader\" monster you control that did not declare an attack this turn; inflict damage to your opponent equal to that monster's ATK.",
    condition = function(g) return #g:monsters(g.opponent) == 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "buster blader" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
