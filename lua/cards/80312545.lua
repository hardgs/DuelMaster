-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80312545, "Opening of the Spirit Gates", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: Add 1 \"Uria, Lord of Searing Flames\", \"Hamon, Lord of Striking Thunder\", or \"Raviel, Lord of Phantasms\", OR 1 monster that specifically lists any of those cards in its text, from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "uria, lord of searing flames", "hamon, lord of striking thunder", "raviel, lord of phantasms" }, race = "Thunder", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 card; Special Summon 1 Fiend monster with 0 ATK/DEF from your GY.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Fiend", kind = "monster", atk = 0 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you control a Level 10 monster: You can add 1 Continuous Spell from your GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "spell", isContinuous = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
