-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53134520, "Phantasmal Summoning Beast", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card; add 1 \"Uria, Lord of Searing Flames\", \"Hamon, Lord of Striking Thunder\" or \"Raviel, Lord of Phantasms\" from your Deck or GY to your hand, then you can Special Summon 1 Level 10 Pyro, Thunder, or Fiend monster from your hand whose ATK equals its own DEF, ignoring its Summon",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "uria, lord of searing flames", "hamon, lord of striking thunder", "raviel, lord of phantasms" }, race = "Thunder" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Fiend", kind = "monster", level = 10 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; add 1 \"Dimension Fusion Destruction\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dimension fusion destruction" }, isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
