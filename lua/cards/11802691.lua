-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11802691, "The Continuing Epic of Charles", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Reveal 1 \"Noble Arms\" Equip Spell in your hand, and if you do, Special Summon 1 \"Infernoble Knight\" monster from your hand or Deck, then either equip the revealed card to that monster, or send it to the GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "infernoble knight" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then target 1 \"Infernoble Knight Emperor Charles\" you control; equip 1 \"Noble Knight\" monster from your hand or Deck to that monster as an Equip Spell that gives it 500 ATK.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "infernoble knight emperor charles" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
