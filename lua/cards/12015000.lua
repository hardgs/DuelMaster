-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12015000, "Fossil Dragon Skullgar", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props = { "piercing" },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; add 1 \"Fossil Fusion\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fossil fusion" }, isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
